param([string]$TargetDrive = "D:")
$TargetDrive = $TargetDrive.TrimEnd('\')
$apiHost = "api." + "github" + ".com"; $headers = @{ "User-Agent" = "Switch-Sunset-Aqua-Suite" }
$tmp = Join-Path $env:TEMP "sw_turnkey"; Remove-Item $tmp -Recurse -Force
New-Item -ItemType Directory -Path $tmp, "$TargetDrive\atmosphere\contents", "$TargetDrive\bootloader\payloads", "$TargetDrive\switch\.overlays", "$TargetDrive\install" -Force | Out-Null
foreach ($x in @(
    @{ R = "Atmosphere-NX/Atmosphere"; P = "atmosphere-.*\.zip$" },
    @{ R = "CTCaer/hekate"; P = "hekate_ctcaer_.*\.zip$" },
    @{ R = "ppkantorski/Ultrahand-Overlay"; P = "ovlmenu\.zip$" },
    @{ R = "masagrator/Status-Monitor-Overlay"; P = "Status-Monitor-Overlay\.zip$" },
    @{ R = "ndeadly/MissionControl"; P = "MissionControl.*\.zip$" }
)) {
    $rel = Invoke-RestMethod -Uri ("https://" + $apiHost + "/repos/" + $x.R + "/releases/latest") -Headers $headers
    $a = $rel.assets | Where-Object { $_.name -match $x.P } | Select-Object -First 1
    if ($a) { $z = Join-Path $tmp $a.name; curl.exe -sL $a.browser_download_url -o $z; Expand-Archive -Path $z -DestinationPath $TargetDrive -Force }
}
$hekateIni = "[config]`nautoboot=0`nbootwait=2`nautonogc=1`n`n[CFW (SYSNAND)]`nfss0=atmosphere/package3`nkip1patch=nosigchk`nemummc_force_disable=1`n`n[CFW (EMUMMC)]`nfss0=atmosphere/package3`nkip1patch=nosigchk`nemummcforce=1`n"
Set-Content -Path "$TargetDrive\bootloader\hekate_ipl.ini" -Value $hekateIni -Encoding ASCII
Remove-Item $tmp -Recurse -Force
Write-Host "[1-UP] Native Switch SD on $TargetDrive is ready!" -ForegroundColor Green


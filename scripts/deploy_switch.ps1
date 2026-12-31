$d=(Get-PSDrive -PSProvider FileSystem|?{Test-Path "$($_.Root)Nintendo"}|select -First 1).Name+":"
if($d -eq ":"){throw "Switch SD card not detected!"}
md "$d\atmosphere\contents","$d\atmosphere\hosts","$d\bootloader\res","$d\switch","$d\themes" -Force|Out-Null
cp "$PSScriptRoot\..\bootloader\hekate_ipl.ini" "$d\bootloader\" -Force
cp "$PSScriptRoot\..\atmosphere\hosts\default.txt" "$d\atmosphere\hosts\" -Force
py "$PSScriptRoot\build_switch_assets.py" "$d\"
Write-Host "Switch SD Card ($d) Ready!" -ForegroundColor Green

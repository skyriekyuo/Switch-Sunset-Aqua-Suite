import sys
from pathlib import Path
from PIL import Image, ImageDraw
sd = Path(sys.argv[1] if len(sys.argv)>1 else "D:/")
bdir = sd/"bootloader"; bdir.mkdir(parents=True,exist_ok=True)
im=Image.new("RGB",(1280,720)); d=ImageDraw.Draw(im)
for y in range(720): d.line([(0,y),(1280,y)],fill=(int(43+(212*y/720)),int(16+(91*y/720)),int(85-(32*y/720))))
d.rectangle([8,8,1271,711],outline="#FF9E00",width=4); d.text((480,348),"NINTENDO SWITCH // HEKATE + ATMOSPHERE",fill="#FFE8A3"); im.save(bdir/"bootlogo.bmp","BMP")
print("Generated 1280x720 32-bit Hekate bootlogo.bmp!")

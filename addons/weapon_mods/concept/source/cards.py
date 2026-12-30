import sys,io,json,zipfile,math;sys.path.insert(0,'mods')
from PIL import Image,ImageDraw
CW,CH=128,194
hx=lambda s,a=255:tuple(int(s[i:i+2],16) for i in(0,2,4))+(a,)
z=zipfile.ZipFile('mc/1.21.11/client.jar');FONT=Image.open(io.BytesIO(z.read('assets/minecraft/textures/font/ascii.png'))).convert('RGBA')
def tw(s):return sum(gw(c)+1 for c in s)-1
def gw(c):
    if c==' ':return 3
    o=ord(c);return max(x for x in range(8) for y in range(8) if FONT.getpixel((o%16*8+x,o//16*8+y))[3])+1
def text(im,x,y,s,col,sh=True):
    for c in s:
        if c!=' ':
            o=ord(c)
            for i in range(8):
                for j in range(8):
                    if FONT.getpixel((o%16*8+i,o//16*8+j))[3]:
                        if sh:im.putpixel((x+i+1,y+j+1),tuple(v//4 for v in hx(col)[:3])+(255,))
            for i in range(8):
                for j in range(8):
                    if FONT.getpixel((o%16*8+i,o//16*8+j))[3]:im.putpixel((x+i,y+j),hx(col))
        x+=gw(c)+1
    return x
# metal: light, middle, dark, deepest / plate / glow
M={'common':(('f0c9a0','b87a4c','6e4226','2c1810'),'1a1310','ffb27a'),'uncommon':(('ffffff','b4c2cc','66757f','262e34'),'12171b','cfe6f5'),
   'rare':(('fff2b8','dcab45','8a5f1c','36230a'),'1a150c','ffd970'),'riven':(('f3dcff','a877e6','5a3596','1f0f3c'),'140c22','c79bff')}
def frame(kind):
    """A plain card. It stretches to fit any text."""
    (a,b,c,d),plate,glow=M[kind];im=Image.new('RGBA',(64,64));D=ImageDraw.Draw(im);cut=lambda k:[(k+4,k),(59-k,k),(63-k,k+4),(63-k,59-k),(59-k,63-k),(k+4,63-k),(k,59-k),(k,k+4)]
    D.polygon(cut(3),fill=hx(d));D.polygon(cut(4),fill=hx(b));D.polygon(cut(5),fill=hx(plate))
    band=tuple(int(v*.3+w*.7) for v,w in zip(hx(b)[:3],hx(plate)[:3]))+(255,)
    D.polygon([(9,5),(54,5),(58,9),(58,22),(5,22),(5,9)],fill=band);D.line([(5,23),(58,23)],fill=hx(c));return im
MODS=[('heavy_edge','Heavy Edge','common',9,5,['+60% Damage']),
 ('hawk_eye','Hawk Eye','uncommon',9,5,['+90% Crit Chance']),
 ('deep_cut','Deep Cut','rare',11,5,['+100% Crit Damage']),
 ('ember_core','Ember Core','rare',11,5,['+60% Fire Damage','Burns for 4 seconds']),
 ('riven','Sword Crita-vexis','riven',14,8,['+112% Crit Chance','+84% Damage','+38% Attack Speed','-27% Fire Damage'])]

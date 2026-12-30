import sys,io,json,zipfile,math;sys.path.insert(0,'mods')
import art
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
OUT=[(9,3),(48,3),(52,0),(75,0),(79,3),(118,3),(124,9),(124,96),(127,101),(127,113),(124,118),(124,176),(114,186),(82,186),(77,191),(50,191),(45,186),(13,186),(3,176),(3,118),(0,113),(0,101),(3,96),(3,9)]
def shrink(pts,k):
    cx,cy=63.5,95.5;return [(x+(k if x<cx else -k),y+(k if y<cy else -k)) for x,y in pts]
def frame(kind,pic,polarity=True):
    (a,b,c,d),plate,glow=M[kind];im=Image.new('RGBA',(CW,CH));D=ImageDraw.Draw(im)
    D.polygon(OUT,fill=hx(d));D.polygon(shrink(OUT,1),fill=hx(c));D.polygon(shrink(OUT,2),fill=hx(b));D.polygon(shrink(OUT,4),fill=hx(d));D.polygon(shrink(OUT,5),fill=hx(plate))
    px=im.load()
    for y in range(CH): # light from the top left on the metal edge
        for x in range(CW):
            if px[x,y]==hx(b):
                up=(x+y*.8)/(CW+CH*.8);px[x,y]=hx(a) if up<.22 or (x*3+y)%97<5 else hx(c) if up>.78 else hx(b)
    im.paste(pic,(12,9));A=(12,9,12+art.AW-1,9+art.AH-1)
    D.rectangle((11,8,A[2]+1,A[3]+1),outline=hx(d));D.rectangle((10,7,A[2]+2,A[3]+2),outline=hx(c))
    for y in range(18): # the picture melts into the plate
        t=(y/17)**1.6
        for x in range(A[0],A[2]+1):
            p=px[x,A[3]-17+y];q=hx(plate);px[x,A[3]-17+y]=tuple(int(p[i]*(1-t*.85)+q[i]*t*.85) for i in range(3))+(255,)
    for fx,fy in((0,0),(1,0),(0,1),(1,1)): # corner brackets
        X=A[0]-2 if fx==0 else A[2]+2;Y=A[1]-2 if fy==0 else A[3]+2;sx=1 if fx==0 else -1;sy=1 if fy==0 else -1
        for k in range(9):
            for w in range(2):px[X+sx*k,Y+sy*w]=hx(a if w==0 else b);px[X+sx*w,Y+sy*k]=hx(a if w==0 else b)
    # drain tab
    D.polygon([(88,7),(120,7),(120,21),(94,21),(88,15)],fill=hx(d));D.polygon([(90,8),(119,8),(119,19),(95,19),(90,14)],fill=hx(plate));D.line([(88,15),(94,21),(119,21)],fill=hx(b))
    # name band
    D.polygon([(6,100),(121,100),(125,103),(125,111),(121,114),(6,114),(2,111),(2,103)],fill=hx(d));D.polygon([(7,101),(120,101),(123,104),(123,110),(120,113),(7,113),(4,110),(4,104)],fill=tuple(int(v*.42) for v in hx(b)[:3])+(255,))
    D.line([(8,101),(119,101)],fill=hx(b));D.line([(8,113),(119,113)],fill=hx(c))
    for x in range(20,108): # thin line above the ranks
        t=1-abs(x-63.5)/44
        if t>.1:px[x,168]=hx(c if t<.5 else b)
    for k in range(4):D.line([(64-k,2+k),(63+k,2+k)],fill=hx(glow if k<2 else a))
    for k in range(3):D.line([(61+k,188+k-1),(66-k,188+k-1)],fill=hx(glow))
    return im
def pol(kind): # slot symbols, 9x9
    im=Image.new('RGBA',(9,9));D=ImageDraw.Draw(im);w=(255,255,255,255)
    if kind=='blade':D.line([(1,7),(7,1)],fill=w);D.line([(2,8),(8,2)],fill=w);D.line([(1,4),(4,7)],fill=w)
    if kind=='eye':D.arc((0,1,8,8),200,340,fill=w);D.arc((0,0,8,7),20,160,fill=w);D.rectangle((3,3,5,5),fill=w)
    if kind=='ring':D.ellipse((1,1,7,7),outline=w);D.point((4,4),fill=w);D.line([(4,0),(4,1)],fill=w);D.line([(4,7),(4,8)],fill=w)
    if kind=='gem':D.polygon([(4,0),(7,3),(4,8),(1,3)],outline=w);D.line([(1,3),(7,3)],fill=w)
    return im
MODS=[('heavy_edge','Heavy Edge','common','blade',9,5,['+60% Damage'],art.heavy_edge),
 ('hawk_eye','Hawk Eye','uncommon','eye',9,5,['+90% Crit Chance'],art.hawk_eye),
 ('deep_cut','Deep Cut','rare','eye',11,5,['+100% Crit Damage'],art.deep_cut),
 ('ember_core','Ember Core','rare','ring',11,5,['+60% Fire Damage','Burns for 4 seconds'],art.ember_core),
 ('riven','Sword Crita-vexis','riven','gem',14,8,['+112% Crit Chance','+84% Damage','+38% Attack Speed','-27% Fire Damage'],art.riven)]

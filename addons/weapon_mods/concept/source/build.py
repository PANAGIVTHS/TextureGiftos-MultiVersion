import sys;sys.path.insert(0,'mods')
from cards import *
out={};fonts=[]
def png(im):
    b=io.BytesIO();im.save(b,'PNG');return b.getvalue()
space={'type':'space','advances':{**{chr(0xE100+k):2**k for k in range(10)},**{chr(0xE110+k):-2**k for k in range(10)}}}
def sp(n):return ''.join(chr((0xE100 if n>0 else 0xE110)+k) for k in range(10) if abs(n)>>k&1)
prov=[space]
def glyph(name,im,ascent,ch):
    if im.height<ascent:t=Image.new('RGBA',(im.width,ascent));t.paste(im);im=t
    out[f'assets/weapon_mods/textures/font/{name}.png']=png(im);prov.append({'type':'bitmap','file':f'weapon_mods:font/{name}.png','height':im.height,'ascent':ascent,'chars':[ch]})
dg=Image.new('RGBA',(80,24))
for i in range(10):text(dg,i*8,1,str(i),'ffffff')
out['assets/weapon_mods/textures/font/digits.png']=png(dg);prov.append({'type':'bitmap','file':'weapon_mods:font/digits.png','height':24,'ascent':19,'chars':[''.join(chr(0xE330+i) for i in range(10))]})
pip=Image.new('RGBA',(5,5));ImageDraw.Draw(pip).polygon([(2,0),(4,2),(2,4),(0,2)],fill=(255,255,255,255));glyph('pip_on',pip,6,'\ue310')
pof=Image.new('RGBA',(5,5));ImageDraw.Draw(pof).polygon([(2,0),(4,2),(2,4),(0,2)],outline=(255,255,255,255));glyph('pip_off',pof,6,'\ue311')
MARK={'heavy_edge':'e8eef2','hawk_eye':'ffd84a','deep_cut':'ff5a50','ember_core':'ff9238','riven':'c79bff'}
for id,name,kind,cost,ranks,stats in MODS:
    mc=json.dumps({'gui':{'scaling':{'type':'nine_slice','width':64,'height':64,'border':{'left':12,'right':12,'top':26,'bottom':12},'stretch_inner':True}}}).encode();b='assets/weapon_mods/textures/gui/sprites/tooltip/'+kind
    out[b+'_frame.png']=png(frame(kind));out[b+'_background.png']=png(Image.new('RGBA',(64,64)));out[b+'_frame.png.mcmeta']=out[b+'_background.png.mcmeta']=mc
    m=M[kind];ic=Image.new('RGBA',(16,16));D=ImageDraw.Draw(ic) # a blank card; the bar has the colour of its effect
    D.rectangle((3,0,12,15),fill=hx(m[0][3]));D.rectangle((2,1,13,14),fill=hx(m[0][3]));D.rectangle((3,1,12,14),fill=hx(m[0][1]));D.rectangle((4,2,11,13),fill=hx(m[1]));D.rectangle((5,4,10,6),fill=hx(MARK[id]));D.line([(5,9),(10,9)],fill=hx('5a6670'));D.line([(5,11),(8,11)],fill=hx('5a6670'))
    out[f'assets/weapon_mods/textures/item/{id}.png']=png(ic)
    out[f'assets/weapon_mods/models/item/{id}.json']=json.dumps({'parent':'item/generated','textures':{'layer0':f'weapon_mods:item/{id}'}}).encode()
    out[f'assets/weapon_mods/items/{id}.json']=json.dumps({'model':{'type':'minecraft:model','model':f'weapon_mods:item/{id}'}}).encode()
# ---------- modding screen
G='d9b36a';DK=('0d1014','14191f','1d242c','2b3540')
def panel(w,h):
    im=Image.new('RGBA',(w,h));D=ImageDraw.Draw(im);p=[(6,0),(w-7,0),(w-1,6),(w-1,h-7),(w-7,h-1),(6,h-1),(0,h-7),(0,6)]
    D.polygon(p,fill=hx('6e5630'));q=[(x+(1 if x<w/2 else -1),y+(1 if y<h/2 else -1)) for x,y in p];D.polygon(q,fill=hx(DK[0]))
    q=[(x+(2 if x<w/2 else -2),y+(2 if y<h/2 else -2)) for x,y in p];D.polygon(q,fill=hx(DK[1]))
    return im,D
def square(im):
    for y in range(im.height):
        for x in range(im.width):
            if im.getpixel((x,y))[3]==0:im.putpixel((x,y),hx('0a0c10'))
def slot(D,x,y,c=DK[3],f=DK[0]):D.rectangle((x-1,y-1,x+16,y+16),fill=hx(f),outline=hx(c))
def inv(D,y):
    for r in range(3):
        for k in range(9):slot(D,8+18*k,y+18*r)
    for k in range(9):slot(D,8+18*k,y+58)
im,D=panel(176,222);square(im);text(im,8,6,'MODDING','f2dfb0');D.line([(8,16),(167,16)],fill=hx('6e5630'))
used=54;cap=60;text(im,167-tw(f'{used}/{cap}'),6,f'{used}/{cap}','9fe8c0')
D.rectangle((62,8,130,11),fill=hx(DK[0]),outline=hx(DK[3]));D.rectangle((63,9,63+int(66*used/cap),10),fill=hx('6fd9a0'))
SL=[(1,1),(3,1),(5,1),(7,1),(1,4),(3,4),(5,4),(7,4)]
FILL={0:('heavy_edge',9),1:('hawk_eye',9),2:('deep_cut',11),3:('ember_core',11),4:('riven',14)}
for i,(c,r) in enumerate(SL):
    x,y=8+18*c,18+18*r;act=i in FILL;col=M[next(m[2] for m in MODS if m[0]==FILL[i][0])][0] if act else (DK[3],DK[3],DK[2],DK[0])
    D.polygon([(x-6,y-9),(x+21,y-9),(x+24,y-6),(x+24,y+24),(x+21,y+27),(x-6,y+27),(x-9,y+24),(x-9,y-6)],fill=hx(col[1]));D.polygon([(x-5,y-8),(x+20,y-8),(x+23,y-5),(x+23,y+23),(x+20,y+26),(x-5,y+26),(x-8,y+23),(x-8,y-5)],fill=hx(DK[0]));D.rectangle((x-2,y-2,x+17,y+17),fill=hx(DK[1]))
    if act:v=str(FILL[i][1]);text(im,x+8-tw(v)//2,y+18,v,'8ff0b0',False)
D.rectangle((7,127,168,136),fill=(64,64,64,255));inv(D,140)
glyph('screen',im,13,'\ue400')
L,D=panel(84,82);text(L,8,8,'Tenryu','f3d9ff');text(L,8,20,'Rank 30','d9b36a');D.rectangle((8,31,75,34),fill=hx(DK[0]),outline=hx(DK[3]));D.rectangle((9,32,74,33),fill=hx('d9b36a'))
text(L,8,42,'Capacity 60','aab4bc');text(L,8,54,'Riven 1/1','c79bff')
glyph('left',L,-3,'\ue401')
R,D=panel(108,150);text(R,8,8,'STATS','f2dfb0');D.line([(8,18),(99,18)],fill=hx('6e5630'))
for j,(a,b,c) in enumerate((('Damage','39.0','9fe8c0'),('Crit chance','45%','9fe8c0'),('Crit damage','3.0x','9fe8c0'),('Speed','2.48','9fe8c0'),('Fire','12.9','ffb27a'))):
    text(R,8,24+j*13,a,'aab4bc');text(R,100-tw(b),24+j*13,b,c)
D.line([(8,106),(99,106)],fill=hx('2b3540'));text(R,8,112,'Average hit','aab4bc');text(R,8,124,'99','ffffff');text(R,100-tw('was 17'),124,'was 17','6f7d88')
glyph('right',R,-3,'\ue402')
# ---------- riven screen (3 rows, 176x166)
im,D=panel(176,222);square(im);text(im,8,5,'REROLL RIVEN','e0c4ff');text(im,167-tw('Roll 3'),5,'Roll 3','8a7aa8')
def box(x,n,rows,c):
    D.rectangle((x-2,16,x+76,67),fill=hx(c));D.rectangle((x-1,17,x+75,66),fill=hx('140c22'));text(im,x+2,19,n,'f0dcff')
    for j,(s,k) in enumerate(rows):text(im,x+2,30+j*9,s,k,False)
def button(x0,y,x1,t,c,f):D.rectangle((x0,y,x1,y+15),fill=hx(c));D.rectangle((x0+1,y+1,x1-1,y+14),fill=hx(f));text(im,(x0+x1+1-tw(t))//2,y+4,t,'ffffff')
GR='9fe8c0';box(10,'Crita-vexis',[('+112% Crit',GR),('+84% Damage',GR),('+38% Speed',GR),('-27% Fire','ff8080')],'5a3596');box(91,'Acri-satis',[('+96% Crit dmg',GR),('+52% Speed',GR),('+66% Fire',GR)],'c79bff')
button(8,72,86,'Keep old','5a3596','23143c');button(89,72,167,'Take new','c79bff','4a2a80')
slot(D,26,108,'a877e6','140c22');slot(D,62,108,'a877e6','140c22');text(im,49,112,'+','8a7aa8',False);button(98,108,167,'Reroll: 14','a877e6','36206a')
D.rectangle((7,127,168,136),fill=(64,64,64,255));inv(D,140);glyph('reroll',im,13,'\ue403')
out['assets/weapon_mods/font/ui.json']=json.dumps({'providers':prov}).encode()
src=zipfile.ZipFile('/home/user/TextureGiftos-MultiVersion/versions/1.21.11/TextureGiftos_1.21.11.zip')
with zipfile.ZipFile('mods/pack.zip','w',zipfile.ZIP_DEFLATED) as w:
    for n in src.namelist():w.writestr(n,src.read(n))
    for n,d in out.items():w.writestr(n,d)
# ---------- item strings for the test world
Tt=lambda s,c='white',**k:{'text':s,'color':c,'bold':False,'italic':False,**k}
U=lambda s,c='white':Tt(s,c,font='weapon_mods:ui',shadow_color=0)
NW={2:"!',.:;i|",3:'`l',4:' "()*I[]t{}',5:'<>fk'};wd={c:w for w,q in NW.items() for c in q};width=lambda s:sum(wd.get(c,6) for c in s)
items={}
for id,name,kind,cost,ranks,stats in MODS:
    c={'common':'#F0C9A0','uncommon':'#E8F1F7','rare':'#FFE28A','riven':'#E6CCFF'}[kind];inner=max(100,*map(width,stats+[name]))
    lore=['',*(Tt(t,'#FF8A8A' if t[0]=='-' else '#D8E2E8') for t in stats),'',['',U('\ue310'*ranks,c),U(sp(inner-6*ranks-width(str(cost)))),Tt(str(cost),'#8FF0B0')]]
    items[id]=f'minecraft:paper[item_model="weapon_mods:{id}",tooltip_style="weapon_mods:{kind}",max_stack_size=1,custom_name={json.dumps(["",Tt(name,c)])},lore={json.dumps(lore)}]'
title=U(sp(-8)+'\ue400'+sp(-177-86)+'\ue401'+sp(-85+86+177+1)+'\ue402');title2=U(sp(-8)+'\ue403')
json.dump({'items':items,'title':title,'title2':title2,'slots':[r*9+c for c,r in SL],'fill':{str(k):v[0] for k,v in FILL.items()}},open('mods/data.json','w'))

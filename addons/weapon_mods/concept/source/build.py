import sys;sys.path.insert(0,'mods')
from cards import *
N=24;out={};fonts=[]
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
stills={}
for i,(id,name,kind,po,drain,ranks,stats,f) in enumerate(MODS):
    anim=id in('ember_core','riven');fr=[frame(kind,f(j/N) if anim else f()) for j in range(N if anim else 1)];stills[id]=fr[0]
    sheet=Image.new('RGBA',(CW,CH*len(fr)));[sheet.paste(x,(0,j*CH)) for j,x in enumerate(fr)]
    mc={'gui':{'scaling':{'type':'nine_slice','width':CW,'height':CH,'border':{'left':63,'right':63,'top':96,'bottom':96}}}}
    b='assets/weapon_mods/textures/gui/sprites/tooltip/'+id
    out[b+'_frame.png']=png(sheet);out[b+'_frame.png.mcmeta']=json.dumps({**mc,**({'animation':{'width':CW,'height':CH,'frametime':3}} if anim else {})}).encode()
    out[b+'_background.png']=png(Image.new('RGBA',(CW,CH)));out[b+'_background.png.mcmeta']=json.dumps(mc).encode()
    patch=fr[0].crop((12,11,116,23));patch.putalpha(255);glyph('patch_'+id,patch,20,chr(0xE320+i)) # covers the real name
    # icon: a tiny card
    ic=Image.new('RGBA',(32,32));q={'heavy_edge':8,'hawk_eye':20,'deep_cut':18,'ember_core':19,'riven':19}[id];c=fr[0].crop((12+q,9,12+q+66,97)).resize((20,27),Image.LANCZOS);m=M[kind][0];dd=ImageDraw.Draw(ic)
    dd.rectangle((4,1,27,31),fill=hx(m[3]));dd.rectangle((5,0,26,31),fill=hx(m[3]));dd.rectangle((5,1,26,30),fill=hx(m[1]));dd.line([(5,1),(26,1)],fill=hx(m[0]));dd.line([(5,1),(5,30)],fill=hx(m[0]));ic.paste(c,(6,2));dd.rectangle((13,30,18,31),fill=hx(m[0]));out[f'assets/weapon_mods/textures/item/{id}.png']=png(ic)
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
L,D=panel(84,150);text(L,8,8,"Tenryu's Shriek",'f3d9ff') if tw("Tenryu's Shriek")<76 else text(L,8,8,'Tenryu','f3d9ff')
text(L,8,20,'Rank 30','d9b36a');D.rectangle((8,31,75,34),fill=hx(DK[0]),outline=hx(DK[3]));D.rectangle((9,32,74,33),fill=hx('d9b36a'))
text(L,8,42,'Capacity 60','aab4bc');text(L,8,54,'Riven 1/1','c79bff');D.rectangle((20,72,63,115),fill=hx(DK[0]),outline=hx('6e5630'))
for k in range(38): # small katana
    x,y=23+k,112-k;c=('6fd6d0','29a5a8') if k<13 else ('c9a2f0','7e4fc0')
    if k<10:
        L.putpixel((x,y),hx('4d6f9c' if k%3 else 'dfe9f5'));L.putpixel((x+1,y),hx('22395c'));L.putpixel((x,y-1),hx('22395c'))
    elif k==10:D.line([(x-3,y-3),(x+3,y+3)],fill=hx('9fc4e8'));D.line([(x-2,y-3),(x+4,y+3)],fill=hx('3b5a86'))
    else:L.putpixel((x,y),hx(c[0]));L.putpixel((x,y-1),hx('f4eaff' if k>=13 else 'c9fbff'));L.putpixel((x+1,y),hx(c[1]))
text(L,8,126,'Drag cards','6f7d88',False);text(L,8,136,'into the slots','6f7d88',False)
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
GR='9fe8c0';box(10,'Crita-vexis',[('+112% Crit',GR),('+84% Damage',GR),('+38% Speed',GR),('-27% Fire','ff8080')],'5a3596');box(91,'Acri-satis',[('+141% Crit dmg',GR),('+52% Speed',GR),('+66% Fire',GR)],'c79bff')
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
INNER=104
def ctr(s,c):return ['',U(sp(max(1,(INNER-width(s))//2))),Tt(s,c)]
items={}
for i,(id,name,kind,po,drain,ranks,stats,f) in enumerate(MODS):
    c={'common':'#F0C9A0','uncommon':'#E8F1F7','rare':'#FFE28A','riven':'#E6CCFF'}[kind];lore=['']*16
    lore[0]=['',U(chr(0xE320+i)+sp(-105+93-3*len(str(drain)))+''.join(chr(0xE330+int(q)) for q in str(drain)))]
    lore[8]=ctr(name,c)
    for j,s in enumerate(stats):lore[(11 if len(stats)<3 else 10)+j]=ctr(s,'#FF8A8A' if s[0]=='-' else '#D8E2E8')
    pips='\ue310'*ranks;lore[15]=['',U(sp((INNER-6*ranks)//2)+pips,c)]
    items[id]=f'minecraft:paper[item_model="weapon_mods:{id}",tooltip_style="weapon_mods:{id}",max_stack_size=1,custom_name={json.dumps(["",Tt(name,c)])},lore={json.dumps(lore)}]'
title=U(sp(-8)+'\ue400'+sp(-177-86)+'\ue401'+sp(-85+86+177+1)+'\ue402');title2=U(sp(-8)+'\ue403')
json.dump({'items':items,'title':title,'title2':title2,'slots':[r*9+c for c,r in SL],'fill':{str(k):v[0] for k,v in FILL.items()}},open('mods/data.json','w'))
o=Image.new('RGBA',(CW*5+40,CH),(60,62,66,255))
for i,m in enumerate(MODS):o.alpha_composite(stills[m[0]],(i*(CW+10),0))
o.resize((o.width*2,o.height*2),0).save('mods/cards.png')
S=Image.new('RGBA',(400,222),(60,62,66,255))
for n,xy in(('left',(0,16)),('screen',(88,0)),('right',(268,16))):S.alpha_composite(Image.open(io.BytesIO(out[f'assets/weapon_mods/textures/font/{n}.png'])),xy)
S.resize((800,444),0).save('mods/screen.png')
fr=[]
for j in range(N):
    im=Image.new('RGB',(CW*2+24,CH+8),(21,23,27))
    for q,m in enumerate((MODS[3],MODS[4])):c=frame(m[2],m[7](j/N));im.paste(c,(6+q*(CW+12),4),c)
    fr.append(im.resize((im.width*3,im.height*3),0))
fr[0].save('mods_alive.gif',save_all=True,append_images=fr[1:],duration=150,loop=0)

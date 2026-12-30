import json,sys,re;sys.path.insert(0,'mods')
from cards import *
C,U_,R='common','uncommon','rare'
SETS=[('Damage',[('Heavy Edge',C,['+60% Damage']),('Reckless',R,['+150% Damage','-30% Attack Speed'])]),
('Crits',[('Hawk Eye',U_,['+90% Crit Chance']),('Deep Cut',R,['+100% Crit Damage']),('Sharp Focus',R,['+45% Crit Chance','+45% Crit Damage']),('Glass Edge',R,['+150% Crit Damage','-40% Status Chance'])]),
('Attack speed',[('Quick Hands',U_,['+40% Attack Speed']),('Light Grip',R,['+25% Attack Speed','+40% Crit Chance']),('Wild Swing',R,['+80% Attack Speed','-40% Crit Chance'])]),
('Status',[('Open Wound',U_,['+90% Status Chance']),('Deep Wound',U_,['+90% Status Damage']),('Ember Core',R,['Hits can burn','+60% Status Chance']),('Venom Core',R,['Hits can poison','+60% Status Chance']),('Wither Core',R,['Hits can wither','+60% Status Chance'])])]
def card(name,kind,stats,sc=3):
    (a,b,c,d),plate,_=M[kind];w=max(tw(t) for t in stats+[name])+15;h=22+7+10*len(stats)+4;f=frame(kind).crop((3,3,61,61));im=Image.new('RGBA',(w,h));B=8;T=22
    P=lambda x0,y0,x1,y1,X0,Y0,X1,Y1:im.paste(f.crop((x0,y0,x1,y1)).resize((X1-X0,Y1-Y0),0),(X0,Y0))
    for (x0,x1,X0,X1) in((0,B,0,B),(B,58-B,B,w-B),(58-B,58,w-B,w)):
        for (y0,y1,Y0,Y1) in((0,T,0,T),(T,58-B,T,h-B),(58-B,58,h-B,h)):P(x0,y0,x1,y1,X0,Y0,X1,Y1)
    text(im,8,7,name,{'common':'F0C9A0','uncommon':'E8F1F7','rare':'FFE28A','riven':'E6CCFF'}[kind])
    for j,t in enumerate(stats):text(im,8,28+j*10,t,'FF8A8A' if t[0]=='-' else 'D8E2E8')
    return im
W=470;cv=Image.new('RGBA',(W,900),(21,23,27,255));y=10
for title,ms in SETS:
    text(cv,10,y,title,'9aa6b0');y+=13;x=10;rh=0
    for m in ms:
        c=card(*m)
        if x+c.width>W-10:x=10;y+=rh+6;rh=0
        cv.alpha_composite(c,(x,y));x+=c.width+6;rh=max(rh,c.height)
    y+=rh+11
cv=cv.crop((0,0,W,y)).convert('RGB');cv.resize((cv.width*2,cv.height*2),0).save('mods_all.png')
n=sum(len(m) for _,m in SETS);print(n,cv.size)
json.dump([{'group':g,'name':a,'rarity':k,'text':t} for g,ms in SETS for a,k,t in ms],open('mods/mods.json','w'),indent=1)
md=''
for g,ms in SETS:
    md+=f'\n**{g.replace("Tenryu","Tenryū’s Shriek")}**\n\n| Card | Rarity | Effect |\n|---|---|---|\n'
    for a,k,t in ms:
        s='';
        for q in t:s+=(', ' if s and q[0] in '+-' else ' ' if s else '')+q
        md+=f'| {a} | {k.capitalize()} | {s} |\n'
open('mods/table.md','w').write(md)

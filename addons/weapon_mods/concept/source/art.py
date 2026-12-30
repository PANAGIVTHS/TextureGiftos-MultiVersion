"""Card illustrations, drawn large and reduced to pixel art."""
import numpy as np,math,random
from PIL import Image,ImageDraw,ImageFilter
AW,AH,S=104,88,4;W,H=AW*S,AH*S
Y,X=np.mgrid[0:H,0:W].astype(np.float32);X/=S;Y/=S
def noise(seed,cell,oct=4,sx=1,sy=1,dx=0,dy=0):
    r=np.random.RandomState(seed);o=np.zeros((H,W),np.float32);a=1;t=0
    for k in range(oct):
        c=cell/2**k;gw,gh=int(AW*sx/c)+3,int(AH*sy/c)+3
        g=np.array(Image.fromarray(r.rand(gh,gw).astype(np.float32)).resize((int(gw*c*S/sx),int(gh*c*S/sy)),Image.BICUBIC))
        ox,oy=int(dx*S)%max(1,g.shape[1]-W),int(dy*S)%max(1,g.shape[0]-H);o+=a*g[oy:oy+H,ox:ox+W];t+=a;a*=.5
    return o/t
rgb=lambda h:np.array([int(h[i:i+2],16) for i in(0,2,4)],np.float32)/255
def ramp(v,cs):
    v=np.clip(v,0,1)*(len(cs)-1);i=np.minimum(v.astype(int),len(cs)-2);f=(v-i)[...,None];c=np.array([rgb(x) for x in cs]);return c[i]*(1-f)+c[i+1]*f
def mask(draw,blur=0):
    m=Image.new('L',(W,H));draw(ImageDraw.Draw(m));
    if blur:m=m.filter(ImageFilter.GaussianBlur(blur*S))
    return np.array(m,np.float32)/255
P=lambda pts:[(x*S,y*S) for x,y in pts]
poly=lambda pts,blur=0:mask(lambda d:d.polygon(P(pts),fill=255),blur)
line=lambda pts,w,blur=0:mask(lambda d:d.line(P(pts),fill=255,width=max(1,int(w*S)),joint='curve'),blur)
def over(im,m,c):return im*(1-m[...,None])+np.asarray(c)*m[...,None]
def add(im,m,c):return im+m[...,None]*np.asarray(c)
def dist(cx,cy):return np.hypot(X-cx,Y-cy)
def vig(im,k=.75):return im*(1-k*np.clip(np.hypot((X-AW/2)/AW*1.5,(Y-AH/2)/AH*1.5),0,1)**2.2)[...,None]
def finish(im,n=30):
    g=im.mean(2,keepdims=True);im=np.clip(g+(im-g)*1.22,0,1);a=Image.fromarray((im*255).astype(np.uint8)).resize((AW,AH),Image.BOX)
    b=np.array(a,np.float32);bay=np.array([[0,8,2,10],[12,4,14,6],[3,11,1,9],[15,7,13,5]])/16-.5
    b+=np.tile(bay,(AH//4+1,AW//4+1))[:AH,:AW,None]*9
    b=Image.fromarray(np.clip(b,0,255).astype(np.uint8)).filter(ImageFilter.UnsharpMask(1,70,0))
    return b.quantize(n,method=Image.MEDIANCUT,dither=0).convert('RGB')
def shards(im,r,cx,cy,n,cols,rmin,rmax,size):
    for _ in range(n):
        a=r.uniform(0,2*math.pi);d=r.uniform(rmin,rmax);x,y=cx+math.cos(a)*d,cy+math.sin(a)*d*.8;s=r.uniform(*size);e=.35+r.random()*.3
        tip=(x+math.cos(a)*s*1.9,y+math.sin(a)*s*1.9);l=(x-math.sin(a)*s*e,y+math.cos(a)*s*e);q=(x+math.sin(a)*s*e,y-math.cos(a)*s*e);b=(x-math.cos(a)*s*.7,y-math.sin(a)*s*.7)
        im=over(im,poly([tip,l,b]),rgb(cols[0]));im=over(im,poly([tip,q,b]),rgb(cols[1]))
    return im
def heavy_edge():
    f=noise(3,26,5);cx,cy=36,69
    im=ramp(f*.55+.25*(1-Y/AH),['0b1016','18222c','2f4350','5c7580','93a9ab'])*.8
    ang=np.arctan2(Y-cy,X-cx);rays=np.clip(np.sin(ang*17+noise(5,30)*7)*.5+.5,0,1)**3*np.exp(-dist(cx,cy)/46)
    im=add(im,rays*.75,rgb('e8a24a'))
    ground=poly([(0,72),(18,69),(34,72),(52,68),(74,72),(104,67),(104,88),(0,88)]);im=over(im,ground,ramp(noise(8,9,4)*.8,['0a0b0e','171a1e','2e3236'])*1)
    for pts in ([(36,71),(28,76),(22,83)],[(36,71),(42,78),(40,87)],[(36,71),(52,75),(66,84)],[(36,71),(20,73),(4,79)]):
        im=add(im,line(pts,2.4,1.2),rgb('ff8a2a')*1.0);im=over(im,line(pts,.9),rgb('ffe2a0'))
    # great blade coming down from the upper right
    a=math.atan2(69-6,36-84);ux,uy=math.cos(a),math.sin(a);nx,ny=-uy,ux
    q=lambda t,s:(84+ux*t+nx*s,6+uy*t+ny*s);L=math.hypot(48,63)
    im=over(im,poly([q(-20,-13),q(L-14,-13),q(L+2,0),q(L-14,13),q(-20,13)],1.6)*.7,rgb('05070a'))
    im=over(im,poly([q(-20,-11),q(L-14,-11),q(L,0),q(-20,0)]),ramp(noise(11,7,3,1,1)*.6+.35,['4a5a66','8fa5ae','dfeaea']))
    im=over(im,poly([q(-20,0),q(L,0),q(L-14,11),q(-20,11)]),ramp(noise(12,7,3)*.6,['2c3a45','526774','8297a1']))
    im=over(im,poly([q(-20,-3),q(L-26,-2.2),q(L-22,0),q(L-26,2.2),q(-20,3)]),rgb('141b22'));im=add(im,line([q(-20,-3),q(L-26,-2.2),q(L-22,0)],.5),rgb('e8a24a')*.8)
    im=over(im,line([q(-20,-11),q(L-14,-11),q(L,0)],1.1),rgb('ffffff'))
    for t,s,z in((22,-11,3),(41,-11,2.2),(33,11,2.6)):im=over(im,poly([q(t-z,s),q(t+z,s),q(t+.6,s*.78)]),rgb('10161c'))
    im=add(im,np.exp(-dist(cx,cy)/7)*1.4,rgb('ffd58a'));im=add(im,np.exp(-(dist(cx,cy)/20)**2)*.6,rgb('ff8a2a'))
    r=random.Random(4);im=shards(im,r,cx,cy-2,17,('57626a','20262b'),14,40,(1.2,3.6))
    for _ in range(46):
        an=r.uniform(-math.pi,0);d=r.uniform(8,48);x,y=cx+math.cos(an)*d,cy+math.sin(an)*d;l=r.uniform(1,4.5)
        im=add(im,line([(x,y),(x+math.cos(an)*l,y+math.sin(an)*l)],.7),rgb('ffc46a'))
    return finish(vig(im))
def hawk_eye():
    f=noise(21,30,5);im=ramp(f*.6+.35*np.exp(-dist(70,34)/40),['06100f','0d211e','1c433a','4a7d5e','b9b36a'])*.85
    def feathers(im,pts,cols,seed,ang):
        m=poly(pts);u=X*math.cos(ang)+Y*math.sin(ang);v=-X*math.sin(ang)+Y*math.cos(ang)
        n=noise(seed,8,3);t=(np.sin(v*1.15+n*5)+np.sin(u*.55+np.floor(v*.37)*2.2))*.25+.5
        return over(im,m,ramp(t*.75+n*.25,cols))
    body=[(0,88),(0,40),(8,22),(22,11),(40,8),(56,13),(65,22),(68,32),(64,42),(55,50),(52,60),(58,74),(66,88)]
    im=over(im,poly([(x+1.5,y+1) for x,y in body],2)*.8,rgb('03080a'))
    im=feathers(im,body,['1c1712','3b2e22','6d553a','a98b5c'],23,.5)
    im=feathers(im,[(30,46),(44,44),(55,50),(52,60),(58,74),(66,88),(24,88)],['5b4a38','9a8462','d9c89c','f5ecd0'],24,1.25)
    im=over(im,poly([(0,60),(18,50),(33,52),(26,88),(0,88)],1)*.55,rgb('0d0a08'))
    beak=[(60,24),(71,23),(81,28),(87,37),(87,48),(83,43),(76,40),(65,42),(60,36)]
    im=over(im,poly(beak),ramp((Y-22)/26,['fff0b0','e9b23c','8a5a18','1d1712']));im=over(im,line([(61,37),(70,36),(78,38)],.9),rgb('3a240c'));im=over(im,poly([(60,24),(68,23),(69,33),(61,35)]),rgb('f2c64e'));im=over(im,mask(lambda d:d.ellipse(P([(66,27),(69,29.4)]),fill=255)),rgb('2a1a08'))
    im=over(im,line([(61,24),(71,23),(80,27.5),(86,36)],.7),rgb('fffbe0'))
    im=over(im,poly([(34,22),(48,18),(63,25),(62,30),(47,26)]),rgb('17110c'));im=over(im,line([(34,22),(48,18.5),(63,25)],.8),rgb('b89a68'))
    ex,ey=50,31;im=over(im,mask(lambda d:d.ellipse(P([(ex-8,ey-6.6),(ex+8,ey+7)]),fill=255)),rgb('0c0806'))
    e=dist(ex,ey);im=over(im,(e<5.9).astype(np.float32),ramp(e/6,['fff6b0','ffd23c','f08a10','7a2a04']));im=over(im,(e<2.5).astype(np.float32),rgb('060302'));im=over(im,(dist(ex-1.8,ey-2)<1.2).astype(np.float32),rgb('ffffff'))
    im=over(im,poly([(39,22),(52,22),(62,28),(60,29.5),(50,26.5),(40,27)]),rgb('17110c'))
    im=add(im,np.exp(-e/7)*.5,rgb('ffb020'))
    ring=np.exp(-((e-17)/.55)**2)+np.exp(-((e-20.5)/.35)**2)*.6;a=np.arctan2(Y-ey,X-ex);im=add(im,ring*(np.abs(np.sin(2*a))>.3),rgb('ffe28a')*.95)
    for dx,dy in((1,0),(-1,0),(0,1),(0,-1)):im=add(im,line([(ex+dx*13,ey+dy*13),(ex+dx*26,ey+dy*26)],.6),rgb('ffe28a'))
    return finish(vig(im,.6))
def deep_cut():
    f=noise(31,22,5);im=ramp(f*.75,['080306','1a060c','3a0b15','661522'])
    im*=(.8+.5*noise(33,5,2,.4,3))[...,None]
    r=random.Random(9)
    for k,(x0,y0,x1,y1,w) in enumerate(((10,18,70,86,5.2),(28,2,96,80,7.4),(62,0,104,52,4.6))):
        dx,dy=x1-x0,y1-y0;L=math.hypot(dx,dy);t=((X-x0)*dx+(Y-y0)*dy)/L/L;d=((X-x0)*dy-(Y-y0)*dx)/L+(noise(40+k,6,3)-.5)*2.4+np.sin(t*3.1)*2
        wd=w*np.clip(np.sin(np.clip(t,0,1)*math.pi),0,1)**.7+1e-3;q=np.abs(d)/wd
        im=add(im,np.exp(-(q/2.6)**2)*(wd>.3)*.75,rgb('ff1f2e'));im=over(im,np.clip((1.35-q)*5,0,1)*(wd>.3),rgb('1a0206'))
        im=over(im,np.clip((1-q)*4,0,1)*(wd>.3),ramp(1-q,['a80a1c','ff3a35','ffb08a','fffbe8']))
        for _ in range(9):
            tt=r.uniform(.2,.85);side=r.choice((-1,1));o=r.uniform(6,15);x,y=x0+dx*tt+side*dy/L*o,y0+dy*tt-side*dx/L*o
            im=shards(im,r,x,y,1,('8d1a28','35080f'),0,1,(1,3.2))
    for _ in range(38):
        x,y=r.uniform(0,AW),r.uniform(0,AH);im=add(im,(dist(x,y)<r.uniform(.3,.75)).astype(np.float32),rgb('ff6a50'))
    return finish(vig(im,.65))
def ember_core(ph=0):
    cx,cy,R=52,54,20;im=ramp(noise(51,28,4)*.45+.3*np.exp(-dist(cx,cy)/34),['070506','180b0a','3a150c','7a2c0c'])
    up=ph*48
    n=noise(52,13,4,1,1.0,0,0);w1=noise(53,16,3);k=2*math.pi
    fl=np.zeros((H,W),np.float32)
    for i,(sx,am) in enumerate(((.33,5),(.61,3.2),(1.07,2))):fl+=am*np.sin(X*sx+w1*9+i*2+math.sin(k*(ph+i/3))*.9)*np.sin(Y*(.16+.07*i)+k*ph*(1+(i==1))+n*5+i)
    d=dist(cx,cy);h=np.clip((cy-Y)/50,0,1.2);half=R*1.18*np.clip(1-h*.92,0,1)**.75+fl*h*1.05
    v=np.clip(1-np.abs(X-cx+fl*h*.8)/np.maximum(half,.5),0,1)*(Y<cy+8)*np.clip(1.25-h,0,1)
    im=add(im,np.exp(-np.maximum(0,d-R)/9)*.55,rgb('ff5a10'));im=over(im,np.clip(v*3.2,0,1),ramp(v**.8,['5a1404','c93a08','ff8a1c','ffd45a','fff6c8']))
    r=np.random.RandomState(7);pts=np.array([(cx+a*R*1.1,cy+b*R*1.1) for a,b in r.uniform(-1,1,(34,2))]);ds=np.sort(np.stack([np.hypot(X-x,Y-y) for x,y in pts]),0);cr=ds[1]-ds[0]
    z=np.sqrt(np.clip(1-(d/R)**2,0,1));lit=np.clip(.25+.6*z-.25*(X-cx)/R-.3*(Y-cy)/R*-1,0,1)
    b=(d<R).astype(np.float32);im=over(im,b,ramp(lit*.7+noise(55,5,2)*.25,['120a0a','2c1814','553026','84503a']))
    pulse=1+.18*math.sin(k*ph)
    im=add(im,b*np.exp(-(cr/1.9)**2)*.9*pulse,rgb('ff5410'));im=over(im,b*np.clip((1.0-cr)*1.6,0,1),rgb('ffd873'));im=add(im,np.exp(-((d-R)/1.5)**2)*.6,rgb('ff7a20'))
    q=random.Random(5)
    for _ in range(34):
        x0,y0,s,p=q.uniform(12,92),q.uniform(0,88),q.uniform(.45,1),q.random();y=(y0-88*ph)%88;x=x0+3*math.sin(k*(ph+p));im=add(im,(dist(x,y)<s).astype(np.float32)*min(1,(88-abs(2*y-88)+20)/60),rgb('ffb04a'))
    return finish(vig(im,.65),32)
def riven(ph=0):
    cx,cy=52,48;k=2*math.pi;im=ramp(noise(61,30,5)*.55+.45*np.exp(-dist(cx,cy)/30),['07040f','170c2e','36206a','6a3fb8'])
    a=np.arctan2((Y-cy)*2.3,X-cx);rr=np.hypot(X-cx,(Y-cy)*2.3)
    seg=(np.sin(a*5+k*ph)>-.35);back=(Y<cy)
    ring=(np.exp(-((rr-41)/1.0)**2)+.55*np.exp(-((rr-46)/.7)**2))*seg
    im=add(im,ring*back*.8,rgb('8fe8ff'))
    im=add(im,np.exp(-(dist(cx,cy)/19)**2)*.7,rgb('b070ff'))
    def crystal(im,x,y,w,h,tilt,b):
        c,s=math.cos(tilt),math.sin(tilt);q=lambda u,v:(x+u*c-v*s,y+u*s+v*c)
        T,B=q(0,-h),q(0,h*.72);a1,a2,m1,m2=q(-w,-h*.45),q(w,-h*.38),q(-w*.8,h*.35),q(w*.85,h*.3);c1,c2=q(-w*.15,-h*.32),q(-w*.05,h*.42)
        L=lambda z:np.clip(rgb(z)*b,0,1)
        for pts,col in(([T,a1,c1],'e9ccff'),([T,c1,a2],'a368ec'),([a1,m1,c2,c1],'b984f5'),([c1,c2,m2,a2],'6a35b8'),([m1,B,c2],'7a45c8'),([c2,B,m2],'3d1c7c')):im=over(im,poly(pts),L(col))
        im=over(im,line([T,c1,c2,B],.6),L('ffffff'));im=over(im,line([T,a1,m1,B],.7),L('d8b4ff'));return over(im,line([T,a2,m2,B],.6),L('2a1258'))
    bob=math.sin(k*ph)*.8
    for v in((34,55,6,17,-.55,.72),(70,56,6,16,.6,.66),(42,58,6.5,20,-.25,.85),(62,59,6.5,19,.28,.8)):im=crystal(im,v[0],v[1]+bob*.5,*v[2:])
    im=crystal(im,cx,cy+bob,10.5,35,0,1)
    im=add(im,ring*(~back)*1.0,rgb('8fe8ff'))
    r=random.Random(8)
    for i in range(7):
        an=i*.9+.3;x,y=cx+math.cos(an)*(33+i%3*5),cy+math.sin(an)*27+math.sin(k*(ph+i/7))*1.4;im=crystal(im,x,y,1.8+i%2,4+i%3,an,.9)
    for i in range(16):
        x,y,p=r.uniform(6,98),r.uniform(5,82),r.random();g=max(0,math.sin(k*(ph+p)))**2;im=add(im,((np.abs(X-x)+np.abs(Y-y))<1.7*g).astype(np.float32),rgb('e8dcff'))
    fx,fy=cx-4,cy-18+bob;im=add(im,np.exp(-np.abs(X-fx)/.55)*np.exp(-np.abs(Y-fy)/4)+np.exp(-np.abs(Y-fy)/.55)*np.exp(-np.abs(X-fx)/4),rgb('ffffff')*.9)
    return finish(vig(im,.6),34)
if __name__=='__main__':
    o=Image.new('RGB',(AW*5+20,AH));[o.paste(f(),(i*(AW+5),0)) for i,f in enumerate((heavy_edge,hawk_eye,deep_cut,ember_core,riven))]
    o.resize((o.width*3,o.height*3),0).save('mods/art.png')

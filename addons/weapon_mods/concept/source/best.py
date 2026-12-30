from itertools import combinations
B=dict(D=26,CC=.40,CD=2.2,SC=.26,AS=1.0);HPS=1.6
M={'Heavy Edge':dict(D=.6),'Reckless':dict(D=1.5,AS=-.3),'Hawk Eye':dict(CC=.9),'Deep Cut':dict(CD=1.0),'Sharp Focus':dict(CC=.45,CD=.45),'Glass Edge':dict(CD=1.5,SC=-.4),
'Quick Hands':dict(AS=.4),'Light Grip':dict(AS=.25,CC=.4),'Wild Swing':dict(AS=.8,CC=-.4),'Open Wound':dict(SC=.9),'Deep Wound':dict(SD=.9),
'Ember Core':dict(SC=.6,fx='F'),'Venom Core':dict(SC=.6,fx='P'),'Wither Core':dict(SC=.6,fx='W')}
G=dict(D=1.2,CC=1.6,CD=1.45,AS=.55,SC=1.0,SD=1.2)
FX=dict(F=(.5,4),P=(.75,5),W=(1.0,6)) # share of the hit, seconds
def ev(ms,riv={}):
    b=dict(D=0,CC=0,CD=0,AS=0,SC=0,SD=0);fx=set()
    for m in [M[k] for k in ms]+[riv]:
        for k,v in m.items():
            if k=='fx':fx.add(v)
            else:b[k]+=v
    D=B['D']*(1+b['D']);cc=max(0,B['CC']*(1+b['CC']));cd=B['CD']*(1+b['CD']);a=max(.2,1+b['AS']);sc=max(0,B['SC']*(1+b['SC']));hps=HPS*a
    avg=D*(1+cc*(cd-1));import math;top=D*(1+math.ceil(cc-1e-9)*(cd-1))
    # effects do not stack: one of each kind, kept up as often as hits land it
    st=0
    for f in fx:
        s,t=FX[f];p=min(1,sc/len(fx));up=1-(1-p)**(hps*t);st+=avg*s*(1+b['SD'])/t*up
    return dict(D=D,cc=cc,cd=cd,AS=a,sc=sc,avg=avg,top=top,direct=avg*hps,status=st,total=avg*hps+st)
R=[({k:G[k]*1.25 for k in c},c) for c in combinations(G,3)]
f=lambda e:' '.join(f'{k}={v:.2f}' for k,v in e.items())
if __name__=='__main__':
    print('none  ',f(ev(())))
    for key in('total','direct','avg'):
        for name,rs,n in(('with riven',R,7),('no riven',[({},())],8)):
            for lvl in ([1,.75] if rs is R and key=='total' else [1]):
                best=max(((ev(ms,{k:v*lvl for k,v in r.items()}),ms,c) for ms in combinations(M,n) for r,c in rs),key=lambda x:x[0][key]);print(key,name,lvl,best[1],best[2],'\n   ',f(best[0]))

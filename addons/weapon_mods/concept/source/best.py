from itertools import combinations
B=dict(D=8,CC=.40,CD=2.2,SC=.26,AS=1.0);HPS=1.6
M={'Heavy Edge':dict(D=.10),'Reckless':dict(D=.20,AS=-.10),'Hawk Eye':dict(CC=.25),'Deep Cut':dict(CD=.12),'Sharp Focus':dict(CC=.10,CD=.08),'Glass Edge':dict(CD=.16,SC=-.20),
'Quick Hands':dict(AS=.10),'Light Grip':dict(AS=.05,CC=.12),'Wild Swing':dict(AS=.15,CC=-.15),'Open Wound':dict(SC=.5),'Deep Wound':dict(SD=.25),
'Ember Core':dict(SC=.3,fx='F'),'Venom Core':dict(SC=.3,fx='P'),'Wither Core':dict(SC=.3,fx='W')}
G=dict(D=.16,CC=.24,CD=.16,AS=.12,SC=.4,SD=.3)
FX=dict(F=(1.0,4),P=(1.25,5),W=(1.5,6)) # share of the hit, seconds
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
    print('none',f(ev(())))
    allm=[(ev(ms,r),ms,c) for ms in combinations(M,7) for r,c in R]
    n=lambda ms:sum('Core' in m for m in ms)
    for t,k,flt in(('hardest hit','top',lambda x:1),('most per second','total',lambda x:1),('no status','total',lambda x:n(x[1])==0),('3 cores','total',lambda x:n(x[1])==3),('average hit','avg',lambda x:1)):
        c=[x for x in allm if flt(x)];mx=max(x[0][k] for x in c);b=max((x for x in c if x[0][k]>mx-1e-6),key=lambda x:x[0]['total']);print(t,b[1],b[2],'\n   ',f(b[0]))
    b=max(((ev(ms),ms) for ms in combinations(M,8)),key=lambda x:x[0]['total']);print('no riven, per second',b[1],'\n   ',f(b[0]));b=max(((ev(ms),ms) for ms in combinations(M,8)),key=lambda x:(round(x[0]['top'],6),x[0]['total']));print('no riven, hit',b[1],'\n   ',f(b[0]))

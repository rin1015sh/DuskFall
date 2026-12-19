import numpy as np, math, sys
W,H=32,24
def wob(x,z,s=1.0,seed=0):
    return (math.sin(x*0.9+seed)*0.6+math.sin(z*1.3+seed*2.1)*0.5+math.sin((x+z)*0.55+seed*0.7)*0.4)*s
lake=np.zeros((H,W),bool)
for z in range(H):
    for x in range(W):
        cx,cz=x+0.5,z+0.5
        e=((cx-16.5)/8.6)**2+((cz-15.2)/5.6)**2
        if e<1.0+wob(x,z,0.10,1): lake[z,x]=True
        if 14<=x<=17 and 7<=z<=10: lake[z,x]=True
        if z>=19 and 14+round(wob(0,z,0.8,3))<=x<=18+round(wob(1,z,0.8,4)): lake[z,x]=True
d=np.full((H,W),99.0)
lz,lx=np.nonzero(lake)
for z in range(H):
    for x in range(W):
        if lake[z,x]: d[z,x]=0;continue
        d[z,x]=np.min(np.hypot(lx-x,lz-z))+wob(x,z,0.35,5)
h=np.zeros((H,W),int)
for z in range(H):
    for x in range(W):
        if lake[z,x]: h[z,x]=0;continue
        dd=d[z,x]
        v=2 if dd<1.7 else 4 if dd<3.7 else 6 if dd<5.8 else 8
        h[z,x]=v
        if z<=2+(1 if wob(x,0,1,7)>0.55 else 0): h[z,x]=12
        elif (x<=1+(1 if wob(0,z,1,8)>0.6 else 0) or x>=30-(1 if wob(0,z,1,9)>0.6 else 0)) and z<=16: h[z,x]=10
        elif 6<=x<=25 and 3<=z<=6 and not lake[z,x]: h[z,x]=8
        if z>=19: h[z,x]=min(h[z,x],4)
        if z>=21: h[z,x]=min(h[z,x],2)
# 위 못(바닥 7)
pool=np.zeros((H,W),bool)
for z in range(3,7):
    for x in range(14,18): pool[z,x]=True; h[z,x]=7
# 섬
isl=np.zeros((H,W),bool)
for z in range(H):
    for x in range(W):
        if math.hypot(x+0.5-17.0,z+0.5-15.6)<2.35: isl[z,x]=True; h[z,x]=1
water=(lake|pool)&~isl
# 징검 기둥
for (x,z) in [(17,19),(16,20),(17,21)]:
    water[z,x]=False; h[z,x]=1
mat=np.full((H,W),'g')
rng=np.random.default_rng(3)
for z in range(H):
    for x in range(W):
        n=wob(x*1.7,z*1.3,1,11)
        if water[z,x]: mat[z,x]='w'; continue
        v=h[z,x]
        if isl[z,x] or (z,x) in [(19,17),(20,16),(21,17)]: mat[z,x]='s'
        elif v==12: mat[z,x]='G' if n>0.3 else 'g' if n>-0.6 else 'r'
        elif v==10: mat[z,x]='r' if n>0.2 else 'g'
        elif v==8 and 3<=z<=6: mat[z,x]='s' if n<0.5 else 'm'
        elif v==8: mat[z,x]='G' if n>0 else 'g'
        elif v==6: mat[z,x]='G' if n>0.4 else 'd' if n<-0.8 else 'g'
        elif v==4: mat[z,x]='c' if n>0.5 else 'g' if n>-0.4 else 'G'
        elif v==2: mat[z,x]='s' if n>0.3 else 'm' if n>-0.3 else 'c'
        else: mat[z,x]='s'
cl=np.full((H,W),'n')
for z in range(H):
    for x in range(W):
        if (h[z,x]==8 and 3<=z<=6) or isl[z,x] or (z,x) in [(19,17),(20,16),(21,17)] or (h[z,x]==2 and wob(x,z,1,13)>0.5): cl[z,x]='m'
ch=lambda v:'0123456789abc'[v]
def dump(a,f=str): return "\n".join('\t"'+''.join(f(v) for v in row)+'",' for row in a)
open(sys.argv[1],'w').write("H\n"+dump(h,ch)+"\nM\n"+dump(mat)+"\nC\n"+dump(cl))
print("\n".join(''.join(ch(v) if mat[z,x]!='w' else '~' for x,v in enumerate(row)) for z,row in enumerate(h)))

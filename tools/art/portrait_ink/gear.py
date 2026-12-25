"""장비 디자인 초상 부품(2026-12-25): data/rules/gear_designs.json의 갑옷 body·shoulder·collar·chest와 목걸이 motif를 가슴 위 그림으로.
이름: b_<몸통> · paul_<어깨> · neck_<깃> · chest_<문장> · cord_<줄> · pend_<상징>. 색 자리 GEAR2 = 갑옷 둘째 색, GEM = 돌·상징, CORD = 목걸이 줄·쇠."""
from ink import *; from wear import *; import dress as D
M,TR,G2,GM,CD,S,FU=[Ramp(i) for i in (ARMOR,TRIM,GEAR2,GEM,CORD,STRAP,FUR)]
FX=lambda k:(FIX,k)
NECK=[(54,138),(60,150),(77,160),(95,149),(107,134)]  # 목걸이 줄
AT=(77,163)
def cx(x): return 72+(x-72)*KX[0]
def poly(p,q,f,r,smooth=False):
    m=(shape(q) if smooth else cov(np.array([[cx(x),y+OFF[1]] for x,y in q],float)))>=.5; p.tone(m,np.broadcast_to(f,(H,W)),r); outline(p,m,r[0]); return m
def lit(x0,y0,s=12.,b=3.2): return np.clip(b-((PX-cx(x0))*.55+(PY-y0-OFF[1])*.7)/s,1,5)
# ---- 몸통
def gown(p): D.cloth(p,D.BUST,M,D.FOLD,shades=D.SIDE,lights=D.LIT); D.collar(p,M,210,8)
def coat(p):
    m=D.cloth(p,D.BUST,M,[D.FOLD[0],D.FOLD[3]],shades=D.SIDE,lights=D.LIT); p.put(stroke_cov([(80,146),(79,160),(80,178)],2.)>=.5,M[1]); p.put(thin([(78,146),(77,160),(78,178)])&m,M[4])
    for i,(a,q) in enumerate((([(60,132),(66,146),(76,158)],1),([(110,122),(100,140),(84,158)],0))): D.band(p,a,7.5,G2)
def lamellar(p):
    m=D.base(p,M); v=(D.V()+np.abs(D.U()-72)*.1)%10; u=D.U()%9; D.tex(p,m,M,np.select([v<1.6,v<3.6,(u<1.4)],[-3,1.2,-.9],0)); p.put(m&(v>=8.4)&(p.step>0),TR[2]); outline(p,m,M[0]); D.collar(p)
def brig(p):
    m=D.base(p,M,[D.FOLD[0],D.FOLD[3]]); band(p,[(79,146),(78,160),(78,180)],7,S)
    for y in (152,164):
        for x in (36,50,64,94,108,122): rivet(p,x,y+abs(x-77)*-.06,TR)
    D.collar(p)
def vest(p):
    D.tunic(p)
    for q in ([(48,136),(20,143),(8,154),(2,178),(62,178),(66,158)],[(114,131),(128,138),(142,151),(143,178),(98,178),(96,156)]): cloth(p,q,M,lights=D.LIT if q[0][0]<70 else (),base=3. if q[0][0]<70 else 2.4)
    for l in ([(49,137),(64,158),(61,178)],[(113,132),(98,156),(99,178)]): D.band(p,l,3.4,TR)
def harness(p):
    D.tunic(p); D.band(p,[(40,137),(70,154),(112,180)],11,M); D.band(p,[(118,132),(84,154),(40,180)],11,M); dome(p,(77,157),8,8,TR,True,0,2.4)
def bark(p):
    D.base(p,G2)
    for i,x in enumerate((12,30,48,66,84,102,120,136)):
        y=150-24*math.sin(min(1,max(0,(x-4)/136))*3.14)**.7*.55; lock(p,[(x,y+(i%2)*3),(x+2,160),(x-1,184)],19,M,300+i,.3,t0=.8,t1=.8,rw=.2,hl=1.,bias=.4-.9*(x/143))
def ribcage(p):
    D.base(p,G2)
    B=FU
    def bone(q,w): m=stroke_cov(q,w)>=.5; p.tone(m,3.-1*(np.roll(m,-1,0)&~np.roll(m,0,0))+1.3*(~np.roll(m,1,0)),B); outline(p,m,B[0])
    for i in range(3): y=150+i*10; bone([(78,y),(56,y-3),(38,y+4),(36,y+11)],5.4); bone([(80,y),(100,y-4),(114,y+3),(116,y+11)],5.4)
    bone([(79,142),(79,180)],7)
def box(p):
    D.base(p,S); m=shape([(40,140),(26,150),(24,178),(128,178),(126,148),(114,136),(96,144),(78,150),(60,147)])>=.5; u=(D.U()-77)/48; f=3.3-1.5*np.clip(u,0,1)+1.*(np.abs(u+.6)<.05); p.tone(m,np.clip(f,1,5),M); outline(p,m,M[0])
    q=stroke_cov([(26,163),(50,167),(80,168),(104,166),(127,161)],4)>=.5; p.put(q&m,TR[3]); p.put(q&m&~np.roll(q,1,0),TR[5]); outline(p,q&m,TR[0]); D.gorget(p)
BODY={'wrap':D.robe,'gown':gown,'coat':coat,'lamellar':lamellar,'brig':brig,'vest':vest,'harness':harness,'bark':bark,'ribs':ribcage,'box':box}
# ---- 어깨(x, y, 방향, 크기)
def s_cap(p,x,y,s,k): dome(p,(x-s*2,y+4),20*k,14*k,M,True,0,2.6)
def s_square(p,x,y,s,k):
    a=[(x-s*20*k,y-9*k),(x+s*19*k,y-7*k),(x+s*21*k,y+12*k),(x-s*18*k,y+13*k)]; poly(p,a,lit(x-6,y),M); b=[(x-s*20*k,y-9*k),(x+s*19*k,y-7*k),(x+s*19*k,y-2.5*k),(x-s*20*k,y-4.5*k)]; poly(p,b,lit(x-4,y-4,14.,4.),TR)
def s_asym(p,x,y,s,k):
    if s>0: pauldron(p,x-4,y-2,s,M,1.18*k,TR,3)
    else: s_cap(p,x,y,s,k*.8)
def s_shell(p,x,y,s,k):
    m,_=dome(p,(x-s*2,y+5),25*k,18*k,G2,False,0,0)
    for i in range(5): t=(i-2)*.42; p.put(thin([(x-s*2,y+22*k),(x-s*2+math.sin(t)*14*k,y+8*k),(x-s*2+math.sin(t)*25*k,y+5-math.cos(t)*15*k)])&m,G2[1])
def s_leaf(p,x,y,s,k):
    for i in range(4): lock(p,[(x-s*(14-i*7),y-4+i*2),(x+s*(i*7-6),y+6+i*2),(x+s*(i*9),y+21+i)],15*k,G2,340+i+(s>0)*9,.4,t0=.4,t1=.05,rw=.3)
def s_bark(p,x,y,s,k):
    for i in range(3): lock(p,[(x-s*(17-i*3),y+7+i*7),(x,y-7+i*8),(x+s*(22+i*2),y+4+i*7)],14*k,M,350+i+(s>0)*9,.3,t0=.7,t1=.5,hl=1.)
def s_skull(p,x,y,s,k):
    dome(p,(x,y+2),16*k,14*k,FU,False,0,0); poly(p,[(x-8*k,y+11*k),(x+8*k,y+11*k),(x+6*k,y+20*k),(x-6*k,y+20*k)],lit(x,y+12),FU)
    for e in (-1,1): p.put(cov(np.array([[cx(x+e*6*k)+math.cos(a)*4.2*k,y+4*k+OFF[1]+math.sin(a)*4.6*k] for a in np.linspace(0,6.28,10)[:-1]]))>=.5,FX(0))
    for e in (-3,0,3): p.put(thin([(x+e*k,y+14*k),(x+e*k,y+20*k)]),FU[0])
def s_roll(p,x,y,s,k):
    for i in range(3): lock(p,[(x-s*18,y+8+i*6),(x,y-6+i*7),(x+s*20,y+6+i*6)],11*k,G2,360+i,.3,t0=.6,t1=.6,hl=1.)
def s_flap(p,x,y,s,k):
    for i in (1,0): cloth(p,[(x-s*20*k,y+i*8-3),(x,y-11*k+i*8),(x+s*21*k,y+2+i*9),(x+s*19*k,y+14+i*9),(x-s*17*k,y+12+i*8)],M,base=3.2-i*.8)
def capelet(p):
    cloth(p,[(94,146),(112,126),(130,137),(143,150),(144,178),(110,178),(102,160)],G2,[([(108,134),(124,150),(130,176)],3.4),([(114,132),(136,148),(142,170)],3)],base=2.8); D.brooch(p,100,143,6.5,TR)
def c_mantle(p): D.drape(p,[-1,1],G2); D.collar(p,G2,170,10)
PAUL={'cap':s_cap,'square':s_square,'asym':s_asym,'shell':s_shell,'leaf':s_leaf,'bark':s_bark,'skull':s_skull,'roll':s_roll,'flap':s_flap}
# ---- 깃
def n_gorget(p): D.gorget(p)
def n_bevor(p):
    D.gorget(p); q=[(58,128),(56,112),(60,104),(68,112),(80,116),(94,111),(106,98),(110,104),(108,122),(94,136),(76,141)]; u=(D.U()-82)/28; poly(p,q,np.clip(3.4-1.5*np.clip(u,0,1)+1.2*(np.abs(u+.5)<.12),1,5),M,True); p.put(stroke_cov([(60,105),(68,113),(80,117),(94,112),(106,99)],3)>=.5,TR[4])
def n_cowl(p):
    for i,q in enumerate([[(116,128),(100,148),(78,155),(50,140)],[(112,116),(100,136),(78,146),(52,130)]]): collar_fold(p,q,15,G2,380+i)
def n_scarf(p): n_cowl(p); collar_fold(p,[(92,144),(100,160),(96,182)],14,G2,386)
def n_ruff(p):
    c=crv([(54,130),(62,143),(78,149),(96,142),(108,122)],False,20)-np.array(OFF)
    for i,(x,y) in enumerate(c[::7]): x=72+(x-72)/KX[0]; dome(p,(x,y),6.4,5.2,G2,False,0,0)
def n_leafy(p):
    for i in range(7): t=i/6; x=52+t*58; y=140+16*math.sin(t*3.14)*.8-t*8; lock(p,[(x,y+6),(x+(t-.5)*10,y-6),(x+(t-.5)*26,y-22)],12,G2,390+i,.4,t0=.5,t1=.05,rw=.3)
def n_lapel(p):
    for q,f in (([(56,130),(40,141),(52,158),(76,170),(72,152)],3.4),([(110,120),(124,134),(108,156),(82,170),(92,146)],2.5)): poly(p,q,np.full((H,W),f),G2)
def n_stand(p): D.collar(p,M,220,11)
NECKS={'gorget':n_gorget,'bevor':n_bevor,'cowl':n_cowl,'scarf':n_scarf,'ruff':n_ruff,'leafy':n_leafy,'lapel':n_lapel,'stand':n_stand}
# ---- 가슴 문장(보이는 자리는 목 아래 한 뼘뿐이라 크게 한 덩어리)
def star(x,y,R,n,k=.42): return [(x+math.sin(i*math.pi/n)*R*(1 if i%2==0 else k),y-math.cos(i*math.pi/n)*R*(1 if i%2==0 else k)) for i in range(n*2)]
def sym(p,k,x,y,z,r):
    f=lit(x-2,y-2,9.*z,3.6)
    if k=='star': poly(p,star(x,y,11*z,4),f,r)
    elif k=='sun': poly(p,star(x,y,12*z,8,.62),f,r)
    elif k=='moon': m=np.hypot(PX-cx(x),PY-y-OFF[1])<9*z; m&=~(np.hypot(PX-cx(x)-5*z,PY-y-OFF[1]+2.5*z)<7*z); p.tone(m,f,r); outline(p,m,r[0])
    elif k=='eye': poly(p,[(x-11*z,y),(x,y-7*z),(x+11*z,y),(x,y+7*z)],np.full((H,W),4.),FU); dome(p,(x,y),4.6*z,4.6*z,r,False,0,0)
    elif k=='heart': poly(p,[(x,y+10*z),(x-9*z,y),(x-8*z,y-6*z),(x-3.5*z,y-8*z),(x,y-4.5*z),(x+3.5*z,y-8*z),(x+8*z,y-6*z),(x+9*z,y)],f,r)
    elif k=='flame': poly(p,[(x,y+9*z),(x-7*z,y+4*z),(x-6*z,y-3*z),(x-2*z,y-5*z),(x+1*z,y-13*z),(x+4*z,y-4*z),(x+7*z,y+1*z),(x+5*z,y+7*z)],f,r)
    elif k=='leaf': m=lock(p,[(x+1*z,y-10*z),(x,y),(x-1*z,y+11*z)],13*z,r,400,.4,t0=.3,t1=.05,rw=.3); p.put(thin([(x,y-8*z),(x,y+9*z)])&m,r[1])
    elif k=='hand':
        for i in range(4): p.put(stroke_cov([(x-4.5*z+i*3*z,y),(x-5.4*z+i*3.6*z,y-(8+(i in(1,2))*2)*z)],3.*z)>=.5,r[4-(i>1)])
        poly(p,[(x-6*z,y-1),(x+6*z,y-1),(x+5*z,y+8*z),(x-4*z,y+8*z)],f,r)
    elif k=='shard': poly(p,[(x,y-11*z),(x+5*z,y-3*z),(x+3*z,y+9*z),(x-1*z,y+12*z),(x-5*z,y+2*z)],np.where(PX<cx(x),4.4,2.4),r)
    elif k=='bolt': poly(p,[(x+3*z,y-11*z),(x-6*z,y+1*z),(x-1*z,y+1*z),(x-3*z,y+12*z),(x+7*z,y-2*z),(x+1.5*z,y-2*z)],f,r)
    elif k=='square': poly(p,[(x-7*z,y-7*z),(x+7*z,y-7*z),(x+7*z,y+7*z),(x-7*z,y+7*z)],f,r)
    elif k=='bell': poly(p,[(x-2*z,y-9*z),(x+2*z,y-9*z),(x+5*z,y+3*z),(x+8*z,y+7*z),(x-8*z,y+7*z),(x-5*z,y+3*z)],f,r)
    elif k=='mask': poly(p,[(x-8*z,y-8*z),(x+8*z,y-8*z),(x+7*z,y+3*z),(x,y+10*z),(x-7*z,y+3*z)],f,r); [p.put(cov(np.array([[cx(x+e*3.6*z)-2.2*z,y-3*z+OFF[1]],[cx(x+e*3.6*z)+2.2*z,y-3*z+OFF[1]],[cx(x+e*3.6*z)+2.2*z,y+OFF[1]],[cx(x+e*3.6*z)-2.2*z,y+OFF[1]]]))>=.4,FX(0)) for e in(-1,1)]
    elif k=='drop': poly(p,[(x,y-10*z),(x+6*z,y+2*z),(x+4*z,y+8*z),(x-4*z,y+8*z),(x-6*z,y+2*z)],f,r)
    else: dome(p,(x,y),8*z,8*z,r,True,0,2)
CHEST=['star','sun','moon','eye','heart','flame','leaf','hand']
def cracks(p):
    for q in ([(52,146),(62,158),(56,178)],[(62,158),(78,162),(96,150)],[(78,162),(84,178)]): p.put(stroke_cov(q,2.6)>=.5,GM[4])
def laces(p):
    for i in range(3): y=150+i*9; p.put(stroke_cov([(71,y),(84,y+6)],2.2)>=.5,G2[4]); p.put(stroke_cov([(84,y),(71,y+6)],2.2)>=.5,G2[2])
def buttons(p):
    for i in range(3): dome(p,(79,150+i*10),3.4,3.4,TR,True,0,0)
def bibc(p): poly(p,[(50,138),(62,148),(77,152),(94,147),(110,134),(100,160),(78,176),(58,164)],np.clip(3.4-(PX-cx(70))/22.,1,5),G2,True)
def stolec(p):
    for q in ([(56,136),(50,156),(50,178)],[(106,132),(108,154),(104,178)]): D.band(p,q,12,G2,False)
def skull(p): s_skull(p,77,156,1,.72)
def anvil(p): poly(p,[(63,152),(92,152),(88,158),(82,160),(82,166),(88,172),(67,172),(73,166),(73,160),(66,158)],lit(74,156,12.,3.6),TR)
def chains(p):
    for i in range(2): q=[(46,146+i*9),(62,157+i*10),(78,161+i*10),(96,156+i*10),(112,142+i*9)]; m=stroke_cov(q,3.)>=.5; p.put(m|np.roll(m,1,0),TR[1]); p.put(thin(q),TR[3])
def buckles(p):
    for y in (152,164): band(p,[(58,y),(78,y+2),(100,y-1)],6,S); poly(p,[(73,y-3),(83,y-3),(83,y+6),(73,y+6)],np.full((H,W),3.2),TR); p.put(cov(np.array([[cx(76),y+OFF[1]],[cx(80),y+OFF[1]],[cx(80),y+3+OFF[1]],[cx(76),y+3+OFF[1]]]))>=.5,S[1])
def web(p):
    for q in ([(77,144),(77,178)],[(56,146),(98,178)],[(98,144),(56,178)],[(60,160),(77,154),(94,158)],[(56,170),(77,164),(100,168)]): p.put(thin(q),G2[4])
def bandolier(p): D.st(p)
CH2={'skull':skull,'anvil':anvil,'chains':chains,'buckles':buckles,'web':web,'bandolier':bandolier,'cracks':cracks,'laces':laces,'buttons':buttons,'bib':bibc,'stole':stolec}
# ---- 목걸이
def cordf(k):
    def g(p):
        c=crv(NECK,False,20)-np.array(OFF)
        if k=='chain':  # 끊기지 않는 가는 줄: 고리 마디는 한 단 차이로만(흰 점이 줄지어 뜨지 않게)
            m=stroke_cov(NECK,2.6)>=.5; p.put(m|np.roll(m,1,0),CD[1]); q=thin(NECK); p.put(q,CD[3]); p.put(q&((XX//2)%2<1),CD[2])
        elif k=='beads':
            for i,(x,y) in enumerate(c[::8]): m=np.hypot(PX-x,PY-(y+OFF[1]))<3.6; p.put(m,CD[1]); p.put(m&(PX<x+.8)&(PY<y+OFF[1]+.8),CD[3])
        elif k=='torc': band(p,NECK,7.5,CD,False)
        else: band(p,NECK,4.2,CD,False)
    return g
def pend(k):
    def g(p): dome(p,(AT[0],AT[1]-8),2.8,2.8,CD,True,0,0); sym(p,k,AT[0],AT[1]+2,.92,GM)
    return g
PEND=['round','eye','heart','leaf','shard','bolt','square','bell','mask','drop','star','hand']
def layers():
    out={}
    for n,k in (('s',.84),('m',.96),('l',1.1)):
        KX[0]=k; b=D.body
        for i,f in BODY.items(): out[f'b_{i}_{n}']=b(f)()
        for i,f in PAUL.items(): out[f'paul_{i}_{n}']=D.pl(f)()
        out[f'paul_capelet_{n}']=b(capelet)(); out[f'paul_mantle_{n}']=b(c_mantle)()
        for i,f in NECKS.items(): out[f'neck_{i}_{n}']=b(f)()
        for i in CHEST: out[f'chest_{i}_{n}']=b(lambda p,i=i:sym(p,i,77,161,1.05,GM))()
        for i,f in CH2.items(): out[f'chest_{i}_{n}']=b(f)()
        for i in ('chain','cord','beads','torc'): out[f'cord_{i}_{n}']=b(cordf(i))()
        for i in PEND: out[f'pend_{i}_{n}']=b(pend(i))()
    KX[0]=1.; return out

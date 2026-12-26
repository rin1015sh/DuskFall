"""옷·갑옷·겉치레·모자. 층 이름 = 게임 데이터 이름(armor.pattern·form·outfit.parts·head_look.shape). 좌표는 목·어깨 기준(OFF y −7)."""
from ink import *; from wear import *
T,A,G,M,TR,S,HT,HA,CK,FU,LF,SK=[Ramp(i) for i in (TUNIC,ACC,ACC2,ARMOR,TRIM,STRAP,HAT,HATACC,CLOAK,FUR,LEAF,SKIN)]
BUST=[(56,130),(40,136),(20,143),(8,154),(2,175),(142,175),(142,151),(128,138),(112,128),(100,137),(84,146),(70,142)]
FOLD=[([(36,142),(30,156),(31,172)],3.2),([(55,141),(52,156),(56,172)],3),([(105,138),(108,154),(104,172)],3),([(123,140),(129,156),(132,172)],3.4),([(88,148),(86,160),(90,174)],2.4)]
SIDE=[([(98,142),(146,142),(146,176),(106,176)],1)]; LIT=[([(16,153),(30,146),(29,157),(15,167)],1)]
def body(fn):
    def g(): p=Pic(); OFF[1]=-7; fn(p); OFF[1]=0; return p
    return g
def field(p,m): return p.step.astype(float)
def collar(p,r=T,seed=200,w=8.5):
    for i,(q,k) in enumerate([([(106,121),(104,131),(90,141),(70,142),(55,131)],w),([(112,126),(105,138),(88,149),(68,149),(48,136)],w+.5)]): collar_fold(p,q,k,r,seed+i)
def tunic(p): cloth(p,BUST,T,FOLD,shades=SIDE,lights=LIT); collar(p)
def base(p,r,folds=()): return cloth(p,BUST,r,folds,shades=SIDE+[([(60,136),(84,148),(112,130),(110,140),(84,158),(58,146)],.8)],lights=LIT)
U=lambda: 72+(PX-72)/KX[0]; V=lambda: PY-OFF[1]
def tex(p,m,r,d):
    """무늬: 단을 더하고 뺀다"""
    q=m&(p.slot==r.slot)&(p.step>0); p.step[q]=np.clip(np.floor(p.step[q].astype(float)+np.broadcast_to(d,(H,W))[q]+.5),0,5).astype(np.uint8)
def chain(p):
    m=base(p,M); a=(XX+(YY//2)%2*2)%4; tex(p,m,M,np.select([(YY%2==0)&(a<2),(YY%2==1)&(a==0)],[.8,-.4],-1.4)); outline(p,m,M[0]); collar(p)
def scale(p):
    m=base(p,M); w=13; h=9.; row=np.floor((V()+((U()-72)/40)**2*-4)/h); u=(U()+(row%2)*w/2)%w-w/2; v=(V()+((U()-72)/40)**2*-4)%h; e=u*u/42+(v/h)**2
    tex(p,m,M,np.select([e>1.02,(v>6),(v<3.4)&(np.abs(u+1.5)<2.2)],[-3,-1,1.3],0)); outline(p,m,M[0]); collar(p)
def bands(p):
    m=base(p,M); v=(V()+np.abs(U()-72)*.16)%12; tex(p,m,M,np.select([v<1.6,v<3.4,v>9.6],[-3,1.4,-1],0)); outline(p,m,M[0])
    for x in (44,100):
        for y in range(150,176,9): rivet(p,x,y-2,TR)
    collar(p)
def studs(p):
    m=base(p,M,FOLD[:4]); 
    for j,y in enumerate(range(148,176,11)):
        for x in range(14+(j%2)*8,142,16):
            X=int(np.clip((72+(x-72)*KX[0])*SC,0,W-1)); 
            if m[min(H-1,int((y-7)*SC)),X]: rivet(p,x,y,TR)
    seam(p,m); collar(p)
def seam(p,m):
    p.put(thin([(78,146),(77,160),(78,176)])&m,M[0]); p.put(thin([(79.4,146),(78.4,160),(79.4,176)])&m,M[4])
def leather(p):
    m=base(p,M,[FOLD[0],FOLD[3]]); seam(p,m)
    for q in ([(56,134),(46,150),(48,175)],[(110,134),(114,152),(108,175)]):
        p.put(thin(q)&m,M[1]); p.put(thin([(x+2,y) for x,y in q])&m&((YY%3)<2),M[5])
    for y in (150,160,170): band(p,[(70,y),(78,y+1),(87,y)],4.4,S); rivet(p,77,y-1,TR)
    collar(p)
def quilt(p):
    m=base(p,M); a=(U()+V())%18; b=(U()-V())%18; tex(p,m,M,np.select([(a<2)|(b<2),(a<4.2)&(b>9)],[-1.8,1],0)); outline(p,m,M[0]); collar(p)
def hide(p):
    m=base(p,M); rnd=random.Random(5)
    for i in range(46):
        x=rnd.uniform(12,138); y=rnd.uniform(150,174); 
        if m[int(min(H-1,(y-7)*SC)),int(np.clip((72+(x-72)*KX[0])*SC,0,W-1))]: lock(p,[(x,y-7),(x+rnd.uniform(-2,2),y),(x+rnd.uniform(-3,3),y+9)],9,M,900+i,.35,t0=.7,hl=float(rnd.random()<.45),bias=.5-1.1*(x/143))
    m&=p.a; outline(p,m,M[0])
    for y in (150,160,170): p.put(thin([(72,y),(83,y+4)]),S[0]); p.put(thin([(83,y),(72,y+4)]),S[4])
    fur(p)
def robe(p):
    cloth(p,BUST,M,FOLD[:4],shades=SIDE,lights=LIT)
    for i,q in enumerate([[(56,128),(64,144),(80,160),(96,178)],[(112,116),(106,136),(88,156),(66,178)]]):
        collar_fold(p,q,12,M,230+i); band(p,[(x+(4.5 if i==0 else -4.5),y+1) for x,y in q],3.6,TR)
def plate(p):
    base(p,T); m=shape([(48,140),(38,150),(36,176),(118,176),(116,150),(108,138),(96,146),(82,152),(66,149)])>=.5
    u=(U()-77)/40; v=(V()-160)/22; L=.8-.55*(u+.35)**2-.25*(v+.4)-.5*np.clip(u,0,1); f=1.2+3.2*np.clip(L,0,1); f+=1.2*(np.abs(u+.55)<.05); f=np.where((u>.7)&(u<.8),6,f); p.tone(m,np.clip(f,1,6),M)
    p.put(thin([(78,152),(77,164),(78,176)])&m,M[0]); p.put(thin([(76.4,152),(75.4,164),(76.4,176)])&m,M[5]); outline(p,m,M[0])
    q=stroke_cov([(48,142),(64,151),(82,154.5),(98,148),(109,140)],3.4)>=.5; p.put(q,TR[3]); p.put(q&~np.roll(q,1,0),TR[5]); outline(p,q,TR[0])
    gorget(p)
def gorget(p):
    for i in (1,0):
        q=[(60-i*4,124+i*7),(62-i*4,133+i*7),(76,141+i*6),(94+i*3,136+i*7),(108+i*4,118+i*8),(105+i*3,112+i*8),(92+i*2,129+i*7),(76,134+i*6),(66-i*2,130+i*6)]; m=shape(q)>=.5; u=(U()-82)/26
        f=2.6-1.4*np.clip(u,0,1)+1.2*(np.abs(u+.5)<.14)-1*(np.abs(u-.1)<.1); f=np.where((u>.72)&(u<.9),6,f); p.tone(m,np.clip(f,1,6),M); outline(p,m,M[0])
def bare(p):
    q=[(62,121),(56,129),(40,136),(24,141),(12,150),(6,164),(4,178),(142,178),(143,164),(139,150),(128,140),(116,133),(106,123),(98,140),(76,146),(62,138)]; m=shape(q); f=np.full((H,W),3.0)-1.0*(blur(shape([(100,128),(118,138),(108,152),(112,178),(146,178),(146,130)]),2)>.5+.25*stripes(1,0,2)); p.tone(m,f,SK); M_=m>=.5
    p.put(M_&(blur(shape([(62,121),(76,146),(98,140),(106,123)]),.8)>.3)&~M_,SK[3])
    for l in ([(62,121),(56,129),(40,136),(24,141),(12,150),(6,164),(4,178)],[(106,123),(116,133),(128,140),(139,150),(143,164),(142,178)]): p.put(thin(l),SK[0])
    p.put(thin([(76,149),(66,147),(52,150)]),SK[1]); p.put(thin([(80,149),(94,146),(114,148)]),SK[1])
    p.put(thin([(78,146),(77,158),(78,175)]),SK[1]); p.put(thin([(40,166),(58,170),(74,166)]),SK[2]); p.put(thin([(82,167),(102,170),(120,162)]),SK[1]); p.put(thin([(24,156),(25,166),(22,178)]),SK[1]); p.put(thin([(124,154),(123,166),(126,178)]),SK[1])
def ribs(p):
    """해골 가슴: 등뼈·갈비·빗장뼈"""
    p.tone(shape([(50,140),(34,152),(32,178),(118,178),(114,150),(100,138)]),np.full((H,W),1.),SK)
    def bone(q,w): m=stroke_cov(q,w)>=.5; p.tone(m,3.-1*(np.roll(m,-2,0)&~np.roll(m,-1,0))+1*(~np.roll(m,1,0)),SK); outline(p,m,SK[0])
    for i in range(4): y=150+i*9; bone([(78,y),(56,y-3),(38,y+4),(36,y+12)],5); bone([(82,y),(100,y-4),(114,y+3),(116,y+12)],5)
    bone([(80,138),(80,160),(79,180)],8); bone([(78,142),(56,136),(36,140),(20,146)],6); bone([(84,142),(102,134),(120,136),(134,146)],6); dome(p,(20,152),10,10,SK,False,0,0); dome(p,(134,150),11,11,SK,False,0,0)
    bone([(18,160),(14,180)],8); bone([(136,160),(139,180)],8)
def flat(p): p.tone(shape(BUST),np.full((H,W),3.0),SK)
def skinmat(kind):
    def g(p):
        B=[(66,118),(58,128),(40,135),(18,143),(6,155),(1,175),(143,175),(143,150),(130,137),(112,126),(104,108),(88,110)]
        m=shape(B)>=.5; f=np.full((H,W),3.0)-1.0*(blur(shape([(94,106),(92,140),(110,176),(146,176),(146,130)]),2)>.5+.25*stripes(1,0,2)); p.tone(m,f,SK); rnd=random.Random(7)
        if kind=='fur':
            for i in range(130):
                x=rnd.uniform(4,140); y=122+rnd.uniform(0,54)
                X,Y=int(np.clip((72+(x-72)*KX[0])*SC,0,W-1)),int(np.clip((y-7)*SC,0,H-1))
                if m[Y,X]: lock(p,[(x,y-6),(x+(x-74)*.05,y+1),(x+(x-74)*.1+rnd.uniform(-2,2),y+11)],11,SK,1000+i,.35,t0=.75,hl=float(rnd.random()<.45),bias=.5-1.2*(x/143))
        elif kind=='scale':
            v=V()%9; row=np.floor(V()/9); u=(U()+(row%2)*6)%12-6; e=u*u/36+(v/9)**2; tex(p,m,SK,np.select([e>1.02,(v<3.4)&(np.abs(u+1.5)<2)],[-1.2,1],0)); outline(p,m,SK[0])
        elif kind=='metal':
            u=(U()-72)/70; f=3-1.4*np.clip(u,0,1)+1.4*(np.abs(u+.5)<.05)-.8*(np.abs(u-.1)<.05); p.tone(m,np.where((u>.75)&(u<.82),6,np.clip(f,1,5)),SK); outline(p,m,SK[0])
            for q in ([(20,146),(26,160),(24,175)],[(126,142),(122,158),(126,175)],[(74,140),(74,175)]): p.put(thin(q),SK[0]); [rivet(p,q[0][0]+4,y,SK) for y in (152,164)]
        else:
            outline(p,m,SK[0])
            for q in ([(30,144),(42,156),(38,175)],[(42,156),(60,160),(70,175)],[(112,132),(104,150),(116,162),(110,175)],[(60,128),(70,142),(88,146)]): p.put(thin(q),SK[0]); p.put(thin([(x+1.3,y+.6) for x,y in q]),SK[4])
    return g
# ---- 어깨·깃
def pl(fn): return body(lambda p:(fn(p,20,151,-1,.92),fn(p,126,144,1,1.02)))
def p_layered(p,x,y,s,k): pauldron(p,x,y,s,M,k,TR,3)
def p_round(p,x,y,s,k): dome(p,(x-s*1,y+6),25*k,19*k,M,True,0,3); [rivet(p,int(x-s+math.cos(a)*19*k),int(y+6+math.sin(a)*13*k),TR) for a in (3.6,4.3,5.0,5.7)]
def p_spiked(p,x,y,s,k):
    for i in range(3): a=-1.57+s*(.15+i*.5); q=[(x+math.cos(a-.25)*18*k,y+6+math.sin(a-.25)*13*k),(x+math.cos(a)*36*k,y+6+math.sin(a)*32*k),(x+math.cos(a+.25)*18*k,y+6+math.sin(a+.25)*13*k)]; lock(p,[((q[0][0]+q[2][0])/2,(q[0][1]+q[2][1])/2),((q[1][0]+x)/2+s*2,(q[1][1]+y)/2),q[1]],9*k,TR,60+i,.4,t0=1,t1=.05)
    pauldron(p,x,y,s,M,k,TR,3)
def p_winged(p,x,y,s,k):
    for i in range(4): lock(p,[(x-s*6,y+8-i*2),(x+s*(12-i*3),y-6-i*5),(x+s*(26-i*8),y-14-i*9+(4 if i==3 else 0))],10*k,TR,70+i,.4,t0=.7,t1=.1)
    pauldron(p,x,y,s,M,k,TR,2)
def fur(p,r=FU,n=12):
    rnd=random.Random(3)
    for row in range(2):
        for i in range(n):
            t=i/(n-1); c=[(52,132),(58,146),(76,154),(94,150),(108,136),(112,120)]; q=crv(c,False,30)-np.array(OFF); q=[(72+(x-72)/KX[0],y) for x,y in q]; k=min(len(q)-1,int(t*(len(q)-1))); x,y=q[k]; o=(1-row)*6
            lock(p,[(x,y-6+o),(x+(x-80)*.1,y+1+o),(x+(x-80)*.22+rnd.uniform(-2,2),y+9+o)],11,r,80+i+row*30,.35,t0=.7)
def mantle(p):
    rnd=random.Random(4)
    for row in range(3):
        for i in range(13):
            t=i/12; x=6+t*134; y=(146-row*7)-26*math.sin(min(1,max(0,t))*3.14)**.6*.35+(6 if t<.12 else 0); lock(p,[(x,y-7),(x+(x-74)*.05,y+3),(x+(x-74)*.1+rnd.uniform(-3,3),y+14)],15,FU,100+i+row*40,.35,t0=.75,hl=1.,bias=.4-.9*t)
def high(p,r=T,e=G):
    for i,(a,b) in enumerate([([(60,140),(47,126),(44,104)],[(66,140),(56,126),(55,112)]),([(90,150),(112,132),(121,100)],[(84,146),(100,126),(107,104)])]):
        m=shape(a+b[::-1])>=.5; f=np.full((H,W),3.4 if i==0 else 2.4); p.tone(m,f-1*(blur(shape([(x+3,y) for x,y in b]+[(x+8,y+8) for x,y in b][::-1]),1)>.5),r); outline(p,m,r[0])
        q=stroke_cov([(x+(2 if i==0 else -2),y+2) for x,y in a],2.6)>=.5; p.put(q&m,e[3]); p.put(q&m&~np.roll(q,1,1),e[5])
# ---- 겉치레
def tabard(p):
    q=[(54,140),(50,156),(48,177),(106,177),(106,156),(102,140),(90,149),(76,152),(64,149)]; m=shape(q)>=.5
    p.tone(m,np.full((H,W),3.0)-1*(blur(shape([(86,148),(110,136),(110,178),(90,178)]),1.5)>.5+.25*stripes(1,0,2)),T); outline(p,m,T[0])
    for i,l in enumerate(([(57,143),(53,158),(51.5,177)],[(99,144),(102,158),(102,177)])): b=stroke_cov(l,3.4)>=.5; p.put(b,A[3 if i else 4]); p.put(b&~np.roll(b,1,1),A[5]); p.put(b&~np.roll(b,-1,1),A[1])
    collar(p)
def emblem(p):
    x,y=77,161
    for i in range(8):
        a=i*math.pi/4; q=[(x+math.cos(a-.3)*5,y+math.sin(a-.3)*5),(x+math.cos(a)*(11 if i%2==0 else 9),y+math.sin(a)*(11 if i%2==0 else 9)),(x+math.cos(a+.3)*5,y+math.sin(a+.3)*5)]; p.put(cov(np.array(q)*[KX[0],1]+[72*(1-KX[0]),OFF[1]]),TR[4 if i in(3,4,5,6) else 2]); 
    dome(p,(x,y),5.4,5.4,TR,True,0,0)
def st(p,d=0):
    q=[(112,133),(90,151),(62,178)] if d==0 else [(42,136),(64,154),(92,178)]; band(p,[(x,y) for x,y in q],8.5,S)
    for t in (.3,.55,.8): c=crv(q,False,20); x,y=c[int(t*(len(c)-1))]; rivet(p,72+(x-72)/KX[0],y-OFF[1],TR)
def straps_x(p): st(p,1); st(p); dome(p,(77,163),6.5,6.5,TR,True,0,2)
def quiver(p):
    m=shape([(100,176),(108,120),(134,120),(130,176)])>=.5; p.tone(m,np.full((H,W),2.6),S); outline(p,m,S[0])
    for i,(x,y) in enumerate(((112,96),(120,92),(128,96))):
        p.put(stroke_cov([(108+i*5,150),(x+4,y)],1.6),S[2]); 
        for s in (-1,1): lock(p,[(x+1,y+16),(x+3+s*4,y+8),(x+4+s*3,y-2)],5,A if i%2 else G,130+i*2+(s>0),.4,t0=.6)
    band(p,[(105,124),(118,121),(136,123)],7,S)
def lute(p):
    m=shape([(100,176),(116,112),(122,113),(116,176)])>=.5; p.tone(m,np.full((H,W),3.)-1*(blur(m*1.,1)<.9)*(PX>112),S); outline(p,m,S[0])
    for i in range(4): p.put(stroke_cov([(112-i*3+3,126+i*12),(121-i*3,127+i*12)],1.2)>=.5,G[4])
    m=shape([(115,113),(118,98),(128,92),(131,97),(126,114)])>=.5; p.tone(m,np.full((H,W),2.),S); outline(p,m,S[0])
    for i in range(3): rivet(p,115+i,99+i*4,G); rivet(p,129-i,98+i*4,G)
def bedroll(p):
    dome(p,(122,130),26,12,A,False,-.25,0); 
    for x in (110,130): band(p,[(x,118),(x+3,128),(x+2,140)],4.4,S)
def leaves(p):
    rnd=random.Random(9)
    for row in range(3):
        for i in range(12):
            t=i/11; x=8+t*128+(row%2)*5; y=(152-row*7)-24*math.sin(t*3.14)**.7*.5; a=[(x,y-7),(x+(x-74)*.05+1.5*(-1)**i,y+2),(x+(x-74)*.12,y+13)]; q=lock(p,a,13,LF,150+i+row*20,.45,t0=.3,t1=.05,rw=.3); p.put(thin(a)&q,LF[1])
def sash(p):
    q=[(116,130),(92,153),(58,182)]; band(p,q,14,A,False)
    for o in (-3,1.5,4): p.put(thin([(x+o,y+o) for x,y in q]),A[1]); p.put(thin([(x+o-1.2,y+o-1) for x,y in q]),A[5])
def chainl(p):
    c=crv([(54,138),(62,156),(77,164),(93,156),(106,136)],False,20)-np.array(OFF)
    for i,(x,y) in enumerate(c[::3]): x=72+(x-72)/KX[0]; m=(np.hypot(PX-(72+(x-72)*KX[0]),PY-(y+OFF[1]))<2.1); p.put(m,G[1]); p.put(m&(PX<72+(x-72)*KX[0]+.6)&(PY<y+OFF[1]+.8),G[5 if i%2 else 3])
    brooch(p,77,167,6,G,A)
def stole(p):
    for i,q in enumerate(([(52,136),(47,154),(46,178)],[(108,134),(110,154),(106,178)])):
        band(p,q,13,A,False)
        for y in (150,163): 
            x=q[1][0]+(0 if i else 0); brooch(p,x,y,3.6,G)
def drape(p,sides,r):
    if -1 in sides: cloth(p,[(62,134),(42,136),(20,143),(6,155),(0,178),(40,178),(50,160),(62,146)],r,[([(54,138),(34,152),(24,176)],3.4),([(58,140),(44,156),(38,176)],3),([(46,138),(22,150),(10,172)],3)],lights=LIT)
    if 1 in sides: cloth(p,[(94,146),(112,126),(130,137),(143,150),(144,178),(106,178),(102,160)],r,[([(108,134),(124,150),(130,176)],3.4),([(102,140),(112,156),(114,176)],3),([(114,132),(136,148),(142,170)],3)],base=2.6)
def half(p): drape(p,[1],A); brooch(p,100,143,7,G,A)
def shawl(p): drape(p,[-1,1],A); collar(p,A,170,10)
def muffler(p):
    for i,q in enumerate([[(112,130),(100,146),(78,152),(54,140)],[(110,118),(100,134),(78,143),(54,130)],[(108,108),(100,122),(80,132),(58,122)]]): collar_fold(p,q,13,A,180+i)
    collar_fold(p,[(94,140),(100,156),(98,178)],13,A,186)
def cloak_b(p): m=shape([(60,120),(36,128),(10,140),(0,156),(0,178),(144,178),(144,146),(130,132),(114,118),(100,112)]); p.tone(m,np.full((H,W),2.),CK); outline(p,m>=.5,CK[0])
def cloak(p): drape(p,[-1,1],CK); collar(p,CK,190,10); brooch(p,78,150,7,TR,G)
def scarfm():
    """코 아래를 덮는 복면(얼굴 좌표)"""
    p=Pic(); q=[(43,83),(52,86.5),(59,84),(68,87),(84,85),(98,78),(100,92),(92,104),(80,114),(64,119),(52,113),(45,102)]; m=shape(q)>=.5; f=np.full((H,W),3.)-1*(blur(shape([(84,80),(104,76),(100,106),(72,122),(76,106)]),1.6)>.5+.25*stripes(1,0,2)); p.tone(m,f,T)
    for l in ([(48,93),(60,97),(78,95),(97,86)],[(49,103),(62,107),(80,104),(94,95)],[(60,88),(58,96),(61,104)]): p.put(thin(l)&m,T[1]); p.put(thin([(x,y-1.3) for x,y in l])&m,T[4])
    outline(p,m,T[0])
    for i,l in enumerate([[(110,104),(100,118),(80,126),(56,118)],[(114,114),(102,130),(80,137),(50,126)]]): collar_fold(p,l,12,T,195+i)
    return p
def pauls(p): p_layered(p,17,150,-1,1.12); p_layered(p,129,142,1,1.2)
BODY={'tunic':tunic,'chain':chain,'scale':scale,'bands':bands,'studs':studs,'leather':leather,'quilt':quilt,'hide':hide,'robe':robe,'plate':plate,'bare':bare,'ribs':ribs,'fur':skinmat('fur'),'scales':skinmat('scale'),'metal':skinmat('metal'),'stone':skinmat('stone'),
 'collar_high':lambda p:high(p,M,TR),'collar_fur':fur,'mantle':mantle,'tabard':tabard,'emblem_sun':emblem,'strap':st,'satchel':lambda p:st(p,1),'straps_x':straps_x,'quiver':quiver,'lute':lute,'bedroll':bedroll,'fur_mantle':mantle,'leaves':leaves,'sash':sash,'high_collar':high,'chain_jewel':chainl,'stole':stole,'half_cape':half,'shawl':shawl,'muffler':muffler,'cloak_back':cloak_b,'cloak':cloak}
PAUL={'layered':p_layered,'round_big':p_round,'spiked':p_spiked,'winged':p_winged}
def layers():
    out={}
    for n,k in (('s',.84),('m',.96),('l',1.1)):
        KX[0]=k
        for i,f in BODY.items(): out[f'{i}_{n}']=body(f)()
        for i,f in PAUL.items(): out[f'paul_{i}_{n}']=pl(f)()
        out[f'great_pauldrons_{n}']=body(pauls)()
    KX[0]=1.; out['scarf']=scarfm(); out.update(heads()); return out
# ---- 머리 장비(얼굴 좌표). 모자 위로 삐져나온 머리카락은 CLEAR로 지운다
def clear(p,poly): p.put(shape(poly),(CLEAR,0))
def ring_shade(m,cx,cy,rx,ry):
    u=(PX-cx)/rx; v=(PY-cy)/ry; L=.86-.62*(u+.34)**2-.35*(v+.35); return u,v,L
def hood():
    b,p=Pic(),Pic()
    out=[(39,70),(38,44),(47,24),(64,11),(86,7),(108,18),(120,40),(122,68),(119,92),(123,112),(110,126),(92,124),(78,132),(60,130),(48,118),(43,98)]
    inn=[(46,72),(45.4,52),(53,37),(68,28),(84,29),(95,40),(98.5,58),(99,78),(95,95),(84,108),(70,117),(56,113),(47,96)]
    m=shape(out); p_in=shape(inn)>=.5; b.tone(m,np.full((H,W),1.4),HT)
    M_=(m>=.5)&~p_in; u,v,L=ring_shade(m,80,64,46,66); f=1.4+2.5*np.clip(L,0,1); p.tone(M_,f,HT)
    for q in ([(84,28),(98,24),(112,38)],[(96,42),(108,48),(118,64)],[(99,60),(110,74),(116,94)],[(98,84),(108,98),(112,116)],[(66,28),(68,18),(80,10)],[(52,38),(48,28),(58,18)],[(86,108),(96,114),(106,122)]):
        p.put((stroke_cov(q,1.2,.4,2.6)>=.5)&M_,HT[1]); p.put(thin([(x-1.6,y-1) for x,y in q])&M_,HT[4])
    e=(shape([(x+(x-72)*.075,y+(y-72)*.05) for x,y in inn])>=.5)&M_; p.put(e,HT[4]); p.put(e&(PX>84),HT[3]); outline(p,M_,HT[0]); return {'hood_back':b,'hood':p,'hood_cast':castof(p_in,3,5)}
def castof(inn,dx,dy):
    """두건 그늘: 얼굴 구멍 위·오른쪽 가장자리를 한 단 낮추는 자리(MARK 0 = 그늘 표시)"""
    p=Pic(); q=inn&~(np.roll(np.roll(inn,dy,0),-dx-3,1)); p.put(q,(MARK,0)); return p
def fringe():
    from hair import r as HR_
    p=Pic(); fan(p,[(84,26),(66,24),(52,36),(46,52)],[(88,42),(74,50),(58,54),(48,66)],6,7,HR_,801,ring=.3,order='rev'); fan(p,[(86,26),(96,36),(100,56)],[(92,46),(97,60),(99,78)],3,6,HR_,811,ring=.3); return p
def hat(low):
    p=Pic(); OFF[1]=0 if low else 16
    if low: # 넓은 챙 모자
        clear(p,[(30,40),(20,0),(143,0),(143,46),(118,50),(80,32)]); c=[(50,38),(50,22),(58,12),(74,14),(90,7),(104,14),(110,30),(110,51),(80,46),(50,43)]
    else: c=[(46,34),(54,14),(66,0),(80,-10),(100,-16),(120,-12),(128,-2),(116,-3),(106,4),(106,16),(112,51),(80,46),(48,42)]; clear(p,[(20,34),(10,-20),(143,-20),(143,46),(118,50),(80,30)])
    m=shape(c)>=.5; u,v,L=ring_shade(m,78,14,36,34); p.tone(m,1.3+2.6*np.clip(L,0,1),HT); outline(p,m,HT[0])
    for q in (([(72,8),(82,-2),(100,-8)],[(70,24),(84,12),(100,8)],[(94,26),(98,10),(112,-4)]) if not low else ([(74,16),(76,24),(72,34)],[(92,10),(98,20),(98,34)])): p.put((stroke_cov(q,1,.4,2.4)>=.5)&m,HT[1]); p.put(thin([(x-1.5,y-.8) for x,y in q])&m,HT[4])
    b=[(47,37),(62,33.5),(82,33.5),(100,37),(112,43)]; band(p,b,7,HT); q=stroke_cov(b,4.6)>=.5; p.put(q,HA[3]); p.put(q&~np.roll(q,1,0),HA[5]); p.put(q&(PX>92),HA[2])
    br=[(20,48),(30,38),(48,37),(66,39),(84,40),(102,44),(118,48),(139,44),(134,54),(116,59),(98,55),(80,49),(62,46.5),(46,47),(32,52)] if low else [(18,44),(34,37),(52,37),(70,39),(88,41),(106,46),(124,48),(142,42),(138,54),(118,60),(100,56),(82,49),(64,46),(46,47),(30,51)]
    m=shape(br)>=.5; f=np.full((H,W),3.2)-1*(PX>86+3*stripes(1,0,2))-0.; p.tone(m,f,HT); outline(p,m,HT[0]); e=m&~np.roll(m,-2,0); p.put(e&m&~np.roll(~m,-1,0),HT[1]); p.put(m&np.roll(~m,2,0)&~np.roll(~m,1,0),HT[4]); OFF[1]=0; return p
def rimline(p,q,w,r):
    m=stroke_cov(q,w)>=.5; u=(PX-78)/36; f=3+1.6*(np.abs(u+.45)<.2)-1.2*np.clip(u*1.4,0,1)+1.*(np.abs(u-.1)<.05); p.tone(m,np.where((u>.78),6,np.clip(f,1,5)),r); p.put(m&~np.roll(m,-1,0),r[1]); outline(p,m,r[0]); return m
BR=[(43.5,47),(50,43),(62,40.5),(78,40.5),(92,44.5),(102,52),(112,58)]
def circlet(): p=Pic(); rimline(p,BR,4.4,HT); dome(p,(61,40.5),4.6,5.2,HA,True,0,0); p.put((XX==39)&(YY==25),(FIX,1)); return p
def crownc():
    p=Pic()
    for i,(x,y) in enumerate([(46,44),(53,41),(61,39),(71,39),(82,40),(92,44),(101,50)]): h=17 if i%2==0 else 12; m=shape([(x-4.6,y+2),(x-1.8,y-h*.55),(x,y-h),(x+1.8,y-h*.55),(x+4.6,y+2)])>=.5; p.tone(m,np.full((H,W),4. if x<70 else 2.4),HT); outline(p,m,HT[0]); 
    return p
def headband():
    p=Pic(); m=stroke_cov(BR,7.4)>=.5; p.tone(m,np.full((H,W),3.4)-1*(PX>84+3*stripes(1,0,2)),HT); p.put(m&~np.roll(m,-1,0),HT[1]); q=m&~np.roll(m,2,0); p.put(q,HT[4]); outline(p,m,HT[0])
    for i,q in enumerate([[(112,56),(122,62),(126,80)],[(112,57),(118,70),(116,92)]]): lock(p,q,7,HT,820+i,.4,t0=.5)
    dome(p,(114,57),4,4.6,HT,False,0,0); return p
def mask():
    p=Pic(); q=[(42.6,58),(52,54),(66,55),(84,54),(98,57),(100,74),(96,88),(86,96),(74,92),(66,86),(60,92),(50,90),(43,78)]; m=shape(q)>=.5
    e=(shape([(67,70),(72,66),(80,65),(87,68),(82,73),(73,74)])>=.5)|(shape([(46,69),(50,66),(56,67),(59,71),(54,74),(48,73)])>=.5); m&=~e; u=(PX-72)/32; f=3.2-1.3*np.clip(u,0,1)+1.4*(np.abs(u+.4)<.08)-.8*(np.abs(u-.05)<.06); p.tone(m,np.where(u>.8,6,np.clip(f,1,5)),HT); outline(p,m,HT[0])
    for l in ([(74,80),(84,82),(94,74)],[(70,60),(80,58),(92,60)]): p.put(thin(l),HT[1]); p.put(thin([(x,y+1.3) for x,y in l]),HT[5])
    return p
def helm(great=False,visor=False):
    p=Pic(); clear(p,[(34,60),(20,30),(24,0),(143,0),(143,66),(116,66),(80,30)] if not great else [(34,110),(16,60),(24,0),(143,0),(143,104),(116,104),(80,30)])
    if great: out=[(39,64),(41,36),(54,18),(78,10),(102,17),(115,38),(117,66),(113,92),(102,110),(84,122),(66,124),(50,116),(42,96)]
    else: out=[(39,52),(42,32),(54,16),(78,8.5),(102,15),(115,36),(118,60),(116,82),(110,98),(100,102),(99,84),(99,66),(94,53),(80,45),(62,44),(48,48),(43,60)]
    m=shape(out)>=.5; u,v,L=ring_shade(m,78,52,40,46); f=1.2+3.2*np.clip(L,0,1); f+=1.3*(np.abs(u+.42+.1*v)<.045)-.8*(np.abs(u-.16)<.06); f=np.where((u>.76)&(u<.86),6,f); p.tone(m,np.clip(f,1,6),HT); outline(p,m,HT[0])
    r=[(58,44 if not great else 60),(60,28),(70,14),(84,9)]; p.put((stroke_cov(r,4.6)>=.5)&m,HA[3]); p.put((stroke_cov([(x-1.4,y) for x,y in r],1.4)>=.5)&m,HA[5]); p.put((stroke_cov([(x+2.6,y) for x,y in r],1.2)>=.5)&m,HT[0])
    if great:
        for q in ([(44,68),(50,66),(57,67.5),(57,71),(50,71),(44,72)],[(65,67.5),(76,66),(90,67),(97,70),(90,72.4),(76,71.4),(65,71)]): z=shape(q)>=.5; p.put(z,(FIX,0)); outline(p,z,HT[0]); p.put(np.roll(z,2,0)&~z&m,HA[4]); p.put(np.roll(z,-2,0)&~z&m,HA[2])
        n=stroke_cov([(60.6,56),(60.6,84),(61.5,120)],4.4)>=.5; p.put(n&m,HA[3]); p.put(n&m&~np.roll(n,1,1),HA[5]); p.put(n&m&~np.roll(n,-1,1),HT[0])
        for x in range(48,64,4):
            for y in range(57,71,4): p.put((XX==x)&(YY>=y)&(YY<y+2)&m,(FIX,0))
        for x in (32,35): 
            for y in (57,61,65): p.put((XX==x)&(YY>=y)&(YY<y+2),(FIX,0))
    else:
        rimline(p,[(41.5,56),(47,47.5),(62,43.6),(80,44.6),(93,52),(99,66)],4.8,HA); p.put(thin([(99,68),(108,60),(117,58)]),HT[0]); p.put(thin([(100,69),(108,61.4),(116,59.6)]),HT[4])
        for x,y in ((52,34),(76,30),(96,38),(108,70),(106,88)): rivet(p,x,y,HT)
        if visor: n=shape([(57,44),(63.4,44),(63.6,70),(60.4,80),(57.4,70)])>=.5; p.tone(n,3.4-1.6*(PX>61),HA); outline(p,n,HT[0])
    return p
def crest(k):
    p=Pic(); OFF[1]=16
    if k in('plume','plume_low'):
        o=(0,0) if k=='plume' else (14,24)
        for i in range(6): lock(p,[(88+o[0],12+o[1]),(100+i*3+o[0],-6+i*4+o[1]),(116+i*3+o[0],6+i*8+o[1])],13-i*.8,HA,840+i,.35,t0=.4,t1=.15)
    elif k=='plume_hat':
        for i in range(6): lock(p,[(98,48),(112+i*3,30+i*3),(132+i*1.5,34+i*7)],11,HA,850+i,.35,t0=.4,t1=.15)
    elif k=='horns':
        from hair import horn
        horn(p,[(50,32),(36,30),(28,18),(30,4)],10,860,8,HATACC); horn(p,[(108,36),(124,34),(134,20),(132,3)],12,866,8,HATACC)
    elif k=='wings':
        for s,x,y in ((-1,46,44),(1,110,50)):
            for i in range(4): lock(p,[(x,y+4-i*2),(x+s*(12-i*2),y-8-i*4),(x+s*(20-i*5),y-24-i*8)],10,HA,870+i+(s>0)*9,.4,t0=.6,t1=.15)
    elif k=='fin':
        m=shape([(58,40),(58,22),(66,8),(80,1),(98,3),(112,14),(100,14),(86,14),(74,20),(66,30)])>=.5; p.tone(m,3-1.*(PX>84),HA); 
        for i in range(6): p.put(thin([(60+i*8,30-i*5),(64+i*9,12-i*3)])&m,HA[1])
        outline(p,m,HA[0])
    else:
        r=HA; 
        for i in range(7): t=i/6; x=56+t*50; y=26-18*math.sin(.35+t*2.2); lock(p,[(x,y+7),(x+1+t*2,y-2),(x+t*9-1,y-11)],8,r,890+i,.4,t0=1,t1=.05)
    OFF[1]=0; return p
def heads():
    o=hood(); o['hood_fringe']=fringe(); o['hat']=hat(False); o['cavalier']=hat(True); o['circlet']=circlet(); o['headband']=headband(); o['mask']=mask(); o['helmet']=helm(); o['helmet_visor']=helm(False,True); o['greathelm']=helm(True)
    o['crown_ring']=crownc(); o.update({'crest_'+k:crest(k) for k in('plume','plume_hat','horns','wings','fin','spikes')}); return o

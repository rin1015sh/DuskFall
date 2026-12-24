"""3/4 얼굴(화면 왼쪽을 봄). 살은 거의 한 단, 그늘은 가장자리 빗금만, 묘사는 눈·코끝·입에. 광대뼈·볼 그늘은 넣지 않는다."""
from ink import *
R=Ramp(SKIN)
# jaw 턱 너비 · chin 턱 끝 너비 · l 턱 길이 · nose 코 크기 · neck 목 굵기 · brow 눈썹뼈 그늘
BUILDS={
 'm':dict(jaw=2,chin=1,l=1,nose=1.0,neck=3),'f':dict(jaw=-1.5,chin=-1,l=0,nose=.75,neck=-1,fem=True),
 'em':dict(jaw=0,chin=-.5,l=1,nose=.9,neck=1),'ef':dict(jaw=-2,chin=-1.5,l=0,nose=.7,neck=-1.5,fem=True),
 'sm':dict(jaw=2.5,chin=.8,l=-3,nose=1.4,neck=-1),'sf':dict(jaw=.8,chin=-.4,l=-3,nose=1.0,neck=-2.5,fem=True),
 'dm':dict(jaw=5,chin=4.5,l=-2,nose=2.3,neck=8,brow=1),'df':dict(jaw=2.6,chin=1.6,l=-2,nose=1.6,neck=3,fem=True),
 'om':dict(jaw=5.5,chin=4.5,l=2,nose=1.7,neck=8,brow=1),'of':dict(jaw=2.8,chin=1.8,l=1,nose=1.2,neck=3,fem=True)}
def edge(p,m,c=(SKIN,0)):
    m=m>=.5; q=np.zeros_like(m); q[1:]|=~m[:-1]; q[:-1]|=~m[1:]; q[:,1:]|=~m[:,:-1]; q[:,:-1]|=~m[:,1:]; q[-1]=False; p.put(m&q,c)
def contour(jaw,chin,l):
    j,c=jaw,chin
    return [(45,48),(42.2,56),(41.8,61.5),(43.4,68),(42.4,76),(43.6-j*.3,85),(46.4-j*.5,94+l*.4),(52-c*.6,103+l*.8),(60.5-c*.5,110+l),(67,112.2+l),(74+c*.6,110.8+l),(83+j*.7,105.5+l*.7),(92+j,97.5+l*.4),(98+j*.8,88),(101,77),(102,64),(100,50),(94,39),(80,31),(63,31),(52,37)]
def neck(b):
    p=Pic(); n=b['neck']; r=R; OFF[1]=-7
    nk=[(66-n*.4,102),(64-n*.7,114),(61-n,125),(57-n,132),(58,150),(70,166),(92,166),(106,150),(110+n*.6,132),(106+n,126),(101+n,116),(100+n*.9,100),(99+n*.5,84),(80,90)]
    m=shape(nk); f=np.full((H,W),3.0)
    f-=1.5*(blur(shape([(58-n,98),(62-n,120),(71,126),(84,124),(97,117),(112+n,110),(114+n,80),(80,86)]),1.6)>.5+.2*stripes(1,1.0,2))
    f-=1.0*(blur(shape([(92,96),(90,112),(94,128),(112,142),(130,140),(112,120),(108,90)]),2)>.5+.22*stripes(1,.0,2))
    p.tone(m,f,r)
    p.put(thin([(92,104),(86,118),(77,131)])&(m>=.5),r[1]); p.put(thin([(76,133),(68,131),(60,133)]),r[1]); p.put(thin([(80,133),(92,130),(108,131)]),r[1])
    p.put(thin([(66-n*.4,111),(64-n*.7,117),(61-n,126),(57-n,132)]),r[0]); p.put(thin([(100+n*.9,100),(101+n,115),(106+n,126),(110+n*.6,132)]),r[0])
    OFF[1]=0; return p
def skull():
    """민머리 뼈대(머리카락 밑에 늘 깔린다)"""
    p=Pic(); m=shape([(44,54),(45,40),(52,28),(66,20),(84,18),(101,23),(112,36),(115,52),(112,70),(104,84),(92,84),(80,60)]); f=np.full((H,W),3.0)
    f-=1.0*(blur(shape([(100,20),(103,40),(102,60),(98,90),(125,90),(125,20)]),2)>.5+.26*stripes(1,0,2))
    f+=1.0*(blur(shape([(58,30),(68,25),(78,25),(70,30),(60,34)]),1.2)>.5+.2*stripes(0,1,2)); p.tone(m,f,R); edge(p,m); return p
def ear(kind):
    p=Pic(); r=R
    if kind in('point','big'):
        if kind=='big': o=[(97,74),(102,62),(112,58),(126,56),(143,50),(136,62),(122,74),(110,82),(102,86),(97,84)]; inn=[(104,72),(112,65),(126,60),(136,55),(124,68),(112,76),(105,79)]; l1=[(104,78),(110,69),(124,62),(137,54)]; l2=[(100,68),(108,60),(124,58),(140,51)]
        else: o=[(98,72),(101,64),(107,60),(117,50),(128,41),(125,55),(118,68),(110,78),(103,84),(98,82)]; inn=[(103,72),(108,65),(117,55),(123,48),(119,60),(112,70),(105,77)]; l1=[(103,77),(106,68),(114,58),(122,49)]; l2=[(100,68),(106,62),(115,53),(125,44)]
        m=shape(o); f=np.full((H,W),3.0); f-=1.2*(blur(shape(inn),.8)>.5); p.tone(m,f,r); edge(p,m); p.put(thin(l1),r[1]); p.put(thin(l2)&(m>=.5),r[4]); return p
    m=shape([(98,70),(100,63.5),(105,61.5),(109.5,64),(110,71),(107,79),(103,85.5),(99,85)]); p.tone(m,np.full((H,W),2.7),r); edge(p,m)
    p.put(thin([(101,69),(104,65),(107,66),(107,71),(104,77)]),r[1]); p.put(thin([(102,73),(104,71),(104,75),(102,79)]),r[0]); p.put(thin([(102,63.5),(106,63)]),r[4]); return p
def ear_far():
    p=Pic(); m=shape([(46,72),(40,62),(28,56),(14,52),(20,64),(32,75),(44,82)]); f=np.full((H,W),3.0); f-=1.2*(blur(shape([(42,72),(34,64),(22,57),(28,66),(38,76)]),.8)>.5); p.tone(m,f,R); edge(p,m); return p
def head(b):
    p=Pic(); r=R; j,c,l=b['jaw'],b['chin'],b['l']; m=shape(contour(j,c,l)); M=m>=.5; f=np.full((H,W),3.0)
    side=shape([(97,40),(94,56),(96,70),(94,80),(88,90),(80,99+l*.6),(71,107+l),(64,113+l),(80,116+l),(106+j,100),(110,60)])
    f-=1.0*(blur(side,1.7)>.5+.26*stripes(1,0,2))
    f-=1.0*(blur(shape([(102,66),(101,78),(96+j,87),(90+j,96+l*.4),(81,104+l*.7),(72,110+l),(80,114+l),(106+j,98),(110,60)]),1.2)>.55+.2*stripes(1,0,2))
    for q,k,sm in ([(62,62),(66.5,61),(68.5,66),(66,70),(63.5,72)],1,.8),([(63.5,72),(66,76),(66,82),(63.5,80)],1,.7),([(57,60),(59,62),(58.5,68),(57,70),(56.5,64)],1,.6),([(58,88.5),(65,88),(64,91),(59,91)],1,.6),([(56,102+l*.5),(66,101.5+l*.5),(64,104+l*.5),(58,104+l*.5)],1,.7):
        f-=k*(blur(shape(q),sm)>.45)
    if b.get('brow'): f-=1.0*(blur(shape([(44,62),(56,61),(68,62),(88,61),(90,65),(70,66),(56,65),(45,66)]),.9)>.5+.2*stripes(1,0,2))
    f+=1.0*(blur(shape([(58,106.5+l),(66,106+l),(64,108.5+l),(60,109+l)]),1.1)>.5+.2*stripes(0,1,2))*(f>2.5)
    p.tone(m,f,r)
    # 이마 위쪽은 머리뼈와 이어지게 먹선을 넣지 않는다
    q=np.zeros_like(M); q[1:]|=~M[:-1]; q[:-1]|=~M[1:]; q[:,1:]|=~M[:,:-1]; q[:,:-1]|=~M[:,1:]
    p.put(M&q&((PY>52)&((PX<70)|(PY>84))),r[0])
    p.put((stroke_cov([(100,82),(95+j,93),(86+j*.7,103+l*.6),(75+c*.5,110.6+l),(66,112+l)],1.,1.,2.4)>=.5)&M,r[0])
    nose(p,b['nose']); return p
def nose(p,k):
    r=R; e=k*.8
    p.put(thin([(59.4,72),(59,76),(58-k*.5,81)]),r[4])
    p.put(thin([(56.2-k*.6,78),(54.4-e,82.6),(54.8-k*.6,85.6),(57.4,87.6),(60,87)]),r[1]); p.put(thin([(55-k*.6,85.6),(57.4,87.8),(59.6,87.6)]),r[0])
    p.put(cov(crv([(60.8,86.2),(63,85),(64.6,86.4),(62.8,87.8)],True)),r[0])
    p.put(thin([(65.4+k*.6,81.2),(67.4+e,84),(66.6+k*.6,87)]),r[1]); p.put(thin([(66+k*.6,87.4),(64.4,88.4)]),r[1])
    p.put((XX>=57-k)&(XX<=58-k)&(YY==82),r[5]); p.put((XX==58-round(k))&(YY==83),r[5]); p.put(thin([(59.4,90.4),(59,92)]),r[2])
# 눈: lid 윗눈꺼풀 내려옴 · low 아래 올라옴 · lash 속눈썹 · tilt 눈꼬리 올림 · ir 눈동자 크기 · crease 쌍꺼풀 줄 수
EYES={'eye_round':dict(),'eye_almond':dict(lid=.5,tilt=.9,lash=1),'eye_narrow':dict(lid=1.9,low=.8,ir=.92),'eye_sleepy':dict(lid=1.5,tilt=-.9,crease=2),
 'eye_sharp':dict(lid=1.1,tilt=1.6,lash=1,ir=.95),'eye_wide':dict(lid=-1.3,low=-.5,ir=1.14),'eye_lashes':dict(lid=-.2,tilt=.6,lash=3,ir=1.05),'eye_fierce':dict(lid=1.4,tilt=1.0,ir=.9,brow=1)}
STATES={'open':{},'half':dict(lid=1.1),'wide':dict(lid=-1.1,low=-.4,ir=-.08),'squint':dict(lid=.7,low=1.0),'side':dict(gaze=2.2),'shut':dict(shut=1),'wince':dict(shut=2)}
def eyes(st,state):
    p=Pic(); r=R; s=EYES[st]; z=STATES[state]; lid=1.2+s.get('lid',0)+z.get('lid',0); low=s.get('low',0)+z.get('low',0); lid=min(lid,3.6); tl=s.get('tilt',0); ir=s.get('ir',1)+z.get('ir',0); g=z.get('gaze',0); ink=r[0]; lash=s.get('lash',0)
    if z.get('shut'):
        k=1 if z['shut']==1 else -1
        for q in ([(68.4,70),(73,70+2.2*k),(80,70+2.2*k),(86,69.4-tl*.5)],[(46,69.4-tl*.4),(50,70+1.8*k),(54.5,70+1.8*k),(58,70)]):
            p.put(stroke_cov(q,1.2,1.2,2.1),ink); p.put(thin([(x,y-3) for x,y in q]),r[2])
        if lash and k>0:
            for x,y in ((74,73),(78,73.6),(82,73),(49,72.6),(53,73)): p.put(thin([(x,y),(x+.8,y+1.6)]),ink)
        return p
    def one(up,lo,ic,rx,ry):
        m=cov(np.vstack([crv(up),crv(lo)[::-1]]))>=.5
        p.put(m,(FIX,2)); top=np.zeros_like(m); top[1:]=m[1:]&~m[:-1]; p.put(top,(FIX,3))
        d=((PX-ic[0])/rx)**2+((PY-ic[1])/ry)**2; I=(d<=1)&m
        p.put(I,(EYE,1)); p.put(I&(PY>ic[1]+.2),(EYE,2)); p.put(I&(d>.62),(EYE,0)); p.put((((PX-ic[0])/(rx*.42))**2+((PY-ic[1])/(ry*.46))**2<=1)&m,(FIX,0))
        x,y=int(ic[0]-1.3),int(ic[1]-1.6+max(0,lid-1.6)*.5)
        for q in ((x,y),(x+1,y)):
            if m[q[1],q[0]]: p.put((XX==q[0])&(YY==q[1]),(FIX,1))
    nu=[(68.6,70.4),(71.5,66.9+lid),(76,65+lid),(81,66+lid-tl*.4),(85.4,69.4-tl)]; nl=[(68.6,70.8),(72,72.3-low),(77,72.6-low),(82,71.4-low-tl*.4),(85.4,69.8-tl)]
    fu=[(46.6,68.8-tl*.8),(49,66+lid-tl*.3),(52.4,65.2+lid),(55.6,67+lid),(57.6,70.2)]; fl=[(46.6,69.2-tl*.8),(49,71.4-low-tl*.3),(53,72.2-low),(57.6,70.8)]
    one(nu,nl,(75.6-g,68.9),3.6*ir,3.9*ir); one(fu,fl,(51-g*.6,68.9),2.9*ir,3.8*ir)
    p.put(stroke_cov([(67.8,71)]+[(x,y-.6) for x,y in nu[1:4]]+[(86.8 if lash else 85.6,68.6-tl)],1.,1.3,2.9),ink)
    p.put(stroke_cov([(46,68.6-tl*.8)]+[(x,y-.5) for x,y in fu[1:4]]+[(58,71)],1.2,.9,2.5),ink)
    if lash:
        p.put(thin([(85,67.5-tl),(87.6,65.2-tl)]),ink); p.put(thin([(46.4,67.4-tl*.8),(44.8,65.6-tl*.8)]),ink)
        if lash>1:
            for x,y,a in ((82.6,65.4,1.4),(79.4,64.4,.8),(48.4,65,-1.2),(51,64.2,-.7)): p.put(thin([(x,y+lid-tl*.3),(x+a,y-2.4+lid-tl*.3)]),ink)
    for i in range(s.get('crease',1)):
        d=i*1.9; p.put(thin([(69.5,65+lid*.6-d),(74,62.6+lid*.6-d),(80,62.8+lid*.6-d-tl*.3),(85.4,65.8+lid*.4-d-tl)]),r[1 if i==0 else 2]); p.put(thin([(47.6,64+lid*.6-d-tl*.5),(51.6,62.8+lid*.6-d),(56,64.4+lid*.6-d)]),r[1 if i==0 else 2])
    p.put(thin([(71,73-low),(76,74-low),(81,73-low-tl*.3),(84.6,71-low*.5-tl*.8)]),r[1]); p.put(thin([(48.4,72-low-tl*.4),(52,73-low),(55.6,72.4-low)]),r[1]); p.put(thin([(72.6,75.6),(76,76.4)]),r[2])
    p.put((XX==69)&(YY==70),(LIP,3)); return p
def glow_eyes():
    """빛나는 눈(흰자·눈동자 없음)"""
    p=Pic(); 
    for q in ([(68.6,70.4),(74,67.6),(80,67),(85.4,68.4),(82,71.6),(74,72.2)],[(46.6,68.2),(51,66.8),(55.6,68),(57.6,70.4),(53,72),(48.6,71)]):
        m=shape(q)>=.5; g=shape([(x+(x-(77 if x>60 else 52))*.18,y+(y-69.6)*.7) for x,y in q])>=.5; p.put(g,R[1]); p.put(m,(EYE,2)); p.put(m&(np.abs(PY-69.8)<1.1),(EYE,3))
    return p
BROWS=[(0,0),(-1,0),(1,-1),(1,0),(2,-1),(-2,1),(-1,1),(2,0),(-2,0),(-2,-2)]
def brows(bi,bo,fem,fierce):
    p=Pic(); a=1.2 if fem else 0; w=2.3 if fem else 3.6; bi=bi*1.1+(-1.2 if fem else -.6)+(1.6 if fierce else 0); bo=bo*1.1-(1 if fierce else 0)
    for q in ([(66.4,62.4+bi),(71,60.6+bi*.6-a*.4),(78,58.6-a+bo*.4),(84,58.8-a+bo*.8),(89,62+bo)],[(59,62.2+bi),(56,60.6+bi*.6-a*.4),(51,58.8-a+bo*.4),(47,59.4-a+bo*.8),(43.4,61.8+bo)]):
        m=stroke_cov(q,w*.8,.7,w*1.25)>=.5; p.put(m,(BROW,1)); p.put(m&~np.roll(m,1,0),(BROW,2)); p.put(m&(((XX+YY)%4)==0),(BROW,3) if not fem else (BROW,2))
    return p
# 입: 도트 높이(왼쪽→오른쪽) · teeth 이 줄 · gape 벌림
MOUTHS={'calm':{},'flat':dict(c=.5),'smile':dict(c=-1.9),'smirk':dict(c=0,s=-2.2),'frown':dict(c=1.9),'grin':dict(c=-2.2,teeth=3),'snarl':dict(c=1.2,teeth=4),'clench':dict(c=.4,teeth=2.4),'open':dict(gape=5)}
def mouth(k,fem,big=0.):
    p=Pic(); d=MOUTHS[k]; c=d.get('c',0); s=d.get('s',0); y=96; a=1.0 if fem else .6; b=big; g=d.get('teeth',0) or d.get('gape',0)
    x0,x1=51.8-b,70.6+b*1.4; L=lambda x: y+c*((x-61)/9.5)**2-abs(c)*.25+(s*max(0,(x-60)/10)**1.5 if s else 0)
    up=[(x0,L(x0)),(55.4,L(55.4)-1.8*a-.6),(58.8,L(58.8)-2.9*a-.6),(60.6,L(60)-2.1*a-.6),(62.8,L(63)-2.9*a-.6),(66.8,L(67)-1.6*a-.4),(x1-.4,L(x1)-.2),(61.4,L(61)+.8)]
    lo=[(x0+.8,L(x0)+.2),(60.4,L(60)+.6),(x1-.8,L(x1)),(66.8,L(67)+2.8*a+.4),(61.8,L(61)+4.3*a+.3),(56.8,L(57)+3.5*a+.2)]
    if g:
        inn=shape([(x0+1,L(x0)),(57,L(57)-.6),(62,L(62)-.8),(67,L(67)-.6),(x1-1,L(x1)),(67,L(67)+g*.9),(61,L(61)+g),(56,L(56)+g*.85)])>=.5
        p.put(shape([(x,yy+g*.95) for x,yy in lo]),(LIP,1)); p.put(shape(up),(LIP,0)); p.put(shape([(x0,L(x0)),(57,L(57)-1.2),(62,L(62)-1.4),(67,L(67)-1.2),(x1,L(x1)),(67.4,L(67)+g+.8),(61,L(61)+g+1.2),(55.4,L(56)+g+.6)]),R[0]); p.put(inn,(FIX,4))
        if d.get('teeth'): p.put(inn,(FIX,5)); p.put(inn&((XX%3)==0),(FIX,6)); p.put(inn&(np.abs(PY-(y+c*((PX-61)/9.5)**2+g*.5))<.5)&(k!='clench' or True),(FIX,6))
        else: p.put(inn&(PY<y+1),(FIX,5))
        p.put(thin([(56,L(57)+g+4.6*a+1),(61.4,L(61)+g+5*a+1),(66,L(67)+g+3.4*a+1)]),R[2]); return p
    p.put(shape(up),(LIP,0)); p.put(shape(lo),(LIP,1))
    p.put(thin([(x0-.6,L(x0)-.4),(55.4,L(55.4)+.1),(58.9,L(59)-.3),(60.8,L(61)+.5),(63.4,L(63)-.2),(67.4,L(67.4)),(x1+.4,L(x1)-.8)]),R[0])
    p.put(thin([(57,L(57)+2.2),(60.2,L(60)+2.4)]),(LIP,2)); p.put(thin([(55.9,L(56)+3.7*a+1),(61.4,L(61)+4.5*a+1),(66.4,L(66)+3.2*a+1)]),R[1] if fem else R[2])
    p.put((XX==int(x1+1.4))&(YY==int(L(x1)-1)),R[1]); return p
def tusks():
    p=Pic()
    for x,s in ((53.4,1.),(68.6,1.15)):
        q=[(x-1.7*s,98),(x-1.5*s,94),(x-.2,89.4-s),(x+1.5*s,93.6),(x+1.9*s,98)]; m=shape(q)>=.5; p.put(m,(FIX,5)); p.put(m&(PX>x+.4),(FIX,6)); edge(p,m.astype(np.float32))
    return p

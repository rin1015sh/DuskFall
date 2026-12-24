from ink import *
def tr(p,f): return [f(x,y) for x,y in p]
class Face:
    """3/4 얼굴(화면 왼쪽을 봄). g: jaw 턱 너비, chin 턱 끝 너비, len 턱 길이, brow 눈썹뼈, lip 입술, nose 코, eye 눈 뜬 정도"""
    def __init__(s,skin,iris='#5a7a9a',brow='#3a2618',fem=False,jaw=0,chin=0,length=0,nose=1.,lip=None,eye=1.,browt=0,lash=False,neck=0,arch=None):
        s.arch=arch if arch is not None else (1.2 if fem else 0)
        s.r=ramp(skin,'skin'); s.skin=hx(skin); s.iris=hx(iris); s.brow=ramp(brow,'hair'); s.fem=fem; s.jaw=jaw; s.chin=chin; s.length=length; s.nose=nose; s.lip=lip if lip is not None else (1. if fem else .6); s.eye=eye; s.browt=browt; s.lash=lash or fem; s.neck=neck
        j,c,l=jaw,chin,length
        s.contour=[(45,48),(42.2,56),(41.8,61.5),(43.4,68),(42.4,76),(43.6-j*.3,85),(46.4-j*.5,94+l*.4),(52-c*.6,103+l*.8),(60.5-c*.5,110+l),(67,112.2+l),(74+c*.6,110.8+l),(83+j*.7,105.5+l*.7),(92+j,97.5+l*.4),(98+j*.8,88),(101,77),(102,64),(100,50),(94,39),(80,31),(63,31),(52,37)]
    def neck_and_skin(s,p):
        r=s.r; n=s.neck; OFF[1]=-7
        nk=[(66-n*.4,102),(64-n*.7,114),(61-n,125),(54-n,134),(60,150),(100,152),(122+n,140),(108+n,127),(101+n,116),(100+n*.9,100),(99+n*.5,84),(80,90)]
        m=shape(nk); f=np.full((H,W),3.0)
        sh=shape([(58-n,98),(62-n,120),(71,126),(84,124),(97,117),(112+n,110),(114+n,80),(80,86)])
        f-=1.5*(blur(sh,1.6)>.5+.2*stripes(1,1.0,2)); 
        side=shape([(92,96),(90,112),(94,128),(112,142),(130,140),(112,120),(108,90)]); f-=1.0*(blur(side,2)>.5+.22*stripes(1,.0,2))
        p.tone(m,f,r)
        # 목 힘줄·쇄골
        p.put(thin([(92,104),(86,118),(77,131)]),r[1]); p.put(thin([(76,133),(68,131),(60,133)]),r[1]); p.put(thin([(80,133),(92,130),(108,131)]),r[1])
        p.put(thin([(66-n*.4,111),(64-n*.7,117),(61-n,126),(55-n,133)]),r[0])
        OFF[1]=0; return m
    def ear(s,p,point=False):
        r=s.r
        if point:
            o=[(98,72),(101,64),(107,60),(117,50),(128,41),(125,55),(118,68),(110,78),(103,84),(98,82)]
            m=shape(o); f=np.full((H,W),3.0); inn=shape([(103,72),(108,65),(117,55),(123,48),(119,60),(112,70),(105,77)])
            f-=1.2*(blur(inn,.8)>.5); p.tone(m,f,r); s.edge(p,m,2)
            p.put(thin([(103,77),(106,68),(114,58),(122,49)]),r[1]); p.put(thin([(100,68),(106,62),(115,53),(125,44)]),r[4]); return m
        o=[(98,70),(100,63.5),(105,61.5),(109.5,64),(110,71),(107,79),(103,85.5),(99,85)]
        m=shape(o); f=np.full((H,W),2.7); p.tone(m,f,r); s.edge(p,m,2)
        p.put(thin([(101,69),(104,65),(107,66),(107,71),(104,77)]),r[1]); p.put(thin([(102,73),(104,71),(104,75),(102,79)]),r[0]); p.put(thin([(102,63.5),(106,63)]),r[4]); return m
    def edge(s,p,m,k=2):
        m=m>=.5; q=np.zeros_like(m); q[1:]|=~m[:-1]; q[:-1]|=~m[1:]; q[:,1:]|=~m[:,:-1]; q[:,:-1]|=~m[:,1:]
        p.put(m&q,s.r[0])
    def head(s,p):
        r=s.r; m=shape(s.contour); s.mask=m>=.5; f=np.full((H,W),3.0)
        l,j,c=s.length,s.jaw,s.chin
        # 옆면 그늘(관자놀이 → 턱선): 경계는 빗금
        side=shape([(97,40),(94,56),(96,70),(94,80),(88,90),(80,99+l*.6),(71,107+l),(64,113+l),(80,116+l),(106,100),(110,60)])
        f-=1.0*(blur(side,1.7)>.5+.26*stripes(1,0,2))
        deep=shape([(102,66),(101,78),(96+j,87),(90+j,96+l*.4),(81,104+l*.7),(72,110+l),(80,114+l),(106,98),(110,60)]); f-=1.0*(blur(deep,1.2)>.55+.2*stripes(1,0,2))
        # 눈구멍 안쪽·코 옆·코 밑·아랫입술 밑
        for q,k,sm in ([(62,62),(66.5,61),(68.5,66),(66,70),(63.5,72)],1,.8),([(63.5,72),(66,76),(66,82),(63.5,80)],1,.7),([(57,60),(59,62),(58.5,68),(57,70),(56.5,64)],1,.6),([(58,88.5),(65,88),(64,91),(59,91)],1,.6),([(55,102+l*.5),(65,101.5+l*.5),(63,104+l*.5),(57,104+l*.5)],1,.7):
            f-=k*(blur(shape(q),sm)>.45)
        if not s.fem:  # 볼 아래 살짝 꺼진 면
            f-=1.0*((blur(shape([(87,84),(92,82),(90,91),(82,99),(80,96)]),1.4)>.5+.34*stripes(1,0,2)))*(f>2.5)
        # 빛: 이마·콧등·광대·턱 — 작은 조각만
        for q in ([(50,49),(58,45),(63,46),(56,50),(50,53)],[(58,106.5+l),(66,106+l),(64,108.5+l),(60,109+l)]):
            f+=1.0*(blur(shape(q),1.1)>.5+.2*stripes(0,1,2))*(f>2.5)
        p.tone(m,f,r); s.f=f
        # 윤곽: 먼 쪽 1도트, 그늘 쪽 턱선은 굵게
        s.edge(p,m); p.put((stroke_cov([(100,82),(95+j,93),(86+j*.7,103+l*.6),(75+c*.5,110.6+l),(66,112+l)],1.,1.,2.4)>=.5)&s.mask,r[0])
    def eyes(s,p):
        r=s.r; e=s.eye; ink=r[0]
        wht=mix((.86,.84,.80),s.skin,.12)
        def one(up,lo,ic,rx,ry,near):
            pol=np.vstack([crv(up),crv(lo)[::-1]]); m=cov(pol)>=.5
            p.put(m,wht)
            top=np.zeros_like(m); top[1:]=m[1:]&~m[:-1]; p.put(top,wht*.6)
            d=((PX-ic[0])/rx)**2+((PY-ic[1])/ry)**2; ir=(d<=1)&m
            p.put(ir,s.iris*.62); p.put(ir&(PY>ic[1]+.2),np.clip(s.iris*1.25+.05,0,1)); p.put(ir&(d>.62),s.iris*.4)
            p.put((((PX-ic[0])/(rx*.42))**2+((PY-ic[1])/(ry*.46))**2<=1)&m,(.04,.03,.05))
            hx_=int(ic[0]-1.3); hy=int(ic[1]-1.6); 
            for q in ((hx_,hy),(hx_+1,hy)):
                if m[q[1],q[0]]: p.put((XX==q[0])&(YY==q[1]),(1,1,1))
            return m
        dy=(1-e)*2.2+1.0; b0=-.9 if s.fem else -.2
        nu=[(68.6,70.4),(71.5,66.9+dy),(76,65+dy),(81,66+dy),(85.4,69.4)]; nl=[(68.6,70.8),(72,72.3),(77,72.6),(82,71.4),(85.4,69.8)]
        fu=[(46.6,68.8),(49,66+dy),(52.4,65.2+dy),(55.6,67+dy),(57.6,70.2)]; fl=[(46.6,69.2),(49,71.6),(53,72.6),(57.6,70.8)]
        one(nu,nl,(75.6,68.9+dy*.15),3.6,3.9,True); one(fu,fl,(51,68.9+dy*.15),2.9,3.8,False)
        # 윗눈꺼풀(굵은 먹), 쌍꺼풀, 아래 눈꺼풀
        p.put(stroke_cov([(67.8,71)]+[(x,y-.6) for x,y in nu[1:4]]+[(86.8 if s.lash else 85.6,68.6)],1.,1.3,2.9),ink)
        p.put(stroke_cov([(46,68.6)]+[(x,y-.5) for x,y in fu[1:4]]+[(58,71)],1.2,.9,2.5),ink)
        if s.lash: p.put(thin([(85,67.5),(87.4,65.4)]),ink); p.put(thin([(46.4,67.4),(45,65.8)]),ink)
        p.put(thin([(69.5,65+dy*.6),(74,62.4+dy*.6),(80,62.6+dy*.6),(85.4,65.8+dy*.4)]),r[1]); p.put(thin([(47.6,64+dy*.6),(51.6,62.6+dy*.6),(56,64.4+dy*.6)]),r[1])
        p.put(thin([(71,73),(76,74),(81,73),(84.6,71)]),r[1]); p.put(thin([(48.4,72),(52,73),(55.6,72.4)]),r[1])
        p.put(thin([(72.6,75.6),(76,76.4)]),r[2])
        p.put((XX==69)&(YY==70),mix(s.skin,(.75,.3,.28),.5))
        # 눈썹: 결 있는 붓 자국
        b=s.browt+b0; w=2.3 if s.fem else 3.6
        a=s.arch; nb=[(66.4,62.4+b),(71,60.6+b*.6-a*.4),(78,58.6-a),(84,58.8-a),(89,62)]; fb=[(59,62.2+b),(56,60.6+b*.6-a*.4),(51,58.8-a),(47,59.4-a),(43.8,61.8)]
        for q in (nb,fb):
            m=stroke_cov(q,w*.8,.7,w*1.25)>=.5; p.put(m,s.brow[1]); p.put(m&(((XX+YY)%3)<1),s.brow[2])
            t=np.zeros_like(m); t[:-1]=m[1:]&~m[:-1]
            p.put(m&~np.roll(m,1,0),s.brow[2 if not s.fem else 2])
    def nose_mouth(s,p):
        r=s.r; k=s.nose; l=s.length*.4
        # 코: 끝을 감싸는 선, 콧구멍, 콧방울
        p.put(thin([(56.2-k*.6,78),(54.4-k*.8,82.6),(54.8-k*.6,85.6),(57.4,87.6),(60,87)]),r[1]); p.put(thin([(55-k*.6,85.6),(57.4,87.8),(59.6,87.6)]),r[0])
        p.put(cov(crv([(60.8,86.2),(63,85),(64.6,86.4),(62.8,87.8)],True)),r[0])
        p.put(thin([(65.4+k*.6,81.2),(67.4+k*.8,84),(66.6+k*.6,87)]),r[1]); p.put(thin([(66+k*.6,87.4),(64.4,88.4)]),r[1])
        p.put(thin([(59.4,72),(59,76),(58-k*.5,81)]),r[4]); p.put((XX>=57-k)&(XX<=58-k)&(YY==82),r[5]); p.put((XX==58-round(k))&(YY==83),r[5])
        # 인중
        p.put(thin([(59.4,90.4),(59,92)]),r[2])
        # 입
        a=s.lip; y=96+l
        lc=mix(s.skin*.82,(.62,.2,.2),.42 if s.fem else .22); ld=mix(s.skin*.56,(.42,.1,.12),.45); lh=mix(s.skin*1.1,(1,.72,.66),.45)
        up=[(52,y),(55.4,y-1.8*a-.6),(58.8,y-2.9*a-.6),(60.6,y-2.1*a-.6),(62.8,y-2.9*a-.6),(66.8,y-1.6*a-.4),(70.4,y-.2),(61.4,y+.8)]
        lo=[(52.8,y+.2),(60.4,y+.6),(69.8,y),(66.8,y+2.8*a+.4),(61.8,y+4.3*a+.3),(56.8,y+3.5*a+.2)]
        if a>.3: p.put(shape(up),ld); p.put(shape(lo),lc)
        p.put(thin([(51.4,y-.4),(55.4,y+.1),(58.9,y-.3),(60.8,y+.5),(63.4,y-.2),(67.4,y),(71,y-.8)]),r[0])
        if a>.3:
            p.put(thin([(57,y+2.2),(60.2,y+2.4)]),lh)
            p.put(thin([(55.9,y+3.7*a+1),(61.4,y+4.5*a+1),(66.4,y+3.2*a+1)]),r[1] if s.fem else r[2])
        p.put((XX==72)&(YY==int(y-1)),r[1]); p.put((XX==50)&(YY==int(y-1)),r[1])
    def cast(s,p,hairmask,dx=2,dy=4):
        """머리카락이 살에 떨구는 그늘"""
        m=np.roll(np.roll(hairmask,dy,0),dx,1)&s.mask
        q=m&((np.roll(np.roll(hairmask,dy-1,0),dx,1))|(stripes(1,0,2)>0)); p.shade(q,s.r,-1)
    def paint(s,p,ear=None):
        s.nk=s.neck_and_skin(p)
    def front(s,p):
        s.head(p); s.eyes(p); s.nose_mouth(p)
def view(pics,path,sc=5,bg=(.17,.17,.19)):
    o=np.zeros((H*sc,(W*sc+8)*len(pics)-8,3))+.08
    for i,p in enumerate(pics):
        im=np.zeros((H,W,3))+np.array(bg); im[p.a]=p.rgb[p.a]
        o[:, i*(W*sc+8):i*(W*sc+8)+W*sc]=np.kron(im,np.ones((sc,sc,1)))
    Image.fromarray((o*255).astype(np.uint8)).save(path)

"""초상 도화지: 144x168도트. 화소마다 색이 아니라 (색 자리, 명암 단)을 적는다 — 게임(scenes/ui/portrait/ink.gd)이 고른 색을 입힌다.
덮인 비율로 자른 또렷한 덩어리 + 빗금 경계 + 먹선. 색 자리·단 뜻은 SLOTS."""
import numpy as np, math, random
from PIL import Image, ImageDraw, ImageFilter
W,H=144,168
SS=6
YY,XX=np.mgrid[0:H,0:W].astype(np.float32); PX=XX+.5; PY=YY+.5
OFF=[0,0]
KX=[1.0]  # 몸 너비 배수(가운데 72)
def crv(p,closed=False,n=14):
    p=np.array(p,float)+OFF; p[:,0]=72+(p[:,0]-72)*KX[0]
    if len(p)==2: return np.linspace(p[0],p[1],n)
    q=np.vstack([p[-1],p,p[0],p[1]]) if closed else np.vstack([2*p[0]-p[1],p,2*p[-1]-p[-2]])
    out=[]; m=len(p) if closed else len(p)-1
    t=np.linspace(0,1,n,endpoint=False)[:,None]
    for i in range(m):
        a,b,c,d=q[i],q[i+1],q[i+2],q[i+3]
        out.append(.5*((2*b)+(-a+c)*t+(2*a-5*b+4*c-d)*t*t+(-a+3*b-3*c+d)*t**3))
    r=np.vstack(out)
    return r if closed else np.vstack([r,p[-1]])
def cov(poly):
    im=Image.new('L',(W*SS,H*SS)); ImageDraw.Draw(im).polygon([(x*SS,y*SS) for x,y in poly],fill=255)
    return np.asarray(im.resize((W,H),Image.BOX),np.float32)/255
def shape(p,smooth=True): return cov(crv(p,True) if smooth else p)
def blur(m,s): return np.asarray(Image.fromarray((np.clip(m,0,1)*255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(s)),np.float32)/255
def stripes(dx,dy,per=2.0): return np.where(((XX*dx+YY*dy)%per)<per/2,1.0,-1.0)
def stroke_cov(p,w0,w1=None,wm=None,n=14):
    """폭이 바뀌는 붓 선"""
    w1=w0 if w1 is None else w1; wm=max(w0,w1) if wm is None else wm
    c=crv(p,False,n); im=Image.new('L',(W*SS,H*SS)); d=ImageDraw.Draw(im); m=len(c)-1
    for i in range(m+1):
        t=i/m; w=(w0*(1-t)**2+2*wm*t*(1-t)*1.0+w1*t*t) if True else 0
        r=w*SS/2; x,y=c[i]*SS
        d.ellipse([x-r,y-r,x+r,y+r],fill=255)
        if i:
            x0,y0=c[i-1]*SS; d.line([x0,y0,x,y],fill=255,width=max(1,int(2*r)))
    return np.asarray(im.resize((W,H),Image.BOX),np.float32)/255
def thin(p,n=40):
    """1도트 선(모서리 겹침 없음)"""
    c=crv(p,False,n); pts=[]
    for x,y in c:
        q=(int(math.floor(x)),int(math.floor(y)))
        if not pts or pts[-1]!=q: pts.append(q)
    i=1
    while i<len(pts)-1:
        a,b,c2=pts[i-1],pts[i],pts[i+1]
        if (a[0]==b[0] or a[1]==b[1]) and (c2[0]==b[0] or c2[1]==b[1]) and a[0]!=c2[0] and a[1]!=c2[1]: pts.pop(i)
        else: i+=1
    m=np.zeros((H,W),bool)
    for x,y in pts:
        if 0<=x<W and 0<=y<H: m[y,x]=True
    return m
SLOTS=['fix','skin','hair','brow','eye','lip','tunic','acc','acc2','armor','trim','strap','horn','hat','hatacc','cloak','mark','belly','fur','leaf','clear']
FIX,SKIN,HAIR,BROW,EYE,LIP,TUNIC,ACC,ACC2,ARMOR,TRIM,STRAP,HORN,HAT,HATACC,CLOAK,MARK,BELLY,FUR,LEAF,CLEAR=range(21)
# fix: 0 먹 1 흰빛 2 흰자 3 흰자 그늘 4 입안 5 이 6 이 그늘 | eye: 0 테 1 짙은 눈동자 2 밝은 눈동자 3 빛 | lip: 0 윗입술 1 아랫입술 2 빛 3 눈구석 분홍
class Ramp:
    def __init__(s,slot): s.slot=slot
    def __getitem__(s,k): return (s.slot,k)
class Pic:
    def __init__(s): s.slot=np.zeros((H,W),np.uint8); s.step=np.zeros((H,W),np.uint8); s.a=np.zeros((H,W),bool)
    def put(s,m,c):
        m=m if m.dtype==bool else m>=.5
        s.slot[m]=c[0]; s.step[m]=c[1]; s.a|=m
    def tone(s,m,field,r):
        m=m if m.dtype==bool else m>=.5
        k=np.clip(np.floor(np.broadcast_to(field,(H,W))+.5),0,6).astype(np.uint8)
        s.slot[m]=r.slot; s.step[m]=k[m]; s.a|=m
    def shade(s,m,slot=SKIN,n=1):
        m=(m if m.dtype==bool else m>=.5)&s.a&(s.slot==slot)&(s.step>0)
        s.step[m]=np.maximum(1,np.where(s.step[m]==6,3,s.step[m].astype(int))-n)
def lock(pic,pts,w,r,seed=0,ring=.35,bias=0.,t0=.35,t1=.02,edge=(1,1),light=-1,streak=1.,k=None,rw=.12):
    """머리 다발: 길이 방향 가닥 줄 + 빛 띠 + 가장자리 먹선. light -1 = 진행 방향 왼쪽이 밝음"""
    c=crv(pts,False,16); n=len(c); T=np.linspace(0,1,n)
    d=np.gradient(c,axis=0); L=np.hypot(d[:,0],d[:,1])+1e-6; tx,ty=d[:,0]/L,d[:,1]/L
    x0,x1=int(max(0,c[:,0].min()-w)),int(min(W,c[:,0].max()+w+2)); y0,y1=int(max(0,c[:,1].min()-w)),int(min(H,c[:,1].max()+w+2))
    if x1<=x0 or y1<=y0: return
    gx=PX[y0:y1,x0:x1][...,None]; gy=PY[y0:y1,x0:x1][...,None]
    D=(gx-c[:,0])**2+(gy-c[:,1])**2; i=D.argmin(2)
    t=T[i]; u=((gx[...,0]-c[i,0])*-ty[i]+(gy[...,0]-c[i,1])*tx[i])
    along=((gx[...,0]-c[i,0])*tx[i]+(gy[...,0]-c[i,1])*ty[i])
    prof=np.minimum(1,(t0+(1-t0)*np.minimum(1,t/.25)))*np.where(t<.45,1,(t1+(1-t1)*np.sqrt(np.clip((1-t)/.55,0,1))))
    hw=np.maximum(w/2*prof,.55); v=u/hw
    m=(np.abs(v)<=1)&(np.abs(along)<1.2)
    rnd=random.Random(seed*7919+13); K=k or max(2,int(round(w/1.6)))
    off=np.array([rnd.uniform(-.75,.75) for _ in range(K)]); ro=np.array([rnd.uniform(-.13,.13) for _ in range(K)]); rl=np.array([rnd.uniform(.6,1.3) for _ in range(K)])
    s=np.clip(((v+1)/2*K).astype(int),0,K-1)
    f=3.0+bias+light*v*.75+off[s]*streak
    rr=np.abs(t-ring-ro[s])/(rw*rl[s]); f+=1.7*np.clip(1-rr,0,1)
    f-=1.3*np.clip((t-.62)/.38,0,1)*.8; f-=.9*np.clip(1-t/.12,0,1)
    e=(1-np.abs(v))*hw
    side=np.where(v*light>0,edge[0],edge[1])
    f=np.clip(f,1,5); f=np.where((e<.95)&(side>0)&(hw>1.0),np.where(v*light>0,1,0),f)
    M=np.zeros((H,W),bool); F=np.zeros((H,W)); M[y0:y1,x0:x1]=m; F[y0:y1,x0:x1]=f
    pic.tone(M,F,r); return M
def fan(pic,A,B,n,w,r,seed=0,order=None,jit=1.2,ring=.35,rj=.05,**kw):
    """두 길잡이 가닥 사이를 다발 n개로 채운다"""
    N_=max(len(A),len(B),5)
    def rs(q):
        c=crv(q,False,20)-np.array(OFF); return c[np.linspace(0,len(c)-1,N_).round().astype(int)]
    A=rs(A);B=rs(B); rnd=random.Random(seed)
    ks=list(range(n)); 
    if order=='rev': ks=ks[::-1]
    elif order=='mix': rnd.shuffle(ks)
    M=np.zeros((H,W),bool)
    for i in ks:
        t=i/max(1,n-1); p=A*(1-t)+B*t
        p=p+np.array([[rnd.uniform(-jit,jit)*(.2+.8*j/len(p)),rnd.uniform(-jit,jit)*(.2+.8*j/len(p))] for j in range(len(p))])
        m=lock(pic,p,w*rnd.uniform(.8,1.25),r,seed*100+i,ring+rnd.uniform(-rj,rj),**kw)
        if m is not None: M|=m
    return M

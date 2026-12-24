from ink import *
def cloth(p,poly,col,folds=(),kind='cloth',base=3.0,line=True,shades=(),lights=()):
    r=ramp(col,kind); m=shape(poly); f=np.full((H,W),base)
    for q,k in shades: f-=k*(blur(shape(q),1.6)>.5+.25*stripes(1,1,2))
    for q,k in lights: f+=k*(blur(shape(q),1.4)>.5+.25*stripes(1,-1,2))
    p.tone(m,f,r)
    M=m>=.5
    for i,(pts,w) in enumerate(folds):  # 주름: 그늘 골 + 옆에 빛 마루
        q=stroke_cov(pts,w*.4,.5,w); p.put((q>=.5)&M,r[1]); 
        q2=stroke_cov([(x+w*.7+.6,y+.4) for x,y in pts],w*.4,.5,w*.9); p.put((q2>=.5)&M&~(q>=.5),r[2])
        q3=stroke_cov([(x-w*.7-.8,y-.5) for x,y in pts],.5,.5,1.4); p.put((q3>=.5)&M&~(q>=.5),r[4])
        p.put(thin(pts)&M,r[0])
    if line: outline(p,M,r[0])
    return M
def outline(p,M,c,thick=False):
    q=np.zeros_like(M); q[1:]|=~M[:-1]; q[:-1]|=~M[1:]; q[:,1:]|=~M[:,:-1]; q[:,:-1]|=~M[:,1:]
    q[-1]=False
    p.put(M&q,c)
def dome(p,c,rx,ry,col,kind='metal',rot=0.,rim=2.2,clip=None):
    """둥근 쇠·가죽 판: 띠 모양 반사"""
    r=ramp(col,kind); ca,sa=math.cos(rot),math.sin(rot)
    c=(c[0]+OFF[0],c[1]+OFF[1])
    x=((PX-c[0])*ca+(PY-c[1])*sa)/rx; y=(-(PX-c[0])*sa+(PY-c[1])*ca)/ry
    d=x*x+y*y; m=d<=1
    if clip is not None: m&=clip
    z=np.sqrt(np.clip(1-d,0,1)); nx,ny=x*ca-y*sa,x*sa+y*ca
    L=nx*-.52+ny*-.56+z*.65
    f=1.3+3.0*np.clip(L,0,1)
    if kind=='metal': f+=1.3*(np.abs(L-.88)<.05)-.8*(np.abs(L-.58)<.06); f=np.where((L<.16)&(L>.02),6,f)
    p.tone(m,np.clip(f,1,6),r)
    if rim:
        q=(d>(1-rim/min(rx,ry))**2)&m; p.tone(q,np.clip(2.2+2.6*L,1,5),r); e=(np.abs(np.sqrt(d)-(1-rim/min(rx,ry)))*min(rx,ry)<.55)&m; p.put(e,r[0])
    outline(p,m,r[0]); return m,r
def rivet(p,x,y,r):
    y+=OFF[1]
    for dx in (0,1):
        for dy in (0,1): p.put((XX==x+dx)&(YY==y+dy),r[4 if dx+dy==0 else 2])
    p.put((XX==x+1)&(YY==y+2),r[0]); p.put((XX==x+2)&(YY==y+1),r[0])
def band(p,pts,w,col,kind='leather',stitch=True):
    m=stroke_cov(pts,w)>=.5; r=ramp(col,kind); i=stroke_cov(pts,w-2.4)>=.5
    hi=stroke_cov([(x-w*.22,y-w*.22) for x,y in pts],w*.28)>=.5
    f=np.full((H,W),3.0); p.tone(m,f,r); p.put(m&~i,r[1]); p.put(hi&i,r[4]); lo=stroke_cov([(x+w*.27,y+w*.27) for x,y in pts],w*.3)>=.5; p.put(lo&i&(stripes(1,0,2)>0),r[2]); outline(p,m,r[0])
    return m
def brooch(p,x,y,R,col,gem=None):
    m,r=dome(p,(x,y),R,R,col,'metal',0,1.8)
    if gem:
        g,rg=dome(p,(x,y),R-2.6,R-2.6,gem,'metal',0,0)
        q=lambda pts:p.put(thin(pts)&g,rg[5])
        q([(x-1.5,y+2),(x+.5,y-2.5),(x+2,y+2)]); 
    return m
def collar_fold(p,pts,w,r,seed,**k): lock(p,pts,w,r,seed,streak=.22,k=max(3,int(w/2)),t0=.3,t1=.35,ring=.4,rw=.25,**k)

def pauldron(p,x,y,s,col,r=1.,trim=None,n=3):
    """겹친 쇠판 어깨: 위 판이 아래 판을 덮는다. s = 1 오른쪽(가까운 쪽), -1 왼쪽"""
    R=ramp(col,'metal'); T=ramp(trim or col,'metal')
    for i in range(n-1,-1,-1):
        dx=s*i*5.0*r; dy=i*9.5*r; w=(25+i*2.2)*r; h=(15-i*.5)*r
        a=[(x+dx-w*.95*(1 if s>0 else .9),y+dy+h*.85),(x+dx-w*.72,y+dy-h*.25),(x+dx-w*.1,y+dy-h*.95),(x+dx+w*.55,y+dy-h*.55),(x+dx+w*.98,y+dy+h*.45),(x+dx+w*.86,y+dy+h*1.25),(x+dx+w*.2,y+dy+h*.62),(x+dx-w*.45,y+dy+h*.72)]
        m=shape(a)>=.5; u=(PX-(x+dx))/w; v=(PY-(y+dy+OFF[1]))/h
        L=.78-.62*(u+.38)**2-.33*(v+.25); f=1.1+3.1*np.clip(L,0,1)
        f+=1.2*(np.abs(u+.42-.12*v)<.055)-.7*(np.abs(u-.12)<.09); f=np.where((u>.62)&(u<.76),6,f)
        p.tone(m,np.clip(f,1,6),R)
        # 아래 테(금테·굵은 단)
        low=np.zeros_like(m); k=max(2,int(2.6*r)); low[:-k]=m[:-k]&~m[k:]; low&=(v>.1)
        p.tone(low,np.clip(f+.4,1,5),T); up=np.zeros_like(m); up[:-1]=low[1:]&~low[:-1]; p.put(up&m,R[0]); outline(p,m,R[0])
        for q in (-.62,.7): rivet(p,int(x+dx+w*q),int(y+dy+h*.35),R)

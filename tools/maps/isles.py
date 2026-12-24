"""떠 있는 땅 만들기: 여러모꼴을 칸으로 굽고 가장자리를 흔들어 글자 지도(rows)로. 빈칸 = 허공(void)."""
import math
def _h(x,y,s=0): 
    v=math.sin(x*12.9898+y*78.233+s*37.7)*43758.5453; return v-math.floor(v)
def _n(x,y,s=0):
    i,j=math.floor(x),math.floor(y); f,g=x-i,y-j; f=f*f*(3-2*f); g=g*g*(3-2*g)
    a=_h(i,j,s)*(1-f)+_h(i+1,j,s)*f; b=_h(i,j+1,s)*(1-f)+_h(i+1,j+1,s)*f; return a*(1-g)+b*g
def inside(p,pts):
    x,y=p; r=False; n=len(pts)
    for i in range(n):
        (x0,y0),(x1,y1)=pts[i],pts[(i+1)%n]
        if (y0>y)!=(y1>y) and x<(x1-x0)*(y-y0)/(y1-y0)+x0: r=not r
    return r
class Sky:
    def __init__(s,w,h): s.w,s.h=w,h; s.g=[[' ']*w for _ in range(h)]
    def blob(s,cx,cy,rx,ry,ch,seed=0,rough=0.28):
        """둥근 섬: 반지름이 방향마다 흔들린다"""
        for y in range(s.h):
            for x in range(s.w):
                dx,dy=(x+.5-cx)/rx,(y+.5-cy)/ry; a=math.atan2(dy,dx); k=1+rough*(_n(math.cos(a)*1.7+9,math.sin(a)*1.7+9,seed)-.5)*2
                if dx*dx+dy*dy<=k*k: s.g[y][x]=ch
    def poly(s,pts,ch,seed=0,rough=1.2):
        """여러모꼴 섬: 가장자리를 rough칸까지 흔든다"""
        for y in range(s.h):
            for x in range(s.w):
                ox=(_n(x*.35,y*.35,seed)-.5)*2*rough; oy=(_n(x*.35+7,y*.35+3,seed)-.5)*2*rough
                if inside((x+.5+ox,y+.5+oy),pts): s.g[y][x]=ch
    def path(s,pts,w,ch,only_void=True):
        """섬 사이 디딤돌 길(폭 w칸)"""
        for (x0,y0),(x1,y1) in zip(pts,pts[1:]):
            n=int(max(abs(x1-x0),abs(y1-y0))*3)+1
            for i in range(n+1):
                cx=x0+(x1-x0)*i/n; cy=y0+(y1-y0)*i/n
                for yy in range(int(cy-w/2+.5),int(cy-w/2+.5)+w):
                    for xx in range(int(cx-w/2+.5),int(cx-w/2+.5)+w):
                        if 0<=xx<s.w and 0<=yy<s.h and (not only_void or s.g[yy][xx]==' '): s.g[yy][xx]=ch
    def put(s,x,y,ch): s.g[y][x]=ch
    def rows(s): return [''.join(r) for r in s.g]
    def show(s): print('\n'.join('%2d %s'%(i,''.join(r)) for i,r in enumerate(s.g)))

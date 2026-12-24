"""네모가 아닌 층 도면(2026-12-24 스테이지 개별화): 꼴 하나에서 칸 글자와 그림 꼴("shape")을 같이 만든다.
 규칙 칸(# 벽 · . 바닥 · 빈칸 = 집 밖)과 휜 벽 그림(scenes/battle/building_shape.gd)이 늘 맞는다."""
import math
HT=0.27; WALL=HT*2
def _in(p,poly):
    x,y=p; c=False; n=len(poly)
    for i in range(n):
        (x0,y0),(x1,y1)=poly[i],poly[(i+1)%n]
        if (y0>y)!=(y1>y) and x<(x1-x0)*(y-y0)/(y1-y0)+x0: c=not c
    return c
def _dist(p,poly):
    b=9e9; n=len(poly)
    for i in range(n):
        (x0,y0),(x1,y1)=poly[i],poly[(i+1)%n]; dx,dy=x1-x0,y1-y0
        t=max(0,min(1,((p[0]-x0)*dx+(p[1]-y0)*dy)/(dx*dx+dy*dy)))
        b=min(b,math.hypot(p[0]-x0-t*dx,p[1]-y0-t*dy))
    return b
class Plan:
    """Plan.round(23) · Plan.octagon(17, 15) · Plan.poly(w, h, 점들) — 점은 바깥 벽면(칸)"""
    def __init__(s,w,h,poly,shape,slack=0.2):
        s.w,s.h,s.poly,s.shape=w,h,poly,shape
        ok=[[_in((x+.5,y+.5),poly) and _dist((x+.5,y+.5),poly)>=WALL+slack for x in range(w)] for y in range(h)]
        s.g=[[' ']*w for _ in range(h)]
        for y in range(h):
            for x in range(w):
                if ok[y][x]: s.g[y][x]='.'
                elif any(0<=x+a<w and 0<=y+b<h and ok[y+b][x+a] for a in(-1,0,1) for b in(-1,0,1)): s.g[y][x]='#'
        s.base=[r[:] for r in s.g]
    @staticmethod
    def round(d,ry=None):
        h=ry or d; rx,rz=d/2-0.23,h/2-0.23
        poly=[(d/2+math.sin(2*math.pi*(i+.5)/64)*rx,h/2-math.cos(2*math.pi*(i+.5)/64)*rz) for i in range(64)]
        return Plan(d,h,poly,{"type":"round","at":[d/2,h/2],"rx":round(rx,3),"rz":round(rz,3)})
    @staticmethod
    def polyg(w,h,pts,slack=0.2):
        return Plan(w,h,[tuple(p) for p in pts],{"type":"poly","points":[list(p) for p in pts]},slack)
    @staticmethod
    def octagon(w,h,cut=None):
        c=cut or min(w,h)*0.293; a=0.23
        return Plan.polyg(w,h,[(c,a),(w-c,a),(w-a,c),(w-a,h-c),(w-c,h-a),(c,h-a),(a,h-c),(a,c)])
    def line(s,x0,y0,x1,y1,c='#'):
        """안쪽 바닥 칸에만 긋는다(집 밖·바깥벽은 그대로)"""
        for x in range(x0,x1+1):
            for y in range(y0,y1+1):
                if s.base[y][x]=='.': s.g[y][x]=c
        return s
    def put(s,x,y,c):
        assert s.base[y][x]=='.' or c=='.',('둘레 밖',x,y,s.base[y][x]); s.g[y][x]=c; return s
    def well(s,cx,cy,r):
        """가운데가 뚫린 층: 구멍에 걸치는 칸을 O로"""
        for y in range(s.h):
            for x in range(s.w):
                if s.g[y][x]=='.' and math.hypot(x+.5-cx,y+.5-cy)<r+0.35: s.g[y][x]='O'
        return s
    def rows(s): return [''.join(r) for r in s.g]
    def show(s,t=''):
        print(t); print('   '+''.join(str(x%10) for x in range(s.w)))
        for y,r in enumerate(s.g): print('%2d '%y+''.join(r))

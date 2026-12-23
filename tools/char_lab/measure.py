#!/usr/bin/env python3
"""시안 수치: python3 tools/char_lab/measure.py <char_lab 폴더> — 외톨이 도트·색 수·바닥과의 밝기 차·실루엣 겹침(가장 닮은 시안)·배경 도트 크기와의 비."""
import sys
from PIL import Image
import numpy as np
D=sys.argv[1]; IDS=[f'{i:02d}' for i in range(12)]
GROUND=[(58,60,52),(66,92,46),(112,92,58)]  # 광장 돌·풀·흙(화면에서 잰 가운데 색)
lum=lambda c:(np.asarray(c,float)@[.299,.587,.114])/255
def load(n):
    a=np.array(Image.open(f'{D}/{n}.png').convert('RGBA')); return a,a[...,3]>127,a.shape[1]//128
def orphan(a,m):
    """네 이웃 어느 것과도 색이 가깝지 않은(밝기 차 0.07↑) 도트 비율"""
    L=lum(a[...,:3]); lone=m.copy()
    for d in((0,1),(0,-1),(1,0),(-1,0)):
        near=np.roll(m,d,(0,1))&(np.abs(np.roll(L,d,(0,1))-L)<.07); lone&=~near
    return lone.sum()/m.sum()
def sil(m,k):
    if k>1: m=m[::k,::k]
    h,w=m.shape; return m[h-118:h-26,w//2-48:w//2+48]
S={}
for i in IDS:
    a,m,k=load(i+'_front'); S[i]=sil(m,k)
out={}
for i in IDS:
    o=[];c=[]
    for v in('front','q','side','back'):
        a,m,k=load(f'{i}_{v}'); o.append(orphan(a,m)); c.append(len({tuple(p) for p in a[m][:,:3]//8}))
    a,m,k=load(i+'_front'); L=lum(a[m][:,:3])
    con=min(abs(np.median(L)-lum(g))+0.5*L.std() for g in GROUND)
    iou={j:(S[i]&S[j]).sum()/(S[i]|S[j]).sum() for j in IDS if j!=i}; b=max(iou,key=iou.get)
    hh=np.where(S[i].any(1))[0]
    a2,m2,_=load(i+'_ctl_front'); 
    out[i]=(np.mean(o)*100,orphan(a2,m2)*100,np.mean(c),con,b,iou[b]*100,hh[-1]-hh[0]+1)
print('시안 외톨이% 같은인물% 색수 바닥대비 가장닮은 겹침% 키(도트)')
for i,r in out.items(): print(i,'%.1f %.1f %.0f %.2f %s %.0f %d'%r)

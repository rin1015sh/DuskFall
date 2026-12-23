#!/usr/bin/env python3
"""시안 비교판: python3 tools/char_lab/compose.py <char_lab 폴더> <화면1.png> <화면2.png> <나갈 폴더> → HTML을 크로미움으로 찍는다."""
import sys,os,base64,io,subprocess,json
sys.path.insert(0,os.path.dirname(__file__))
from PIL import Image
import numpy as np
from notes import *
D,S1,S2,OUT=sys.argv[1:5]; TMP=D+'/_html'; os.makedirs(TMP,exist_ok=True); os.makedirs(OUT,exist_ok=True)
BG=(74,84,54)
def ol(im,black=False):
    a=np.array(im.convert('RGBA')); m=a[...,3]>127; e=np.zeros_like(m)
    for d in((0,1),(0,-1),(1,0),(-1,0)): e|=np.roll(m,d,(0,1))
    e&=~m; a[~m]=0; a[e]=(34,24,20,255)
    if black: a[m|e]=(24,18,16,255)
    return Image.fromarray(a)
def cut(n,w=72,up=92,black=False):
    im=ol(Image.open(f'{D}/{n}.png'),black); k=im.width//128; W,h=im.size
    return im.crop((W//2-w//2*k,h-(26+up)*k,W//2+w//2*k,h-26*k)),k
def uri(im):
    b=io.BytesIO(); im.save(b,'PNG'); return 'data:image/png;base64,'+base64.b64encode(b.getvalue()).decode()
def img(n,z,w=72,up=80,black=False):
    im,k=cut(n,w,up,black); return f'<img src="{uri(im)}" style="width:{w*z}px;height:{up*z}px">'
CSS='''@font-face{font-family:N;src:url(file://%s/assets/fonts/NotoSansKR-Regular.otf)}
*{box-sizing:border-box}body{margin:0;background:#1d1915;color:#e9dfca;font:25px/1.5 N;width:1240px;padding:34px}
img{image-rendering:pixelated;display:block}h1{font-size:42px;margin:0 0 6px}h2{font-size:34px;margin:0}p{margin:0}
.sub{color:#b9aa8c;margin-bottom:22px}.card{border:2px solid #574733;background:#28221b;margin-bottom:26px;padding:22px}
.num{color:#e2b352;font-size:34px;margin-right:14px}.stage{background:rgb%s;display:flex;align-items:flex-end;justify-content:space-around;margin:14px 0;padding:0 0 12px}
.cell{text-align:center;color:#d9cfb6;font-size:20px}.cell img{margin:auto}
dl{display:grid;grid-template-columns:120px 1fr;gap:5px 16px;margin:0}dt{color:#e2b352}dd{margin:0}
table{border-collapse:collapse;width:100%%}td,th{border-bottom:1px solid #4a3d2d;padding:9px 6px;text-align:center;font-weight:400}th{color:#b9aa8c;font-size:21px}td:nth-child(1){text-align:left}
.b{color:#ffd36e}'''%(os.getcwd(),BG)
def page(name,body):
    open(f'{TMP}/{name}.html','w').write(f'<meta charset=utf8><style>{CSS}</style>{body}'); PAGES.append(name)
PAGES=[]; IDS=list(NOTES)
c=lambda lab,x:f'<div class=cell>{x}{lab}</div>'
# 1 한눈에
b='<h1>캐릭터 시안 한눈에</h1><p class=sub>00은 지금 게임의 캐릭터. 아래 줄은 그림자만 남긴 모습.</p>'
allid=['00']+IDS
for r in(allid[:6],allid[6:]):
    b+='<div class=card><div class=stage style="margin-top:0">'+''.join(img(i+'_front',3,64,84) for i in r)+'</div><div class=stage style="background:#a89b7c">'+''.join(img(i+'_front',2,64,72,True) for i in r)+'</div><div style="display:flex;justify-content:space-around">'+''.join(f'<div class=cell style="width:190px"><span class=num style="margin:0;font-size:28px">{i}</span><br>{"지금 게임" if i=="00" else NOTES[i]["name"]}</div>' for i in r)+'</div></div>'
page('1_overview',b)
# 2 카드
def card(i):
    n=NOTES[i]; z=4
    h=f'<div class=card><h2><span class=num>{i}</span>{n["name"]}</h2><p class=sub style="margin:0">{n["who"]}</p><div class=stage>'
    h+=''.join(c(l,img(f'{i}_{v}',z,68,80)) for v,l in(('front','앞'),('q','비스듬히'),('side','옆'),('back','뒤')))+'</div><div class=stage>'
    h+=''.join(img(f'{i}_{v}',2,72,84) for v in('walk0','walk2','walk4','walk6','atk1','atk2','atk3'))+c('게임 1배',img(f'{i}_front',1,48,80))+'</div><dl>'
    for k,l in(('dirn','방향'),('keep','유지'),('change','변경'),('pro','장점'),('con','단점'),('risk','적용 문제')): h+=f'<dt>{l}</dt><dd>{n[k]}</dd>'
    return h+'</dl></div>'
for q,g in enumerate((IDS[:4],IDS[4:8],IDS[8:])): page(f'2_cards_{q+1}',f'<h1>시안 {g[0]}~{g[-1]}</h1><p class=sub>둘째 줄: 걷기 넷, 공격(또는 시전) 셋, 게임 화면에서 보이는 크기</p>'+''.join(map(card,g)))
# 3 같은 인물
b='<h1>같은 인물로 비교</h1><p class=sub>옷과 장비를 지금 파이터로 똑같이 두고 비율과 음영만 바꿨다. 01은 비율·음영이 지금과 같다.</p>'
for r in(allid[:6],allid[6:]): b+='<div class=card><div class=stage style="margin-top:0">'+''.join(img(i+'_ctl_front',3,64,80) for i in r)+'</div><div style="display:flex;justify-content:space-around">'+''.join(f'<div class=cell style="width:190px">{i} {"지금" if i=="00" else NOTES[i]["name"]}</div>' for i in r)+'</div></div>'
page('3_same_person',b)
# 4 게임 화면
b='<h1>실제 게임 화면에 세운 모습</h1><p class=sub>게임의 외곽선·빛·색 마감 그대로. 윗줄 00~05, 아랫줄 06~11.</p>'
for p in(S1,S2):
    im=Image.open(p).convert('RGB'); w,h=im.size; im=im.crop((w//2-500,h//2-240,w//2+500,h//2+200)); b+=f'<div class=card style="padding:0"><img src="{uri(im)}" style="width:1168px"></div>'
page('4_ingame',b)
# 5 점수
b='<h1>평가</h1><p class=sub>5점 만점. 매우 높음 3배, 높음 2배, 보통 1배로 더해 80점 만점.</p><div class=card><table><tr><th>시안'+''.join(f'<th>{a}<br>×{w}' for a,w in CRIT)+'<th>합계</tr>'
for i in sorted(IDS,key=lambda k:(-total(k),k)): b+=f'<tr class="{"b" if i in(BEST,GROW) else ""}"><td>{i} {NOTES[i]["name"]}'+''.join(f'<td>{v}' for v in NOTES[i]['s'])+f'<td>{total(i)}</tr>'
b+=f'</table></div><div class=card><div class=stage style="margin-top:0">'+c('',img(BEST+'_q',4,68,84))+c('',img(GROW+'_q',4,68,84))+f'</div><dl style="grid-template-columns:250px 1fr"><dt>가장 완성도 높음</dt><dd>{BEST} {NOTES[BEST]["name"]} — {NOTES[BEST]["pro"]}.</dd><dt>가장 발전 가능성</dt><dd>{GROW} {NOTES[GROW]["name"]} — {NOTES[GROW]["pro"]}.</dd></dl></div>'
page('5_scores',b)
js='''const{chromium}=require('playwright');(async()=>{const b=await chromium.launch();await Promise.all(%s.map(async n=>{const p=await b.newPage({viewport:{width:1240,height:800}});await p.goto('file://%s/'+n+'.html');await p.evaluate(()=>document.fonts.ready);await p.screenshot({path:'%s/'+n+'.png',fullPage:true})}));await b.close()})()'''%(json.dumps(PAGES),os.path.abspath(TMP),os.path.abspath(OUT))
subprocess.run(['node','-e',js],check=True)
# 6 움직이는 그림
fr=[]
for t in range(28):
    n=f'walk{t%8}' if t<16 else f'atk{min((t-16)//2,5)}'
    o=Image.new('RGBA',(72*6,92*2),BG+(255,))
    for q,i in enumerate(allid):
        im,k=cut(f'{i}_{n}'); im=im.resize((72,92),0) if k>1 else im
        o.alpha_composite(im,(q%6*72,q//6*92))
    fr.append(o.resize((o.width*3,o.height*3),0).convert('RGB'))
pal=fr[20].quantize(255,dither=0); fr=[f.quantize(palette=pal,dither=0) for f in fr]
fr[0].save(OUT+'/6_motion.gif',save_all=True,append_images=fr[1:],duration=110,loop=0)

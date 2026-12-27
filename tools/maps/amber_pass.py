"""호박 평원 — 자연 지형 길(2026-12-27): 떨어진 해가 쪼갠 깊은 틈이 들판을 가르고, 길은 땅목과 왕도 돌다리로 건넌다.
북쪽 세 갈래 길은 바위산 사이 협곡, 북서 굴 길도 산골짜기. 남동 길은 고갯길 쪽으로 오른다. 싸움터 안쪽은 옛 높이 그대로.
원본은 BASE 커밋의 맵 — 다시 돌리면 같은 결과(손질은 여기서). python3 tools/maps/amber_pass.py"""
import json, subprocess, sys
sys.path.insert(0,__file__.rsplit('/',1)[0])
from mapdump import dump
from crag import Sculpt, report
BASE='e0da0d6a'; F='data/maps/amber_fields.json'; TAG='[벼랑]'
src=subprocess.check_output(['git','show',f'{BASE}:{F}']); d=json.loads(src); old=json.loads(src); a=d['art']
T=lambda ko,en:{'ko':ko,'en':en}
s=Sculpt(d); by={l.get('note_ko',''):l for l in d['layers']}
way=lambda n:next(l['points'] for k,l in by.items() if k.startswith(n))
s.keep(*[z['points'] for z in d['zones']],grow=1.0)
s.keep([[126,60],[160,60],[160,100],[104,100],[104,66]],[[139,43],[160,43],[160,62],[139,62]])
WAYS=[('경계 진입점 →',3),('진입점 → 남서',2),('진입점 → 출장',2),('들판 → 고요골',2.2),('들판 → 재망토',2.2),('협곡 길',2.6),('들판 → 구덩이',2),('왕도 → 북동',2),('왕도 → 남동',2.2),
 ('[옛 굴 길]',1.8),('[별배 길]',1.8),('[하루장터 길]',2.2),('[얼어붙은 여울] 북쪽',2),('[거인의 돌계단] 남쪽',2),('북동 길 끝',2.2)]
SE=way('왕도 → 남동')
for n,r in WAYS:
    if not n.startswith('왕도 → 남동'): s.keep_way(way(n),r)
s.keep_way([p for p in SE if p[1]<=124],2.2)

# ── 북쪽 산 ── 길 세 갈래가 산 사이 협곡이 된다
s.raise_([[111,-2],[127.6,-2],[128.6,10],[130,21],[124,26],[115,21],[110.6,14]],8,1.0,'ground_rock')
s.raise_([[113.6,-2],[125,-2],[126.4,10],[124,19],[117,16],[113,8]],11,1.0,'ground_rock')
s.raise_([[116,-2],[123,-2],[123,9],[117,8]],14,.6,'ground_rock',flag='wall')
s.raise_([[133.4,-2],[151.6,-2],[150,10],[145,20],[141,28],[137.6,22],[134,12]],8,.9,'ground_rock')
s.raise_([[136,-2],[149,-2],[146.6,10],[141,19],[137,11]],11,.8,'ground_rock')
s.raise_([[138.4,-2],[146.4,-2],[144.6,7],[139.6,8]],14,.6,'ground_rock',flag='wall')
s.raise_([[157,3],[161,3],[161,31],[151,32],[147,29],[151,20]],7,.9,'ground_rock')
# 북서: 굴 길 양옆
s.raise_([[-2,-2],[36,-2],[35,30],[27,31],[22,27],[15,21],[9,14],[-2,13]],8,1.0,'ground_rock')
s.raise_([[-2,-2],[32,-2],[31,22],[24,20],[16,14],[8,8],[-2,8]],11,1.0,'ground_rock')
s.raise_([[-2,-2],[27,-2],[25,12],[15,8],[-2,4]],14,.8,'ground_rock',flag='wall')
s.raise_([[-2,21],[5,22],[11,28],[14,32],[-2,33]],6,.8,'ground_rock')
s.raise_([[47,-2],[55,-2],[56,17],[51,31],[47,28]],7,.6,'ground_rock')
# 남쪽 숲: 두 출구 사이 산
s.raise_([[56,131],[66,129.6],[75,131],[76,137.4],[55,137.4]],6,.9)
s.raise_([[59,133],[72,132.6],[73,137.4],[58,137.4]],9,.7,'ground_rock')
s.raise_([[85.6,130.6],[104,129],[126,128],[139,129],[146,134],[150,137.4],[85.6,137.4]],6,.9)
s.raise_([[90,133],[106,131.4],[124,130.6],[136,132],[142,137.4],[89,137.4]],9,.9,'ground_rock')
s.raise_([[153,127.6],[161,127.6],[161,132.4],[157,131.6]],6,.4,'ground_rock')
s.way([[143,125,2],[146.4,128.4,3],[150.4,131,4],[153.6,134,5],[161,135.4,5]],4.4,'ground_hardpan')   # 고갯길 어귀

# ── 갈라진 틈 ──
P=lambda n,r:(way(n),r)
neck=[P('들판 → 재망토',1.7),P('협곡 길',1.8),P('들판 → 고요골',1.7),P('들판 → 구덩이',1.6),P('왕도 → 북동',1.7),P('[얼어붙은 여울] 북쪽',1.7)]
s.fissure([[93,58.6,5.0],[91.4,63,6.2],[91.6,68,6.8],[90.8,73,6.2],[88.6,77.4,5.8],[83,79.4,5.0],[77,78.4,3.2],[74.4,77,1.2]],neck)      # 구덩이 → 왕도 밑 → 들판 남쪽
s.fissure([[90,62.4,5.0],[84,63.8,5.5],[76,62.6,5.0],[69,64.4,5.5],[60,65.8,4.5],[52,64.4,5.0],[45,65.6,5.0],[38,64.4,3.8],[33.6,65.4,1.8]],neck)   # 들판을 가로질러 서쪽
s.fissure([[127.4,41,5.0],[133,39.6,6.2],[138.4,37.4,6.2],[146,37.6,7.5],[153,35.6,7.5],[161,34.4,8.8]],neck)                                    # 칼레단 성벽 북쪽
under=s.bridge(86,97,68,71,2)
d['layers'].append(s.layer(TAG+' 갈라진 틈·바위산·고갯길 어귀(tools/maps/amber_pass.py가 만든다)'))
a['ruin_build'].append({'kind':'rock_arch','x0':86.0,'x1':97.0,'z0':68,'z1':72,'deck':2,'ends':[4,4],'foot':-12})
a['void']={'hi':'#8a4a1e','mid':'#4a2618','lo':'#1a100e','drift':0.1,'cliff':14,'mist':[-3.4,-6.0,-8.4,-10.6],'mist_col':'#7a4a24','deep':'#4a2814'}
void={c for c,f in s.f.items() if f=='void'}
gone=lambda p:(int(p[0]),int(p[1])) in s.bare
a['props']=[p for p in a['props'] if not gone(p['at'])]
d['flags']=[f for f in d['flags'] if not gone(f['cell'])]
a['ruin_block']=[c for c in a['ruin_block'] if not gone(c)]
a['ruin_build']=[b for b in a['ruin_build'] if b['kind']=='rock_arch' or not(b.get('x') is not None and gone([b['x'],b['z']]))]
d['zones'].append({'id':'sun_rift','points':[[84,60],[98,60],[98,82],[72,82],[72,75],[84,75]]})
d['discoveries'].append({'zone':'sun_rift','size':'small','name':T('해가 쪼갠 틈','The Sun-Split Rift')})
d['examines'].append({'id':'rift_edge','cell':[85,73],'ability':'int','skill':'nature','dc':12,'name':T('틈 가장자리','The Rift Edge'),
 'success':{'text':T('갈라진 벽에 밀 뿌리가 아직 매달려 있습니다. 돌을 떨어뜨리니 열을 셀 때까지 소리가 나지 않다가, 돌이 다시 손 높이로 천천히 떠오릅니다.','Wheat roots still hang from the torn wall. A dropped stone makes no sound for a count of ten, then drifts slowly back up to hand height.')},
 'fail':{'text':T('돌을 떨어뜨려 봅니다. 바닥에 닿는 소리가 들리지 않습니다.','You drop a stone. You never hear it land.')}})
for t in d['transitions']:
    if t['to']=='seventh_gate': t.update(to='high_pass',spawn='amber_entry',name=T('고갯길로','To the High Pass'))
open(F,'w').write(dump(d)+'\n')
report(old,d,(8,70))

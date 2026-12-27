"""잿개울 골짜기 — 자연 지형 길(2026-12-27): 북쪽 산줄기를 층진 절벽으로, 감시탑 대지 → 북동 바위 고원에 천연 돌다리, 거기서 거미 굴 앞까지 칼날 능선,
동쪽 고갯길은 강 협곡 위 벼랑길, 남쪽 시작 길은 산 사이 골짜기. 싸움터 여덟 곳 안쪽은 옛 높이 그대로.
원본은 BASE 커밋의 맵 — 다시 돌리면 같은 결과가 나오고 그 뒤 JSON에 손댄 것은 사라진다(손질은 여기서).
python3 tools/maps/ashbrook_pass.py"""
import json, subprocess, sys
sys.path.insert(0,__file__.rsplit('/',1)[0])
from mapdump import dump
from crag import Sculpt, report
BASE='e0da0d6a'; F='data/maps/ashbrook_vale.json'; TAG='[벼랑]'
src=subprocess.check_output(['git','show',f'{BASE}:{F}']); d=json.loads(src); old=json.loads(src); a=d['art']
T=lambda ko,en:{'ko':ko,'en':en}
s=Sculpt(d); by={l.get('note_ko',''):l for l in d['layers']}
way=lambda n:next(l['points'] for k,l in by.items() if k.startswith(n))

# ── 그대로 둘 땅 ──
s.keep(*[z['points'] for z in d['zones']],grow=1.0)
s.keep([[126,46],[150,42],[154,62],[140,67],[124,61]],grow=2.0)
for n,r in(('큰길',3),('감시탑 지그재그',2.6),('농가 갈래길',2.4),('고블린 땅 정면',2.4),('고블린 땅으로',2.4),('서쪽 좁은',1.6),('남동 바위 봉우리',2.6),('[종골 길]',2.4),('빨간 문 집 오솔길',2)): s.keep_way(way(n),r)
s.keep([[36,74],[56,74],[56,90],[36,90]])

# ── 북쪽 산줄기 ── 매끈한 비탈 → 세 단씩 끊긴 절벽, 꼭대기는 못 오르는 봉우리
s.bands([[-3,-3],[163,-3],[163,34],[112,34],[104,30],[62,34],[50,30],[36,24],[22,26],[6,30],[-3,34]],[(4.6,None),(7.4,6),(10.4,9),(12.6,12),(99,15)],peak=15)
s.raise_([[-2,28],[3,28],[4.4,44],[3.6,62],[-2,62]],11,.8,'ground_rock')
# 서쪽 숲 등성이와 통행소 서쪽 벼랑을 한 줄기로
s.raise_([[48,42],[56,41],[60,50],[56,54],[47,52]],7,.8)

# ── 북동 바위 고원과 골짜기 ──
s.lower([[99.5,10],[108,8],[110,22],[109,34],[103,40],[99,36],[101,26]],3,.7)
s.raise_([[110,6],[126,8],[134,14],[133,25],[124,29],[114,28],[109.5,20]],10,1.2,'ground_rock',bare=False)
s.raise_([[116,4],[128,5],[131,12],[124,16],[117,13]],13,.9,'ground_rock')
s.way([[108.6,22.5,10],[114,23,10],[122,22.6,10],[129,24.4,10],[134,28,9],[137.4,31.6,8],[141,35,7],[143,39,7]],2.3,'ground_rock')   # 칼날 능선
s.way([[97,21.5,10],[100,22.4,10],[101.6,22.5,10]],2.6,'ground_rock')
under=s.bridge(101,110,21,23,10)

# ── 동쪽 협곡 ── 남북 두 벽을 세우고 길은 북벽 중턱에
s.raise_([[127,66.6],[140,72],[152,66],[161,62],[161,69.6],[150,70.4],[139,72],[128,68.4]],10,.4,'ground_rock')
s.raise_([[153.4,28],[161,28],[161,70],[155.6,68]],10,.7,'ground_rock')
s.raise_([[96,64.6],[110,64.4],[118,66.8],[116,69.6],[104,69.4],[96,68.4]],6,.5)
s.way([[113,62.4,7],[118,65.6,7],[123,68.4,6],[128,70.9,5],[134,73.0,5],[142,73.4,5],[150,72.5,5],[160,72,5]],3.0,'floor_dirt',.4)
s.way([[123.6,69,6],[123.4,71.6,4],[122.6,74,2],[122,75.6,1]],2.8,'ground_hardpan',.4,dry=True)   # 여울로 내려가는 길
s.way([[121,82.6,1],[120.6,85.4,2],[119.6,88,3],[118.4,91,4],[117,94,5]],2.8,'ground_hardpan',.4,dry=True)
s.raise_([[128.4,84.6],[140,87.4],[161,90],[161,136.4],[131,136.4],[127,128],[119,121],[122,114],[134,113],[150,112],[153,100],[149,90],[132,91]],9,1.4)   # 남동 산덩이(강 남벽)
s.raise_([[146,112],[161,96],[161,136.4],[136,136.4],[138,126]],12,2.0,'ground_rock')
s.raise_([[152,118],[161,110],[161,133],[153,131]],15,1.0,'ground_rock',flag='wall')
s.raise_([[95,85.4],[116,84.6],[116,89],[106,91],[96,90]],7,.8)

# ── 남쪽 시작 길 양옆 ──
s.raise_([[24,136.4],[30,127],[42,121],[52,119],[60,121],[67,127],[68.6,136.4]],9,1.4)
s.raise_([[32,136.4],[36,131],[48,125],[58,127],[62,136.4]],12,1.4,'ground_rock')
s.raise_([[91.4,136.4],[91.4,113],[99,112],[104,117],[122,117],[128,127],[130,136.4]],9,1.2)
s.raise_([[97,136.4],[98,126],[106,119],[119,120],[122,130],[121,136.4]],12,1.0,'ground_rock')

d['layers'].append(s.layer(TAG+' 산줄기·협곡·벼랑길·돌다리(tools/maps/ashbrook_pass.py가 만든다)'))
a['ruin_build'].append({'kind':'rock_arch','x0':100.4,'x1':110.6,'z0':21,'z1':24,'deck':10,'ends':[4,5],'foot':2})
gone=lambda p:(int(p[0]),int(p[1])) in s.bare
a['props']=[p for p in a['props'] if not gone(p['at'])]
a['ruin_under']={**a.get('ruin_under',{}),**under}
d['zones'].append({'id':'hawk_rock','points':[[111,8],[126,8],[134,15],[133,25],[124,29],[111,28]]})
d['discoveries'].append({'zone':'hawk_rock','size':'small','name':T('매바위 고원','Hawk Rock')})
d['objects'].append({'cell':[127,12],'id':'hawk_cache','material':'wood','hp':8,'ac':15,'blocks_movement':True,'art':'crate.intact','loot':{'gold':22,'potion_of_healing':1}})
d['examines'].append({'id':'hawk_cairn','cell':[117,20],'ability':'wis','skill':'survival','dc':10,'name':T('돌무지','A Cairn'),
 'success':{'text':T('돌 밑에 끈이 여럿 묶여 있습니다. 색이 바랜 것부터 아직 푸른 것까지, 해마다 하나씩입니다. 올해 끈은 없습니다.','Cords are tied beneath the stones, from faded to still blue, one for each year. There is none for this year.')},
 'fail':{'text':T('누가 쌓은 돌무지입니다. 바람에 끈이 흔들립니다.','Someone stacked these stones. Cords flutter in the wind.')}})
a['props']+=[{'id':'rock','v':'medium_a','at':[117,19]},{'id':'rock','v':'mossy','at':[122,14]},{'id':'rock','v':'medium_a','at':[130,20]}]
d['flags']=[f for f in d['flags'] if not gone(f['cell'])]
d['flags']+=[{'cell':c,'flags':['impassable']} for c in([106,7],[107,7],[108,8])]   # 골 끝 9단 벼랑 가장자리 — 떨어질 수 있는 낙차는 8단까지
d['layers'].append({'type':'flags','note_ko':'가장자리 자투리 — 뛰어내리면 갇힌다','points':[[0,0],[22,0],[22,3],[0,3]],'flags':['impassable']})
d['layers'].append({'type':'flags','note_ko':'가장자리 자투리 서쪽','points':[[0,7],[4,7],[4,11],[0,11]],'flags':['impassable']})
d['layers'].append({'type':'flags','note_ko':'벼랑 틈 자투리','points':[[143,71],[146,71],[146,72],[143,72]],'flags':['impassable']})
open(F,'w').write(dump(d)+'\n')
report(old,d,(79,134))

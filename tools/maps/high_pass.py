"""고갯길(2026-12-27, 자연 지형 길) — 호박 평원 남동 끝과 일곱째 관문 사이. `python3 tools/maps/high_pass.py` → data/maps/high_pass.json + 관문 쪽 이음.
구름 위 벼랑길 → 고개 쉼터 → (가) 좁은 돌다리와 와이번 둥지 바위, 칼날 능선 / (나) 아래 염소길 → 관문 들머리.
이야기: 우편지기 도린이 열다섯 해째 관문 마을의 편지를 쉼터에 쌓아 둔다. 올해 자루는 와이번이 채 갔다. 대화 hp_*, 깃발 hp_*."""
import json
from content import talk,N,O,quest,book,placed
from region import *
from crag import Sculpt, report, spline
ID='high_pass'
W,H=80,72
r=Region(ID,('고갯길','The High Pass'),W,H,3127,7,6,0.8,
 '2막 이음 맵(80×72, 7레벨) — 서쪽 들머리(5) → 북쪽 산허리 벼랑길 → 고개 쉼터(9) → 천연 돌다리·와이번 둥지 바위(9)·칼날 능선 또는 염소길(9→5) → 남쪽 턱(6) → 관문 들머리(8). 나머지는 모두 못 지나가는 허공. 좁은 길 싸움 하나(hp_nest).',
 {'void':{'hi':'#8a5a34','mid':'#4e3430','lo':'#1c1518','drift':0.12,'cliff':14,'mist':[-1.6,-4.4,-7.0,-9.4,-11.2],'mist_col':'#8a6a50','deep':'#4a3430'},
  'music':{'explore':'border'},'air':{'motes':[['amber',2],['dust',2]],'density':1.0,'haze':0.16,'mist_col':[0.9,0.72,0.5],'mist':[1.0,1.4,0.2,0.02]},
  'moods':[{'exposure':1.0,'tint':[1.08,0.98,0.86],'shadow':[0.86,0.8,0.95]}]})
r.pre=[{'type':'fill','material':'stone','floor':'void','height':0},{'type':'flags','note_ko':'허공','points':[[0,0],[W,0],[W,H],[0,H]],'flags':['impassable']}]
r.party(4,12); r.entry('amber_entry',4,13); r.entry('gate_entry',54,67)
r.exit([[1,y] for y in(12,13,14)],'amber_fields','gate_entry','호박 평원으로','To the Amber Fields')
r.exit([[x,70] for x in(53,54,55)],'seventh_gate','amber_entry','일곱째 관문으로','To the Seventh Gate')
r.zone('way_house',[45,12],[60,11],[64,18],[62,26],[54,28],[45,26],name=('고개 쉼터','The Pass House'),size='medium')
r.zone('hp_nest',[14,18],[24,17],[31,20],[33,27],[26,31],[16,30],[12,24],name=('둥지 바위','Nest Rock'),size='medium',reward='combat_close_main')
r.zone('goat_nook',[55,37],[63,36],[64,44],[55,44],name=('염소길 턱','The Goat Shelf'),size='small')
r.way('pass_house',[50,20],'고개 쉼터','The Pass House'); r.way('pass_south',[50,57],'남쪽 턱','The South Shelf')
r.add('objects',crate('nook_cart_box',[59,39],{'gold':46,'potion_of_greater_healing':1,'supply_pack':2}),chest('nest_chest',[18,25],15,{'gold':140,'potion_of_superior_healing':1}))
r.add('examines',
 ex('letter_wall',[56,14],'int','investigation',11,T('편지 선반','The Letter Shelves'),
  T('해마다 한 칸씩, 열다섯 칸이 관문 마을 앞으로 온 편지로 차 있습니다. 봉투 하나에는 같은 글씨로 「[slow]생일 축하한다[/slow]」가 열다섯 번 덧쓰여 있습니다. 숫자만 해마다 고쳤습니다.','Fifteen shelves, one for each year, all filled with letters to the gate village. On one envelope the same hand has written "[slow]Happy birthday[/slow]" fifteen times over, changing only the number.'),
  T('편지가 칸마다 빽빽합니다. 받는 곳은 모두 같은 마을입니다.','The shelves are packed with letters, every one of them addressed to the same village.')),
 ex('mail_bag',[21,27],'wis','perception',11,T('찢어진 우편 자루','A Torn Mailbag'),
  T('빨간 끈을 맨 가죽 자루입니다. 와이번이 둥지에 깔아 두었습니다. 흩어진 편지까지 바위틈에서 모두 주워 담습니다. 한 통은 [slow]아이 글씨[/slow]입니다.','It\'s a leather sack with a red cord, and the wyvern has been sleeping on it. You pick the scattered letters out of the cracks and get every one. One is in [slow]a child\'s handwriting[/slow].'),
  T('둥지 짚 밑에서 갈색 자루를 끌어냅니다. 발톱에 한쪽이 터졌습니다. 몇 통은 벌써 바람에 날아간 것 같습니다.','You drag a brown sack out from under the nest straw. The claws have split one side, and a few letters must have blown away already.'),unlock=['hp_bag']),
 ex('pass_marks',[27,11],'wis','survival',12,T('벽에 박힌 쇠고리','Iron Rings in the Wall'),
  T('눈보라 때 밧줄을 걸던 고리입니다. 고리마다 닳은 쪽이 같습니다. 모두 [b]올라가던[/b] 손이 닳게 했습니다. 내려온 자국은 없습니다.','Travelers hooked ropes to these in blizzards. Every ring is worn on the same side, by hands going [b]up[/b]. Nobody wore down the other side coming back.'),
  T('눈보라 때 밧줄을 걸던 고리입니다. 아직 단단합니다.','Travelers hooked ropes to these in blizzards. They still hold.')))
DOR=look('#c89a78','#8a8078','#5a6a4a','hair_short',('scarf','belt'),'#a0522d','#3a3028',weapon='',beard='beard_short',body_type='body_m')
r.d['examines'][1]['fail']['unlock']=['hp_bag']
r.npc('dorrin',[52,17],'hp_dorrin',('우편지기 도린','Dorrin the Mail Keeper'),DOR,story='hp_dorrin',faction='hp_folk',f=(0,1))
for i,c in enumerate(([23,22],[25,27])): r.foe('nest_wyvern_%d'%i,c,'wyvern','hp_wyverns',(1,0))
r.solid(('cart','broken',60,41),('signpost','leaning',9,11),('wood_post','plain',46,18),('firepit','embers',49,23),('bookshelf','full',55,13) if 'bookshelf' in kit and 'full' in kit['bookshelf']['variants'] else ('rock','medium_a',62,18),
 ('rock','medium_a',39,49),('rock','mossy',57,60),('rock','medium_a',15,24),('stump','a',7,17),('rock','medium_a',46,59))
r.solid(('tent','hide',58,17),('stump','a',50,26))
r.walk(('bones','ribcage',22,25),('bones','scatter_a',19,28),('straw_pile','a',20,26),('blanket','folded',50,24))
r.add('light_sources',L('hp_fire',49,23,3,6),L('hp_lamp',55,15,3,5),L('hp_sign',9,11,2,4))
r.write()

# ── 땅 깎기 ──
F='data/maps/%s.json'%ID; d=json.load(open(F)); a=d['art']; s=Sculpt(d,[0,0,W,H])
up=lambda p,h,w=1.0,f='ground_rock',fl=None: s.raise_(p,h,w,f,flag=fl,bare=True)
up([[-2,5],[11,5],[15,10],[14,18],[9,21],[-2,21]],5,.9,'ground_meadow')
up([[-2,-2],[82,-2],[82,16],[62,12],[47,15],[37,12.6],[30,11],[22,11],[14,12],[10,9],[-2,8]],11,.8)
up([[-2,-2],[82,-2],[82,12],[64,7],[46,8],[30,5.4],[12,5],[-2,4]],14,.8,fl='wall')
up([[45,12],[60,10],[64,17],[63,25],[55,28.4],[46,26.4],[43.6,19]],9,.7,'ground_hardpan')
up([[63,8],[82,6],[82,41],[74,40],[69,30],[64.6,22],[63,16]],12,.8)
up([[68,6],[82,4],[82,37],[76,34],[71,24]],15,.7,fl='wall')
s.way([[-1,13,5],[8,13,5],[15,12.6,6],[23,11.6,7],[30,11.8,8],[37,13.4,9],[45,16.4,9]],3.3,'ground_hardpan',.5)   # 산허리 벼랑길
up([[13.6,18],[24,16.6],[31.4,20],[33,27],[26,31.6],[16,31],[11.6,24.4]],9,.8,'ground_rock')
up([[13,17.4],[19,17],[20,21],[14.4,23]],11,.5)
s.way([[24.6,30,9],[23.4,34.6,8],[26,39.6,7],[31,43,6],[36,46.4,6],[41,50,6]],2.6,'ground_rock',.5)   # 칼날 능선
s.way([[53,27,9],[54,31.6,8],[50.4,35,7],[46,37.4,6],[47.4,41,5],[52,42.6,5],[51,46.4,5],[47.6,50,6]],2.5,'ground_hardpan',.45)   # 염소길
up([[54.6,38],[62,36],[64.4,41],[60,44.6],[54.6,43.6]],5,.6,'ground_meadow')
s.way([[51.6,42.4,5],[59,41,5]],2.6,'ground_hardpan',.4)
up([[36,47],[47,49],[57,47],[63,53],[61,63],[50,67],[39,63],[34,54]],6,.8,'ground_meadow')
up([[45,63.6],[52,65],[62,62],[67,74],[41,74]],8,.6,'ground_meadow')
s.way([[48,56,6],[50.4,60,6],[52.6,63,7],[54,66,8],[54.4,73,8]],3.2,'ground_hardpan',.4)
up([[63,46],[82,42],[82,74],[66,74],[62,62],[64.6,54]],11,.9)
up([[68,50],[82,46],[82,74],[71,74]],14,.8,fl='wall')
under=s.bridge(32,46,22,24,9)
m=s.layer('[고갯길] 벼랑길·돌다리·둥지 바위·칼날 능선·염소길'); d['layers'].append(m)
for l in m['legend'].values(): l['clear']=True
d['layers']+=[{**woods('들머리 나무',[[0,5],[13,5],[13,20],[0,20]],AUT,.14)},woods('남쪽 턱 나무',[[36,48],[62,48],[62,63],[38,63]],[['tree_pine',3,'a'],['tree_pine',2,'dead'],['tree_broadleaf',1,'bare']],.07),
 {**litter('산길 돌·풀',[['weeds',4,'dead_bush'],['rock',2,'small_a'],['ground_crack',1,'b']],.05,None,('void','ground_hardpan'))}]
for l in d['layers']:
    if l['type']=='scatter': l['avoid_floors']=sorted(set(l.get('avoid_floors',[]))|{'void','ground_hardpan'})
a['ruin_build']=[{'kind':'rock_arch','x0':31.0,'x1':46.4,'z0':22,'z1':25,'deck':9,'ends':[6,6],'legs':[38.6],'foot':-14}]
if under: a['ruin_under']=under
open(F,'w').write(dump(d)+'\n')
report(d,d,(4,12))
# ── 관문 쪽 이음 ──
p='data/maps/seventh_gate.json'; t=open(p).read()
t=t.replace('"to": "amber_fields", "spawn": "gate_entry", "name": {"ko": "호박 평원으로", "en": "To the Amber Fields"}','"to": "high_pass", "spawn": "gate_entry", "name": {"ko": "고갯길로", "en": "To the High Pass"}')
json.loads(t); open(p,'w').write(t)
# ── 대화·일지·조우 ──
talk('hp_dorrin',('우편지기 도린','Dorrin the Mail Keeper'),'friendly',[
 N('greet','「발 조심해요. [grin]편지는 다시 쓰면 되지만 사람은 안 되니까.[/grin] 관문 마을 가는 길이면, 거긴 아무도 안 나와요. 열다섯 해째.」','"Watch your step. [grin]A letter you can write again. A person, not so much.[/grin] If you\'re headed for the gate village, nobody comes out of there anymore. Fifteen years now."',
  [O('이 편지들은 다 뭐죠?','What are all these letters?','letters'),O('곤란한 일이 있어 보여요.','You look like you have a problem.','bag'),O('지나가는 길이에요.','Just passing through.','bye')],fx='flag:hp_met'),
 N('letters','「관문 마을 앞으로 온 거예요. 찾으러 오는 사람이 없으니 쌓아 두죠. 버리라는 사람도 있었어요. [slow]근데 부치는 사람은 아직 부치거든요.[/slow]」','"They\'re for the gate village. Nobody comes to collect them, so I stack them. People have told me to throw them out. [slow]But the ones who send them haven\'t stopped sending.[/slow]"',
  [O('곤란한 일은 없어요?','Anything I can help with?','bag'),O('잘 지켜 주세요.','Keep them safe.','bye')]),
 N('bag','「올해 자루를 와이번이 채 갔어요. 돌다리 건너 저 바위에 둥지가 있어요. [worry]다리 위에서 날개 치면 피할 데가 없어요.[/worry] 굳이 거기로 갈 일 없으면 아래 염소길로 돌아가요.」','"A wyvern took this year\'s bag. It nests on that rock across the stone bridge. [worry]If it beats its wings while you\'re on the bridge, there\'s nowhere to go.[/worry] If you\'ve no business up there, take the goat track below."',
  [O('자루를 찾아올게요.','I\'ll get the bag back.','promise'),O('염소길로 갈게요.','I\'ll take the goat track.','bye')]),
 N('promise','「정말요? …둥지에 가죽 자루가 있을 거예요. 갈색이고, 끈이 빨개요. [smile]내가 묶었어요.[/smile]」','"Really? ...Look for a leather sack in the nest. Brown, with a red cord. [smile]I tied it myself.[/smile]"',fx='flag:hp_asked'),
 N('kept','도린이 널빤지에 줄을 긋고 있습니다. 「열일곱째 칸이에요. [grin]미리 짜 두려고.[/grin]」','Dorrin is marking a line across a plank. "Shelf seventeen. [grin]Thought I\'d get ahead of it.[/grin]"',[O('튼튼하게 짜요.','Build it strong.','bye')]),
 N('sent','「돌려보낸 편지 중에 한 통이 벌써 또 왔어요. 봉투에 「[slow]나도[/slow]」라고만 적혀 있네요.」','"One of the letters I sent back has already come round again. All it says on the envelope is \'[slow]So am I.[/slow]\'"',[O('(고개를 끄덕인다)','(Nod)','bye')]),
 N('wait','「자루는 아직이죠? 괜찮아요. 편지는 원래 늦는 거니까.」','"No bag yet? That\'s all right. Letters are always late."',[O('찾는 중이에요.','I\'m still looking.','bye')]),
 N('found','도린이 자루를 받아 안고 끈부터 살핍니다. 「…내 매듭 그대로네.」 편지를 한 통씩 털던 손이 멈춥니다. 「열여섯째 칸이네요. [slow]칸이 모자라면 어쩌나, 그 생각은 안 해 봤어요.[/slow]」','Dorrin takes the bag in both arms and checks the cord first. "...That\'s still my knot." He starts shaking out the letters one by one, and then he stops. "The sixteenth shelf. [slow]I never thought about what I\'d do if I ran out of shelves.[/slow]"',
  [O('계속 쌓아 둬요. 찾으러 올 거예요.','Keep them. Someone will come.','shelve'),O('돌려보내요. 부친 사람들도 알아야죠.','Send them back. The people writing them ought to know.','send')]),
 N('shelve','「그렇죠? [smile]칸이야 더 짜면 되지.[/smile] 이거 받아요. 겨울마다 한 병씩 아껴 둔 거예요.」','"You think so? [smile]I can always build more shelves.[/smile] Here. I put one of these by every winter."',
  [O('발 조심하세요.','Watch your step.','bye')],fx='flag:hp_bag_back flag:hp_kept give:potion_of_superior_healing*2 gold:80 xp:300'),
 N('send','도린이 한참 말이 없다가 붓을 듭니다. 봉투마다 「[slow]아직 기다리는 중[/slow]」이라고 적습니다. 「받을 사람이 없다고는 안 쓸래요. 그건 모르는 거니까. 이거 받아요. 겨울마다 한 병씩 아껴 둔 거예요.」','Dorrin says nothing for a long time. Then he picks up a pen and writes "[slow]still waiting[/slow]" on every envelope. "I won\'t put that there\'s no one to receive them. I don\'t know that. Here. I put one of these by every winter."',
  [O('발 조심하세요.','Watch your step.','bye')],fx='flag:hp_bag_back flag:hp_sent give:potion_of_superior_healing*2 gold:80 xp:300'),
 N('awake','선반 아래쪽 여섯 칸이 비었습니다. 「[surprise]왔어요.[/surprise] 어제 어떤 아주머니가 올라와서, 어제 부친 편지 답장 왔냐고… [slow]열다섯 통 드렸어요.[/slow]」','The six lowest shelves are empty. "[surprise]Someone came.[/surprise] A woman walked up yesterday and asked if there was a reply to the letter she sent yesterday... [slow]I gave her fifteen.[/slow]"',
  [O('뭐라고 하던가요?','What did she say?','awake2'),O('잘됐네요.','I\'m glad.','bye')]),
 N('awake2','「아무 말도요. 첫 장부터 앉아서 읽었어요. 저기 불가에서. 해가 안 지니까 [slow]등불도 필요 없었죠.[/slow]」','"Nothing. She sat down by the fire and started from the first one. The sun doesn\'t set, so [slow]she didn\'t even need a lamp.[/slow]"',[O('(고개를 끄덕인다)','(Nod)','bye')]),
 N('bye','「바람 불면 벽에 붙어요. 고리 잡고.」','"If the wind gets up, keep to the wall. Hold on to the rings."',end=True)],
 note='고갯길 — 우편지기. 관문 마을이 깨어나면(seventh_anchor_cut) 편지 주인이 온다.',
 starts=[('hp_bag !hp_bag_back','found'),('seventh_anchor_cut','awake'),('hp_kept','kept'),('hp_sent','sent'),('hp_asked !hp_bag','wait')])
book(ID,'quests',[quest('sq_late_mail',('늦은 편지','Late Mail'),('고갯길 쉼터의 우편지기가 관문 마을 앞으로 온 편지를 열다섯 해째 지킨다. 올해 자루는 와이번이 채 갔다.','The mail keeper at the High Pass has guarded letters for the gate village for fifteen years. A wyvern took this year\'s bag.'),['flag hp_asked'],[
  ('bag','flag hp_asked','돌다리 건너 둥지 바위에서 우편 자루를 찾는다. 갈색 가죽에 빨간 끈이다.','Find the mailbag on Nest Rock, across the stone bridge. It\'s brown leather with a red cord.'),
  ('got','tag hp_bag','자루를 찾았다. 쉼터의 도린에게 가져간다.','Found the bag. Take it back to Dorrin at the pass house.'),
  ('done','flag hp_kept','도린이 편지를 열여섯째 칸에 꽂았다.','Dorrin filed the letters on the sixteenth shelf.',1),
  ('sent','flag hp_sent','도린이 편지를 부친 사람들에게 돌려보냈다. 봉투마다 「아직 기다리는 중」이라고 적어서.','Dorrin sent the letters back to the people who wrote them, with "still waiting" on every envelope.',1),
  ('lost','flag dead_hp_dorrin & !flag hp_bag_back','도린이 죽었다. 편지를 지킬 사람이 없다.','Dorrin is dead. There\'s no one left to keep the letters.','fail')])],'고갯길 서브퀘스트')
book(ID,'encounters',[{'id':'hp_nest','map':ID,'zone':'hp_nest','source':'original'}],'고갯길 조우')

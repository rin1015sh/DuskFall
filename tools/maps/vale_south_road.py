"""잿개울 골짜기 남쪽 길 — 습격당한 행렬(2026-12-26). 무너진 초소(fallen_watch)를 게임에서 빼면서 거기 있던
하몬·그루샥·토르방·이세른·비문을 옮겨 왔다. 맵 JSON을 직접 고친다(글 그대로 끼워 넣기 — 한 번만 돌린다)."""
import json
F='data/maps/ashbrook_vale.json'; s=open(F).read(); assert 'south_road' not in s,'이미 돌렸다'
J=lambda o:json.dumps(o,ensure_ascii=False)
T=lambda ko,en:{"ko":ko,"en":en}
def rep(a,b,n=1):
    global s
    assert s.count(a)==n,(s.count(a),a[:80]); s=s.replace(a,b)
def put_after(line_start,rows,ind='  '):
    """line_start로 시작하는 줄 뒤에"""
    global s
    i=s.index(line_start); j=s.index('\n',i)
    row=s[i:j]; tail='' if row.rstrip().endswith(',') else ','
    s=s[:j]+tail+'\n'+',\n'.join(ind+J(r) for r in rows)+(',' if tail=='' else '')+s[j:]
def into(key,rows,ind='  '):
    """맨 위 목록 key의 맨 앞에"""
    global s
    a='\n "%s": ['%key; assert s.count(a)==1,(key,s.count(a)); i=s.index(a)+len(a)
    s=s[:i]+'\n'+',\n'.join(ind+J(r) for r in rows)+','+s[i:]
# 지형: 길이 숲을 비집고 지나던 자리에 빈터
i=s.index('  {"type": "path", "note_ko": "큰길: 남쪽 숲길'); s=s[:i]+'  '+J({"type":"path","note_ko":"남쪽 빈터(습격당한 행렬)","points":[[80,133],[79,126],[78,119]],"width":14,"material":"grass","floor":"ground_meadow","surface":""})+',\n'+s[i:]
into('zones',[{"id":"south_road","points":[[70,114],[90,114],[90,134],[70,134]]}])
# 들어오는 자리와 나가는 길
rep('{"id": "fallen_watch_entry", "cell": [79, 136]}','{"id": "cells_entry", "cell": [79, 135]}')
import re
s,n=re.subn(r'  \{"cell": \[(78|79|80), 138\], "to": "fallen_watch"[^\n]*\n','',s); assert n==3
W="fighter"
torvan={"id":"torvan","cell":[79,125],"team":"neutral","facing":[0,-1],"dialogue":"recruit_torvan","story_id":"torvan","faction":"hark","when":["!torvan_recruited","!torvan_at_march"],
 "posts":[{"cell":[85,104],"when":["torvan_met"],"facing":[0,-1],"dialogue":"torvan_graves"}],
 "companion":{"class":"fighter","name":T("토르방 하르크","Torvan Hark")}}
isern={"id":"isern","cell":[75,90],"team":"neutral","facing":[1,0],"dialogue":"recruit_isern","story_id":"isern","when":["!isern_recruited","!isern_at_wagon"],
 "companion":{"class":"wizard","name":T("이세른 몰라스","Isern Mollas")}}
gob=lambda i,c,f,**k:{"id":i,"cell":c,"monster":"goblin_warrior","facing":f,"faction":"road_goblins",**k}
put_after('  {"id": "farm_wolf_a"',[torvan,isern,
 {"id":"grushak","cell":[78,120],"monster":"goblin_boss","facing":[0,1],"faction":"road_goblins","dialogue":"goblin_toll","story_id":"grushak"},
 gob("road_gob_a",[75,121],[0,1]),gob("road_gob_b",[82,121],[0,1]),gob("road_gob_c",[85,122],[-1,1]),
 {"id":"hamon","cell":[82,128],"team":"neutral","facing":[-1,0],"monster":"bandit","dialogue":"dying_merchant","story_id":"hamon"}])
rep('"dialogue": "recruit_tis", "story_id": "tis", "when": ["!tis_fled_toll"]','"dialogue": "recruit_tis", "story_id": "tis", "when": ["!tis_fled_toll", "!tis_recruited", "!tis_at_march"], "posts": [{"cell": [147, 74], "when": ["tis_owes"], "facing": [-1, 0], "dialogue": "tis_road"}]')
into('objects',[
 {"cell":[84,125],"id":"wagon_chest","material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.locked","art_open":"chest.open","lock":{"dc":15,"key":"","locked":True},"loot":{"honeyed_ham":4,"potion_of_healing":1,"gold":50}},
 {"cell":[74,126],"id":"oil_barrel","material":"wood","hp":4,"ac":15,"weight_kg":60,"art":"barrel.intact","contents":{"surface":"oil","radius":1}}])
ex=lambda i,c,ab,sk,dc,name,ok,bad,unlock=None,**k:{"id":i,"cell":c,**({"ability":ab,"skill":sk} if ab else {}),"dc":dc,"name":name,"success":{"text":ok,**({"unlock":unlock} if unlock else {}),**k},"fail":{"text":bad}}
into('examines',[
 ex("hamon_note",[83,129],"","",0,T("마차에 꽂힌 쪽지","Note on the Wagon"),
  T("마차 옆구리에 쪽지가 한 장 꽂혀 있습니다. 「잿개울 사당 사제에게 약값 외상 남음 — 하몬」","A note is pinned to the side of the wagon. \"Still owe the Ashbrook shrine priest for medicine — Hamon\""),
  T("마차에 꽂힌 쪽지가 빗물에 번져 「잿개울」과 「외상」만 읽힙니다.","Rain has washed over the note pinned to the wagon, and you can only read \"Ashbrook\" and \"owe.\""),["heard_ashbrook_healer"]),
 ex("caravan_wreck",[76,130],"wis","medicine",10,T("쓰러진 행렬","The Fallen Caravan"),
  T("죽은 이들의 손등에도 당신과 같은 반원이 있습니다. 낙인이 있는 사람만 쓰러진 뒤에도 숨이 붙어 있었습니다. 고블린의 칼에 [red]숨이 끊기기 전까지는[/red] 말입니다.","The dead have the same half-circle on their hands that you do. Only the marked were still breathing after they fell, [red]until the goblins' blades finished it.[/red]"),
  T("시신들이 하나같이 손등을 움켜쥐고 있습니다. 당신이 손가락을 떼어 보려 해도 이미 뻣뻣하게 굳었습니다.","Every one of the bodies is clutching the back of a hand. You try to loosen the fingers, but they've already gone stiff.")),
 ex("caravan_packs",[74,128],"int","investigation",5,T("행렬 짐 더미","Caravan Packs"),
  T("식량은 다 털렸는데, 고블린도 안 가져간 작은 나무 말이 하나 남아 있습니다. 다리 하나는 아직 깎다 만 나무토막입니다. 바닥에는 서툰 글씨로 '리네'라고 새겨져 있네요.","The food is all gone, but there's a small wooden horse that even the goblins didn't want. One of its legs is still an uncarved block. On the base, in clumsy letters, is the name 'RINE'."),
  T("찢어진 짐 자루들인데 식량은 부스러기까지 털렸습니다. 자루 하나에서 딱딱한 것이 만져집니다. 아무래도 장작 토막 같습니다.","The packs are torn open and picked clean to the last crumb. You can feel something hard at the bottom of one. It's probably just a stick of firewood."),["found_wooden_horse"]),
 ex("road_tracks",[73,124],"wis","survival",12,T("발자국","Tracks"),
  T("고블린 넷이 숲에서 나와 북쪽 길을 막고 섰습니다. 한 놈은 동쪽 덤불로 들어가서 나오지 않았습니다. 서쪽 나무 그늘로 돌면 눈에 덜 띄겠습니다.","Four goblins came out of the woods and stood across the north road. One went into the brush on the east side and hasn't come out. If you circle west under the trees, they're less likely to see you."),
  T("고블린 발자국이 잔뜩 엉켜 있어서, 몇인지 세다가 번번이 놓칩니다.","The goblin tracks are all in a tangle, and every time you try to count them you lose your place."),["knows_brush_goblin"]),
 ex("border_stone",[76,91],"int","history",12,T("국경 표석","The Border Stone"),
  T("옛 순찰대가 세운 표석입니다. 「일곱째 순찰. 해 기우는 쪽을 지켜라. ─── ─── ───」 그 아래 석 줄은 누가 글자째 떼어 갔습니다. 떼어 낸 자리의 정 자국이 아직 하얗습니다. 끝에는 반원 하나와 그 아래 줄 다섯이 덧새겨져 있습니다.","The old patrol set up this stone. \"Seventh patrol. Watch the leaning sun. ─── ─── ───\" Someone has cut away the three lines below, letters and all. The chisel marks are still white. At the end, a half-circle with five lines below it has been added."),
  T("오래된 순찰 기록인데 닳아서 읽기가 어렵습니다. 아래쪽 석 줄은 아예 떼어 낸 것처럼 우묵합니다.","It's an old patrol record, too worn to read with any ease. Lower down there are three hollows, as if whole lines had been cut out."),["border_stone_read"]),
 ex("isern_line_a",[63,109],"","",0,T("글자가 있는 디딤돌","A Step With Letters"),
  T("사당 문턱에 깐 돌 하나가 뒤집혀 놓였습니다. 모서리를 들어 보니 안쪽에 글자가 있습니다. 「저녁이 오면 문을 닫고」","One of the stones at the shrine's threshold was laid face down. You lift a corner and find letters underneath. \"When evening comes, shut the gate\""),
  T("사당 문턱에 깐 돌입니다.","A stone laid at the shrine's threshold."),["isern_line_shrine"]),
 ex("isern_line_b",[56,101],"","",0,T("농가 울타리의 고임돌","The Stone Under the Farm Fence"),
  T("울타리 기둥을 괴어 둔 돌에 이끼가 끼어 있습니다. 문질러 보니 글자가 나옵니다. 「종이 울리면 열어라」","The stone propping up the fence post is furred with moss. You rub it and letters come up. \"When the bell rings, open it\""),
  T("울타리 기둥을 괸 돌입니다.","A stone propping up a fence post."),["isern_line_farm"]),
 ex("isern_line_c",[73,86],"","",0,T("다리 옆 빨랫돌","The Washing Stone by the Bridge"),
  T("물가의 빨랫돌이 유난히 반듯합니다. 물을 끼얹자 닳은 글자가 도드라집니다. 「닫는 손은 안쪽에 남는다」","The washing stone at the water's edge is oddly square. Splash some water on it and worn letters stand out. \"The hand that shuts it stays inside\""),
  T("물가에 놓인 빨랫돌입니다.","A washing stone by the water."),["isern_line_bridge"])])
rep('"allies": [','"allies": [{"zone": "south_road", "faction": "hark"}, {"zone": "shrine", "faction": "hark", "when": ["bruna_fight_together"]}, ')
fe=[{"flag":"knows_wagon_chest","effects":[{"type":"mark","object":"wagon_chest","text":T("식량 궤짝(잠김)","Food chest (locked)")}]},
 {"flag":"wagon_latch_known","effects":[{"type":"unlock","object":"wagon_chest"}]},
 {"flag":"knows_brush_goblin","effects":[{"type":"mark","spawn":"road_gob_c","text":T("덤불에 숨은 고블린","Goblin hidden in the brush")}]}]
if '\n "flag_effects": [' in s: into('flag_effects',fe)
else: rep('\n "waypoints": [','\n "flag_effects": [\n'+',\n'.join('  '+J(x) for x in fe)+'\n ],\n "waypoints": [')
d=json.loads(s)
# 짧은 목록은 구조로: 소품·막힘·이야기 자국
props=[("cart","broken",85,128),("cart","broken",74,130),("debris_wood","planks",83,130),("abandoned_things","bundle",75,127),("sack","open",85,124),("crate","broken",83,124),("crows","few",72,127),
 ("broken_weapon","arrows",80,123),("footprints","dust",77,123),("rune_stone","dormant",76,90),("wood_fence","rail",56,100),("bench",None,148,73)]
a=s.index('  "props": ['); j=s.index('\n',a)
ins=[]
for k,v,x,y in props:
    p={"id":k,"at":[x,y]}
    if v: p["v"]=v
    ins.append('   '+J(p))
s=s[:j]+'\n'+',\n'.join(ins)+','+s[j:] if s[a:j].rstrip().endswith('[') else s[:a]+'  "props": ['+', '.join(x.strip() for x in ins)+', '+s[a+len('  "props": ['):]
blocks=[[85,128],[86,128],[74,130],[73,130],[76,90]]
a='\n "flags": ['; assert s.count(a)==1; k=s.index(a)+len(a)
s=s[:k]+', '.join(J({"cell":c,"flags":["impassable"]}) for c in blocks)+', '+s[k:]
a='  "stories": ['; k=s.index(a)+len(a)
s=s[:k]+'\n   '+J({"scene":"last_stand","at":[79,123],"note_ko":"토르방이 버틴 자리"})+',\n   '+J({"scene":"tithe_taken","at":[83,126]})+',\n   '+J({"scene":"refugee_grave","at":[83,102],"when":["torvan_met"]})+',\n   '+J({"scene":"refugee_grave","at":[86,102],"when":["torvan_graves_done"]})+','+s[k:]
json.loads(s); open(F,'w').write(s); print('ok')

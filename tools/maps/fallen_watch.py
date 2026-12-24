"""무너진 초소 — 맵 JSON을 직접 고치는 도구(원본 = data/maps/fallen_watch.json). 다시 돌려도 결과가 같다."""
from base import *
F='data/maps/fallen_watch.json'; d=json.load(open(F)); a=d['art']
rows=d['rows']
for y in(13,14): rows[y]=rows[y][:29]+'222'+rows[y][32:]
def put(key,items,k='id'):
    ids=[i[k] for i in items]; d[key]=[o for o in d.get(key,[]) if o.get(k) not in ids]+items
KEEP=[f for f in d['flags'] if f['cell'] not in([32,13],[29,13],[29,14])]
d['flags']=KEEP+[{"cell":[32,13],"flags":["climb"]}]
BL=[" "*25]*7
IN=[" "*25," "*25," "+"."*23+" "," "+"."*23+" "," "+"."*23+" "," "+"."*23+" "," "*25]
d['houses']=[{"id":"toppled_tower","note_ko":"쓰러진 감시탑 속 — 오솔길(5,14)의 부러진 밑동으로 들어가 절벽 들판 서쪽 턱(31,13)으로 나온다. 가운데 금 간 바닥은 무거우면 동굴 웅덩이로 꺼진다. 밧줄을 내리면 동굴(20,11)과 이어진다","at":[6,11],"base":0,"style":"keep","material":"stone","open":True,
"storeys":[{"level":2,"wall_h":2.0,"rows":BL,"props":[]},
{"level":3,"wall_h":2.4,"name":T("쓰러진 감시탑 속","Inside the Fallen Watchtower"),"rows":IN,"deck":{"kind":"tube","r":2.5,"ribs":5.5,"windows":[4.5,16.5,21.5],"floor_windows":[13.5]},
 "mood":{"exposure":0.86,"tint":[1.06,0.98,0.88],"shadow":[0.82,0.92,1.12]},
 "flags":[{"rect":[0,0,25,7],"flags":["no_camp"]}],
 "light_sources":[L("tower_win_a",4,3,2,4),L("tower_win_b",17,3,2,4),L("tower_win_c",22,3,2,4)],
 "props":[["bedroll","used",19,2],["broken_weapon","arrows",7,4],["skeleton","lying",18,5],["barrel","broken",2,2],["rubble","scatter",11,5],["cobweb","corner_l",8,2],["glow_crack","dead",10,4],["glow_crack","dead_b",11,5]],
 "objects":[crate("tower_crate",[20,2],{"honeyed_ham":2,"gold":20})],
 "examines":[ex("tower_crack",[8,3],"wis","survival",10,T("금 간 바닥","The Cracked Floor"),T("앞쪽 돌바닥이 아래 동굴 위에 떠 있다. 가운데 넷은 한 사람 무게도 못 버틴다. 벽에 붙어서 지나가면 된다.","The stones ahead hang over the cave below. The four in the middle will not hold one person. Keep to the wall."),T("바닥에 금이 가 있다. 아래에서 물소리가 난다.","The floor is cracked. You can hear water below.")),
  ex("tower_log",[17,5],"int","history",10,T("탑지기의 수첩","The Watchman's Notebook"),T("마지막 장: 「해가 한 번 꿀렁하더니 땅이 따라 꿀렁했다. 탑이 운다. 내려가야 하는데 계단이 벽이 되었다.」","The last page: \"The sun lurched, and the ground lurched after it. The tower is groaning. I should go down, but the stairs have become a wall.\""),T("물에 젖어 번진 글씨뿐이다. '해'라는 글자만 읽힌다.","The ink has run. You can only make out the word 'sun'."))]}]}]
Z=zones_of(d['houses'],46,30)[("toppled_tower",1)]; zx,zy=Z
d['links']=[{"a":[5,14],"b":[zx+1,zy+4],"kind":"cave","art_a":"","art_b":"","name":T("부러진 밑동으로 기어들기","Crawl into the broken base"),"name_b":T("오솔길로 나가기","Climb out to the trail")},
{"a":[zx+23,zy+3],"b":[31,13],"kind":"cave","art_a":"","art_b":"","name":T("탑 머리로 나가기(절벽 들판)","Climb out at the tower's crown"),"name_b":T("쓰러진 탑 속으로 들어가기","Climb into the fallen tower")},
{"a":[zx+13,zy+3],"b":[20,11],"kind":"rope","name":T("바닥 창으로 밧줄 타고 내려가기","Rope down through the window in the floor"),"name_b":T("밧줄 타고 탑 속으로 오르기","Climb the rope into the tower"),"bar":{"flag":"watch_rope_down","end":"a","text":T("천장 구멍이 보이지만 손이 닿지 않는다. 위에서 밧줄을 내려야 한다","There is a hole in the ceiling, out of reach. Someone would have to lower a rope from above"),"open":T("밧줄을 내렸다 — 이제 동굴과 탑 속을 오간다","You drop a rope. The cave and the tower are joined now")}}]
put('collapses',[{"id":"tower_crack_floor","note_ko":"쓰러진 탑 가운데 금 간 바닥 — 한 사람 무게에 꺼져 아래 동굴 웅덩이로 떨어진다(북쪽 두 줄은 안전)","cells":[[zx+10,zy+4],[zx+11,zy+4],[zx+10,zy+5],[zx+11,zy+5]],"drop":2,"max_kg":40,"below":[17-(zx+10),9-(zy+4)]}])
put('discoveries',[{"zone":"toppled_tower_f2","size":"small","name":T("쓰러진 감시탑 속","Inside the Fallen Watchtower")}],'zone')
d['zones']=[z for z in d['zones'] if z['id']!='toppled_tower_f2']+[{"id":"toppled_tower_f2","rect":[zx,zy,25,7]}]
a['props']=[p for p in a['props'] if p['at'] not in([2,17],[22,17],[23,17],[27,17])]
a['ruin_build']=[b for b in a['ruin_build'] if b['kind'] not in('toppled','stump')]+[
 {"kind":"toppled","x0":5.9,"y0":1.7,"z0":15.3,"x1":28.6,"y1":2.8,"z1":14.1,"r":2.1,"bands":[6.0,11.5,17.0],"windows":[3.2,8.8,14.2,20.0],"flare":True,"ivy":6},
 {"kind":"stump","x":2.0,"z":14.2,"r":1.9,"h":3.4}]
a['moods']=[{"exposure":1.0},{"zone":"cave","exposure":0.92,"tint":[0.88,1.0,1.14],"shadow":[0.78,0.92,1.2]},{"zone":"cliff","exposure":1.05,"tint":[1.16,1.0,0.82],"shadow":[1.0,0.92,1.02]}]
d['movers']=[{"id":"cave_shaft","kind":"shaft","cell":[20.5,11.2],"y":0,"top":4.2,"lean":0.5,"w0":0.7,"w1":2.0,"col":[1.0,0.86,0.6,0.34],"when":["watch_rope_down"]},
 {"kind":"banner","cell":[2.2,16.1],"y":3.1,"w":0.9,"len":1.7,"col":"#7a3a34","wind":0.8},{"kind":"banner","cell":[40.4,8.05],"y":4.4,"w":0.8,"len":1.5,"col":"#7a3a34","wind":1.0}]
open(F,'w').write(dump(d)+'\n')
cut("watch_arrive","fallen_watch",{"arrive":True},[
 {"cam":[8,8],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":1.0,"text":T("그날 밤, 하늘이 한 번 꿀렁했다.","That night, the sky lurched once.")},
 {"wait":2.6,"sfx":"far_bell"},
 {"fade":0,"fade_sec":0.9,"cam":[19,15],"zoom":0.5,"sec":0.6,"shake":0.3,"sfx":"thunder","light":{"exposure":1.35,"tint":[1.3,0.95,0.6]},"light_sec":0.1,"wait":0.8},
 {"light":{"exposure":1.0,"tint":[1.1,0.98,0.86]},"light_sec":2.0,"cam":[24,15],"zoom":0.5,"sec":4.0,"title":T("무너진 초소","The Fallen Watch"),"sub":T("탑은 그날 밤 골짜기 위로 쓰러졌다","The tower came down across the ridge that same night")},
 {"cam":[6,7],"zoom":1.0,"sec":2.2}])
cut("watch_torvan","fallen_watch",{"zone":"cliff"},[
 {"cam":"torvan","zoom":0.5,"sec":1.8,"text":T("부러진 망루 위에 한 사람이 매달려 있다. 아래를 오우거 둘이 돌고 있다.","Someone is holding out atop the broken watchpost. Two ogres circle below.")},
 {"cam":"torvan","zoom":1.0,"sec":1.8,"sfx":"amb_dread"}],["!torvan_in_party","!torvan_recruited"])

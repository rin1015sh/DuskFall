"""잿개울 골짜기 — 저녁이 가장 먼저 닿은 골짜기(2026-12-24). 맵 JSON을 직접 고친다(원본 = data/maps/ashbrook_vale.json). 지형·전투 자리는 그대로, 볼거리·지름길·장면만 얹는다."""
from base import *
F='data/maps/ashbrook_vale.json'; d=json.load(open(F)); a=d['art']
g=lambda i,fn,x,z,**k:{"id":i,"kind":"custom","file":"vale_mesh","fn":fn,"cell":[x,z],"y":0.0,**k}
d['movers']=[g("tollhouse","tollhouse",71,80,w=2.6,seed=3),
 g("rib_hall","ribhall",30,37,len=10.5,r=2.4,h=3.3,seed=4),g("rib_hut_a","ribhall",21,43,len=4.6,r=1.6,h=2.2,seed=9),g("rib_hut_b","ribhall",40,40,len=4.4,r=1.6,h=2.1,seed=12),
 g("bone_gate","bones",36.5,56,len=5.0,n=12,seed=6),g("bone_line_a","bones",24,48,len=5.5,n=12,seed=7),g("bone_line_b","bones",36,46,len=5.0,n=11,seed=8)]
P0={(24,40),(37,38)}
huts={(x,y) for cx,cz,l,r in((30,37,10,2),(21,43,4,1),(40,40,4,1)) for x in range(cx-l//2,cx+l//2+1) for y in range(cz-r,cz+r)}
posts={(34,56),(39,56),(21,48),(27,48),(33,46),(38,46)}
used={tuple(o['cell']) for k in('objects','spawns','examines','light_sources') for o in d[k]}
print('겹침',sorted((huts|posts)&used)); nb=(huts|posts)-used
toll={(69,79),(69,80),(69,81),(73,79),(73,80),(73,81)}
a['props']=[p for p in a['props'] if not(p['id']=='tent' and tuple(p['at']) in P0) and tuple(p['at']) not in huts|{(91,22)}]
a['vale_block']=[list(c) for c in sorted(nb)]
d['flags']=[f for f in d['flags'] if tuple(f['cell']) not in nb]+[{"cell":list(c),"flags":["impassable"]} for c in sorted(nb)]
HOLE=[91,22]; DENB=[210,33]
d['links']=[l for l in d['links'] if l['b']!=DENB]+[{"a":HOLE,"b":DENB,"kind":"hatch","name":T("탑 밑 굴로 내려가기","Down into the burrow under the tower"),"name_b":T("감시탑 대지로 올라가기","Up to the tower bluff"),
 "bar":{"flag":"av_den_hatch","end":"a","text":T("돌 뚜껑이 꿈쩍도 않는다. 아래에서 거미줄과 쐐기가 물고 있다.","The stone lid won't budge. Webbing and a wedge hold it from below.")}}]
d['examines']=[e for e in d['examines'] if e['id'] not in('toll_loot','rib_hall_look')]+[
 ex("toll_loot",[72,83],"int","investigation",10,T("다리 위의 집","The House on the Bridge"),
  T("다리를 지나려면 저 집 밑으로 가야 한다. 처마에 매단 것은 간판이 아니라 물건이다. 국자, 말편자, 아이 신발. 돈이 없는 사람한테서 받은 값이다.","The only way over the bridge is under that house. What hangs from the eaves isn't a sign. It's belongings: a ladle, a horseshoe, a child's shoe. It's what they took from people who had no coin."),
  T("다리를 지나려면 저 집 밑으로 가야 한다.","The only way over the bridge is under that house.")),
 ex("rib_hall_look",[33,41],"int","nature",12,T("갈비뼈 집","The Rib Hall"),
  T("산만 한 짐승의 갈비다. 고블린이 잡은 것이 아니다. 저녁이 처음 내려온 날 골짜기를 건너다 그대로 누웠고, 그들은 그 안에서 산다. 천은 모두 잿개울 사람들의 이불이다.","The ribs of a beast the size of a hill. The goblins didn't kill it. It was crossing the valley the day the evening first came down, and it lay down where it stood. They live inside it. Every scrap of cloth is a blanket from Ashbrook."),
  T("산만 한 짐승의 갈비다. 고블린은 그 안에서 산다.","The ribs of a beast the size of a hill. The goblins live inside it."))]
a['moods']=[{"exposure":1.0,"tint":[1.05,0.99,0.9],"shadow":[0.96,0.92,0.98]},{"zone":"hollow","exposure":0.93,"tint":[1.0,0.98,0.8],"shadow":[0.78,0.82,0.7]},{"zone":"grove","exposure":0.88,"tint":[0.92,0.94,1.06],"shadow":[0.66,0.68,0.95]},{"zone":"farm","exposure":0.97,"tint":[1.1,0.94,0.82],"shadow":[0.92,0.76,0.72]},{"zone":"tower","exposure":1.05,"tint":[1.2,1.0,0.78],"shadow":[0.96,0.8,0.88]}]
open(F,'w').write(dump(d)+'\n')
cut("vale_arrive","ashbrook_vale",{"arrive":True},[
 {"cam":"party","zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.3},
 {"fade":0,"fade_sec":1.0,"cam":[74,112],"zoom":0.5,"sec":3.4,"text":T("숲이 끝나고 골짜기가 열린다.","The forest ends, and the valley opens.")},
 {"cam":[71,78],"zoom":0.5,"sec":3.6,"text":T("십오 년 전, 저녁이 가장 먼저 내려온 곳이다.","Fifteen years ago, this is where the evening came down first.")},
 {"cam":[82,20],"zoom":0.5,"sec":4.4,"light":{"exposure":1.06,"tint":[1.2,1.0,0.8]},"light_sec":2.5,"title":T("잿개울 골짜기","Ashbrook Vale"),"sub":T("저녁이 먼저 닿은 골짜기","The First Valley the Evening Touched")},
 {"cam":"party","zoom":1.0,"cut":True,"fade":0}])
cut("vale_hollow","ashbrook_vale",{"zone":"hollow"},[
 {"cam":[36,54],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.3,"wait":0.2},
 {"fade":0,"fade_sec":0.7,"cam":[34,47],"zoom":1.0,"sec":2.8,"text":T("뼈가 바람에 부딪친다. 이불을 기운 천이 펄럭인다.","Bones knock together in the wind. Patched blankets flap.")},
 {"cam":[30,40],"zoom":1.0,"sec":2.4,"title":T("고블린 분지","The Goblin Hollow")},
 {"cam":"party","zoom":1.0,"sec":1.2}])

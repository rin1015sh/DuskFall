"""호박 정원 — 맵 JSON을 직접 고치는 도구(원본 = data/maps/amber_garden.json). 다시 돌려도 결과가 같다.
가운데 정원의 자리는 그대로 두고, 둘레 숲을 허공으로 바꾸고 기억 방 셋(식탁·요람·왕좌)과 아래 조각 둘, 숨은 방을 동쪽으로 고리처럼 잇는다."""
from base import *
from isles import Sky
F='data/maps/amber_garden.json'; d=json.load(open(F)); a=d['art']
WI,HE=66,50; d['size']=[WI,HE]
# ── 섬 모양 ── g 정원 섬(그대로) c 자갈 디딤길 t 식탁 k 요람 h 왕좌 f 떨어진 조각 b 마지막 방
s=Sky(WI,HE)
s.path([(35.5,16),(41,15)],2,'c'); s.path([(50,16),(55,20)],2,'c'); s.path([(56,26),(53,32)],2,'c'); s.path([(45,38),(36,39),(24,38)],2,'c')
s.path([(42,28),(46,33)],2,'c'); s.path([(9,42),(10,37)],2,'c')
s.blob(46,13,7,5.6,'t',1); s.blob(57,23,5.6,5,'k',2); s.blob(49.5,35,7,5.6,'h',3); s.blob(41,27,3.4,3,'f',4,0.4); s.blob(9,45,4,3,'f',5,0.4); s.blob(60,43,4.8,4,'b',6)
for i,(x,y,r) in enumerate([(39.8,5.5,1.5),(61.8,12.5,1.9),(61.6,31.8,1.6),(37.8,22.6,1.0),(29.5,45,2.4),(17,46.5,1.8),(56.5,8,1.4),(39.5,45.5,1.9),(48,24.5,1.3),(2.2,45.6,1.2)]): s.blob(x,y,r,r*0.8,'i',20+i,0.5)
s.poly([(1.2,19.5),(3.4,2.6),(37,2.6),(37.6,20),(37,35),(25,35.6),(25,39.4),(16,39.4),(4,39),(1.4,35)],'g',7,1.0)
for x in range(16,25):   # 이동 칸 둘레는 곧게
    for y in(37,38,39): s.put(x,y,'g')
s.path([(9.5,38),(9.5,42)],2,'c',False)
for y in range(4,34):    # 담 밑은 늘 땅
    for x in range(5,36): s.put(x,y,'g')
for x in range(41):
    if s.g[40][x]=='g': s.put(x,40,' ')
LEG={" ":{"material":"stone","floor":"void","height":0,"flags":["impassable"]},
 "c":{"material":"stone","floor":"floor_cobble","height":1,"clear":True},
 "t":{"material":"stone","floor":"floor_flag","height":1},"k":{"material":"grass","floor":"ground_grass","height":1},"h":{"material":"stone","floor":"floor_cobble","height":1},
 "f":{"material":"grass","floor":"ground_grass","height":1},"b":{"material":"stone","floor":"floor_flag","height":1},
 "i":{"material":"grass","floor":"ground_grass","height":1,"flags":["impassable"]}}
BRA=[[x,y] for y in range(24,31) for x in range(5,10) if not(x==9 and y in(24,30))]   # 서쪽 담 귀퉁이
BRB=[[x,y] for y in range(20,26) for x in range(30,36) if not(x==30 and y in(20,25))]   # 동쪽 담 귀퉁이
def terrace(cells):
    x0=min(c[0] for c in cells); y0=min(c[1] for c in cells); x1=max(c[0] for c in cells); y1=max(c[1] for c in cells)
    return {"type":"mask","note_ko":"[섬] 금 간 테라스 — 정원이 깨어나면 떨어진다","at":[x0,y0],"rows":[''.join('q' if [x,y] in cells and x not in(5,35) else '.' for x in range(x0,x1+1)) for y in range(y0,y1+1)],"legend":{"q":{"material":"stone","floor":"floor_flag"}}}
base=[l for l in d['layers'] if '[섬]' not in l['note_ko' if 'note_ko' in l else 'type'] and not l.get('note_ko','').startswith(('정원 밖 숲','동쪽 숲','담 밖 풀'))]
fl=[l for l in base if l['type']=='scatter']; base=[l for l in base if l['type']!='scatter']
for l in fl: l['avoid_floors']=["floor_dirt","floor_cobble","floor_flag","void"]
d['layers']=base+[
 {"type":"mask","note_ko":"[섬] 허공과 떠 있는 조각","rows":s.rows(),"legend":LEG},
 {"type":"mask","note_ko":"[섬] 동쪽 담이 트인 자리 — 식탁 방으로","at":[35,15],"rows":["o","o"],"legend":{"o":{"material":"stone","floor":"floor_cobble","height":1,"clear":True}}},
 {"type":"region","note_ko":"[섬] 왕좌 단","points":R(47,31,52,33),"height":2,"wobble":0,"edge":"none","material":"stone","floor":"floor_flag"},
 terrace(BRA),terrace(BRB),
 {"type":"flags","note_ko":"[섬] 기억 속에서는 쉬지 못한다","points":R(36,0,65,49),"flags":["no_camp"]}]+fl+[
 {"type":"scatter","note_ko":"[섬] 담 밖 풀·낙엽","points":[[0,0],[40,0],[40,50],[0,50]],"props":[["grass_tall",4,"dry"],["weeds",3,"tuft_dry"],["fallen_leaves",3,"autumn"],["flowers",2,"white"]],"density":0.12,"min_gap":1,"block":False,"avoid_floors":["floor_dirt","floor_cobble","floor_flag","void"]},
 {"type":"scatter","note_ko":"[섬] 요람 섬 들꽃","points":R(50,17,63,29),"props":[["flowers",5,"mixed_a"],["flowers",4,"yellow"],["grass_tall",1,"dry"]],"density":0.3,"min_gap":1,"block":False,"avoid_floors":["floor_cobble","void"]}]
def put(key,items,k='id'):
    ids=[i[k] for i in items]; d[key]=[o for o in d.get(key,[]) if o.get(k) not in ids]+items
# ── 구역·발견 ──
put('zones',[{"id":"memory_table","points":R(39,7,53,18)},{"id":"memory_cradle","points":R(51,17,63,29)},{"id":"memory_throne","points":R(42,29,57,41)},{"id":"memory_last","points":R(55,38,65,48)}])
put('discoveries',[{"zone":"memory_table","size":"small","name":T("멈춘 저녁상","The Stopped Supper")},{"zone":"memory_cradle","size":"small","name":T("흔들리지 않는 요람","The Still Cradle")},
 {"zone":"memory_throne","size":"small","name":T("이름을 읽던 자리","Where the Names Were Read")},{"zone":"memory_last","size":"small","name":T("그가 보여 주지 않은 방","The Room He Did Not Show")}],'zone')
# ── 소품 ── 무너질 자리의 덤불은 옮긴다
MOVE={(7,24):(7,19),(9,28):(10,31),(33,24):(33,17)}
for p in a['props']:
    if tuple(p['at']) in MOVE and p['id']=='bush': p['at']=list(MOVE[tuple(p['at'])])
def mv(c): return list(MOVE.get(tuple(c),c))
a['ruin_block']=[mv(c) for c in a['ruin_block']]
NEW=[P("long_table","set",46,12),P("chair","n",45,14),P("chair","n",47,14),P("chair","s",44,10),P("chair","s",46,10),P("chair","s",48,10),P("chair","toppled",49,14),
 P("candelabra","lit",42,10),P("candelabra","lit",50,10),P("carpet","red",46,13),P("potted_plant","tree",41,13),P("bookshelf_tall","half",43,8),P("drinkware","toppled",44,15),
 P("armchair","worn",55,21),P("carpet","round",57,23),P("nightstand","candle",59,21),P("books","open",55,24),P("tree_broadleaf","autumn",60,24),P("flower_box","flowers",54,26),
 P("candelabra","lit",47,31),P("candelabra","lit",52,31),P("carpet","blue",49,34),P("scrolls","pile",46,34),P("scrolls","open",48,36),P("papers","a",50,36),P("papers","b",52,35),P("papers","a",47,37),P("papers","b",51,38),P("books","tall",53,34),P("scrolls","case",45,36),P("books","scattered",54,37),
 P("bed","made",60,41),P("chair","e",58,42),P("nightstand","candle",62,41),P("flowers","white",61,43),P("flowers","white",59,44),P("flowers","white",57,43),P("flowers","white",62,44),
 P("glow_crack","dead",6,26),P("glow_crack","dead_b",8,28),P("glow_crack","dead_b",7,29),P("glow_crack","dead",32,22),P("glow_crack","dead_b",33,24),P("glow_crack","dead_b",31,21),
 P("rubble","scatter",40,28),P("rubble","scatter",8,45),P("statue","broken",42,26),P("fallen_leaves","autumn",10,45)]
SOL=[p['at'] for p in NEW if p['id'] in('long_table','chair','candelabra','potted_plant','bookshelf_tall','armchair','nightstand','tree_broadleaf','flower_box','bed','statue') or (p['id'],p['v']) in(("scrolls","pile"),("books","tall"),("scrolls","case"))]
SOL+=[[45,12],[47,12],[61,41],[49,31],[50,31],[49,32],[50,32]]+[[56,22],[57,22]]
old=set(map(tuple,a.get('isle_props',[])))
a['props']=[p for p in a['props'] if tuple(p['at']) not in old]+NEW; a['isle_props']=[p['at'] for p in NEW]
f0=[mv(f['cell']) for f in d['flags'] if tuple(f['cell']) not in set(map(tuple,a.get('isle_solid',[])))]
a['isle_solid']=SOL; d['flags']=[{"cell":c,"flags":["impassable"]} for c in f0+SOL]
KIND=('upfall','cradle','throne')
a['ruin_build']=[b for b in a['ruin_build'] if b['kind'] not in KIND and not b.get('isle')]+[
 {"kind":"cradle","x":57.0,"z":22.5},{"kind":"throne","x":50.0,"z":32.0,"s":1.0},
 {"kind":"upfall","x0":29.6,"x1":33.2,"top":1.1,"bot":-9.0,"z":36.0,"col":"#fff0d0"},{"kind":"upfall","x0":46.4,"x1":47.6,"top":1.05,"bot":-9.0,"z":41.6,"col":"#fff0d0"},
 {"kind":"column","isle":1,"x":42.2,"z":8.2,"y":1.0,"h":2.6,"r":0.24},{"kind":"column","isle":1,"x":49.8,"z":8.2,"y":1.0,"h":1.5,"r":0.24},
 {"kind":"column","isle":1,"x":45.6,"z":31.0,"y":1.0,"h":3.4,"r":0.26},{"kind":"column","isle":1,"x":54.4,"z":31.0,"y":1.0,"h":3.4,"r":0.26},{"kind":"column","isle":1,"x":44.4,"z":34.0,"y":1.0,"h":1.2,"r":0.26},
 {"kind":"rubble","isle":1,"x":54.8,"z":33.6,"n":7,"spread":0.6},{"kind":"rubble","isle":1,"x":36.4,"z":17.4,"n":6,"spread":0.5}]
d['flags']+=[{"cell":[45,31],"flags":["impassable"]},{"cell":[54,31],"flags":["impassable"]},{"cell":[42,8],"flags":["impassable"]},{"cell":[49,8],"flags":["impassable"]},{"cell":[44,34],"flags":["impassable"]}]
seen=set(); d['flags']=[f for f in d['flags'] if tuple(f['cell']) not in seen and not seen.add(tuple(f['cell']))]
# ── 무너짐·지름길 ──
CR=[[x,y] for y in range(HE) for x in range(WI) if s.g[y][x]=='c' and 51<=x<=53 and 16<=y<=19]
put('collapses',[{"id":"garden_edge_west","note_ko":"거부하면 서쪽 귀퉁이가 떨어진다 — 서 있던 이는 아래 조각으로","cells":BRA,"drop":4,"below":[1,18]},
 {"id":"garden_edge_east","note_ko":"다음은 동쪽 귀퉁이","cells":BRB,"drop":4,"below":[8,5]},
 {"id":"memory_step","note_ko":"식탁과 요람 사이 금 간 디딤돌 — 밟으면 꺼져 그가 보여 주지 않은 방으로 떨어진다","cells":CR,"drop":3,"below":[60-52,43-17],"max_kg":40}])
a['props']=[p for p in a['props'] if p['at'] not in CR]+[P("glow_crack","dead",*CR[len(CR)//2])]; a['isle_props'].append(CR[len(CR)//2])
d['links']=[{"a":[54,24],"b":[58,45],"kind":"rope","art_a":"rope_crossing.anchor","art_b":"rope_crossing.anchor","name":T("덩굴을 타고 아래 조각으로","Climb down the vine"),"name_b":T("늘어진 덩굴을 타고 오르기","Climb the hanging vine"),
 "bar":{"flag":"garden_vine_down","end":"a","text":T("덩굴이 저 아래 조각의 난간에 감겨 있다. 여기서는 풀 수 없다.","The vine is wound fast around something on the island far below. It can't be freed from here.")}}]
d['arenas']=[{"id":"garden_west","faction":"garden_keepers","break":{"collapse":"garden_edge_west","now":True,"flag":"garden_breaking","text":T("정원 서쪽 귀퉁이가 떨린다","The garden's western corner trembles")}},
 {"id":"garden_east","faction":"garden_keepers","break":{"collapse":"garden_edge_east","round":3,"flag":"garden_breaking_east","text":T("정원 동쪽 귀퉁이가 떨린다","The garden's eastern corner trembles")}}]
put('objects',[{"cell":[63,42],"id":"last_room_box","material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.closed","art_open":"chest.open","loot":{"gold":110,"potion_of_superior_healing":1}}])
one=ex
put('examines',[
 one("supper_table",[46,14],"int","investigation",10,T("식지 않은 저녁상","The Supper That Never Cooled"),
  T("수프에서 김이 오르다 멈췄다. 자리는 일곱. 여섯 자리의 의자는 바르게 놓였고 하나만 넘어져 있다. 늘 늦던 셋째가 막 뛰어 들어온 날인 모양이다.","Steam stands still above the soup. There are seven places. Six chairs sit straight; the seventh lies on its side. This must be the evening the third child, always late, came running in."),
  T("수프에서 김이 오르다 멈췄다. 자리는 일곱이다.","Steam stands still above the soup. The table is laid for seven.")),
 one("still_cradle",[57,24],"wis","insight",10,T("흔들리지 않는 요람","The Still Cradle"),
  T("요람은 비어 있고 이불만 따뜻하다. 옆 의자의 팔걸이가 왼쪽만 닳았다. 여기서도 그는 왼손으로 짚고 일어났다. 아기가 울 때마다.","The cradle is empty, but the blanket is warm. The chair beside it is worn on the left arm only. Here too he leaned on that hand to rise, each time the baby cried."),
  T("요람은 비어 있고 이불만 따뜻하다.","The cradle is empty, but the blanket is warm.")),
 one("name_rolls",[48,35],"int","history",12,T("이름이 적힌 두루마리","The Rolls of Names"),
  T("해마다 한 두루마리. 그해 죽은 이들의 이름이다. 뒤로 갈수록 글씨가 작아진다. 종이가 모자랐던 게 아니라, 크게 쓰기가 힘들어진 것이다.","One roll for every year: the names of that year's dead. The hand grows smaller toward the end. He wasn't short of paper. It had become hard to write them large."),
  T("해마다 한 두루마리. 그해 죽은 이들의 이름이다.","One roll for every year: the names of that year's dead.")),
 one("last_bed",[60,43],"wis","insight",12,T("그가 보여 주지 않은 방","The Room He Did Not Show"),
  T("베개에 눌린 자국이 하나. 그 옆에 의자가 하나. 다른 방은 다 멈춘 순간인데 여기만 아무 일도 멈춰 있지 않다. 왕비 리세아는 이미 떠났고, 그는 이 순간만은 붙잡지 않았다. 붙잡을 수가 없었을 것이다.","A hollow in the pillow. One chair beside the bed. Every other room holds a moment; this one holds nothing at all. Queen Lisea had already gone, and this was the one moment he did not keep. Perhaps he could not bear to."),
  T("베개에 눌린 자국이 하나. 그 옆에 의자가 하나. 다른 방들과 달리 여기에는 아무도, 아무 일도 없다.","A hollow in the pillow. One chair beside the bed. Unlike the other rooms, nothing here is held.")),
 one("cracked_step",[50,15],"wis","survival",10,T("금 간 디딤돌","The Cracked Step"),
  T("가운데 돌이 한 사람 무게도 못 버티게 갈라졌다. 틈 아래로 다른 조각이 하나 보인다. 창에 불이 켜져 있다. 길은 왕좌 쪽으로도 돌아갈 수 있다.","The middle stones are split; they won't bear one person's weight. Through the gap you glimpse another island below, with a candle burning. You could also go round by the throne."),
  T("돌에 금이 가 있다. 밟으면 버틸 것 같지 않다.","The stones are cracked. They don't look like they'd hold."))])
# ── 빛·하늘·움직임 ──
a['surround']=False; a['void']={"hi":"#ffb765","mid":"#a85a50","lo":"#43304f","drift":0.05,"sun":[31,46,5.5]}
a['moods']=[{"exposure":1.0,"tint":[1.08,0.99,0.88]},{"zone":"memory_table","exposure":0.96,"tint":[1.24,0.98,0.72],"shadow":[1.0,0.84,0.82]},
 {"zone":"memory_cradle","exposure":1.08,"tint":[1.12,1.0,0.98],"shadow":[1.0,0.9,1.06]},{"zone":"memory_throne","exposure":0.88,"tint":[1.1,0.9,0.86],"shadow":[0.8,0.72,1.05]},
 {"zone":"memory_last","exposure":0.74,"tint":[0.8,0.94,1.24],"shadow":[0.62,0.74,1.16],"sat":0.75},
 {"when":["garden_awake"],"exposure":0.9,"tint":[1.26,0.82,0.62],"shadow":[0.86,0.62,0.86],"sec":1.2}]
d['movers']=[
 {"kind":"lantern","cell":[46,13],"y":2.2,"n":9,"w":10,"h":2.5,"still":True},{"kind":"shaft","cell":[60.0,42.0],"y":0,"top":5.0,"lean":0.3,"w0":0.6,"w1":1.8,"col":[0.7,0.86,1.0,0.22]}]
put('light_sources',[L("mem_table_a",42,10,3,5),L("mem_table_b",50,10,3,5),L("mem_throne_a",47,31,3,5),L("mem_throne_b",52,31,3,5),L("mem_last",62,41,2,4)])
open(F,'w').write(dump(d)+'\n')
# ── 컷신 ──
cut("amber_arrive","amber_garden",{"arrive":True},[
 {"cam":[20.5,36],"zoom":1.5,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.8,"text":T("발밑에서 흙길이 끝난다.","The dirt road ends beneath your feet.")},
 {"fade":0,"fade_sec":1.2,"cam":[20.5,37],"zoom":1.0,"sec":2.4,"sfx":"amb_dread"},
 {"cam":[27,33],"zoom":0.5,"sec":4.5,"text":T("땅이 없다. 정원이 저녁 하늘 한가운데 떠 있다.","There is no ground. The garden hangs in the middle of the evening sky.")},
 {"cam":[46,24],"zoom":0.5,"sec":4.5,"title":T("호박 정원","The Amber Garden"),"sub":T("왕이 끝나지 않게 붙잡아 둔 순간들","The moments a king would not let end")},
 {"cam":[20.5,34],"zoom":1.0,"sec":2.4}])
cut("amber_defied","amber_garden",{"combat":True},[
 {"cam":[20.5,20],"zoom":1.0,"sec":0.8,"light":{"exposure":1.5,"tint":[1.3,1.0,0.7]},"light_sec":0.15,"sfx":"far_bell","text":T("멈춰 있던 꽃잎이 한꺼번에 떨어진다.","Every hanging petal falls at once.")},
 {"cam":[12,20],"zoom":1.0,"sec":1.6,"shake":0.2,"light":{"exposure":0.85,"tint":[1.26,0.82,0.62],"shadow":[0.86,0.62,0.86]},"light_sec":1.0},
 {"cam":[7.5,27],"zoom":1.0,"sec":1.6,"shake":0.45,"sfx":"thunder","text":T("왕이 붙잡던 손을 놓았다. 정원 귀퉁이가 갈라진다.","The king has let go. The corner of the garden is breaking away.")},
 {"cam":[20.5,22],"zoom":0.5,"sec":1.6}],["garden_breaking"])
if __name__=='__main__': s.show()

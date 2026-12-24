import sys; sys.path.insert(0,'/tmp/claude-0/s/702357965474/scratchpad')
from planlib import *
P='/home/user/DuskFall/data/maps/house_of_evening.json'
T=lambda ko,en:{"ko":ko,"en":en}
W="walk"
L=lambda i,x,y,b=1,d=3:{"id":i,"cell":[x,y],"bright":b,"dim":d}
def grid(w,h):
    g=[['.']*w for _ in range(h)]
    for x in range(w): g[0][x]=g[h-1][x]='#'
    for y in range(h): g[y][0]=g[y][w-1]='#'
    return g
def hw(g,y,x0,x1):
    for x in range(x0,x1+1): g[y][x]='#'
def vw(g,x,y0,y1):
    for y in range(y0,y1+1): g[y][x]='#'
def put_(g,s): 
    for x,y,c in s: g[y][x]=c
R=lambda g:[''.join(r) for r in g]
# ── 예배당 33×18, 왼위 (65,59): 제단 단·제의실·묘실 계단방·양옆 회랑(높이 +2)
g=grid(33,18)
hw(g,6,1,8); vw(g,8,1,6); put_(g,[(6,6,'d')])          # 제의실 (x66~72, y60~64)
hw(g,6,24,31); vw(g,24,1,6); put_(g,[(26,6,'d'),(30,1,'N')])  # 묘실 계단방
for y in range(2,6):
    for x in range(11,23): g[y][x]='a'                 # 제단 단(+1)
for x in (1,2,3,29,30,31):
    g[8][x]='1'
    for y in range(9,15): g[y][x]='2'                  # 회랑
put_(g,[(16,17,'.'),(17,17,'.')])
chapel={"level":5,"wall_h":5.4,"heights":{"a":1},"floor":"paver","rows":R(g),"props":[
["altar","plain",16,3],["temple_bell","frame",16,1],["magic_lamp","red",16,2,W],["rose_window","glowing",16,1],["lectern","open",14,5],["candlestick","lit",12,3],["candlestick","lit",20,3],
["shrine_statuette","gilded",11,2],["temple_font","water",22,7],
*[["pew","facing_n",x,y] for y in (7,10,13) for x in (5,8,24,27)],
["temple_column","banner",10,1],["temple_column","banner",22,1],["carpet","red",16,11],
["candles","lit",4,15,W],["candles","lit",28,15,W],["offering_box","post",19,15],
# 제의실
["dresser","closed",1,1],["coat_pegs","cloaks",3,1],["cabinet","closed",5,1],["reliquary","closed",7,1],["kitchen_table","clean",3,3],["books","stack",1,3],["basket","empty",7,4],["chair","n",3,4],
# 계단방
["candelabra","lit",25,1],["statue_robed","intact",27,1],["bench","base",27,4],["wall_tablet","a",28,1],
# 회랑 위
["statue_robed","intact",1,14],["statue_robed","intact",31,14],["bench","base",1,12],["bench","base",31,12],["candelabra","lit",1,10],["candelabra","lit",31,10],["chest","closed",1,16] if False else ["barrel","intact",1,16],["crate","stack",31,16],["carpet","green",26,3]]}
g=grid(33,18)
hw(g,7,1,31); hw(g,11,1,31)          # 가운데 동서 통로
for x in (8,16,24): vw(g,x,1,7); vw(g,x,11,16)
put_(g,[(4,7,'d'),(12,7,'d'),(20,7,'d'),(28,7,'d'),(4,11,'d'),(12,11,'d'),(20,11,'d'),(28,11,'d'),(30,1,'U')])
crypt={"level":3,"wall_h":3.4,"floor":"paver","name":T("예배당 묘실","Chapel Crypt"),
"light_sources":[L("crypt_stair",27,4,1,4),L("crypt_hall_w",8,9,1,4),L("crypt_hall_e",24,9,1,4),L("crypt_bier",12,4),L("crypt_store",4,13)],"rows":R(g),"props":[
["sarcophagus","closed",2,2],["sarcophagus","closed",5,2],["sarcophagus","closed",2,5],["candles","stubs",6,4,W],["wall_tablet","b",4,1],
["sarcophagus","closed",12,3],["statue_robed","intact",10,1],["statue_robed","intact",14,1],["candlestick","unlit",10,4],["candlestick","unlit",14,4],["wall_tablet","c",12,1],
["sarcophagus","ajar",18,2],["sarcophagus","closed",22,2],["sarcophagus","closed",22,5],["candles","unlit",20,2,W],["wall_tablet","a",20,1],
["statue","mossy",25,1],["bench","base",26,5],
["candelabra","unlit",1,9],["candelabra","unlit",31,9],["statue_robed","intact",16,8],
["crate","stack",1,12],["shrine_statuette","pair",3,12],["pew","short",6,14],["cabinet","broken",6,12],["crate","open",1,15],
["bookshelf","half",9,12],["books","tall",11,12],["desk","broken",13,13],["papers","stack",10,14,W],
["temple_bell","frame",20,13],["rope_coil","single",22,15,W],["temple_column","clustered",18,12],["temple_column","fluted",22,12],
["reliquary","grille",30,12],["offering_box","chest",26,12],["candles","unlit",30,14,W],["barrel","intact",25,15]]}
for l in crypt["light_sources"]: crypt["props"].append(["lantern","lit",*l["cell"],W])
ch={"id":"evening_chapel","note_ko":"저녁의 집 예배당 — 제단 단·제의실·묘실 계단방·양옆 회랑(높이 +2), 지하 묘실","at":[65,59],"base":3,"style":"abbey","material":"stone","zone":"chapel",
"roof":{"type":"ew","key":"slate","rise":0.52,"cross":[[81.5,7.0]],"turret":[81.5,67.0,1.0,2.6]},"storeys":[chapel],"cellar":crypt}
# ── 원장 회관 21×29, 왼위 (103,59)
g=grid(21,29)
hw(g,14,1,19); vw(g,7,1,14); hw(g,19,1,19); vw(g,11,19,27)
put_(g,[(10,14,'d'),(4,14,'d'),(7,9,'d'),(5,19,'d'),(15,19,'d'),(18,15,'U'),(0,15,'.'),(0,16,'.')])
h1={"level":4,"wall_h":4.0,"floor":"floorboard","rows":R(g),"props":[
# 원장실
["desk","cluttered",10,5],["armchair","s",10,4],["bookshelf","full",17,1],["bookshelf","full",19,1],["carpet","red",10,9],["fireplace","lit",15,1],["armchair","e",14,5],["armchair","w",17,5],["round_table","cloth",16,8],["cabinet","closed",9,1],["potted_plant","fern",19,12],["candelabra","lit",8,12],["tapestry","bands",11,1],["carpet","round",15,7],["books","scattered",12,9,W],["desk","intact",18,11],["scrolls","open",17,12,W],["display_cabinet","curios",19,8],
# 기록실
["bookshelf_tall","full",1,1],["bookshelf_tall","full_b",3,1],["bookshelf_tall","ladder",5,1],["bookshelf","full",1,6],["bookshelf","half",1,9],["desk","intact",4,6],["chair","n",4,7],["scrolls","pile",6,4],["papers","stack",2,11,W],["books","tall",6,12],["bookshelf_tall","half",1,12],["crate","open",6,10],["carpet","worn",4,9],["candelabra","lit",6,6],
# 현관 복도
["statue_robed","intact",2,15],["bench","base",13,15],["potted_plant","tree",8,15],["painting","portrait",12,15],["painting","landscape",6,15],
# 식당
["long_table","set",3,22],["long_table","set",7,22],["bench","base",3,24],["bench","base",7,24],["served_food","loaves",5,22],["dish_hutch","full",1,20],["barrel","intact",10,20],["candelabra","lit",1,27],["fireplace","lit",9,20],["carpet","worn",5,26],["chair","e",1,22],["chair","w",10,23],["keg_rack","tapped",1,24],
# 기도실
["shrine_altar","lit",15,21],["shrine_statuette","gilded",18,21],["pew","short",14,24],["pew","short",17,24],["candles","lit",12,22,W],["candles","lit",19,24,W],["wall_tablet","c",13,20],["carpet","red",16,26],["statue_robed","intact",12,26]]}
g=grid(21,29)
hw(g,14,1,19); vw(g,9,1,14); hw(g,19,1,19); vw(g,7,19,27); vw(g,13,19,27)
put_(g,[(5,14,'d'),(13,14,'d'),(4,19,'d'),(10,19,'d'),(16,19,'d'),(18,15,'N')])
h2={"level":3,"wall_h":3.5,"floor":"floorboard","name":T("원장 회관 2층","Abbess's Hall, Upper Floor"),"rows":R(g),"props":[
["bookshelf_tall","full",1,1],["bookshelf_tall","half",3,1],["bookshelf_tall","full_b",5,1],["bookshelf_tall","full",7,1],["desk","intact",3,7],["chair","n",3,8],["bookshelf","half",8,6],["scrolls","case",7,10],["crate","stack",1,11],["papers","a",5,10,W],["bookshelf_tall","half",1,5],["bookshelf","broken",1,8],["carpet","round",5,4],["round_table","candle",5,4],["books","scattered",7,12,W],
["bed","made",14,3],["nightstand","candle",16,3],["dresser","closed",18,1],["washstand","jug",11,1],["carpet","blue",14,7],["fireplace","dying",12,1],["desk","intact",18,8],["armchair","w",18,5],["wall_tablet","b",16,1],["shrine_statuette","single",10,10],["carpet","round",15,11],["round_table","cloth",15,11],["chair","e",13,11],["chair","w",17,11],["bookshelf","full",11,4],["potted_plant","tree",18,12],
["bench","base",9,15],["potted_plant","fern",1,15],["painting","still_life",7,15],["painting","landscape",15,15],
["bed","made",2,21],["nightstand","plain",3,21],["washstand","jug",5,20],["dresser","closed",1,25],["chair","e",5,25],
["bed","made",9,21],["nightstand","candle",10,21],["dresser","closed",12,20],["carpet","worn",10,25],
["bed","bare",15,21],["bed","bare",18,21],["blanket","folded",16,25],["washtub","empty",18,26],["bedding","stack",14,26]]}
hall={"id":"evening_hall","note_ko":"원장 회관 — 1층(원장실·기록실·현관 복도·식당·기도실), 2층(원장 침실·옛 기록·손님방 셋)","at":[103,59],"base":3,"style":"abbey","material":"stone","zone":"abbess_hall","lit":True,
"roof":{"type":"ns","key":"slate","rise":0.46,"chimneys":[[106.5,70.0],[119.5,78.0]]},"storeys":[h1,h2]}
# ── 숙소·부엌 21×27, 왼위 (103,91)
g=grid(21,27)
hw(g,13,1,19); vw(g,14,1,13); vw(g,11,13,25)
put_(g,[(14,8,'d'),(5,13,'d'),(16,13,'d'),(11,18,'d'),(1,14,'U'),(0,6,'.'),(0,7,'.'),(0,17,'.'),(0,18,'.')])
d1={"level":4,"wall_h":4.0,"floor":"floorboard","rows":R(g),"props":[
["spit_hearth","lit",9,2],["cooking_pot","stew",11,2],["kitchen_hangings","onions",7,1],["wall_shelf","bottles",12,1],["dish_hutch","full",1,1],["kitchen_table","messy",12,6],["kitchen_table","clean",10,10],["water_bucket","full",13,10],["firewood","cord",12,12],["stool","base",8,10],["washtub","board",2,11],["carpet","worn",7,10],["long_table","set",7,5],["bench","base",7,7],["basket","food",10,5],["storage_jar","group",4,8],["barrel","stack",1,4],["cabinet","closed",1,9],
["goods_shelf","provisions",16,1],["goods_shelf","sparse",19,6],["sack","pile",15,6],["crate","stack",15,9],["produce_crate","roots",19,9],["storage_jar","group",15,11],["keg_rack","full",19,1],
*[["bed",v,x,y] for v,x,y in (("messy",3,15),("made",6,15),("messy",9,15),("bare",3,20),("bare",6,20),("made",9,20),("bare",3,24),("made",6,24),("bare",9,24))],
["nightstand","candle",7,15],["coat_pegs","cloaks",5,14],["candelabra","lit",1,22],["dresser","closed",10,22],["blanket","draped",5,22,W],
["bed","made",13,15],["bed","messy",16,15],["bed","bare",19,15],["apothecary_drawers","mortar",19,19],["dresser","open",12,24],["crate","broken",12,21],["washstand","used",18,17],["bed","bare",19,24],["carpet","worn",16,18],["bedding","stack",12,16],["papers","b",13,17,W]]}
g=grid(21,27)
hw(g,8,1,19); hw(g,13,1,19); hw(g,18,1,19) if False else None
hw(g,17,1,19); 
for x in (6,13): vw(g,x,1,8); vw(g,x,17,25)
g[13]=['#']+['.']*19+['#']; g[8]=['#']*21
hw(g,13,1,19); put_(g,[(3,8,'d'),(9,8,'d'),(16,8,'d'),(10,13,'d'),(3,17,'d'),(9,17,'d'),(16,17,'d'),(1,14,'N')])
cell=lambda x,y,v="made":[["bed",v,x,y],["nightstand","plain",x+1,y]]
d2={"level":3,"wall_h":3.5,"floor":"floorboard","name":T("숙소 2층","Dormitory, Upper Floor"),"rows":R(g),"props":[
*cell(2,1),["washstand","jug",5,1],["wall_tablet","a",4,1],["desk","intact",5,5],
*cell(8,1,"messy"),["dresser","closed",12,1],["chair","s",11,5],["books","open",8,6],
*cell(15,1),["dresser","open",19,1],["wall_tablet","b",17,1],["carpet","worn",16,5],["desk","intact",19,5],
["bookshelf","half",2,9],["bookshelf","full",4,9],["long_table","empty",7,11],["bench","base",7,12] if False else ["chair","n",7,12],["loom","base",13,9] if "loom" in kit else ["washtub","laundry",13,10],["washtub","laundry",16,10],["basket","toppled",18,11],["bedding","stack",19,9],["fireplace","dying",12,9],
["bench","base",6,14],["candelabra","lit",19,14],["painting","crooked",13,14],
*cell(2,19,"bare"),["dresser","closed",5,18],["wall_tablet","c",2,18],
*cell(8,19),["washstand","used",12,18],["desk","intact",11,23],
["bunk_bed","made",15,19],["bunk_bed","messy",18,19],["blanket","crumpled",17,23],["crate","intact",14,25]]}
dorm={"id":"evening_dormitory","note_ko":"수사 숙소·부엌 — 1층(부엌·식료 창고·숙소 방 둘 — 동쪽은 썩은 마루), 2층(수사 방 여섯·일하는 방·복도)","at":[103,91],"base":3,"style":"abbey","material":"stone","zone":"dormitory",
"roof":{"type":"ns","key":"tile","rise":0.44,"chimneys":[[112.5,94.5],[107.0,108.0]]},"storeys":[d1,d2]}
for h in (ch,hall,dorm):
    for s in h["storeys"]+([h["cellar"]] if "cellar" in h else []): print(h["id"]); print('\n'.join(s["rows"]))
if __name__=="__main__":
    put(P,[ch,hall,dorm],[[65,59],[103,59],[103,91]])
    s=open(P).read()
    if '"look"' not in s: s=s.replace('"art": {','"art": {\n  "look": "ink",',1); assert json.loads(s)['art']['look']=='ink'
    if '"clean_walls"' not in s: s=s.replace('"look": "ink",','"look": "ink",\n  "clean_walls": [[37, 57, 125, 120], [43, 9, 122, 54]],',1)
    s=s.replace('{"scene": "quiet_prayer", "at": [70, 64]}','{"scene": "quiet_prayer", "at": [86, 67]}')
    s=s.replace('"col": "#4f8a7c", "deep": "#1d4246"','"col": "#5f8069", "deep": "#2a4540"'); json.loads(s); open(P,'w').write(s)

"""해 없는 시험 — 올루네 사원 납골당 아래의 퍼즐 스테이지(2026-12-26, docs/plan/CONTENT_IMMERSION.md 5절). `python3 tools/maps/sunless_trial.py` → data/maps/sunless_trial.json
들머리 → 네 별의 방(가운데) → 서쪽 그림자 걷기 · 동쪽 믿고 딛기 · 남서쪽 네 사람의 무게 · 남동쪽 거울 앞의 나 → 빛 조각 넷 → 북쪽 제단.
싸움 없이 끝낼 수 있고, 방마다 돌아가는 길이 하나 있다. 규칙은 scripts/rules/trials.gd."""
from region import *
W0,H0=48,42; X,Y=1,1
A=lambda x,y:[X+x,Y+y]
r=Region("sunless_trial",("해 없는 시험","The Sunless Trial"),W0,H0,1726,8,8,1.0,
 "퍼즐 스테이지(2026-12-26, 48×42, 숙영 금지) — 올루네 사원 납골당의 우는 석상 뒤 계단에서 내려온다. 가운데 방에서 네 방으로 갈라지고, 빛 조각 넷을 모으면 북쪽 문이 열린다. 네 방의 규칙은 문 옆 벽 글(examines)에 적혀 있다.",
 {"air":{"motes":[["dust",1]],"density":0.6,"haze":0.08,"mist_col":[0.36,0.44,0.66],"mist":[0.9,1.3,0.18,0.03]},
  "moods":[{"exposure":1.0,"tint":[0.9,0.96,1.12],"shadow":[0.6,0.66,0.92]},{"zone":"tl_shadow","exposure":0.94,"tint":[0.96,0.94,1.04],"shadow":[0.52,0.54,0.8]},{"zone":"tl_mirror","exposure":1.04,"tint":[0.94,0.98,1.1],"shadow":[0.66,0.7,0.92]},{"zone":"tl_altar","exposure":1.1,"tint":[1.02,1.0,1.08],"shadow":[0.72,0.72,0.94]}]})
r.d["light"]="dim"; r.art["surround"]={"biome":"cave"}
WW,HH=46,40
g=[["#"]*WW for _ in range(HH)]
def dig(x0,y0,x1,y1,ch="."):
    for y in range(y0,y1+1):
        for x in range(x0,x1+1): g[y][x]=ch
dig(18,28,27,38); dig(21,27,24,27); dig(17,15,28,26)     # 들머리 · 네 별의 방
dig(16,2,29,12); g[13][22]="d"; g[13][23]="d"; g[14][22]="."; g[14][23]="."   # 제단 방
# 서: 그림자 걷기 — 세 줄 복도를 갈지자로
dig(1,25,14,29); dig(15,25,16,25)
dig(1,23,3,24); dig(1,19,14,22); dig(12,17,14,18); dig(1,13,14,16)
for x,y in((7,23),(11,23),(5,18),(9,18),(8,17)): g[y][x]="."      # 숨을 벽감
g[17][8]="."
# 동: 믿고 딛기
dig(29,25,30,25); dig(31,11,44,29)
# 남서: 네 사람의 무게
dig(1,33,15,38); dig(16,36,17,36); dig(7,31,7,31); g[32][7]="d"
# 남동: 거울 앞의 나
dig(30,33,44,38); dig(28,36,29,36)
SOLID=[[all(g[y+j][x+i]=="#" for i in(-1,0,1) for j in(-1,0,1) if 0<=x+i<WW and 0<=y+j<HH) for x in range(WW)] for y in range(HH)]
for y in range(HH):
    for x in range(WW):
        if SOLID[y][x]: g[y][x]=" "
rows=["".join(q) for q in g]
runs=[]
for y in range(HH):
    x=0
    while x<WW:
        if g[y][x]==" ": x+=1; continue
        x1=x
        while x1+1<WW and g[y][x1+1]!=" ": x1+=1
        runs.append((x,y,x1)); x=x1+1
f=S(rows,("해 없는 시험","The Sunless Trial"),3,2.0,"paver",props=[
  ["stairs_up","worn",22,37],["statue_robed","weeping",18,29],["statue_robed","weeping",27,29],["candles","stubs",19,33,W],["candles","unlit",26,34,W],["cobweb","corner_l",18,38,W],
  ["pillar_white","cracked",17,15],["pillar_white","cracked",28,15],["pillar_white","broken",17,26],["pillar_white","cracked",28,26],["rune_ring","off",22,20,W],
  ["bones","scatter_a",3,28,W],["rubble","small",12,29,W],["candles","stubs",2,20,W],["cobweb","corner_r",14,13,W],["skull","pair",13,16,W],
  ["statue_robed","intact",31,11],["statue_robed","intact",44,11],["candlestick","unlit",31,29],["candlestick","unlit",44,29],
  ["pillar","cracked",5,35],["pillar","cracked",11,35],["bones","scatter_a",9,37,W],["rubble","scatter",4,37,W],
  ["great_mirror","active",37,33],["candlestick","lit",35,33],["candlestick","lit",40,33],
  ["pillar_white","glowing",17,3],["pillar_white","glowing",28,3],["pillar_white","glowing",17,11],["pillar_white","glowing",28,11],["shrine_altar","dressed",22,4],["candles","lit",20,4,W],["candles","lit",25,4,W],["statue_robed","intact",19,2],["statue_robed","intact",26,2]],
 light_sources=[L("tl_entry",22,34,3,5),L("tl_hub",22,20,4,6),L("tl_star_n",37,12,3,5),L("tl_star_s",37,27,4,5),L("tl_weight_l",8,35,4,5),L("tl_mirror_l",37,34,4,6),L("tl_altar_l",22,6,5,7),L("tl_shard_w",1,14,1,2)],
 zones=[{"id":"tl_entry","rect":[18,28,10,11]},{"id":"tl_hub","rect":[17,14,12,13]},{"id":"tl_shadow","rect":[1,13,14,17]},{"id":"tl_star","rect":[31,11,14,19]},{"id":"tl_weight","rect":[1,31,15,8]},{"id":"tl_mirror","rect":[30,33,15,6]},{"id":"tl_altar","rect":[16,2,14,11]}],
 objects=[])
f["rock"]=True; f["flags"]=[{"rect":[0,0,WW,HH],"flags":["no_camp"]}]
r.house("trial",[X,Y],2,[f],"dungeon","stone",{"type":"flat","key":"slate","rise":0.2},None,"해 없는 시험 — 들머리·가운데 방·네 방·제단")
r.pre=[{"type":"fill","material":"stone","floor":"ground_rock","height":3}]
r.layers=[*[rect("시험 터",X+a,Y+y,X+b,Y+y,2,"floor_flag") for a,y,b in runs],wallrow("맵 테두리",[[0,0],[W0-1,0],[W0-1,H0-1],[0,H0-1],[0,0]])]
r.party(23,36); r.entry("crypt_entry",23,36)
r.exit([A(22,38),A(23,38),A(21,38)],"olune_sanctum","trial_entry","납골당으로 올라가기","Up to the crypt")
def shard(i,x,y,flag,**k):
    return lever("tl_shard_%s"%i,A(x,y),("빛 조각 집기","Take the shard of light"),[{"flag":flag,"do":"on"},{"count":"tl_shards","need":4,"flag":"tl_open"}],off="crystal.blue_large",on="crystal.dead",**k)
def winch(i,x,y):
    return {"id":"tl_winch_%s"%i,"cell":A(x,y),"material":"wood","hp":9,"ac":12,"blocks_movement":True,"art":"winch.idle","on_break":[{"flag":"tl_lamp_%s"%i,"do":"on"}]}
def grate(i,x,y,dc=0,art="iron_barred"):
    a="locked_door."+art
    return {"id":i,"cell":A(x,y),"material":"metal","hp":40,"ac":17,"blocks_movement":True,"art":a,"door":{"open":False,"art_closed":a,"art_open":"locked_door.open","art_locked":a},"lock":{"dc":dc,"key":"","locked":True}}
def urn(i,x,y): return {"id":"tl_urn_%d"%i,"cell":A(x,y),"material":"stone","hp":10,"ac":12,"weight_kg":14,"blocks_movement":True,"art":"storage_jar.crock"}
r.add("objects",shard("shadow",1,13,"tl_shade"),winch("a",1,29),winch("b",14,19),winch("c",1,16),
 shard("star",38,11,"tl_star"),shard("weight",7,31,"tl_heavy"),grate("tl_grate",7,32,20),urn(1,4,33),urn(2,12,33),urn(3,8,35),
 shard("mirror",44,36,"tl_self",requires=["tl_mirror_done"]),
 grate("tl_door_a",22,13,25),grate("tl_door_b",23,13,25))
r.add("flag_effects",{"flag":"tl_open","effects":[{"type":"link","link":{"door":A(x,13),"do":"open"}} for x in(22,23)]+[{"type":"mark","object":"tl_door_a","text":T("열린 북쪽 문","The open north door")}]})
r.add("plates",*[{"id":"tl_plate_%d"%i,"cell":A(*c),"hold":True,"links":[{"count":"tl_plates","need":4,"flag":"tl_pressed"}]} for i,c in enumerate(((2,33),(14,33),(2,35),(14,35)))])
r.d["flag_effects"].append({"flag":"tl_pressed","effects":[{"type":"link","link":{"door":A(7,32),"do":"open"}}]})
# 시험의 규칙
BACK=T("빛이 당신의 그림자를 찾아냈습니다. 눈을 뜨니 처음 자리입니다.","The light found your shadow. When you open your eyes, you're back where you started.")
lamp=lambda i,path,back,cps,rad=2.0,start=0.0:{"kind":"lamp","id":"tl_lamp_%s"%i,"path":[A(*p) for p in path],"r":rad,"cps":cps,"start":start,"back":A(*back),"out":["tl_lamp_%s"%i,"tl_shade"],"text":BACK}
LAMPS=[lamp("a",[[4,25],[4,29],[10,29],[10,25]],(15,25),1.6),lamp("b",[[4,20.5],[12,20.5]],(15,25),1.5,start=3),lamp("c",[[4,14.5],[12,14.5]],(15,25),1.5,start=6)]
STARS=[(33,22),(33,21),(34,20),(35,20),(36,19),(37,19),(38,20),(39,20),(40,19),(40,18),(39,17),(38,17),(37,16),(37,15)]
void=[[x,y] for y in range(15,23) for x in range(31,45)]
assert all(list(s) in void for s in STARS)
r.extra={"trials":LAMPS+[{"kind":"veil","id":"tl","cells":[A(*c) for c in void],"path":[A(*c) for c in STARS],"back":A(37,25),"out":["tl_star"],"dice":"2d6",
  "text":T("발밑에 아무것도 없었습니다. 한참을 떨어진 끝에, 당신은 처음 자리에 떨어집니다.","There was nothing under your foot. You fall for a very long time, and you land where you started.")}]}
for l in LAMPS:
    i=l["id"]; w=["!"+o for o in l["out"]]; c=l["path"][0]
    r.add("movers",{"id":i+"_pool","kind":"custom","file":"trial_mesh","fn":"pool","r":l["r"],"cell":c,"follow":i,"when":w},{"id":i,"kind":"custom","file":"trial_mesh","fn":"lamp","cell":c,"y":2.1,"follow":i,"when":w})
r.add("movers",{"id":"tl_void","kind":"custom","file":"trial_mesh","fn":"veil","cell":A(31,15),"w":14,"h":8},
 {"id":"tl_chart","kind":"custom","file":"trial_mesh","fn":"chart","cell":A(37,25.6),"w":14,"h":8,"stars":[[x-31,y-15] for x,y in STARS]})
for x,y in STARS: r.add("movers",{"id":"tl_step_%d_%d"%(x,y),"kind":"custom","file":"trial_mesh","fn":"step","cell":A(x,y),"when":["veil_tl_%d_%d|tl_star"%(X+x,Y+y)]})
for flag,x,y in(("tl_shade",19,21),("tl_star",26,21),("tl_heavy",19,24),("tl_self",26,24)):   # 가운데 방: 모은 조각이 하나씩 켜진다
    r.add("movers",{"kind":"halo","cell":A(x,y),"y":0.9,"r":1.2,"col":[0.5,0.7,1.0,0.4],"when":[flag]}); r.walk(P("rune_ring","blue",X+x,Y+y))
r.npc("tl_reflection",A(38,35),"trial_mirror",("거울 속의 나","The One in the Mirror"),None,monster="mirror_self",f=(0,1),faction="tl_mirror",when=["tl_mirror_seen","!tl_mirror_done"],death_flags=["tl_mirror_done"])
W_=lambda ko,en:T(ko,en)
r.add("examines",
 ex("tl_verse_1",A(17,24),"int","religion",12,T("서쪽 문의 글","The Words by the West Door"),
  T("「첫째 방. 빛은 네가 어디 있는지만 안다. 빛이 모르는 곳에 있어라.」 아래에 누가 못으로 긁어 덧붙였습니다. 「사슬 감개를 부수면 등이 떨어진다. 화살 한 대면 됨.」","\"The first room. The light knows only where you are. Be where it does not know.\" Someone has scratched another line underneath with a nail. \"Break the winch and the lantern comes down. One arrow does it.\""),
  T("첫째 방에 대한 글입니다. 빛은 당신이 어디 있는지만 안다고 합니다. 빛이 모르는 곳에 있으라는군요.","It's about the first room. The light, it says, knows only where you are. You're to be where it doesn't know.")),
 ex("tl_verse_2",A(28,24),"int","religion",12,T("동쪽 문의 글","The Words by the East Door"),
  T("「둘째 방. 별이 놓인 대로 걸어라. 눈은 바닥이 없다고 할 것이다.」 그 옆에 다른 글씨가 있습니다. 「못 믿겠으면 돌부터 던져 봐라. 돌은 겁이 없다.」","\"The second room. Walk as the stars are laid. Your eyes will say there is no floor.\" Next to it is another hand. \"If you can't believe it, throw a stone first. Stones aren't afraid.\""),
  T("둘째 방에 대한 글입니다. 별이 놓인 대로 걸으라고 합니다. 눈이 하는 말은 믿지 말라는군요.","It's about the second room. You're to walk as the stars are laid, it says, and not to believe what your eyes tell you.")),
 ex("tl_verse_3",A(18,35),"int","religion",12,T("남서쪽 문의 글","The Words by the Southwest Door"),
  T("「셋째 방. 넷이 함께 서라.」 아래에 긁은 글씨가 있습니다. 「우리는 셋이었다. 항아리를 하나 올렸다. 여신은 웃으셨을 거다.」","\"The third room. Let four stand together.\" Below it, something has been scratched into the stone. \"There were three of us. We used a jar. I think the goddess laughed.\""),
  T("셋째 방에 대한 글은 한 줄뿐입니다. 넷이 함께 서라고 합니다.","There's only one line about the third room. Four must stand together, it says.")),
 ex("tl_verse_4",A(27,35),"int","religion",12,T("남동쪽 문의 글","The Words by the Southeast Door"),
  T("「넷째 방. 너보다 센 사람은 없다. 너보다 약한 사람도 없다. 먼저 그만두는 쪽이 이긴다.」 이 글 아래에는 아무도 덧붙이지 않았습니다. 대신 바닥에 오래된 칼이 여러 자루 놓여 있군요.","\"The fourth room. No one there is stronger than you, and no one is weaker. The one who stops first is the one who wins.\" Nobody has added anything under this one. But there are a number of old swords lying on the floor beneath it."),
  T("넷째 방에는 당신보다 센 사람도, 약한 사람도 없다고 합니다. 그 아래 한 줄은 닳아서 읽을 수 없습니다.","In the fourth room, it says, no one is stronger than you and no one is weaker. There's one more line, but it's too worn to read."),unlock=["tl_verse_four"]))
for z,n,sz,rw in(("tl_hub",("네 별의 방","The Room of Four Stars"),"small",None),("tl_shadow",("그림자 걷기","The Shadow Walk"),"small",None),("tl_star",("믿고 딛기","The Unseen Floor"),"small",None),("tl_weight",("네 사람의 무게","The Weight of Four"),"small",None),("tl_mirror",("거울 앞의 나","Before the Mirror"),"small",None),("tl_altar",("올루네의 그늘","Olune's Shade"),"medium",None)): r.meta(z,n,sz,rw)
r.way("trial_foot",A(22,33),"시험의 들머리","The Foot of the Trial")
r.write()
# ---- 올루네 사원 쪽: 납골당(도면 지하, 맵 [124,1]) 우는 석상 뒤 ----
import region
p="data/maps/olune_sanctum.json"; t=open(p).read()
def put(key,*new):
    global t
    i,e,v=region._array(t,key); v+=[n for n in new if n not in v]
    t=t[:i]+"[\n"+",\n".join("  "+J(x) for x in v)+"\n ]"+t[e:]
if "sunless_trial" not in t:
    put("transitions",{"cell":[133,3],"to":"sunless_trial","spawn":"crypt_entry","name":T("우는 석상 뒤 계단으로 내려가기","Down the stair behind the weeping statue")})
    put("spawns",{"id":"trial_entry","cell":[133,5]})
    a='["statue_robed", "weeping", 9, 1]'; assert t.count(a)==1; t=t.replace(a,a+', ["stairs_down", "stone", 9, 2, "walk"]')
    a='"zones": [{"id": "crypt",'; assert t.count(a)==1,t.count(a); t=t.replace(a,'"zones": [{"id": "trial_stair", "rect": [6, 1, 8, 5]}, {"id": "crypt",')
    json.loads(t); open(p,"w").write(t)

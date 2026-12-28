"""작은 퀘스트의 자리(2026-12-26, 둘째 묶음 march·cats·wreck·bells) — 이미 구운 맵 JSON에 사람·집·살펴보기를 한 줄씩 얹는다. 다시 돌려도 결과가 같다.
맵 생성기(lent_market.py·calledan.py·calledan_city.py)를 다시 돌렸으면 이것도 다시 돌린다.
  python3 tools/maps/small_quests.py"""
import json,re,sys
sys.path.insert(0,__file__.rsplit('/',1)[0])
from base import T,ex,L
ROOT=__file__.rsplit('/tools/',1)[0]+"/data/maps/"
J=lambda v:json.dumps(v,ensure_ascii=False)
def body(s,key):
    m=re.search(r'^ {1,4}"%s": \['%key,s,re.M); return m.end() if m else -1
def add(map,key,rows,k="id"):
    """목록 key의 맨 앞에 한 줄씩. 같은 id(또는 zone·note_ko)가 이 도구로 들어간 줄이면 바꾼다."""
    p=ROOT+map+".json"; s=open(p).read()
    for r in rows:
        head='{"%s": %s'%(k,J(r[k])); r={k:r[k],**{a:b for a,b in r.items() if a!=k}}
        s="\n".join(l for l in s.split("\n") if not l.lstrip().startswith(head+",")) if body(s,key)>=0 else s
        i=body(s,key)
        if i<0:
            j=s.index("{")+1; s=s[:j]+'\n "%s": [\n ],'%key+s[j:]; i=body(s,key)
        rest=s[i:].lstrip(); s=s[:i]+"\n  "+J(r)+("" if rest.startswith("]") else ",")+s[i:]
        json.loads(s)
    open(p,"w").write(s)
def who(id,cell,name,dlg,look,facing=(0,1),when=None,monster="commoner",faction="small_folk",**k):
    r={"id":id,"cell":list(cell),"monster":monster,"team":"neutral","faction":faction,"facing":list(facing),"name":T(*name),"dialogue":dlg,"look":look,**k}
    if when: r["when"]=when
    return r
def V(skin,hair,tunic,**k): return {"skin":skin,"hair":hair,"tunic":tunic,"weapon":"",**k}
WINNY=V("#e0b898","#a05a2a","#c86a4a",template="small",body_mul={"head_r":1.16})
MARIEL=V("#d8a888","#8a4a26","#5a6a4a")
BEAN={"skin":"#c89a4a","skin2":"#ecd8a8","hair":"#8a6428"}
FELIK=V("#c89a78","#6a5a48","#7a6238")
rect=lambda x0,y0,x1,y1:[[x0,y0],[x1+1,y0],[x1+1,y1+1],[x0,y1+1]]

def vale():
    m="ashbrook_vale"
    add(m,"layers",[{"type":"region","note_ko":"빨간 문 집 터","points":rect(40,76,52,85),"height":2,"wobble":0,"material":"grass","floor":"ground_meadow","edge":"none"},
      {"type":"path","note_ko":"빨간 문 집 오솔길","points":[[45,84],[50,86],[58,85],[66,87],[70,88]],"width":1.6,"material":"earth","floor":"floor_dirt","grade":True}],"note_ko")
    add(m,"houses",[{"id":"red_door_house","note_ko":"위니의 집 — 식탁(쪽지)과 할아버지 방(빨간 페인트)","at":[41,77],"base":2,"style":"cottage","material":"wood","lit":True,
      "roof":{"type":"ew","key":"thatch","rise":0.62,"chimneys":[[49.4,79.0]]},
      "storeys":[{"level":4,"wall_h":3.4,"name":T("빨간 문 집","The House with the Red Door"),
       "rows":["##########","#....#...#","#....#...#","#....d...#","#....#...#","####.#####"],
       "props":[["fireplace","dying",2,1],["kitchen_table","messy",3,2],["stool","base",2,2,"walk"],["dish_hutch","full",1,1],["water_bucket","full",1,4],["coat_pegs","hats",4,1,"walk"],
                ["bed","made",7,1],["nightstand","candle",8,1],["crate","open",8,4],["painting","landscape",6,1]],
       "light_sources":[L("red_house_hearth",3,2,3,3)]}]}])
    add(m,"zones",[{"id":"red_door","points":rect(42,83,49,86)}])
    add(m,"discoveries",[{"zone":"red_door","size":"small","name":T("빨간 문 집","The House with the Red Door")}],"zone")
    add(m,"movers",[{"id":"red_door_leaf","kind":"custom","file":"vale_mesh","fn":"red_door","cell":[45,82.62],"y":0.0}])
    add(m,"spawns",[
      who("winny",(66,88),("길 잃은 아이","A Lost Child"),"sq_winny",WINNY,(1,0),["!wn_walk","!wn_alone"],faction="red_door"),
      who("winny_door",(45,83),("위니","Winny"),"sq_winny_home",WINNY,(0,1),["wn_walk","!wn_latched","!wn_shrine"],faction="red_door"),
      who("winny_in",(47,80),("위니","Winny"),"sq_winny_home",WINNY,(-1,0),["wn_latched"],faction="red_door"),
      who("winny_shrine",(63,110),("위니","Winny"),"sq_winny_home",WINNY,(0,1),["wn_shrine"],faction="red_door"),
      who("mariel_cellar",(222,59),("숨어 있는 여자","A Woman in Hiding"),"sq_mariel",MARIEL,(-1,0),["wn_met","!wn_mother","!wn_done","!wn_alone"],faction="red_door"),
      who("mariel_home",(43,84),("마리엘","Mariel"),"sq_mariel",MARIEL,(1,0),["wn_mother","wn_done"],faction="red_door"),
      who("bean",(49,84),("콩이","Bean"),"sq_bean",BEAN,(1,0),["!wn_shrine"],"mastiff","red_door"),
      who("bean_shrine",(62,111),("콩이","Bean"),"sq_bean",BEAN,(1,0),["wn_shrine"],"mastiff","red_door"),
      who("felik",(56,101),("맨발의 농부","A Barefoot Farmer"),"sq_felik",FELIK,(0,1),["!bt_done"],faction="farmer",story_id="felik"),
      who("midge",(6,58),("꼬마 고블린 모기","Midge, a Goblin Child"),"sq_midge",{"body_mul":{"head_r":1.3},"weapon":""},(0,1),None,"goblin_minion","goblin_child"),
      who("magpie_mother",(9,50),("까치","A Magpie"),"sq_magpie",{"skin":"#20242c","skin2":"#e8e8e4","hair":"#2a4a6a"},(0,1),None,"owl","magpie")])
    add(m,"examines",[
      ex("bean_barking",[58,86],"wis","perception",9,T("멀리서 나는 개 소리","A Dog in the Distance"),
        T("서쪽 개울가에서 개가 짖습니다. 짖고, 멈추고, 다시 짖습니다. 누군가 대답해 주기를 기다리는 것처럼 들립니다. 오솔길 끝에 빨간 것이 하나 보입니다.","A dog is barking by the stream to the west. It barks, stops, and barks again, as though it were waiting for somebody to answer. There's something red at the end of the footpath."),
        T("어디선가 개가 짖고 있습니다. 물소리가 섞여서 방향을 잡기 어렵습니다.","A dog is barking somewhere. With the sound of the water mixed in, it's hard to say where.")),
      ex("red_door_look",[46,83],"int","investigation",10,T("빨간 문","The Red Door"),
        T("빨간 칠이 세 겹입니다. 맨 밑의 칠은 붓질이 곧고, 위의 두 겹은 점점 솜씨가 나아집니다. 같은 사람이 자라면서 덧칠한 모양입니다. 문 아래쪽에는 손바닥만 한 높이에 아주 작은 손자국이 하나 찍혀 있습니다.","There are three coats of red paint. The strokes in the first are straight, and the two on top get steadier as they go. It looks as if the same person kept repainting it as they grew up. Near the bottom is a single, very small handprint."),
        T("문을 빨갛게 칠해 놓았습니다. 여러 번 덧칠한 것 같습니다. 이 근처에서 이렇게 눈에 띄는 것은 이 문뿐입니다.","Someone has painted the door red. It looks like more than one coat. Nothing else around here stands out like this.")),
      ex("haslow_room",[48,79],"int","history",8,T("할아버지 방","Grandpa's Room"),
        T("벽에 간판 밑그림이 가득합니다. 빵집, 대장간, 배 만드는 집. 책상 위에는 편지 한 장이 놓여 있습니다. 칼레단의 술집에서 온 주문서입니다. '간판 하나. 이름은 마지막 잔. 큰 해넘이제 전까지.' 침대는 아주 오래전에 정리된 그대로입니다.","The walls are covered in sketches for signs. A bakery, a smithy, a boatyard. There's a letter on the desk, an order from a tavern in Calledan. 'One sign. The name is the Last Cup. Before the Great Sunset.' The bed was made a very long time ago, and nobody has slept in it since."),
        T("벽에 간판 밑그림이 가득합니다. 침대는 아주 오래전에 정리된 그대로입니다.","The walls are covered in sketches for signs. The bed was made a very long time ago, and nobody has slept in it since."))])
def ember():
    add("ember_road","spawns",[who("rund",(18,68),("다친 전령","An Injured Courier"),"sq_rund",V("#d8b090","#5a3a24","#3e5a7a"),(0,1),None,faction="courier")])
def lent():
    m="lent_market"; calm=["!lm_market_freed","!lm_sand_burned","!lm_uprising"]
    add(m,"spawns",[
      who("odette",(23,38),("오데트","Odette"),"sq_odette",V("#e0c8b4","#e8e4dc","#5a4a6a"),(1,0),None,faction="lm_small"),
      who("duncan",(33,38),("느린 일꾼","A Slow Laborer"),"sq_duncan",V("#c89a78","#6a3a1e","#7a6a4a"),(0,1),None,faction="lm_small",story_id="duncan"),
      who("vasco",(48,38),("감독 바스코","Vasco the Foreman"),"sq_vasco",V("#b88860","#2e241c","#6a3a2a"),(0,1),calm,faction="lm_guild"),
      who("peco",(29,46),("돌 놓는 페코","Peco the Stone Player"),"sq_peco",V("#c8a080","#d8d4c8","#4a5a4a"),(0,1),None,faction="lm_small"),
      who("mariel_market",(45,33),("마리엘","Mariel"),"sq_winny_market",MARIEL,(-1,0),["!wn_mother_left"],faction="red_door"),
      who("winny_market",(44,34),("위니","Winny"),"sq_winny_market",WINNY,(-1,0),["wn_done"],faction="red_door"),
      who("bean_market",(46,34),("콩이","Bean"),"sq_bean",BEAN,(-1,0),["!wn_mother_left"],"mastiff","red_door"),
      who("felik_market",(28,23),("펠릭","Felik"),"sq_felik_market",FELIK,(0,1),["bt_met"],faction="farmer")])
    add(m,"objects",[
      {"id":"vasco_desk","cell":[49,38],"material":"wood","hp":10,"ac":14,"blocks_movement":True,"art":"desk.cluttered","owner":"lm_guild","loot":{"foreman_ledger":1,"gold":12}},
      {"id":"peco_board","cell":[29,47],"material":"wood","hp":6,"ac":12,"blocks_movement":True,"art":"barrel.intact"}])
def calledan():
    m="calledan"; p=ROOT+m+".json"; d=json.load(open(p)); s=open(p).read()
    # 성문 옆 옷감집(닫힌 집) → 술집 '마지막 잔'
    if any(l.get("note_ko")=="성문 옆 옷감집" for l in d["layers"]):
        from mapdump import dump
        d["layers"]=[l for l in d["layers"] if l.get("note_ko") not in("성문 옆 옷감집","성문 옆 옷감집 안(닫힘)")]
        d["art"]["buildings"]=[b for b in d["art"]["buildings"] if b.get("note_ko")!="성문 옆 옷감집"]
        d["flags"]=[f for f in d["flags"] if f["cell"]!=[43,109]]
        open(p,"w").write(dump(d)+"\n")
    lc=lambda i,x,y,ko,en,dlg,look,f,**k:who(i,(x,y),(ko,en),dlg,look,f,None,faction="calledan_folk",**k)
    add(m,"houses",[{"id":"last_cup","note_ko":"술집 '마지막 잔' — 해가 멈춘 날 덧문을 닫아 둔 곳(작은 퀘스트 '마지막 손님')","at":[38,100],"base":2,"style":"manor","material":"wood","lit":True,
      "roof":{"type":"ew","key":"tile","rise":0.55,"chimneys":[[40.0,103.0]],"dormers":[42.4,46.2]},
      "storeys":[{"level":4,"wall_h":4.0,"name":T("술집 '마지막 잔'","The Last Cup"),
       "rows":["############","#....#.....#","#....d.....#","#....#.....#","#..........#","#..........#","#..........#","#..........#","#..........#","#####.######"],
       "zones":[{"id":"last_cup","rect":[1,1,10,8]}],
       "props":[["inn_bar","taps",7,3],["inn_bar","mugs",8,3],["inn_bar","straight",9,3],["keg_rack","full",7,1],["inn_keg","tapped",10,1],["goods_shelf","empty",9,1],
         ["bed","made",1,1],["dresser","closed",3,1],["round_table","candle",2,5],["chair","e",1,5],["tavern_table","candle",6,6],["round_table","candle",2,8],["tavern_table","candle",9,7],
         ["barrel","stack",10,3],["pennant_row","bright",3,4,"walk"],["carpet","red",5,8,"walk"],["candlestick","lit",10,5],["coat_pegs","hats",6,1,"walk"]],
       "light_sources":[L("lc_bar_candle",8,4,2,3),L("lc_table_a",2,5,1,3),L("lc_table_b",6,6,1,3),L("lc_table_c",9,7,1,3)],
       "examines":[ex("lc_shutters",[3,7],"int","investigation",8,T("닫힌 덧문","Closed Shutters"),
          T("덧문 틈마다 천 조각이 끼워져 있습니다. 열다섯 해 동안 누군가 틈을 하나씩 막은 모양입니다. 맨 아래 틈에는 [b]빨간 페인트[/b]가 묻은 헝겊이 들어 있습니다.","A scrap of cloth has been wedged into every gap in the shutters. Over fifteen years, somebody has been stopping them up one by one. The rag in the lowest gap has [b]red paint[/b] on it."),
          T("덧문 틈마다 천 조각이 끼워져 있습니다. 빛이 한 줄기도 들어오지 않습니다.","A scrap of cloth has been wedged into every gap in the shutters. Not one ray of light gets in.")),
        ex("lc_sign",[5,5],"wis","perception",8,T("마르지 않은 간판","The Sign That Won't Dry"),
          T("간판에는 기울어진 잔 하나와 '마지막 잔'이라는 글자가 그려져 있습니다. 손을 대 보면 아직도 칠이 묻어납니다. 뒷면에는 작은 빨간 문이 연습 삼아 그려져 있습니다.","The sign shows a tilted cup and the words 'The Last Cup.' The paint still comes off on your finger. On the back there's a small red door, painted as if for practice."),
          T("기울어진 잔이 그려진 간판입니다. 손을 대 보면 아직도 칠이 묻어납니다.","It's a sign with a tilted cup on it. The paint still comes off on your finger."))],
       "spawns":[lc("lc_selma",8,2,"눈먼 셀마","Blind Selma","sq_selma",V("#c8a080","#b8b0a4","#6a3a4a"),(0,1),story_id="selma"),
         lc("lc_haslow",3,5,"하슬로","Haslow","sq_haslow",V("#d8b090","#a8a09a","#4a5a6a",accent="#a8281c"),(-1,0)),
         lc("lc_feren",6,7,"페렌","Feren","sq_feren",V("#d0a080","#2a1e16","#2e4a6a"),(0,1)),
         lc("lc_corbin",2,7,"코빈","Corbin","sq_corbin",V("#c89a78","#6a3a1e","#7a5a2a"),(0,1)),
         {**lc("lc_gatekeeper",10,7,"이름 없는 문지기","The Nameless Gatekeeper","sq_gatekeeper",{"skin":"#d8b090","hair":"#4a3020"},(-1,0)),"monster":"vartan_guard"}]}]}])
    add(m,"discoveries",[{"zone":"last_cup","size":"small","name":T("술집 '마지막 잔'","The Last Cup")}],"zone")

# ── 둘째 묶음 ──
ROWAN=V("#d8b090","#6a4a2a","#5a6a7a",body_mul={"head_r":1.08}); LIS=V("#d8b090","#6a4a2a","#7a5a4a")
DENNA=V("#c8a080","#d8d4cc","#6a4a5a")
def thing(i,c,art,loot=None,**k): return {"id":i,"cell":list(c),"material":k.pop("material","stone"),"hp":k.pop("hp",12),"ac":13,"blocks_movement":k.pop("block",True),"art":art,**({"loot":loot} if loot else {}),**k}
def march():
    m="vartan_march"; a="amber_fields"
    add(m,"spawns",[
      who("denna",(48,106),("간장독 할머니","The Grandmother with No Crock"),"sq_denna",DENNA,(0,1),None,faction="refugees",story_id="denna"),
      who("rowan_boy",(50,106),("로완","Rowan"),"sq_rowan",ROWAN,(-1,0),["wl_out"],faction="refugees")])
    add(m,"objects",[
      thing("denna_cart",(17,120),"cart.broken",material="wood",hp=16),
      thing("denna_crock",(19,121),"storage_jar.crock",{"soy_crock":1}),
      thing("camp_crock",(57,109),"storage_jar.jar",{"plain_crock":1}),
      thing("singing_well",(30,105),"well.plain",hp=60)])
    add(m,"zones",[{"id":"old_well","points":rect(28,104,32,107)}])
    add(a,"spawns",[
      who("denna_mill",(27,112),("간장독 할머니","The Grandmother with No Crock"),"sq_denna",DENNA,(0,1),["act1_refugees_saved","cr_done"],faction="refugees",story_id="denna"),
      who("rowan_mill",(29,111),("로완","Rowan"),"sq_rowan",ROWAN,(0,1),["act1_refugees_saved","wl_saved|wl_gone"],faction="refugees"),
      who("lis_mill",(30,111),("로완의 누이 리스","Lis, Rowan's Sister"),"sq_rowan",LIS,(-1,0),["act1_refugees_saved","wl_saved"],faction="refugees")])
def cats():
    m="lent_market"
    fur=lambda a,b,c:{"skin":a,"skin2":b,"hair":c}
    C=[("soot",(14,23),("까망이","Soot"),fur("#20222a","#2c2e36","#16181e")),("butter",(23,48),("버터","Butter"),fur("#d8a04a","#f0dcae","#b87a2e")),
       ("mittens",(10,38),("반장갑","Mittens"),fur("#5a5a62","#ecebe6","#44444c")),("patch",(51,47),("세모","Patch"),fur("#e4ddd0","#f4f0e8","#2a2622")),
       ("dozy",(12,54),("잠꾸러기","Dozy"),fur("#a87a52","#dcc4a0","#7a5434")),("granny",(44,61),("할멈","Granny"),fur("#8a8478","#c4beb0","#6a6458"))]
    add(m,"spawns",[who("cat_"+i,c,n,"sq_cat_"+i,k,(0,1),["!ct_cruel"],"cat","lm_cats") for i,c,n,k in C]+[
      who("cat_pepper",(66,48),("후추","Pepper"),"sq_pepper",fur("#7a7e88","#b4b8c0","#5a5e68"),(0,1),None,"cat","lm_cats"),
      who("mila",(42,44),("그릇 장수 밀라","Mila the Potter"),"sq_mila",V("#d0a080","#5a3a24","#8a5a4a"),(0,1),None,faction="lm_small",story_id="mila")])
def wreck():
    m="starwreck"
    add(m,"spawns",[who("osk",(28,40),("별 줍는 노인","The Old Star Picker"),"sq_osk",V("#c09070","#d8d4cc","#4a5a5a"),(0,-1),None,faction="wreck_folk",story_id="osk")])
    add(m,"objects",[thing("star_rivet_%d"%i,c,"crystal.blue_small",{"star_rivet":1},material="metal",block=False) for i,c in enumerate([(13,11),(8,19),(36,29),(50,27),(28,24)])])
def bells():
    m="drowned_bells"
    add(m,"spawns",[who("gren",(36,19),("종지기 그렌","Gren the Bell Ringer"),"sq_gren",V("#b88860","#c8c4bc","#3e5a6a"),(0,-1),None,faction="stilts",story_id="gren")])
    R4=[(33,"a",3,"다섯","five"),(35,"b",1,"두","two"),(37,"c",4,"일곱","seven"),(39,"d",2,"세","three")]
    add(m,"objects",[{"id":"supper_bell_"+i,"cell":[x,17],"material":"metal","hp":30,"ac":19,"blocks_movement":True,"art":"temple_bell.frame",
       "lever":{"on":False,"verb":T("종을 치기","Ring the bell"),"art_off":"temple_bell.frame","art_on":"temple_bell.frame",
        "links":[{"sequence":"supper","step":k,"of":4,"flag":"qb_right","note":T("네 번째 물결이 잦아든다","The fourth set of ripples fades")}]}} for x,i,k,_,_ in R4])
    add(m,"examines",[ex("supper_bowl_"+i,[x,17],"wis","perception",5,T("종 앞의 물그릇","The Bowl by the Bell"),
        T("손끝으로 종을 톡 건드려 봅니다. 그릇의 물에 동그란 물결이 [b]%s 겹[/b] 번졌다가 사라집니다."%ko,"You tap the bell with a fingertip. In the bowl of water, [b]%s rings[/b] spread out and fade away."%en),
        T("종을 건드리자 물이 흔들립니다. 눈을 가늘게 뜨고 세어 봅니다. 동그라미가 %s 개입니다."%ko,"You touch the bell, and the water trembles. You squint and count. There are %s circles."%en)) for x,i,_,ko,en in R4])
if __name__=="__main__":
    vale(); ember(); lent(); calledan(); march(); cats(); wreck(); bells(); print("작은 퀘스트 자리: 아홉 맵")

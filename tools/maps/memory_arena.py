"""기억의 투기장(2026-12-26, docs/plan/CONTENT_IMMERSION.md 6절 — 12레벨 도전 전투). `python3 tools/maps/memory_arena.py` → data/maps/memory_arena.json + 이름의 서고 이음.
이야기: 이름의 서고 열람실에 펼쳐진 책 『왕이 이긴 싸움들』 속. 책을 쓴 기록관 에벤이 글로 남아 있다. 장마다 왕의 싸움을 다시 겪고, 이기면 책에 안 적은 이야기를 듣는다.
 여덟 장을 다 넘기면 마지막 장은 비어 있다 — 왕이 끝내 못 이긴 것. 장은 하나씩만 부를 수 있고, 싸우는 동안 에벤은 사라진다. 대화 ma_eben, 깃발 ma_call_*·dead_ma_*."""
import math
from content import monster,atk,burst,quest,book,placed
from region import *
ID="memory_arena"; W0,H0=52,46; CX,CY=26,25
r=Region(ID,("기억의 투기장","The Arena of Memory"),W0,H0,8812,12,12,0.6,
 "3막 도전 전투(52×46, 12레벨) — 책 『왕이 이긴 싸움들』 속의 타원 투기장. 남문으로 들어와 모래판(2) 가운데의 기록관에게 싸울 장을 고른다. 셋을 이기면 둘째 묶음(푸른 용·붉은 용), 다섯을 이기면 셋째 묶음(발로르·구덩이 악마)이 열린다. 검은 용·흰 용·붉은 용 장에서는 바닥이 바뀐다(floods). 책 속은 하루가 가지 않아 야영할 수 있다.",
 {"air":{"motes":[["dust",3]],"density":1.0,"haze":0.2,"mist_col":[0.86,0.72,0.5],"mist":[1.0,1.5,0.2,0.02]},
  "moods":[{"exposure":1.08,"tint":[1.12,1.0,0.86],"shadow":[0.72,0.6,0.62]}]})
def oval(rx,ry,a0=0,a1=360,n=40): return [[round(CX+rx*math.cos(math.radians(a0+(a1-a0)*i/n)),1),round(CY+ry*math.sin(math.radians(a0+(a1-a0)*i/n)),1)] for i in range(n+(0 if a1-a0>=360 else 1))]
r.pre=[{"type":"fill","material":"stone","floor":"floor_flag","height":7},
 *[reg("관중석 %d단"%i,oval(17.6+k*1.9,14+k*1.9),h,"floor_brick" if i%2 else "floor_flag","stone","cliff",0) for i,(k,h) in enumerate(((3,6),(2,5),(1,4)))],
 reg("남쪽 낮은 자리",[[0,38.6],[52,38.6],[52,46],[0,46]],3,"floor_flag","stone","cliff",0),
 reg("모래판",oval(17.6,14),2,"floor_dirt","earth","cliff",0),
 rect("남문 길",24,37,28,45,2,"floor_flag"),
 reg("다져진 가운데",oval(10,7.6),2,"ground_hardpan","earth","none",1.0)]
r.layers=[wallrow("맵 테두리 북",[[0,0],[W0-1,0]]),wallrow("맵 테두리 서",[[0,0],[0,H0-1]]),wallrow("맵 테두리 동",[[W0-1,0],[W0-1,H0-1]]),
 noway("북쪽 관중석",[[0,0],[52,0],[52,25],*oval(17.9,14.3,0,-180),[0,25]]),noway("남서 관중석",[[0,25],*oval(17.9,14.3,180,98),[24,46],[0,46]]),noway("남동 관중석",[[52,25],*oval(17.9,14.3,0,82),[29,46],[52,46]])]
monster("contract_writer","pit_fiend",("계약을 쓴 자","The One Who Wrote the Contract"),"자체 우두머리(기억의 투기장 마지막 장). 바탕 SRD 구덩이 악마 — 책 속의 기억이라 덜 세다. 원본 그대로는 12레벨 파티가 한 번도 못 이겼다(6판 0승, 2026-12-26). 세 번 때림 · HP 310 · 내성 DC 19.",None,
 hp=310,cr=18,xp=20000,level=12,multiattack={"count":3,"actions":["bite","devilish_claw","fiery_mace"]},
 actions=[atk("bite","물기","Bite",13,"3d6+7 piercing",reach=2,on_hit=[{"type":"apply_condition","id":"pit_fiend_poison","turns":3,"save":{"ability":"con","dc":17}}]),atk("devilish_claw","악마의 발톱","Devilish Claw",13,"4d8+7 necrotic",reach=2),atk("fiery_mace","불꽃 철퇴","Fiery Mace",13,"4d6+7 force, 4d6 fire",reach=2),
  burst("hellfire","지옥불","Hellfire","dex",19,"10d6 fire",{"shape":"sphere","radius_tiles":3},rng=12)],
 phases=[{"at_hp":0.4,"name":T("계약을 쓴 자 — 조건을 고친다","The One Who Wrote the Contract — new terms"),"say":T("다시 제안하지. 너 하나만 빼고, 아무도 죽지 않게 해 주마.","Let me revise my offer. No one will ever die again. Except you."),"cleanse":True}])
inside=lambda x,y,m=0.9:((x-CX)/17.6)**2+((y-CY)/14)**2<m
for x,y,v in((15,20,"cracked"),(36,20,"broken"),(15,30,"broken"),(36,30,"cracked"),(21,34,"cracked"),(31,15,"cracked")): r.solid(["pillar_white",v,x,y])
for x,y in((23,41),(29,41)): r.solid(["statue","intact",x,y])
r.solid(["candelabra","lit",23,37],["candelabra","lit",29,37],["lectern","open",28,32])
r.walk(["bones","scatter_a",18,18],["skull","pair",33,33],["drag_marks","a",27,20],["bones","ribcage",34,24],["carpet","red",26,39],["scrolls","open",29,33],["papers","a",30,31],["papers","stack",25,42])
for x in (17,21,31,35): r.solid(["banner_wall","red",x,9] if "banner_wall" in kit else ["candelabra","lit",x,9])
r.add("light_sources",L("ma_gate_l",23,37,4,6),L("ma_gate_r",29,37,4,6),L("ma_book",28,32,3,4))
r.add("objects",crate("ma_supply",[24,40],{"potion_of_superior_healing":2,"potion_of_greater_healing":2,"supply_pack":2}))
r.party(26,42); r.entry("page_entry",26,42)
r.exit([[25,45],[26,45],[27,45]],"name_library","book_entry","책을 덮고 나가기","Close the book")
# ── 멈춘 관중(기억이라 호박빛) ──
rnd.seed(8812)
STY=["hair_short","hair_long","hair_bun","hair_messy","hair_braid"]; n=0
for ring,(k,cnt) in enumerate(((1.0,13),(2.0,15))):
    for i in range(cnt):
        a=math.radians(-168+156*i/(cnt-1)); x=round(CX+(17.9+k*1.9-0.6)*math.cos(a)); y=round(CY+(14.4+k*1.9-0.6)*math.sin(a))
        if y<7 and 22<=x<=30: continue
        d=person(hair_style=rnd.choice(STY)); r.fig("ma_crowd_%d"%n,[x,y],{**d,"weapon":""},(0 if abs(x-CX)<10 else (1 if x<CX else -1),1 if y<CY-6 else 0),(rnd.choice(["idle","cast_point","idle"]),0.5)); n+=1
r.fig("ma_king",[26,7],{"skin":"#d8b090","hair":"#4a3020","tunic":"#7a2028","hair_style":"hair_long","parts":["crown","cape"] if False else ["cape"],"accent":"#e0b050","weapon":""},(0,1),("cast_point",0.5))
r.solid(["throne","base",26,6] if "throne" in kit and "base" in kit["throne"]["variants"] else ["armchair","s",26,6])
# ── 싸울 상대 — 부르면 나타난다 ──
FOES={"fire":[("ma_fire_a","fire_giant",(21,16)),("ma_fire_b","fire_giant",(29,16))],"white":[("ma_white","adult_white_dragon",(25,15))],"black":[("ma_black","adult_black_dragon",(25,15))],"green":[("ma_green","adult_green_dragon",(25,15))],
 "blue":[("ma_blue","adult_blue_dragon",(25,15))],"red":[("ma_red","adult_red_dragon",(25,15))],"balor":[("ma_balor","balor",(25,16))],"pit":[("ma_pit","contract_writer",(25,16))]}
IDLE=["dead_%s|!ma_call_%s"%(sid,k) for k,v in FOES.items() for sid,_,_ in v]   # 지금 부른 싸움이 없다
NAMES={"ma_fire_a":("형 카드룬","Kadrun the Elder"),"ma_fire_b":("아우 카드렉","Kadrek the Younger"),"ma_white":("긴 겨울","Longwinter"),"ma_black":("늪의 어머니","The Mother of the Mire"),"ma_green":("거짓말하는 숲","The Lying Wood"),"ma_blue":("모래 위의 천둥","Thunder on the Sand"),"ma_red":("성을 먹은 불","The Fire That Ate the Castle"),"ma_balor":("재의 왕자","The Prince of Ash"),"ma_pit":("계약을 쓴 자","The One Who Wrote the Contract")}
for k,v in FOES.items():
    for sid,m,c in v: r.foe(sid,c,m,"ma_memory",(0,1),name=T(*NAMES[sid]),story_id=sid,when=["ma_call_"+k,"!dead_"+sid])
r.npc("ma_eben",(27,33),"ma_eben",("기록관 에벤","Eben the Chronicler"),look("#d0b8a0","#b8b0a0","#4a4238","hair_short",("scarf",),"#7a6a4a","#3a342c",weapon="",body_type="body_m",beard="beard_long"),story="ma_eben",faction="ma_book",when=[*IDLE,"!ma_wrote"],f=(0,1))
# 이긴 장을 센다 — 셋 · 다섯 · 여덟
CNT=[{"type":"link","link":{"count":"ma_pages","need":q,"flag":"ma_won_%d"%q}} for q in(3,5,8)]
for k,v in FOES.items():
    if len(v)==1: r.add("flag_effects",{"flag":"dead_"+v[0][0],"effects":CNT})
r.add("flag_effects",*[{"flag":"dead_"+s,"effects":[{"type":"link","link":{"count":"ma_brothers","need":2,"flag":"ma_fire_done"}}]} for s in("ma_fire_a","ma_fire_b")],{"flag":"ma_fire_done","effects":CNT})
# 장마다 바뀌는 바닥
pool=lambda cx,cy,rx,ry:[[round(cx+rx*math.cos(t*math.pi/8),1),round(cy+ry*math.sin(t*math.pi/8),1)] for t in range(16)]
FL=[]
for i,(cx,cy) in enumerate(((19,24),(34,25),(27,29))): FL.append({"id":"ma_mire_%d"%i,"dry":["dead_ma_black|!ma_call_black"],"points":pool(cx,cy,2.6,1.9),"surface":"deep_water"})
for i,(cx,cy) in enumerate(((20,22),(33,28),(24,30))): FL.append({"id":"ma_ice_%d"%i,"dry":["dead_ma_white|!ma_call_white"],"points":pool(cx,cy,3.0,2.2),"surface":"ice","walk":True})
for i,(cx,cy) in enumerate(((18,27),(34,21),(33,31))): FL.append({"id":"ma_fire_%d"%i,"dry":["dead_ma_red|!ma_call_red"],"points":pool(cx,cy,2.2,1.6),"surface":"fire","walk":True})
r.extra={"floods":FL}
r.zone("ma_sand",*oval(17.4,13.8),name=("왕이 이긴 싸움들","The Victories of the King"),size="medium")
r.zone("ma_gate",r=(24,38,28,45))
r.way("arena_gate",[27,41],"기억의 투기장 남문","The Arena of Memory")
r.add("examines",
 ex("ma_box",[26,36],"wis","insight",13,T("왕의 자리","The King's Seat"),
  T("관중석 높은 자리에 젊은 왕이 손을 들고 서 있습니다. 머리가 아직 검습니다. 이긴 사람의 손짓인데, 얼굴은 [slow]모래판 위의 누군가를 세고 있습니다.[/slow] 한 명이 모자란 얼굴입니다.","High in the stands, a young king is standing with one hand raised. There isn't a gray hair on his head. It's the gesture of a man who has won, but his eyes are [slow]counting the people on the sand.[/slow] From the look on his face, there is one too few."),
  T("관중석 높은 자리에 젊은 왕이 손을 들고 서 있습니다. 머리가 아직 검습니다. 이긴 사람의 손짓입니다.","High in the stands, a young king is standing with one hand raised. There isn't a gray hair on his head. It's the gesture of a man who has won.")),
 ex("ma_crowd_look",[10,25],"wis","perception",12,T("관중석","The Stands"),
  T("관중의 얼굴이 자세히 보면 [slow]몇 가지뿐입니다.[/slow] 글쓴이가 아는 얼굴이 많지 않았나 봅니다. 맨 앞줄 끝의 한 사람만은 주름까지 그려져 있습니다. 책을 무릎에 올려놓은 젊은이입니다.","If you look closely, there are [slow]only a few different faces[/slow] in the whole crowd. The author can't have known very many people. Just one of them has been drawn down to the last wrinkle. It's a young man at the end of the front row, with a book on his knees."),
  T("관중의 얼굴이 자세히 보면 몇 가지뿐입니다. 글쓴이가 아는 얼굴이 많지 않았나 봅니다.","If you look closely, there are only a few different faces in the whole crowd. The author can't have known very many people.")))
r.write()
link_hub("name_library",{"transitions":[{"cell":[14,22],"to":ID,"spawn":"page_entry","name":T("책 속으로 들어가기 — 『왕이 이긴 싸움들』","Step into the book: \"The Victories of the King\"")}],
 "spawns":[{"id":"book_entry","cell":[15,23]}],
 "examines":[ex("ma_book_look",[15,22],"int","history",12,T("펼쳐진 책 『왕이 이긴 싸움들』","An Open Book: \"The Victories of the King\""),
  T("글자가 [slow]조금씩 움직입니다.[/slow] 용이 불을 뿜는 대목에서는 종이가 따뜻합니다. 책갈피 자리에 사서의 쪽지가 있습니다. 「[whisper]열람 주의. 읽던 사람이 [b]안 나옴.[/b] 노련한 이용자만.[/whisper]」","The letters are [slow]moving, very slightly.[/slow] The page is warm where a dragon breathes fire. The Librarian has left a slip of paper as a bookmark. \"[whisper]Read with care. Last reader [b]did not come out.[/b] Experienced patrons only.\"[/whisper]"),
  T("글자가 조금씩 움직입니다. 사서의 쪽지가 끼워져 있습니다. 「[whisper]열람 주의. 노련한 이용자만.[/whisper]」","The letters are moving, very slightly. The Librarian has left a slip of paper in it. \"[whisper]Read with care. Experienced patrons only.\"[/whisper]"),unlock=["ma_book_seen"])]},
 lambda k,x: x.get("to")==ID or x.get("id") in("book_entry","ma_book_look"))
STEP=[("fire","flag ma_fire_done","불 거인 형제의 장을 넘겼다.","You turned the page of the fire giant brothers."),*[(k,"flag dead_"+FOES[k][0][0],ko,en) for k,ko,en in(("white","긴 겨울의 장을 넘겼다.","You turned the page of Longwinter."),("black","늪의 어머니의 장을 넘겼다.","You turned the page of the Mother of the Mire."),("green","거짓말하는 숲의 장을 넘겼다.","You turned the page of the Lying Wood."),("blue","모래 위의 천둥의 장을 넘겼다.","You turned the page of Thunder on the Sand."),("red","성을 먹은 불의 장을 넘겼다.","You turned the page of the Fire That Ate the Castle."),("balor","재의 왕자의 장을 넘겼다.","You turned the page of the Prince of Ash."),("pit","계약을 쓴 자의 장을 넘겼다.","You turned the page of the One Who Wrote the Contract."))]]
book(ID,"quests",[quest("sq_kings_victories",("왕이 이긴 싸움들","The Victories of the King"),("이름의 서고에 있는 책 속에서 왕의 옛 싸움들을 다시 겪는다. 기록관 에벤은 책에 적지 않은 이야기를 안다.","Inside a book in the Library of Names, the King's old battles can be fought again. Eben the Chronicler knows what he left out."),["flag ma_eben_met"],[
  ("met","flag ma_eben_met","싸울 장을 고르면 상대가 나타난다. 이기면 에벤이 숨긴 이야기를 해 준다.","Choose a page and the enemy will appear. Win, and Eben will tell you what he left out."),*STEP,
  ("blank","flag ma_won_8","여덟 장을 모두 넘겼다. 마지막 장은 비어 있다.","You've turned all eight pages. The last one is blank."),
  ("wrote","flag ma_wrote","마지막 장에 진 싸움을 적었다. 책이 끝났다.","The defeat is written on the last page. The book is finished.",1),
  ("left","flag ma_left_blank","마지막 장을 비워 두기로 했다. 책은 펼쳐진 채로 남는다.","You left the last page blank. The book stays open.",1)])],"기억의 투기장 서브퀘스트")
book(ID,"encounters",[{"id":"ma_sand","map":ID,"zone":"ma_sand","source":"original"}],"기억의 투기장 조우 보탬")
placed(ID,on={"ma_white":"spell_scroll_circle_of_death","ma_black":"spell_scroll_harm","ma_green":"purple_worm_toxin","ma_blue":"spell_scroll_twin_gate","ma_red":"spell_scroll_heal","ma_balor":"crimson_fang_dagger","ma_pit":"crimson_fang_shortsword"})

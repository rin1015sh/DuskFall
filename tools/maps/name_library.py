"""이름의 서고(2026-12-26, docs/plan/CONTENT_IMMERSION.md 5절). `python3 tools/maps/name_library.py` → data/maps/name_library.json + 칼레단 왕립 서고 이음. 다시 구우면 뒤이어 memory_arena.py도 돌린다(책 이음).
이야기: 왕립 서고 아래, 책을 지키는 강철 골렘의 서가를 악마가 빌려 '이름 대부계'를 열었다. 얼어붙은 이를 깨워 준다는 약속에 사람들이 이름을 맡겼다. 갚을 날은 '다음 해가 뜰 때'.
 해가 멈춰서 만기가 오지 않는다 — 해를 풀면 모든 빚이 한꺼번에 돌아온다. 끝내는 길: 계약의 허점(위층 이름의 책) · 도서관 규칙 · 몰래 이름병 열기 · 싸움. 대화 nl_*, 깃발 nl_*."""
from content import monster,atk,burst,quest,book,placed
from region import *
ID="name_library"; W0,H0=48,42; X,Y=1,1
A=lambda x,y:[X+x,Y+y]
r=Region(ID,("이름의 서고","The Library of Names"),W0,H0,3141,11,10,0.8,
 "3막 곁 지역(48×42, 11레벨, 숙영 금지) — 왕립 서고 1층 서쪽 방의 계단에서 내려온다. 대출대(남) → 열람실(가운데, 사서 골렘) → 서: 기다리는 방 · 동: 되돌아온 책 서가(판 책의 증거) → 북: 이름 대부계(뿔 악마 벨리크) → 북동: 감사관의 방(얼음 악마) · 북서: 이름장(이름병). 이름장 문은 자물쇠(25)나 대부계의 지레로.",
 {"air":{"motes":[["dust",2]],"density":0.7,"haze":0.08,"mist_col":[0.5,0.44,0.36],"mist":[0.9,1.3,0.14,0.03]},
  "moods":[{"zone":"nl_audit","exposure":0.98,"tint":[0.84,0.97,1.14],"shadow":[0.46,0.58,0.86]},{"zone":"nl_office","exposure":1.0,"tint":[1.12,0.95,0.84],"shadow":[0.66,0.48,0.5]},{"zone":"nl_vault","exposure":1.0,"tint":[1.06,1.0,1.0],"shadow":[0.62,0.58,0.78]},{"exposure":1.0,"tint":[1.04,1.0,0.92],"shadow":[0.62,0.56,0.64]}]})
r.d["light"]="dim"; r.art["surround"]={"biome":"cave"}
monster("belic","horned_devil",("채권관 벨리크","Belic, Officer of Debts"),"자체 우두머리(이름의 서고). 바탕 SRD 뿔 악마 — 해가 멈춘 뒤 만기가 한 건도 오지 않은 채권관. HP 240, 반피에서 빚을 거둔다.",None,hp=240,cr=12,xp=8400,level=12,xp_category="miniboss",
 phases=[{"at_hp":0.5,"name":T("벨리크 — 조기 상환을 요구한다","Belic — demands early repayment"),"say":T("약정 제구 조. 채권자가 위협을 느끼면 전액을 즉시 청구할 수 있습니다!","Clause nine! Should the creditor feel threatened, the full sum falls due at once!"),"cleanse":True}],
 omens=[{"id":"call_in","name":T("빚 거두기","Call In the Debt"),"text":T("이름을 부르겠습니다. 대답하지 마십시오. 소용없습니다","I'm going to read out some names. Don't bother answering. It won't help"),"shape":"foes","save":"wis","dc":17,"damage":[{"dice":"6d8","damage_type":"necrotic"}],"radius":1,"count":2,"every":3,"from":2}])
monster("unpaid","amber_wraith",("못 갚은 것","The Unpaid"),"자체 몬스터(이름의 서고). 바탕 호박 망령 — 이름을 다 잃고 빚만 남은 그림자. CR 5, 정신.",
 {"skin":"#6a6070","hair":"#00000000","tunic":"#2a2630","eye_color":"#ffb060","eye_doll":{"white":False},"hunch":14,"arms_forward":True,"body_mul":{"arm":1.25,"waist":0.8},"anatomy":{"skull":"shade","hands":"claw","feet":"none","body":["wraith"],"weight":"float"}},drop=("traits",),
 cr=5,xp=1800,level=9,ac=15,hp=92,actions=[atk("nameless_touch","이름 없는 손","Nameless Hand",8,"2d8+4 psychic")],multiattack={"count":2,"actions":["nameless_touch","nameless_touch"]},immunities=["poison","psychic"],resistances=["necrotic"],vulnerabilities=["radiant"])
WW,HH=46,40
g=[["#"]*WW for _ in range(HH)]
def dig(x0,y0,x1,y1,ch="."):
    for y in range(y0,y1+1):
        for x in range(x0,x1+1): g[y][x]=ch
dig(16,31,29,38); dig(21,29,24,30)          # 대출대
dig(12,17,33,28)                            # 열람실
for x,y in((12,17),(13,17),(12,18),(33,17),(32,17),(33,18),(12,28),(33,28)): g[y][x]="#"
dig(1,18,9,29); dig(10,23,11,24); g[23][10]="."; g[24][10]="."    # 기다리는 방
dig(36,15,44,30); dig(34,23,35,24)          # 되돌아온 책
dig(13,2,32,13); dig(22,14,23,16); g[15][22]="d"; g[15][23]="d"   # 대부계
dig(36,2,44,11); dig(33,7,35,8)             # 감사관의 방
dig(1,2,9,14); dig(10,7,12,8); g[7][11]="#"; g[8][11]="d"         # 이름장
SOLID=[[all(g[y+j][x+i]=="#" for i in(-1,0,1) for j in(-1,0,1) if 0<=x+i<WW and 0<=y+j<HH) for x in range(WW)] for y in range(HH)]
for y in range(HH):
    for x in range(WW):
        if SOLID[y][x]: g[y][x]=" "
rows=["".join(q) for q in g]; runs=[]
for y in range(HH):
    x=0
    while x<WW:
        if g[y][x]==" ": x+=1; continue
        x1=x
        while x1+1<WW and g[y][x1+1]!=" ": x1+=1
        runs.append((x,y,x1)); x=x1+1
SHELF=["full","full_b","half","full","ladder","full_b"]
shelves=lambda y,xs,o=0:[["bookshelf_tall",SHELF[(i+o)%6],x,y] for i,x in enumerate(xs)]
props=[["stairs_up","stone",22,38],["shop_counter","tidy",19,33],["shop_counter","busy",20,33],["shop_counter","tidy",26,33],["shop_counter","tidy",25,33],["statue_robed","intact",16,31],["statue_robed","intact",29,31],["carpet","blue",22,35,W],["books","stack",18,33],["pew","facing_n",17,37],["candelabra","lit",28,36],
 *shelves(17,range(14,21)),*shelves(17,range(25,32),3),*shelves(20,(15,16,17,18)),*shelves(20,(27,28,29,30),2),*shelves(26,(15,16,17,18),4),*shelves(26,(27,28,29,30),1),
 ["long_table","set",14,23],["long_table","empty",29,23],["stool","base",15,24,W],["stool","base",30,24,W],["carpet","blue",22,22,W],["carpet","blue",22,25,W],["lectern","open",13,20],["books","open",20,28,W],["papers","a",25,19,W],["chandelier","lit",22,20,W] ,["globe","base",24,28] if "globe" in kit else ["books","tall",24,28],
 ["bench","base",2,20],["bench","base",6,20],["bench","base",2,24],["bench","base",6,24],["bench","base",2,28],["papers","b",5,22,W],["bones","scatter_a",8,28,W],["candles","stubs",4,18],["cobweb","corner_l",1,18,W],["painting","empty_frame",7,18,W],
 *shelves(15,range(36,45)),*shelves(19,(37,38,39,40),1),*shelves(23,(39,40,41,42),2),*shelves(27,(37,38,39,40),5),["collapsed_shelf","books",43,29],["books","scattered",42,25,W],["books","scattered",38,21,W],["lectern","open",43,17],["cobweb","corner_r",44,30,W],
 ["teller_counter","closed",17,9],["teller_counter","open",18,9],["teller_counter","plain",19,9],["teller_counter","plain",26,9],["teller_counter","open",27,9],["teller_counter","closed",28,9],["deposit_lockers","closed",15,2],["deposit_lockers","one_open",17,2],["big_safe","closed",31,3],["desk","cluttered",24,4],["armchair","s",25,3],["carpet","red",22,6,W],["carpet","red",22,11,W],["candelabra","lit",13,12],["candelabra","lit",32,12],["ledger","stack",20,3],["ledger","open",27,4],["painting","portrait",22,2,W],["papers","stack",29,6,W],["banner_wall","red",14,2,W] if "banner_wall" in kit else ["papers","a",14,4,W],
 ["rock_ice","shards_a",37,3],["rock_ice","shards_b",43,10],["rock_ice","pillar",44,3],["desk","intact",40,5],["ledger","stack",42,4],["ledger","closed",38,4],["icicles","a",39,2,W],["icicles","b",42,2,W],["armchair","s",40,4],
 *[["storage_jar",v,x,y] for v,x,y in(("jar",2,3),("amphora",4,3),("jar",6,3),("crock",8,3),("amphora",1,6),("jar",1,9),("crock",1,12),("jar",9,11),("amphora",9,13),("jar",3,13),("group",6,13))],["rune_ring","blue",5,8,W],["magic_lamp","violet",9,4],["magic_lamp","blue",1,2]]
f=S(rows,("이름의 서고","The Library of Names"),3,2.6,"paver",props=props,
 light_sources=[L("nl_desk",22,34,4,6),L("nl_read_a",18,23,4,5),L("nl_read_b",28,23,4,5),L("nl_wait",5,22,2,5),L("nl_stack",41,21,2,5),L("nl_off_a",18,6,3,5),L("nl_off_b",27,6,3,5),L("nl_ice",40,7,3,5),L("nl_jars",5,8,4,5)],
 zones=[{"id":"nl_loan","rect":[16,29,14,10]},{"id":"nl_reading","rect":[12,17,22,12]},{"id":"nl_waiting","rect":[1,18,11,12]},{"id":"nl_stacks","rect":[34,15,11,16]},{"id":"nl_office","rect":[13,2,20,13]},{"id":"nl_audit","rect":[33,2,12,10]},{"id":"nl_vault","rect":[1,2,10,13]}],objects=[])
f["rock"]=True; f["flags"]=[{"rect":[0,0,WW,HH],"flags":["no_camp"]}]
r.house("library",[X,Y],2,[f],"abbey","stone",{"type":"flat","key":"slate","rise":0.2},None,"이름의 서고 — 대출대·열람실·기다리는 방·되돌아온 책·대부계·감사관의 방·이름장")
r.pre=[{"type":"fill","material":"stone","floor":"ground_rock","height":3}]
r.layers=[*[rect("서고 터",X+a,Y+y,X+b,Y+y,2,"floor_flag") for a,y,b in runs],wallrow("맵 테두리",[[0,0],[W0-1,0],[W0-1,H0-1],[0,H0-1],[0,0]])]
r.party(*A(22,36)); r.entry("archive_entry",*A(22,36))
r.exit([A(21,38),A(22,38),A(23,38)],"calledan","library_entry","왕립 서고로 올라가기","Up to the Royal Archive")
def door(i,x,y,dc=0,art="iron_barred"):
    a="locked_door."+art
    return {"id":i,"cell":A(x,y),"material":"metal","hp":60,"ac":19,"blocks_movement":True,"art":a,"door":{"open":False,"art_closed":a,"art_open":"locked_door.open","art_locked":a},**({"lock":{"dc":dc,"key":"","locked":True}} if dc else {})}
r.add("objects",door("nl_door_a",22,15,0,"wood_unlocked"),door("nl_door_b",23,15,0,"wood_unlocked"),door("nl_vault_door",11,8,25),
 lever("nl_vault_bar",A(16,5),("이름장 빗장 당기기","Draw back the bolt to the name vault"),[{"door":A(11,8),"do":"open"}],requires=["nl_void|nl_evicted|dead_nl_belic"],why=T("창구 안쪽이다. 벨리크가 보고 있다.","It's behind the counter, and Belic is watching you.")),
 lever("nl_jars",A(5,6),("이름병의 마개를 모두 뽑는다","Pull the stopper out of every jar"),[{"flag":"nl_names_free","do":"on","note":T("삼천 개의 이름이 한꺼번에 속삭인다. 그리고 저마다 주인을 찾아 천장으로 스며든다","Three thousand names whisper at once. Then they seep up through the ceiling, each looking for its owner")}],off="storage_jar.group",on="storage_jar.broken"),
 chest("nl_safe",A(29,3),25,{"gold":900,"spell_scroll_disintegrate":1,"spell_scroll_irresistible_dance":1}),
 crate("nl_returns",A(44,28),{"spell_scroll_flesh_to_stone":1,"arrow_of_aberration_slaying":3,"gold":60}),crate("nl_lost",A(9,20),{"crawler_mucus":1,"gold":35,"potion_of_greater_healing":1}),
 crate("nl_loan_box",A(17,32),{"potion_of_superior_healing":1,"gold":48}))
r.add("examines",
 ex("nl_rules",A(21,32),"wis","perception",10,T("도서관 규칙","The Library Rules"),
  T("「하나. 정숙. 둘. 불을 가지고 들어오지 말 것. 셋. 책을 [b]훼손한 자[/b]는 신분을 가리지 않고 퇴실시킨다. 넷. 연체료는 하루 한 닢.」 넷째 줄 밑에 다른 글씨가 있습니다. 「해가 멈춰서 하루가 안 감. 연체료 없음. —학생 일동」","\"One. Silence. Two. No open flame. Three. Anyone who [b]damages a book[/b] will be removed, whoever they may be. Four. Fines are one coin a day.\" Someone has added a line under the fourth. \"The sun has stopped, so there are no days. No fines. —The Students\""),
  T("규칙 네 가지가 적혀 있습니다. 조용히 하고, 불을 들이지 말고, 책을 훼손하지 말고, 제때 돌려줄 것.","There are four rules. Be quiet, bring no fire, don't damage the books, and return them on time."),unlock=["nl_rules"]),
 ex("nl_cards",A(20,34),"int","investigation",12,T("대출 카드","The Loan Cards"),
  T("벨리크라는 이름의 카드가 있습니다. 『계약법 총론』 한 권. 반납일은 '큰 해넘이제 다음 날'입니다. [slow]그다음 날은 오지 않았습니다.[/slow] 이자 받는 사람답게 딱 맞춰 빌렸군요. 책은 카드에 '되돌아온 책' 칸으로 적혀 있습니다.","There's a card in the name of Belic: one copy of \"Principles of Contract,\" due the day after the Great Sunset. [slow]That day never came.[/slow] Trust a moneylender to time it perfectly. According to the card, the book itself is in Returns."),
  T("벨리크라는 이름의 카드가 있습니다. 『계약법 총론』. 책은 '되돌아온 책' 칸에 있습니다.","There's a card in the name of Belic: \"Principles of Contract.\" The book itself is in Returns."),unlock=["nl_card"]),
 ex("nl_margin",A(43,18),"int","investigation",13,T("『계약법 총론』","\"Principles of Contract\""),
  T("여백마다 붉은 잉크로 [b]빽빽하게[/b] 메모가 적혀 있습니다. 「이 해석은 틀렸음.」 「이것도.」 「저자는 지옥에서 하루도 못 버틸 것.」 마지막 장은 찢겨 나갔고, 그 자리에 서명까지 있습니다. 「필요해서 가져감. 벨리크.」","The margins are [b]crammed[/b] with notes in red ink. \"This reading is wrong.\" \"So is this one.\" \"The author wouldn't last a day in hell.\" The last page has been torn out, and there's a note in its place. It's even signed. \"Taken for official use. Belic.\""),
  T("여백마다 붉은 잉크로 메모가 적혀 있습니다. 도서관 책인데 말입니다. 서명까지 있습니다. 「벨리크.」","The margins are full of notes in red ink. In a library book! They're even signed. \"Belic.\""),unlock=["nl_margin"]),
 ex("nl_contract",A(21,11),"int","history",14,T("대부 약정서","The Loan Agreement"),
  T("「담보: 채무자의 이름. 단, [b]왕의 이름책에 오를 수 있는 이름[/b]에 한한다. 만기: 다음 해가 뜰 때. 만기에 갚지 못한 이름은 채권자의 것이 된다.」 글씨가 갈수록 작아져서 마지막 줄은 개미만 합니다. 이 약정은 해를 풀어 주는 날 [slow]삼천 명에게 한꺼번에[/slow] 돌아옵니다.","\"Collateral: the borrower's name, being [b]a name fit to be entered in the King's Book of Names.[/b] Due: at the next sunrise. Any name not redeemed when due becomes the property of the lender.\" The writing keeps shrinking until the last line is the size of ants. On the day the sun is set free, this falls due for [slow]three thousand people at once.[/slow]"),
  T("「담보: 채무자의 이름, [b]왕의 이름책에 오를 수 있는 이름[/b]에 한한다. 만기: 다음 해가 뜰 때.」 그 뒤는 글씨가 너무 작습니다.","\"Collateral: the borrower's name, being [b]a name fit to be entered in the King's Book of Names.[/b] Due: at the next sunrise.\" The rest is too small to read."),unlock=["nl_clause"]),
 ex("nl_jar_look",A(5,9),"wis","insight",13,T("이름병","The Name Jars"),
  T("병마다 귀를 대면 한 사람의 이름이 들립니다. 부르는 목소리는 저마다 다릅니다. 저녁 먹으라고 부르는 소리, 야단치는 소리, [slow]잠결에 부르는 소리.[/slow] 맡긴 것은 이름만이 아니었습니다. 그 이름을 [b]불러 주던 목소리[/b]까지였습니다.","Put your ear to a jar and you hear someone's name. The voice is different every time. One is calling them in to supper. One is scolding. [slow]One is half asleep.[/slow] They didn't just hand over their names. They handed over [b]the voices that used to say them.[/b]"),
  T("병마다 귀를 대면 이름 하나가 들립니다. 삼천 개쯤 됩니다.","Put your ear to a jar and you hear a name. There must be three thousand of them.")))
# ── 사람들 ──
MARTHE=look("#c8a080","#8a8078","#5a5048","hair_bun",("scarf",),"#6a5a4a","#38322c",weapon="",body_type="body_f")
CORNEL=look("#b89070","#4a4038","#3a4048","hair_short",("belt",),"#5a5a60","#2a2a30",weapon="",body_type="body_m",beard="beard_short")
r.npc("nl_golem",A(22,26),"nl_golem",("사서","The Librarian"),monster="iron_golem",story="nl_golem",faction="nl_library",f=(0,1))
r.npc("nl_belic",A(22,5),"nl_belic",("채권관 벨리크","Belic, Officer of Debts"),monster="belic",story="nl_belic",faction="nl_debt",when=["!nl_void","!nl_evicted"],f=(0,1))
r.npc("nl_sissera",A(40,7),"nl_sissera",("감사관 시세라","Auditor Sissera"),monster="ice_devil",story="nl_sissera",faction="nl_audit",f=(0,1))
r.npc("nl_marthe",A(4,21),"nl_marthe",("이름 없는 여자","A Woman with No Name"),MARTHE,story="nl_marthe",faction="nl_folk",when=["!nl_names_free"],f=(0,1),story_id="nl_marthe")
r.npc("nl_marthe_named",A(24,34),"nl_marthe",("마르테","Marthe"),MARTHE,story="nl_marthe",faction="nl_folk",when=["nl_names_free"],f=(0,1),story_id="nl_marthe")
r.npc("nl_cornel",A(7,25),"nl_cornel",("이름 없는 남자","A Man with No Name"),CORNEL,story="nl_cornel",faction="nl_folk",f=(-1,0),story_id="nl_cornel")
SH=look("#8a8480","#6a6460","#48444a","hair_messy",weapon="")
for i,c in enumerate(((2,21),(3,25),(6,21),(2,29))): r.fig("nl_waiting_%d"%i,A(*c),{**SH,"tunic":["#48444a","#54483e","#3e4a48","#4a3e48"][i],"hair_style":["hair_messy","hair_bun","hair_short","hair_long"][i]},(0,1),("idle",0.0),amber=False,when=["!nl_names_free"])
for i,c in enumerate(((38,17),(42,21),(38,29))): r.foe("nl_unpaid_%d"%i,A(*c),"unpaid","nl_unpaid",(0,1),when=["!nl_names_free"])
for z,n,sz,rw in(("nl_loan",("대출대","The Loan Desk"),"small",None),("nl_reading",("조용한 열람실","The Silent Reading Room"),"small",None),("nl_waiting",("기다리는 방","The Waiting Room"),"small",None),("nl_stacks",("되돌아온 책","Returns"),"small","combat_close_booster"),("nl_office",("이름 대부계","The Bureau of Name Loans"),"medium","combat_close_main"),("nl_audit",("감사관의 방","The Auditor's Room"),"small","combat_close_booster"),("nl_vault",("이름장","The Name Vault"),"medium",None)): r.meta(z,n,sz,rw)
r.way("library_desk",A(24,36),"이름의 서고 대출대","The Loan Desk")
r.write()
# ── 칼레단 왕립 서고 1층 서쪽 방 ──
p="data/maps/calledan.json"; t=open(p).read()
if '["stairs_down", "stone", 1, 3, "walk"]' not in t:
    a='["scrolls", "case", 15, 4],'; assert t.count(a)==1; t=t.replace(a,a+'\n      ["stairs_down", "stone", 1, 3, "walk"],'); json.loads(t); open(p,"w").write(t)
link_hub("calledan",{"transitions":[{"cell":[105,15],"to":ID,"spawn":"archive_entry","name":T("서고 아래로 내려가기","Down below the archive")}],
 "spawns":[{"id":"library_entry","cell":[106,15]}],
 "examines":[ex("library_stair_look",[107,14],"wis","perception",12,T("열린 지하 계단","The Open Cellar Stair"),
   T("계단에 발자국이 많습니다. 내려간 것은 [b]수백 쌍[/b], 올라온 것도 수백 쌍입니다. 그런데 올라온 발자국은 하나같이 계단 맨 위에서 [slow]한참 서성였습니다.[/slow] 어디로 가야 하는지 잊은 사람들처럼.","The steps are covered in footprints. [b]Hundreds of people[/b] went down, and hundreds came back up. But at the top of the stairs, every one of them [slow]stood and paced for a long time,[/slow] as if they'd forgotten where they were going."),
   T("계단에 발자국이 많습니다. 아래에서 책장 넘기는 소리와, 동전 세는 소리가 납니다.","The steps are covered in footprints. From below come the sound of turning pages and the sound of someone counting coins."),unlock=["nl_track_seen"])]},
 lambda k,x: x.get("to")==ID or x.get("id") in("library_entry","library_stair_look"))
# ── 일지·조우·이름 있는 물건 ──
book(ID,"quests",[quest("sq_name_loans",("이름 대부계","The Bureau of Name Loans"),("왕립 서고 아래에서 악마가 이름을 담보로 잡고 약속을 빌려준다. 갚을 날은 다음 해가 뜰 때다.","Beneath the Royal Archive, a devil lends promises and takes names as collateral. Every debt falls due at the next sunrise."),["flag nl_marthe_met","flag nl_belic_met","tag nl_clause"],[
  ("marthe","flag nl_marthe_met","이름을 맡긴 여자가 기다리는 방에 있다. 제 이름도, 아들의 이름도 기억하지 못한다.","A woman in the waiting room has pawned her name. She can't remember it, or her son's."),
  ("belic","flag nl_belic_met","채권관 벨리크가 삼천 개의 이름을 쥐고 있다. 해를 풀면 빚이 모두 돌아온다.","Belic, Officer of Debts, holds three thousand names. If the sun is set free, every debt comes due."),
  ("clause","tag nl_clause","약정서에 따르면 담보는 왕의 이름책에 오를 수 있는 이름뿐이다. 그 책은 위층 왕립 서고에 있다.","The agreement only covers names fit for the King's Book of Names. That book is upstairs, in the Royal Archive."),
  ("margin","tag nl_margin","벨리크가 도서관 책에 낙서를 하고 한 장을 찢어 갔다. 사서가 알면 가만있지 않을 것이다.","Belic scribbled in a library book and tore out a page. The Librarian won't like that at all."),
  ("gone","flag nl_void | flag nl_evicted | flag dead_nl_belic","벨리크가 사라졌다. 대부계 안쪽의 지레로 이름장을 연다.","Belic is gone. The lever behind the counter opens the name vault."),
  ("free_void","flag nl_names_free & flag nl_void","약정이 모두 무효가 되고, 이름들이 돌아갔다.","Every agreement was struck down, and the names went home.",1),
  ("free_evicted","flag nl_names_free & flag nl_evicted","벨리크는 책을 훼손한 죄로 쫓겨났고, 이름들이 돌아갔다.","Belic was thrown out for damaging a book, and the names went home.",1),
  ("free_dead","flag nl_names_free & flag dead_nl_belic","벨리크가 죽고, 이름들이 돌아갔다.","Belic is dead, and the names went home.",1),
  ("free_stolen","flag nl_names_free & !flag nl_void & !flag nl_evicted & !flag dead_nl_belic","벨리크 몰래 이름병을 모두 열었다.","You opened every jar behind Belic's back.",1),
  ("bribed","flag nl_bribed & !flag nl_names_free","벨리크의 돈을 받고 입을 다물기로 했다.","You took Belic's money and agreed to keep quiet.",1)]),
 quest("sq_two_blanks",("빈 이름표","Blank Labels"),("기다리는 방의 두 사람은 이름이 없다. 한 사람은 되찾고 싶어 하고, 한 사람은 아니다.","Two people in the waiting room have no names. One of them wants hers back. The other doesn't."),["flag nl_cornel_met"],[
  ("met","flag nl_cornel_met","이름 없는 남자는 이름을 되찾고 싶어 하지 않는다.","The man with no name doesn't want it back."),
  ("told","flag nl_cornel_told","남자는 왕의 서기였다. 판결문 하나를 태웠다.","He was the King's clerk. He burned a verdict."),
  ("named","flag nl_cornel_named","남자가 이름을 받아 들었다. 코넬이다.","He took his name back. It's Cornel.",1),
  ("unnamed","flag nl_cornel_free","남자는 이름 없이 떠나기로 했다.","He chose to go without his name.",1)])],"이름의 서고 서브퀘스트")
book(ID,"encounters",[{"id":"nl_office","map":ID,"zone":"nl_office","source":"original","waves":[{"round":2,"min":"normal","caller":"nl_belic","sign":T("보관함이 안쪽에서 덜컹거립니다","The deposit boxes rattle from the inside"),"text":T("못 갚은 것들이 보관함에서 기어 나옵니다","The Unpaid come crawling out of the deposit boxes"),"foes":[{"monster":"unpaid","cell":A(15,5)},{"monster":"unpaid","cell":A(30,6)}]}]},{"id":"nl_stacks","map":ID,"zone":"nl_stacks","source":"original"},{"id":"nl_audit","map":ID,"zone":"nl_audit","source":"original"},{"id":"nl_reading","map":ID,"zone":"nl_reading","source":"original"}],"이름의 서고 조우 보탬")
placed(ID,on={"nl_belic":"hellforged_plate","nl_golem":"spell_scroll_heroes_feast"})

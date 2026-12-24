"""해시계탑(2026-12-24 스테이지 개별화 — 둥근 탑, 길 넷, 층마다 다른 시각의 빛). 실행: python3 tools/maps/gnomon.py → data/maps/gnomon.json
 길: ① 안 계단 ② 바깥 비계(앞뜰 → 3층 아이들 방 창) ③ 시종 통로(3층 숨은 문 → 벽 속 → 5층) ④ 추 승강기(4층에서 풀면 지하 ↔ 4층)."""
from base import *
Wd,Hd=56,62; w=h=23; AT=[16,14]
def F(): return Plan.round(23)
NW=lambda p,d=(6,6): p.line(8,1,8,6).line(2,6,8,6).put(d[0],d[1],'d')
NE=lambda p,d=(16,6): p.line(14,1,14,6).line(14,6,20,6).put(d[0],d[1],'d')
SE=lambda p,d=(15,16): p.line(15,13,21,13).line(15,13,15,20).put(d[0],d[1],'d')
SW=lambda p,d=(7,16): p.line(1,13,7,13).line(7,13,7,20).put(d[0],d[1],'d')
NICHE=lambda p: p.line(4,6,4,13).line(1,6,4,6).line(1,13,4,13)
shape=F().shape
WELL=lambda dp,glow:{"at":[11.5,11.5],"r":2.2,"depth":dp,"glow":glow}
M=lambda e,t,s,sat=1.0:{"exposure":e,"tint":t,"shadow":s,"sat":sat}
def shaft(x,y,col,lean=-4.0,**k): return {"kind":"shaft","cell":[x,y],"top":7.0,"lean":lean,"lean_z":-2.0,"w0":0.9,"w1":2.6,"col":col,**k}
ROD=lambda y,l,amp=9:{"id":"pendulum","kind":"pendulum","cell":[11,11],"y":y,"len":l,"r":1.15,"amp":amp,"sec":6.0}
sp=lambda i,c,m,fac,f=[0,1],**k:{"id":i,"cell":c,"monster":m,"faction":fac,"facing":f,**k}
NC=[{"rect":[1,1,21,21],"flags":["no_camp"]}]
def shutter(i,c,light): return {"id":i,"cell":c,"material":"metal","hp":15,"ac":15,"blocks_movement":False,"art":"winch.idle","lever":{"on":False,"once":True,"check":{"ability":"dex","skill":"sleight_of_hand","dc":12},"verb":T("창 덧문 열기","Open the window shutter"),"art_off":"winch.idle","art_on":"winch.turned","links":[{"light":light}]}}
NOBLE=lambda t,**k:V(rnd.choice(SKIN),rnd.choice(HAIR),t,armor="sunwarmed_robe",**k)
# 1층 홀
g0=NE(NW(F())).put(5,3,'N').put(17,3,'U').put(11,22,'.').well(11.5,11.5,2.2).rows()
f0={"level":3,"wall_h":4.6,"floor":"paver","name":T("해시계탑 1층 — 정문 홀","The Gnomon — The Great Hall"),"rows":g0,
"mood":M(0.96,[1.0,0.97,1.03],[0.82,0.86,1.12]),"well":WELL(3.0,[0.35,0.4,0.6]),
"movers":[ROD(8.2,7.6,11),{"kind":"banner","cell":[9.5,1.2],"y":4.4,"w":0.8,"len":2.6},{"kind":"banner","cell":[12.6,1.2],"y":4.4,"w":0.8,"len":2.6},shaft(6,10,[0.62,0.68,1.0,0.2]),shaft(17,14,[0.85,0.72,0.9,0.18])],
"zones":[{"id":"hall","rect":[1,7,21,15]},{"id":"hall","rect":[9,1,5,6]}],
"flags":NC+[{"rect":[1,7,4,8],"flags":["shadow"]},{"rect":[18,7,4,8],"flags":["shadow"]},{"rect":[9,1,5,5],"flags":["shadow"]}],
"props":[["statue_robed","intact",11,2],["candelabra","unlit",9,3],["candelabra","unlit",13,3],["temple_column","fluted",6,9],["temple_column","fluted",16,9],["temple_column","fluted",6,15],["temple_column","fluted",16,15],["carpet","red",11,20,W],["carpet","red",11,17,W],["armor_stand","armor",3,8],["armor_stand","fallen",19,8],["armor_stand","armor",4,17],["armor_stand","armor",18,17],["bench","base",3,5],["weapon_rack","half",7,2],["crate","intact",19,5],["barrel","intact",15,3]],
"light_sources":[L("hall_door",11,20,4,3),L("hall_win_a",8,8,4,3,off=True),L("hall_win_b",14,8,4,3,off=True),L("hall_win_c",3,12,3,2,off=True),L("hall_win_d",19,12,3,2,off=True),L("hall_stair",17,4,2,2),L("hall_guard",4,4,2,2)],
"objects":[shutter("hall_shutter_a",[8,7],"hall_win_a"),shutter("hall_shutter_b",[14,7],"hall_win_b"),shutter("hall_shutter_c",[1,11],"hall_win_c"),shutter("hall_shutter_d",[21,11],"hall_win_d"),crate("guard_crate",[18,5],{"potion_of_superior_healing":2,"gold":70,"arrow_of_many_targets":3})],
"examines":[ex("hall_king",[11,3],"int","history",10,T("왕의 상","The King's Statue"),T("책을 든 왕의 상. 받침에 해마다 새긴 금이 140개. 마지막 금 옆에 누가 손톱으로 썼다. 「이제 그만 새겨도 되겠지.」","The King, holding a book. A hundred and forty notches in the base, one for each year. Beside the last, someone has scratched with a fingernail: \"We can stop carving now, surely.\""),T("책을 든 왕의 상. 받침에 금이 촘촘히 새겨져 있다.","The King, holding a book. The base is notched all over.")),
 ex("hall_roster",[4,5],"wis","insight",8,T("경비 근무표","The Guard Roster"),T("마지막 해넘이제 날의 근무표. 저녁 교대 칸에 이름 넷이 있다. 그 넷은 아직 교대하지 못했다.","The roster for the day of the last Great Sunset. Four names for the evening shift. Those four have never been relieved."))],
"spawns":[sp("hall_wraith_%d"%i,c,"amber_wraith","gn_hall") for i,c in enumerate([[8,9],[14,9],[4,12],[18,12]])]}
# 2층 회랑
g1=NE(NW(F())).put(17,3,'N').put(5,3,'U').well(11.5,11.5,2.2).rows()
f1={"level":3,"wall_h":4.0,"floor":"paver","name":T("2층 — 왕궁 회랑","Second Floor — The Court Gallery"),"rows":g1,
"mood":M(1.02,[1.04,1.02,0.96],[0.95,0.96,1.06]),"well":WELL(6.0,[0.5,0.5,0.6]),"movers":[ROD(8.6,12.0,7),{"kind":"gear","cell":[11,1],"y":3.0,"r":1.5,"teeth":14,"rpm":1.5,"face":True},{"kind":"gear","cell":[13,1],"y":3.9,"r":0.9,"teeth":9,"rpm":-2.4,"face":True,"col":"copper"},shaft(5,10,[1.0,0.92,0.7,0.2]),shaft(16,16,[1.0,0.92,0.7,0.18])],
"zones":[{"id":"gallery","rect":[1,7,21,15]},{"id":"gallery","rect":[9,1,5,6]}],"flags":NC,
"props":[["carpet","blue",11,16,W],["carpet","blue",11,19,W],["temple_column","clustered",6,9],["temple_column","clustered",16,9],["temple_column","clustered",6,15],["temple_column","clustered",16,15],["painting","landscape",9,1,W],["display_cabinet","curios",2,11],["display_cabinet","curios",20,11],["bookshelf","full",4,17],["armchair","w",18,17],["candelabra","lit",9,3],["candelabra","lit",13,3],["bench","base",15,5],["desk","intact",4,4]],
"light_sources":[L("gal_a",9,3,3,3),L("gal_b",13,3,3,3),L("gal_c",11,16,4,3),L("gal_d",4,13,3,2),L("gal_e",18,13,3,2),L("gal_vest",17,4,2,2),L("gal_up",5,4,2,2)],
"figures":[fig("chamberlain",[18,4],V("#c8a888","#d8d4c8","#3a2a3a",armor="sunwarmed_robe"),[-1,0],ST)]+[fig("courtier_%d"%i,c,NOBLE(rnd.choice(FEST)),f,p) for i,(c,f,p) in enumerate([([3,13],[1,0],ST),([6,18],[1,-1],REACH),([19,13],[-1,0],ST),([16,18],[-1,-1],ST),([10,4],[0,1],ST),([12,4],[0,1],REACH)])]+[fig("golem_rest",[11,7],{"skin":"#5a5c62","hair":"#00000000","skin_kind":"metal","bare":True,"body_mul":{"shoulder":1.3,"waist":1.25,"depth":1.3,"arm_r":1.5,"leg_r":1.4,"head_r":0.8}},[0,1],ST,amber=False,size=1.7,when=["kings_order"])],
"objects":[crate("gal_crate",[7,3],{"gold":90,"potion_of_superior_healing":1})],
"examines":[ex("chamberlain_ex",[17,4],"wis","perception",8,T("굳은 시종장","The Frozen Chamberlain"),T("시종장이 계단 앞에 굳어 있다. 한 손에 쇠 패를 들었다. 「왕명」. 회랑의 쇠 골렘에게 보이면 길을 비키라는 표다. 손가락을 하나씩 펴서 패를 꺼냈다. 멀리서 쇳소리가 한 번 나고, 멎었다.","The chamberlain stands frozen before the stair, an iron tablet in his hand: \"By Order of the King.\" Shown to the iron golem in the gallery, it means stand aside. You open his fingers one by one and take it. Somewhere ahead, metal groans once, and is still."),T("시종장이 손에 쇠 패를 꽉 쥐고 있다. 손가락이 펴지지 않는다.","The chamberlain grips an iron tablet. His fingers will not open."),unlock=["kings_order"]),
 ex("gallery_painting",[10,2],"int","history",10,T("왕실의 초상","The Royal Portrait"),T("왕과 왕비, 아이 셋, 손자. 왕만 빼고 모두 얼굴에 흰 꽃이 한 송이씩 붙어 있다. 꽃마다 날짜가 있다.","The King and Queen, three children, a grandson. On every face but the King's, a white flower has been pinned. Each flower bears a date."))],
"spawns":[sp("court_mage_0",[8,14],"court_mage","gn_gallery",[1,-1]),sp("court_mage_1",[14,14],"court_mage","gn_gallery",[1,-1]),sp("court_mage_2",[11,5],"court_mage","gn_gallery",[1,0]),sp("king_golem",[8,8],"king_golem","gn_gallery",[1,0],when=["!kings_order"])]}
# 3층 왕의 방
g2=NICHE(SE(SW(NW(F()),(7,15)).line(14,1,14,7).line(14,7,20,7).put(17,7,'d'),(15,15))).put(5,3,'N').put(18,15,'U').well(11.5,11.5,2.2).rows()
f2={"level":3,"wall_h":3.8,"floor":"floorboard","name":T("3층 — 왕의 방","Third Floor — The King's Rooms"),"rows":g2,"mood":M(1.12,[1.03,1.03,1.0],[1.02,1.02,1.04]),"well":WELL(9.0,[0.6,0.6,0.65]),"movers":[ROD(8.8,16.0,5),shaft(9,9,[1.0,0.98,0.88,0.24],0.0),shaft(13,15,[1.0,0.98,0.88,0.22],0.0),{"kind":"numbers","cell":[4,18],"n":5,"w":2,"h":2.2}],
"zones":[{"id":"kings_rooms","rect":[1,1,21,21]}],"flags":NC,
"props":[["bed","made",16,2],["nightstand","candle",15,2],["carpet","red",17,5,W],["dresser","closed",18,4],["desk","cluttered",5,17],["chair","n",5,18],["bookshelf_tall","half",1,14],["bookshelf_tall","full_b",2,14],["armchair","w",6,14],["bed","bare",17,18],["bed","bare",19,17],["crate","intact",16,14],["carpet","worn",17,16,W],["carpet","blue",11,17,W],["carpet","blue",11,4,W],["candelabra","lit",10,2],["candelabra","lit",13,2],["temple_column","fluted",6,9],["temple_column","fluted",17,10],["nightstand","candle",1,10]],
"light_sources":[L("kr_a",17,4,3,2),L("kr_b",5,16,3,2),L("kr_c",10,3,3,3),L("kr_d",13,3,3,3),L("kr_e",17,16,2,3),L("kr_f",5,4,2,2),L("kr_g",11,17,3,3),L("kr_niche",2,10,0,2)],
"secrets":[{"id":"servant_door","cell":[4,10],"dc_find":15,"door":True}],
"hidden":[{"by":[4,10],"rect":[1,7,3,6]}],
"objects":[chest("king_chest",[18,5],20,{"gold":260,"potion_of_supreme_healing":1,"elixir_of_heroism":1,"spell_scroll_greater_restoration":1})],
"examines":[ex("king_bed",[16,4],"wis","insight",10,T("왕의 침대","The King's Bed"),T("이불에 접힌 자국이 그대로다. 15년 동안 아무도 눕지 않았다. 베개 옆에 여자 옷 한 벌이 개켜져 있다. 이건 매일 새로 개킨 자국이 있다.","The blanket still holds its fold. No one has lain here in fifteen years. A woman's dress lies folded beside the pillow. That has been refolded every day."),T("이불에 접힌 자국이 그대로다. 아무도 눕지 않은 침대다.","The blanket still holds its fold. No one sleeps here.")),
 ex("king_desk",[6,17],"int","investigation",12,T("왕의 책상","The King's Desk"),T("편지 초안이 백 장 넘게 쌓여 있다. 모두 같은 첫 줄이다. 「백성들에게. 미안하다.」 그다음 줄은 없다.","More than a hundred drafts of a letter. Each has the same first line: \"To my people. I am sorry.\" None has a second."),T("쓰다 만 편지가 쌓여 있다. 첫 줄 뒤가 모두 비었다.","A stack of unfinished letters. Everything after the first line is blank.")),
 ex("children_room",[18,17],"wis","insight",8,T("아이들의 방","The Children's Room"),T("작은 침대 두 개. 벽에 키를 잰 금이 있다. 셋 다 같은 높이에서 멈췄다.","Two small beds. Heights are marked on the wall. All three stop at the same line.")),
 ex("servant_niche",[2,8],"wis","insight",5,T("시종의 자리","The Servants' Nook"),T("벽 속에 사람 하나 지날 만한 길이 있다. 등잔 옆 벽에 쪽지가 겹겹이 붙었다. 「전하께서 오늘도 식사를 물리셨다.」 날짜는 모두 다르고, 글은 모두 같다. 사다리가 위로 이어진다. 예배당 벽 뒤를 지나 5층까지 간다.","A passage runs inside the wall, just wide enough for one. By the lamp, notes are pasted layer on layer: \"His Majesty sent back his meal again today.\" The dates differ; the words never do. A ladder climbs on, behind the chapel wall, to the fifth floor."))]}
# 4층 예배당
g3=NICHE(SE(SW(F()))).put(18,15,'N').put(4,15,'U').well(11.5,11.5,2.2).rows()
f3={"level":3,"wall_h":4.6,"floor":"paver","name":T("4층 — 종 없는 예배당","Fourth Floor — The Chapel Without a Bell"),"rows":g3,"mood":M(1.04,[1.1,1.0,0.84],[0.94,0.92,1.04]),"well":WELL(9.0,[0.6,0.52,0.45]),
"movers":[{"id":"pendulum","kind":"pendulum","cell":[11,11],"y":9.0,"len":18.0,"r":1.15,"amp":3.5,"sec":6.0},{"kind":"gear","cell":[9,10],"y":5.4,"r":2.0,"teeth":18,"rpm":1.0},{"kind":"gear","cell":[13,12],"y":5.9,"r":1.4,"teeth":12,"rpm":-1.5,"col":"copper"},{"id":"lift_chain","kind":"chain","cell":[15,11],"len":7.0,"run":0.0},shaft(11,6,[1.0,0.78,0.42,0.26],0.0),shaft(7,9,[1.0,0.8,0.5,0.18],3.0),shaft(17,9,[1.0,0.8,0.5,0.18],-3.0)],
"zones":[{"id":"chapel","rect":[5,1,17,12]},{"id":"chapel","rect":[8,13,7,9]}],"flags":NC,
"props":[["shrine_altar","plain",11,3],["temple_bell","frame",13,2],["rose_window","glowing",11,1,W],["pew","facing_n",8,15],["pew","facing_n",13,15],["pew","facing_n",8,18],["pew","facing_n",13,18],["carpet","blue",11,5,W],["carpet","blue",11,16,W],["temple_column","fluted",7,6],["temple_column","fluted",16,6],["candelabra","unlit",9,2],["candelabra","lit",14,3],["statue_robed","weeping",7,3],["nightstand","candle",1,10]],
"light_sources":[L("ch_rose",11,3,5,4),L("ch_a",6,11,3,3),L("ch_b",18,10,3,3),L("ch_st",18,16,2,2),L("ch_up",4,16,2,2),L("ch_niche",2,10,1,2)],
"objects":[crate("chapel_crate",[20,9],{"potion_of_superior_healing":2,"holy_water":2})],
"examines":[ex("no_bell",[13,3],"int","religion",8,T("종이 걸려 있던 자리","Where the Bell Hung"),T("틀만 남았다. 놋쇠 판에 글이 있다. 「여기에 종을 걸지 말 것 — 왕명.」 판 뒷면에 작은 글씨로 누가 새겼다. 「그래도 매일 줄을 당겨 봅니다.」","Only the frame remains. A brass plate reads: \"No bell shall be hung here, by Order of the King.\" On the back, someone has scratched small: \"I still pull the rope every day.\""),T("틀만 남았다. 놋쇠 판에 글이 있다. 「여기에 종을 걸지 말 것 — 왕명.」","Only the frame remains. A brass plate reads: \"No bell shall be hung here, by Order of the King.\""))],
"spawns":[sp("high_priest_bruna",[11,7],"high_priest_bruna","gn_chapel",team="neutral",dialogue="bruna_high_priest",story_id="bruna_foe",when=["bruna_voice_embraced"])]+[sp("chapel_brother_%d"%i,c,"priest","gn_chapel",team="neutral",name=T("저녁의 수사","Brother of Evening"),when=["bruna_voice_embraced"]) for i,c in enumerate([[8,8],[14,8],[16,9]])]}
# 5층 닻의 방
g4=NICHE(SW(NE(F()))).put(4,15,'N').put(17,3,'U').rows()
AN=[([7,8],V("#d8a860","#6a4a2a","#7a2f28",armor="sunwarmed_robe")),([15,8],V("#e0b070","#c8b898","#3a4a6a",armor="sunwarmed_robe",body_type="body_f")),([9,16],V("#d8a860","#3a2a1e","#5a7a4a",armor="sunwarmed_robe")),([16,14],V("#e0b070","#d8d4c8","#7a4a6a",armor="sunwarmed_robe"))]
f4={"level":3,"wall_h":4.0,"floor":"paver","name":T("5층 — 닻의 방","Fifth Floor — The Chamber of Anchors"),"rows":g4,"mood":M(0.98,[1.14,0.93,0.74],[0.92,0.82,1.02]),"movers":[shaft(7,8,[1.0,0.66,0.3,0.34],0.0,id="anchor_light"),shaft(15,8,[1.0,0.66,0.3,0.34],0.0,id="anchor_light"),shaft(9,16,[1.0,0.66,0.3,0.34],0.0,id="anchor_light"),shaft(16,14,[1.0,0.66,0.3,0.34],0.0,id="anchor_light"),{"kind":"gear","cell":[11,11],"y":5.6,"r":3.4,"teeth":28,"rpm":0.6}],
"zones":[{"id":"anchor_chamber","rect":[5,7,16,13]}],"flags":NC,
"secrets":[{"id":"servant_door_up","cell":[4,10],"dc_find":15,"door":True}],"hidden":[{"by":[4,10],"rect":[1,7,3,6]}],
"props":[["magic_circle","a_blue",11,11,W],["glow_rune","a_blue",11,8,W],["glow_rune","b_blue",11,14,W],["pillar_white","glowing",6,5],["pillar_white","glowing",12,3],["pillar_white","cracked",19,10],["pillar_white","broken",12,19],["rubble","small",13,18,W]],
"light_sources":[L("an_%d"%i,c[0],c[1],3,2) for i,(c,_) in enumerate(AN)]+[L("an_mid",11,11,3,3),L("an_dn",4,16,2,2),L("an_up",17,4,2,2),L("an_niche",2,10,0,2)],
"figures":[x for i,(c,l) in enumerate(AN) for x in (fig("anchor_man_%d"%i,c,l,[0,1],["idle",0.0]),{"id":"anchor_beam_%d"%i,"cell":c,"beam":True,"solid":False})]+[fig("iren_anchor",[11,11],V("#d8c0b8","#d8d4e0","#3a4a6a",armor="plate_armor"),[0,1],["idle",0.0],when=["iren_made_anchor"]),{"id":"iren_beam","cell":[11,11],"beam":True,"solid":False,"when":["iren_made_anchor"]}] if False else [x for i,(c,l) in enumerate(AN) for x in (fig("anchor_man_%d"%i,c,l,[0,1],["idle",0.0]),{"id":"anchor_beam_%d"%i,"cell":c,"beam":True,"solid":False})]+[{"id":"spare_beam","cell":[11,11],"beam":True,"solid":False,"when":["anchors_given"]}],
"examines":[ex("anchor_names",[11,13],"int","history",12,T("바닥의 이름들","The Names in the Floor"),T("원 둘레에 일곱 이름. 첫째 테반 루크. 일곱째 카스 엘스. 가운데 넷은 왕의 신하들이다. 이름마다 옆에 같은 글씨로 적혀 있다. 「자원함.」 하나에만 다르게 적혀 있다. 「내가 부탁함.」","Seven names around the circle. The first, Teven Luk. The seventh, Kas Els. The four between were the King's own court. Beside each, in the same hand: \"Volunteered.\" Beside one alone: \"I asked.\""),T("원 둘레에 일곱 이름이 새겨져 있다. 닳아서 다 읽히지는 않는다.","Seven names are cut around the circle, too worn to read them all."))]}
# 6층 계산의 방
g5=NE(NW(F())).put(17,3,'N').put(5,3,'U').put(11,11,'O').rows()
f5={"level":3,"wall_h":4.0,"floor":"paver","name":T("6층 — 계산의 방","Sixth Floor — The Calculation Room"),"rows":g5,"mood":M(0.94,[1.16,0.84,0.7],[0.84,0.72,1.0]),"movers":[{"id":"orrery","kind":"orrery","cell":[11,11],"y":3.0,"r":3.2,"rpm":1.2},{"kind":"numbers","cell":[11,14],"n":16,"w":13,"h":3.6},{"kind":"numbers","cell":[11,4],"n":6,"w":5,"h":3.6}],
"zones":[{"id":"calc_chamber","rect":[3,7,17,13]},{"id":"last_stair","rect":[3,2,5,4]}],"flags":NC,
"props":[["wall_rune","off_b",9,1,W],["wall_rune","blue",11,1,W],["wall_rune","off",13,1,W],["info_board","wood",9,3],["info_board","wood",13,3],["desk","cluttered",11,16],["chair","n",11,17],["scrolls","open",8,13,W],["papers","a",13,8,W],["papers","b",7,10,W],["papers","a",16,14,W],["bookshelf_tall","full",3,8],["bookshelf_tall","half",2,8],["lectern","open",18,9],["great_mirror","dormant",19,14],["candelabra","lit",7,8],["candelabra","lit",15,8]],
"light_sources":[L("ca_a",7,8,3,3),L("ca_b",15,8,3,3),L("ca_c",11,14,3,3),L("ca_dn",17,4,2,2),L("ca_up",5,3,4,2)],
"examines":[ex("calc_wall",[11,3],"int","arcana",14,T("벽의 계산식","The Calculation on the Wall"),T("일곱 점을 잇는 식. 답이 맞다. 한 군데도 틀리지 않았다. 맨 아래 작은 글씨. 「검산 — 마렌. 맞음. 근데 이거 사람 숫자야?」 대답은 없다.","The figures that join the seven points. The answer is right. There is not one error. At the bottom, small: \"Checked by Maren. Correct. But are these numbers people?\" There is no reply."),T("벽 가득 계산식이다. 일곱 점을 잇는 것 같다.","A wall of figures. They seem to join seven points."))],
"spawns":[{"id":"maren","cell":[11,14],"monster":"commoner","team":"neutral","name":T("마렌","Maren"),"dialogue":"isern_maren","story_id":"maren","facing":[0,1],"when":["!maren_freed"],"look":V("#c89878","#5a3a24","#3a6a6a",hair_style="hair_long",weapon="")}]}
# 꼭대기
g6=F().put(5,3,'N').put(11,11,'O').rows()
import math
KEEP=[14]
def seg(x,y): return int((math.degrees(math.atan2(x+.5-11.5,-(y+.5-11.5)))%360)/22.5)
RING=[[x,y] for y in range(23) for x in range(23) if g6[y][x] in'.N' and math.hypot(x-11,y-11)>7.1 and seg(x,y) not in KEEP and not(x<=6 and y<=6)]
def mirror(i,c): return {"id":"mirror_"+i,"cell":c,"material":"glass","hp":40,"ac":15,"blocks_movement":True,"art":"great_mirror.active","lever":{"on":False,"once":True,"requires":["vesperon_fight"],"check":{"ability":"dex","skill":"sleight_of_hand","dc":15},"verb":T("거울 돌리기","Turn the mirror"),"art_off":"great_mirror.active","art_on":"great_mirror.dormant","links":[{"dim":"vesperon","action":"sun_blade","note":T("해의 칼이 흐려졌다","The Sun Blade dims")},{"light":"top_"+i,"do":"off"},{"count":"top_mirrors","need":4,"flag":"act3_vesperon_fell"},{"pacify":"gn_top","if":"act3_vesperon_fell","note":T("베스페론이 무릎을 꿇었다","Vesperon falls to his knees")}]}}
MI=[("a",[7,8]),("b",[15,8]),("c",[7,15]),("d",[15,15])]
f6={"level":3,"wall_h":1.0,"floor":"paver","name":T("꼭대기 — 해시계 바늘 끝","The Top — The Needle's End"),"rows":g6,"open":True,"deck":{"kind":"dial","at":[11.5,11.5],"r":7.4,"R":11.27,"arena":"gnomon_top","collapse":"top_ring","keep":KEEP},
"mood":M(0.9,[1.16,0.9,0.7],[0.92,0.74,0.98]),
"arena":{"id":"gnomon_top","of":"vesperon","shade":{"at":[11,11],"len":10,"half":1.3,"from":180,"step":45,"action":"sun_ray"},"break":{"collapse":"top_ring","hp":0.5,"count":{"id":"top_mirrors","need":2},"flag":"top_shaking"}},
"collapses":[{"id":"top_ring","note_ko":"바깥 바닥 고리 — 예고 뒤 한 라운드에 무너져 6층으로 떨어진다","cells":RING,"drop":3,"below":5}],
"zones":[{"id":"gnomon_top","rect":[1,6,21,16]},{"id":"gnomon_top","rect":[8,1,14,5]}],"flags":NC,
"props":[],
"light_sources":[L("top_"+i,c[0],c[1],4,3) for i,c in MI]+[L("top_sun",11,3,8,6),L("top_stair",5,4,2,3)],
"objects":[mirror(i,c) for i,c in MI],
"examines":[ex("top_sun_ex",[11,3],"wis","perception",5,T("해","The Sun"),T("손을 뻗으면 닿을 것 같다. 뜨겁지 않다. 가까이서 보니 해의 가장자리가 떨리고 있다. 15년 동안 잡혀 있던 것이 떨고 있다.","It looks close enough to touch. It is not hot. Up close, its edge is trembling. Something held for fifteen years is shaking.")),
 ex("top_dial_ex",[12,13],"int","investigation",5,T("해시계판","The Dial"),T("판 전체가 해시계다. 바늘의 그림자가 시계 방향으로 돈다. 그림자 안은 서늘하다. 해의 빛이 여기에는 닿지 않는다. 왕의 빛도 마찬가지일 것이다. 바깥 고리에는 이음매를 따라 금이 가 있다. 큰 충격이 오면 버티지 못한다.","The whole floor is a sundial. The needle's shadow turns clockwise. It is cool inside the shadow; the sun's light does not reach here, and neither would the King's. Along the seam of the outer ring run cracks. It would not survive a great shock."))],
"spawns":[sp("vesperon",[11,6],"vesperon","gn_top",[0,1],team="neutral",dialogue="vesperon_last",story_id="vesperon",light={"bright":2,"dim":3}),
 sp("iren_foe",[14,7],"iren_foe","top_iren",[-1,1],story_id="iren",when=["iren_fought_last"]),
 sp("sayra_foe",[13,6],"sayra_foe","top_sayra",[-1,1],story_id="sayra",when=["sayra_fought_last"])]}
# 지하
gc=NW(F()).line(14,13,21,13).line(14,13,14,20).put(14,16,'d').put(5,3,'U').rows()
fc={"level":3,"wall_h":3.0,"floor":"paver","name":T("해시계탑 지하","Beneath the Gnomon"),"rows":gc,"mood":M(0.84,[0.86,0.9,1.08],[0.7,0.76,1.12]),"movers":[ROD(9.0,7.9,14),{"id":"lift_chain","kind":"chain","cell":[15,11],"len":7.0,"run":0.0},{"kind":"shaft","cell":[11,11],"top":7.0,"w0":3.6,"w1":4.4,"col":[0.55,0.6,0.85,0.16]},{"kind":"gear","cell":[18,2],"y":1.6,"r":1.5,"teeth":13,"rpm":1.5,"face":True,"col":"iron"}],
"zones":[{"id":"gnomon_cellar","rect":[1,1,21,21]}],"flags":NC,
"props":[["barrel","stack",3,5],["crate","stack",2,9],["barrel","intact",10,1],["barrel","intact",11,1],["mushroom","cluster_a",18,17,W],["toadstool","glow_a",19,14,W],["drain_grate","grate",17,16,W],["candelabra","unlit",13,4],["rubble","small",8,16,W],["sack","pile",7,3],["bedroll","used",16,4],["bedroll","used",18,5]],
"light_sources":[L("ce_a",5,4,2,3),L("ce_b",18,16,2,3),L("ce_c",11,11,2,4),L("ce_d",17,4,1,3)],
"objects":[crate("cellar_crate",[20,7],{"potion_of_greater_healing":2,"gold":48,"supply_pack":1})],
"examines":[ex("cellar_beds",[17,5],"wis","insight",8,T("누가 자던 자리","Where Someone Slept"),T("담요 두 장. 벽에 날을 센 금이 있다. 서른까지 세다가, 그 뒤로는 금 대신 해를 그렸다. 똑같은 해를 줄줄이.","Two blankets. Someone kept count of the days on the wall. At thirty the marks stop, and after that they drew suns instead. The same sun, over and over."))]}
LK=lambda a,b,kind,n,nb,**k:{"a":a,"b":b,"kind":kind,"name":n,"name_b":nb,**k}
house={"id":"gnomon_tower","note_ko":"해시계탑 — 지하(하수로 출구) · 1층 홀(gn_floor1) · 2층 회랑(gn_floor2, 왕명 패) · 3층 왕의 방 · 4층 예배당(gn_floor4 — 브루나 갈래) · 5층 닻의 방 · 6층 계산의 방 · 꼭대기 해시계판(top_vesperon)","at":AT,"base":2,"style":"spire","material":"stone","lit":True,"shape":shape,"roof":{"type":"flat"},
"links":[LK([2,2,9],[3,2,9],"ladder",T("벽 속 사다리 오르기","Climb the ladder in the wall"),T("벽 속 사다리 내려가기","Climb down the ladder in the wall")),
 LK([3,2,11],[4,2,11],"ladder",T("벽 속 사다리 오르기","Climb the ladder in the wall"),T("벽 속 사다리 내려가기","Climb down the ladder in the wall")),
 LK([-1,15,11],[3,15,11],"lift",T("추 승강기 타기(4층으로)","Ride the counterweight lift up"),T("추 승강기 타기(지하로)","Ride the counterweight lift down"),bar={"flag":"gnomon_lift_free","end":"a","text":T("승강기가 위에서 묶여 있다. 4층에서 고리를 풀어야 내려온다","The lift is tied off above. Someone must free it from the fourth floor"),"open":T("승강기 고리를 풀었다 — 이제 지하와 4층을 오간다","You free the lift. It now runs between the cellar and the fourth floor")})],
"storeys":[f0,f1,f2,f3,f4,f5,f6],"cellar":fc}
# 바깥 비계: 앞뜰 → 발판 둘 → 3층 아이들 방 창
bl=[" "*11]*10
D1=["        .. ","       ... ","      ...  ","     ....  ","    ....   ","   ....    "," .....     "," ....      "," "*11," "*11]
D2=["           ","       ... ","      .... ","     ....  ","    ....   ","   ...     ","           "," "*11," "*11," "*11]
SC=[33-2,30]; SC=[AT[0]+15,AT[1]+16]
scaf={"id":"scaffold","note_ko":"탑 동남쪽 비계 — 앞뜰 사다리 → 발판 1 → 발판 2 → 3층 아이들 방 창","at":SC,"base":2,"style":"shed","material":"wood","open":True,
"links":[LK([0,2,8],[1,2,7],"ladder",T("비계 오르기","Climb the scaffold"),T("비계 내려가기","Climb down the scaffold")),LK([1,9,1],[2,9,1],"ladder",T("위 발판으로 오르기","Climb to the upper boards"),T("아래 발판으로 내려가기","Climb down to the lower boards"))],
"storeys":[{"level":3,"wall_h":3.0,"rows":bl,"props":[]},
 {"level":3,"wall_h":3.0,"name":T("바깥 비계 — 아래 발판","The Scaffold — Lower Boards"),"rows":D1,"props":[["crate","intact",1,6]],"flags":[{"rect":[0,0,11,10],"flags":["no_camp"]}],"light_sources":[L("sc_a",4,6,2,4)]},
 {"level":3,"wall_h":3.0,"name":T("바깥 비계 — 위 발판","The Scaffold — Upper Boards"),"rows":D2,"props":[],"flags":[{"rect":[0,0,11,10],"flags":["no_camp"]}],"light_sources":[L("sc_b",7,3,2,4)],
  "collapses":[{"id":"scaffold_rot","note_ko":"썩은 널 — 한 사람 무게에 꺼진다(아래 발판으로 한 층 낙하). 북쪽 칸으로 돌아가면 안전","cells":[[6,4],[7,4],[7,3],[8,3]],"drop":3,"max_kg":40,"below":1}],
  "examines":[ex("scaffold_ex",[8,1],"wis","survival",10,T("비계 널","The Boards"),T("안쪽 널은 단단하다. 바깥쪽 널 넷은 색이 다르고, 밟으면 꺼질 만큼 썩었다. 탑 벽에 붙어 걸으면 된다.","The inner boards are sound. Four of the outer ones are a different color, rotted enough to give way. Keep close to the tower wall."),T("널이 군데군데 낡았다.","Some of the boards look old."))]}]}
for hh in(house,scaf): check(hh)
Z=zones_of([house,scaf],Wd,Hd); ce=Z[('gnomon_tower',-1)]; f3z=Z[('gnomon_tower',2)]; d2=Z[('scaffold',2)]
links=[{"a":[d2[0]+3,d2[1]+5],"b":[f3z[0]+17,f3z[1]+17],"kind":"rope","name":T("열린 창으로 들어가기(3층)","Climb in through the open window"),"name_b":T("창밖 비계로 나가기","Climb out onto the scaffold")}]
layers=[{"type":"fill","material":"stone","floor":"floor_flag","height":2},
{"type":"region","note_ko":"바깥","points":R(0,0,Wd-1,10),"height":2,"wobble":0,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"wall","note_ko":"앞뜰 담","points":[[26,55],[12,55],[12,12],[43,12],[43,55],[28,55]],"thick":1,"material":"stone"},
{"type":"wall","note_ko":"맵 테두리","points":[[0,0],[Wd-1,0],[Wd-1,Hd-1],[0,Hd-1],[0,0]]},
{"type":"region","note_ko":"앞뜰 벽돌길","points":[[25,37],[30,37],[31,45],[31,55],[23,55],[23,45]],"height":2,"wobble":0.4,"material":"stone","floor":"floor_brick","edge":"none"},
{"type":"region","note_ko":"앞뜰 잔디(서)","points":[[14,36],[20,40],[21,52],[14,53]],"height":2,"wobble":0.6,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"region","note_ko":"앞뜰 잔디(동)","points":[[36,42],[42,38],[42,53],[34,52]],"height":2,"wobble":0.6,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"flags","note_ko":"탑 밖","points":R(0,0,11,Hd-1),"flags":["impassable"]},{"type":"flags","note_ko":"탑 밖","points":R(44,0,Wd-1,Hd-1),"flags":["impassable"]},{"type":"flags","note_ko":"탑 밖","points":R(0,0,Wd-1,30),"flags":["impassable"]},{"type":"flags","note_ko":"탑 밖","points":R(0,56,Wd-1,Hd-1),"flags":["impassable"]},
{"type":"flags","note_ko":"탑에서는 긴 휴식을 못 한다","points":R(0,0,Wd-1,Hd-1),"flags":["no_camp"]}]
SOL=[P("statue","intact",21,42),P("statue","intact",33,42),P("tree_broadleaf","autumn",16,46),P("tree_broadleaf","autumn",39,47),P("tree_broadleaf","autumn",15,39),P("bench","base",17,51),P("bench","base",36,51),P("street_lamp","lit",22,48),P("street_lamp","lit",32,48),P("planter","flowers",23,38),P("planter","flowers",31,39),P("crate","stack",38,40),P("barrel","intact",40,41)]
flags=[{"cell":[p["at"][0]+d,p["at"][1]],"flags":["impassable"]} for p in SOL for d in range(2 if p["id"]=="bench" else 1)]
m={"schema":"map_v2","id":"gnomon","name":T("해시계탑","The Gnomon"),"note_ko":"황혼낙하 3막 3~4절(10~12레벨) — 칼레단 정문 또는 하수로(지하)에서 들어온다. 앞뜰 → 1층 홀(망령 4 — 덧문 넷) → 2층 회랑(궁정 마법사 3 + 시종 골렘 — 왕명 패) → 3층 왕의 방 → 4층 예배당(브루나 갈래) → 5층 닻의 방 → 6층 계산의 방 → 마지막 계단(gnomon_threshold) → 꼭대기(베스페론 — 거울 넷). 왕과의 일이 끝나면 on_flags로 이렌 → 브루나 → 사이라 → 마지막 종이 이어지고, 결말 플래그가 서면 에필로그 화면. 전체 no_camp.",
"area_level":11,"size":[Wd,Hd],"seed":3152,"light":"dim","layers":layers,"houses":[house,scaf],"links":links,
"movers":[{"kind":"banner","cell":[22.6,36.6],"y":9.0,"w":1.3,"len":4.5,"facade":"gnomon_tower"},{"kind":"banner","cell":[31.4,36.6],"y":9.0,"w":1.3,"len":4.5,"facade":"gnomon_tower"},{"kind":"gear","cell":[27,37.0],"y":13.0,"r":2.3,"teeth":20,"rpm":0.8,"face":True,"facade":"gnomon_tower"},{"id":"yard_beam","kind":"shaft","cell":[27,53],"top":16.0,"lean":0.0,"w0":1.2,"w1":4.0,"col":[1.0,0.7,0.36,0.22]}],
"zones":[{"id":"gnomon_yard","points":R(13,32,42,54)}],
"spawns":[{"id":i,"cell":c} for i,c in(("fighter",[27,52]),("rogue",[28,52]),("cleric",[27,53]),("wizard",[28,53]),("gnomon_entry",[27,52]),("sewer_entry",[ce[0]+18,ce[1]+17]))],
"transitions":[{"cell":[27,55],"to":"calledan","spawn":"gnomon_back_entry","name":T("해시계탑 정문 광장으로","Back to the Gate Plaza")},{"cell":[ce[0]+19,ce[1]+17],"to":"calledan","spawn":"sewer_back_entry","name":T("하수로로","Back to the Sewers")}],
"waypoints":[{"id":"gnomon_yard","cell":[29,46],"name":T("해시계탑 앞뜰","The Gnomon Yard")}],
"discoveries":[{"zone":"gnomon_yard","size":"small","name":T("해시계탑 앞뜰","The Gnomon Yard")},{"zone":"kings_rooms","size":"medium","name":T("왕의 방","The King's Rooms")},{"zone":"anchor_chamber","size":"medium","name":T("닻의 방","The Chamber of Anchors")},{"zone":"calc_chamber","size":"medium","name":T("계산의 방","The Calculation Room")}],
"zone_rewards":[{"zone":z,"step":"combat_close_major"} for z in("hall","gallery")],
"light_sources":[L("yard_lamp_a",22,47,4,4),L("yard_lamp_b",32,47,4,4),L("yard_door",27,39,3,3)],"flags":flags,
"art":{"look":"ink","terrain":"ruin","ruin_walls":"rock","ruin_walls_built":["stone","wood"],"wall":"stone","wall_top":"a","cliff":"cave","cliff_rock":"cave","climb_art":"ladder",
 "air":{"motes":[["amber",4],["petal",2]],"density":1.2,"haze":0.12,"mist_col":[1.0,0.66,0.3],"mist":[0.8,1.0,0.14,0.0]},"sky":[{"rect":Z[("gnomon_tower",6)]+[w,h],"at":AT,"h":20,"sun":[0,9.5],"sun_r":5.0,"horizon":7.4}],"props":SOL},"source":"original"}
for p in SOL: assert p["id"] in kit and p["v"] in kit[p["id"]]["variants"],p
open('data/maps/gnomon.json','w').write(dump(m)+'\n'); print('쓴 크기',len(dump(m)),Z)

# ── 장면 ──
at=lambda k,x,y:[(AT if k==0 else Z[("gnomon_tower",k)])[0]+x,(AT if k==0 else Z[("gnomon_tower",k)])[1]+y]
cut("gnomon_arrive","gnomon",{"arrive":True},[
 {"cam":[27,47],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.2},
 {"fade":0,"fade_sec":1.0,"cam":[27,40],"zoom":0.5,"sec":3.0,"sfx":"far_bell","text":T("종이 울리지 않는 탑. 꼭대기에 해가 걸려 있다.","A tower with no bell to ring. The sun is caught on its tip.")},
 {"cam":[27,22],"lift":8,"zoom":0.5,"sec":4.0,"title":T("해시계탑","The Gnomon"),"sub":T("열다섯 해를 붙들린 저녁","An evening held for fifteen years"),"light":{"exposure":1.12,"tint":[1.2,0.94,0.72]}},
 {"cam":[37,36],"zoom":1.0,"sec":2.4,"text":T("동쪽 벽에 버려진 비계가 붙어 있다. 3층 창 하나가 열려 있다.","Abandoned scaffolding clings to the east wall. A window on the third floor stands open.")}],
 ["!gnomon_climbed"])
cut("gnomon_hall","gnomon",{"zone":"hall"},[
 {"cam":at(0,11,15),"zoom":1.0,"sec":1.6,"light":{"exposure":0.7,"tint":[0.9,0.92,1.1]},"sfx":"door_open"},
 {"cam":at(0,11,10),"zoom":0.5,"sec":2.6,"shake":0.08,"text":T("추가 어둠을 가른다. 가운데가 지하에서 예배당까지 뚫려 있다.","A great pendulum cuts the dark. The tower is hollow from the cellar to the chapel.")},
 {"cam":at(0,11,8),"zoom":1.0,"sec":1.6,"text":T("추가 지나갈 때마다 굳은 것들이 한 뼘씩 움직인다.","Each time it passes, the frozen things move, a hand's breadth at a time.")}])
cut("gnomon_anchors","gnomon",{"zone":"anchor_chamber"},[
 {"cam":at(4,11,13),"zoom":0.5,"sec":1.2},
 {"mover":{"anchor_light":{"amount":2.0,"sec":0.8}},"light":{"exposure":0.72},"sfx":"arcane","cam":at(4,11,10),"zoom":1.0,"sec":2.0,"text":T("네 사람이 빛기둥 속에 서 있다. 빛이 이들을 비추는 것이 아니다. 이들에게서 빠져나가고 있다.","Four people stand in shafts of light. The light is not falling on them. It is leaving them.")},
 {"mover":{"anchor_light":{"amount":1.0,"sec":1.0}},"wait":0.8}])
cut("gnomon_king","gnomon",{"zone":"gnomon_top"},[
 {"cam":at(6,11,14),"zoom":0.5,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.3},
 {"fade":0,"fade_sec":1.4,"cam":at(6,11,11),"zoom":0.5,"sec":3.6,"light":{"exposure":1.0,"tint":[1.22,0.92,0.68]},"text":T("탑이 끝난다. 바닥 전체가 해시계다.","The tower ends. The whole floor is a sundial.")},
 {"cam":at(6,11,14),"zoom":1.0,"sec":2.2,"text":T("바늘의 그림자가 발밑을 덮고 있다. 그 안만 서늘하다.","The needle's shadow lies across your feet. Only there is it cool.")},
 {"cam":"vesperon","zoom":1.5,"sec":2.4,"face":{"vesperon":at(6,11,2)},"light":{"exposure":0.78,"tint":[1.2,0.84,0.62],"shadow":[0.85,0.66,0.9]},"sfx":"amb_dread","wait":2.6},
 {"cam":"vesperon","zoom":1.5,"sec":0.4,"face":{"vesperon":at(6,11,15)},"title":T("베스페론","Vesperon"),"sub":T("해를 붙든 왕","The King Who Holds the Sun")}],
 ["!vesperon_fight","!act3_vesperon_fell","!act3_vesperon_yielded","!act3_sided_with_vesperon","!act3_claimed_seat"],priority=10)
cut("gnomon_ring","gnomon",{"combat":True},[
 {"cam":"vesperon","zoom":1.0,"sec":0.9,"anim":{"vesperon":"cast_point"},"sfx":"thunder","shake":0.35,"light":{"exposure":1.25,"tint":[1.3,0.9,0.6]},"light_sec":0.3},
 {"cam":at(6,11,14),"zoom":0.5,"sec":1.6,"shake":0.4,"sfx":"glass_break","text":T("해가 출렁인다. 바깥 바닥의 이음매가 벌어진다.","The sun lurches. The seam of the outer ring splits open.")},
 {"cam":at(6,11,12),"zoom":0.5,"sec":0.8,"shake":0.2,"text":T("바깥 고리가 곧 무너진다. 안쪽 판으로!","The outer ring is about to fall. Get to the inner dial!")}],
 ["top_shaking"])
cut("gnomon_last_light","gnomon",{"flags":True},[
 {"cam":at(6,11,11),"zoom":0.5,"sec":2.0,"mover":{"pendulum":{"speed":0}},"sfx":"far_bell","wait":2.4},
 {"cam":at(6,11,6),"zoom":0.5,"sec":4.0,"light":{"exposure":0.5,"tint":[0.95,0.7,0.85],"shadow":[0.6,0.55,0.95]},"light_sec":4.0,"text":T("열다섯 해 만에 그림자가 길어진다.","For the first time in fifteen years, the shadows grow long."),"wait":4.6},
 {"light":{"exposure":0.16,"tint":[0.6,0.65,1.1],"shadow":[0.5,0.55,1.1]},"light_sec":3.0,"fade":1,"fade_sec":3.0,"wait":3.0}],
 ["world_sun_set"])
cut("gnomon_endless","gnomon",{"flags":True},[
 {"cam":at(6,11,11),"zoom":0.5,"sec":2.0,"wait":2.2},
 {"cam":at(6,11,6),"zoom":0.5,"sec":4.0,"light":{"exposure":1.7,"tint":[1.35,1.0,0.62],"shadow":[1.2,0.95,0.7],"sat":0.7},"light_sec":4.0,"sfx":"amb_dread","text":T("그림자가 멈춘다. 종은 다시 울리지 않는다.","The shadow stops. The bell will not ring again."),"wait":4.6},
 {"fade":1,"fade_sec":2.4,"wait":2.4}],
 ["world_endless"])

from cl_base import *
def shutter(i,c,light): return {"id":i,"cell":c,"material":"metal","hp":15,"ac":15,"blocks_movement":False,"art":"winch.idle","lever":{"on":False,"once":True,"check":{"ability":"dex","skill":"sleight_of_hand","dc":12},"verb":T("덧문 열기","Open the shutter"),"art_off":"winch.idle","art_on":"winch.turned","links":[{"light":light}]}}
# ── 여관 '느린 해' 15×11, 2층 ──
i1=["###############","#U...#....#...#","#....#....#...#","#....d....d...#","#....#....#...#","####d######d###","#.............#","#.............#","#.............#","#.............#","#######.#######"]
i2=["###############","#N...#....#...#","#....#....#...#","#....d....#...#","#....##d###...#","#....d........#","#....#...###d##","######...#....#","#........#....#","#........d....#","###############"]
inn={"id":"slow_sun_inn","note_ko":"여관 '느린 해' — 거점. 1층 술청·부엌·창고, 2층 객실","at":[9,104],"base":2,"style":"cottage","material":"wood","lit":True,"roof":{"type":"ew","key":"tile","rise":0.6,"chimneys":[[11.4,107.4],[21.0,107.6]],"dormers":[13.4,18.6]},
"storeys":[{"level":4,"wall_h":4.0,"name":T("여관 '느린 해'","The Slow Sun"),"rows":i1,"zones":[{"id":"inn_common","rect":[1,6,13,4]}],
"props":[["inn_bar","taps",2,6],["inn_bar","mugs",3,6],["inn_keg","tapped",1,6],["stool","base",2,7,W],["stool","base",3,7,W],["tavern_table","meal",6,8],["chair","e",5,8],["chair","w",7,8],["tavern_table","candle",11,8],["chair","e",10,8],["chair","w",12,8],["fireplace","lit",7,6],["pennant_row","bright",9,6,W],["carpet","red",8,9,W],
 ["bunting","festive",12,6,W],["barrel","stack",11,1],["goods_shelf","provisions",12,1],["crate","stack",13,1],["sack","pile",13,3],["keg_rack","full",11,4],["fireplace","dying",7,1],["kitchen_table","messy",7,3],["dish_hutch","full",9,1],["water_bucket","full",6,1] if "water_bucket" in kit and "full" in kit["water_bucket"]["variants"] else ["basket","food",6,1],
 ["coat_pegs","hats",3,1,W],["dresser","closed",4,1],["bench","base",1,4]],
"light_sources":[L("inn_hearth",7,7,4,3),L("inn_lamp",11,9,3,3),L("inn_kitchen",7,2,2,3)],
"objects":[crate("inn_stores",[13,4],{"honeyed_ham":3,"white_bread":4,"supply_pack":1})],
"examines":[ex("inn_ledger",[4,6],"int","history",8,T("숙박부","The Guest Book"),
  T("마지막 장. 큰 해넘이제 전날 방이 모두 찼다. 손님마다 적어 낸 이름 옆에 '내일 부를 이름' 칸이 있다. 어머니, 남편, 막내, 이름 모를 병사. 마지막 줄은 주인의 글씨다. 「올해는 나도 하나 적는다.」 그 뒤는 비어 있다.",
    "The last page. Every room taken on the eve of the Great Sunset rite. Beside each guest's name is a column: 'Name to call tomorrow.' Mother. Husband. My youngest. A soldier whose name I never knew. The last line is the innkeeper's hand: \"This year I have one of my own.\" The rest is blank."),None,["lc_book"])],
"spawns":[{"id":"inn_halda","cell":[4,8],"monster":"commoner","team":"neutral","name":T("할다","Halda"),"dialogue":"calledan_inn_halda","faction":"calledan_folk","facing":[1,0],"when":["act1_refugees_saved"]},
 {"id":"inn_orel","cell":[4,8],"monster":"priest_acolyte","team":"neutral","name":T("오렐 수사","Brother Orel"),"dialogue":"calledan_inn_orel","faction":"calledan_folk","story_id":"orel","facing":[1,0],"when":["!act1_refugees_saved","!dead_orel"]},
 {"id":"inn_keeper_other","cell":[4,8],"monster":"commoner","team":"neutral","name":T("늦게 온 상인","The Late Merchant"),"dialogue":"calledan_inn_merchant","faction":"calledan_folk","facing":[1,0],"when":["!act1_refugees_saved","dead_orel"]},
 {"id":"inn_elder","cell":[10,9],"monster":"commoner","team":"neutral","name":T("쉼터에서 깨어난 노인","The Old Man from the Hospice"),"dialogue":"calledan_awakened","faction":"calledan_folk","facing":[0,1],"when":["house_kept_freed"],"look":V("#d0a888","#d8d4c8","#7a7468",weapon="")}]},
{"level":3,"wall_h":3.2,"name":T("여관 2층","The Slow Sun, Upper Floor"),"rows":i2,
"props":[["bed","made",7,1],["nightstand","candle",8,1],["carpet","blue",7,2,W],["bed","made",11,1],["nightstand","plain",12,1],["dresser","closed",13,3],["bed","messy",11,8],["desk","cluttered",13,7],["painting","landscape",2,1,W],["bench","base",1,6],["bed","made",1,9],["nightstand","plain",1,8],["candelabra","lit",3,8],["carpet","worn",2,8,W],["bookshelf","half",7,9]],
"light_sources":[L("inn_up_lamp",7,5,3,3),L("inn_up_lamp_b",3,8,2,3)],
"examines":[ex("inn_window",[10,5],"wis","perception",5,T("창밖의 해시계탑","The Gnomon from the Window"),
  T("창으로 도시 한가운데 해시계탑이 보인다. 바늘 끝이 해를 가리킨다. 탑 그림자가 집집을 넘어 동쪽 끝까지 뻗어 있다. 15년째 같은 지붕 위에.","Through the window, the Gnomon stands at the heart of the city, its needle pointing at the sun. Its shadow runs over the rooftops all the way east. For fifteen years, over the same rooftops."))],
"objects":[chest("inn_guest_chest",[13,9],15,{"gold":120,"potion_of_superior_healing":1,"elixir_of_vigilance":1})]}]}
# ── 서쪽 망루 13×11, 4층 ──
t1=["#############","#....#.....U#","#....#......#","#....d......#","#....#......#","##d###......#","#...........#","#...........#","#...........#","#...........#","######.######"]
t2=["#############","#..........N#","#...........#","#...........#","#..##...##..#","#..##...##..#","#...........#","#...........#","#...........#","#U..........#","#############"]
t3=["#############","#......#...U#","#......#....#","#......#....#","#......d....#","####d###....#","#...........#","#...........#","#...........#","#N..........#","#############"]
t4=["#############","#..........N#"]+["#...........#"]*8+["#############"]
shade=lambda i,c,f:{"id":i,"cell":c,"monster":"deep_shadow","faction":"ca_west_tower","facing":f}
TV=V("#c89878","#e0dcd0","#3e4a72",armor="robe" if False else "sunwarmed_robe",hair_style="hair_long",cloak="cloak_of_protection",cloak_color="#4a5a8a",weapon="quarterstaff")
tower={"id":"west_tower","note_ko":"서쪽 망루 — 1층 경비실, 2층 그늘진 계단(ca_west_tower — 덧문 셋), 3층 테반의 방, 꼭대기 첫째 닻 테반","at":[10,38],"base":2,"style":"keep","material":"stone","lit":False,"roof":{"type":"flat","key":"slate"},
"storeys":[
{"level":4,"wall_h":4.0,"floor":"paver","name":T("서쪽 망루","West Watchtower"),"rows":t1,"zones":[{"id":"tower_foot","rect":[1,1,11,9]}],
 "props":[["weapon_rack","half",1,1],["bunk_bed","messy",1,3],["crate","stack",4,1],["table","toppled",8,8],["stool","toppled",7,7,W],["weapon_rack","full",7,1],["barrel","intact",1,9],["rubble","small",10,8,W],["papers","a",5,7,W],["armor_stand","empty",9,1]],
 "light_sources":[L("west_foot_lamp",10,6)],"objects":[crate("west_stores",[1,6],{"oil_flask":3,"gold":26,"potion_of_greater_healing":1})],
 "examines":[ex("west_watch_log",[3,1],"int","history",10,T("망루 일지","The Watch Log"),
  T("「해 진 뒤 등불 셋. 해 뜨기 전 등불 하나.」 같은 글씨가 몇 해나 이어진다. 마지막 줄만 다르다. 「궁정 마법사 테반 님이 올라가심. 내려오지 않으심. 등불을 켤 시각이 오지 않음.」","\"Three lamps after sunset. One before dawn.\" The same hand, year after year. Only the last line differs: \"Court mage Teven went up. Has not come down. The hour for lighting the lamps has not come.\""),
  T("망루 일지. 해마다 같은 글씨로 등불 켠 시각만 적혀 있다.","A watch log. Year after year, the same hand, noting only when the lamps were lit."))]},
{"level":4,"wall_h":3.8,"floor":"paver","name":T("그늘진 계단","The Shadowed Stair"),"rows":t2,"zones":[{"id":"west_tower","rect":[1,1,11,9]}],
 "flags":[{"rect":[1,1,11,9],"flags":["shadow"]}],
 "props":[["crate","broken",2,2,W],["rubble","small",6,8,W],["collapsed_shelf","books",10,8],["storage_jar","group",1,1],["cobweb","corner_r",11,3,W],["papers","b",6,3,W]],
 "light_sources":[L("west_stair_lamp",11,3,1,2),L("west_light_a",3,2,3,2,off=True),L("west_light_b",7,2,3,2,off=True),L("west_light_c",3,7,3,2,off=True)],
 "objects":[shutter("west_shutter_a",[9,2],"west_light_b"),shutter("west_shutter_b",[5,6],"west_light_a"),shutter("west_shutter_c",[7,9],"west_light_c")],
 "spawns":[shade("west_shade_0",[6,5],[1,0]),shade("west_shade_1",[2,3],[1,0]),shade("west_shade_2",[2,7],[1,0]),shade("west_shade_3",[6,7],[1,0]),shade("west_shade_4",[9,8],[1,-1])]},
{"level":4,"wall_h":3.6,"floor":"floorboard","name":T("테반의 방","Teven's Room"),"rows":t3,
 "props":[["bed","made",1,1],["nightstand","candle",2,1],["desk","cluttered",4,1],["chair","n",4,2],["bookshelf","full",6,1],["carpet","blue",3,3,W],["scrolls","pile",1,4],["bookshelf","half",9,1],["rune_stone","blue",6,8],["ancient_machine","dormant",9,8],["scrolls","open",3,7,W],["armchair","e",2,8]],
 "light_sources":[L("west_room_lamp",9,6),L("west_room_candle",3,3,2,2)],
 "objects":[chest("teven_chest",[1,7],15,{"gold":210,"spell_scroll_greater_invisibility":1,"spell_scroll_cone_of_cold":1,"potion_of_superior_healing":1})],
 "examines":[ex("teven_letter",[4,3],"wis","insight",10,T("보내지 않은 편지","An Unsent Letter"),
  T("「폐하. 기일에 술을 가져다드린다는 핑계로 찾아뵙겠습니다. 우실 거면 제 앞에서 우십시오. 다른 데서 우시면 신하들이 겁을 먹습니다.」 접힌 자국이 닳도록 여러 번 폈다 접었다.","\"Majesty. On her day I'll come by with wine, for an excuse. If you mean to weep, do it in front of me. Do it elsewhere and you'll frighten the courtiers.\" The creases are worn from being opened and folded again."),
  T("왕에게 쓴 편지. 부치지 않았다. 여러 번 폈다 접은 자국이 있다.","A letter to the King, never sent. It has been opened and folded many times."))]},
{"level":3,"wall_h":3.2,"floor":"paver","name":T("망루 꼭대기","The Tower Top"),"rows":t4,"zones":[{"id":"first_anchor_top","rect":[1,1,11,9]}],
 "props":[["magic_circle","a_blue",5,5,W],["rune_stone","dormant",2,3],["rune_stone","dormant_b",8,3],["rune_stone","dormant_c",2,8],["rune_stone","dormant",9,8],["bottles","wine",4,7,W],["stool","base",7,7,W]],
 "light_sources":[L("first_anchor_glow",5,5,4,4)],
 "figures":[{"id":"teven_beam","cell":[5,5],"beam":True,"solid":False,"when":["!first_anchor_cut","!seventh_anchor_cut"]},
  {"id":"teven_rest","cell":[5,5],"look":TV,"facing":[1,0],"pose":["down",9.0],"amber":False,"when":["first_anchor_cut"]}],
 "spawns":[{"id":"teven","cell":[5,5],"monster":"commoner","team":"neutral","facing":[0,1],"name":T("테반 루크","Teven Luk"),"dialogue":"first_anchor","story_id":"teven","look":TV,"when":["!first_anchor_cut","!seventh_anchor_cut"]}]}]}
# ── 왕립 서고 17×12, 2층 ──
a1=["#################","#...#.......#...#","#...#.......#...#","#...d.......d...#","#...#.......#...#","#####.......#####","#...............#","#...............#","#...............#","#U..............#","#...............#","########.########"]
a2=["#################","#...............#","#...............#","#....BBB.BBB....#","#...............#","#....BBB.BBB....#","#...............#","#.......####d####","#.......#.......#","#N......d.......#","#.......#.......#","#################"]
arch={"id":"royal_archive","note_ko":"왕립 서고 — 1층 열람실(이름의 책), 2층 서가·사서실","at":[104,12],"base":2,"style":"abbey","material":"stone","lit":True,"roof":{"type":"ew","key":"slate","rise":0.5,"cross":[[112.5,4.4]]},
"storeys":[{"level":5,"wall_h":5.0,"floor":"paver","name":T("왕립 서고","The Royal Archive"),"rows":a1,"zones":[{"id":"archive_hall","rect":[1,6,15,5]}],
"props":[["bookshelf_tall","full",5,1],["bookshelf_tall","full_b",6,1],["bookshelf_tall","ladder",10,1],["bookshelf_tall","full",11,1],["carpet","blue",8,7,W],["carpet","blue",8,9,W],["candelabra","lit",7,3],["candelabra","lit",9,3],["long_table","set",3,7],["stool","base",3,8,W],["stool","base",4,8,W],["long_table","empty",11,7],["stool","base",11,8,W],["stool","base",12,8,W],["statue_robed","intact",15,6],["statue_robed","intact",1,6],["bookshelf_tall","half",1,1],["scrolls","pile",2,1],["desk","cluttered",2,4],["bookshelf_tall","full_b",13,1],["bookshelf_tall","full",14,1],["scrolls","case",15,4],["books","tall",13,4],["stained_glass","pair",8,1,W],["scrolls","open",6,7,W],["papers","stack",12,10,W],["books","scattered",5,10,W]],
"light_sources":[L("archive_lamp_a",7,4,4,3),L("archive_lamp_b",3,9,3,3),L("archive_lamp_c",12,9,3,3),L("archive_nook",2,2,2,2),L("archive_nook_b",14,2,2,2)],
"objects":[{"cell":[8,2],"id":"book_of_names_stand","material":"wood","hp":30,"ac":15,"blocks_movement":True,"art":"lectern.open"},chest("archive_strongbox",[2,2],20,{"gold":240,"spell_scroll_banishment":1,"spell_scroll_fireball":2,"scholars_band":1})],
"examines":[ex("book_of_names",[8,3],"int","history",12,T("이름의 책","The Book of Names"),
 T("왕이 140년 동안 큰 해넘이제에 읽은 이름들. 마지막 장. 「…올해의 이름.」 그 아래는 비어 있고, 여백에 왕의 글씨가 있다. 「올해는 아무도 쓰지 않는다. 내년에도. 그다음 해에도. 이 책은 여기서 끝난다. 끝나는 것은 이 책뿐이다.」 앞쪽을 넘기니 한 쪽 전체에 한 줄만 큰 글씨로 적혀 있다. 「리세아」. 그 아래 작게 「세금」.",
   "The names the King read aloud at the Great Sunset rite for a hundred and forty years. The last page: \"...This year's names.\" Below it, blank, and in the margin the King's hand: \"No one is written this year. Nor next year. Nor the year after. This book ends here. The only thing that ends is this book.\" Turning back, you find a page with a single line in large letters: \"Lisea.\" Beneath it, small: \"taxes.\""),
 T("왕이 140년 동안 큰 해넘이제에 읽은 이름들. 마지막 장은 비어 있고, 여백에 왕의 글씨가 있다. 「올해는 아무도 쓰지 않는다. 이 책은 여기서 끝난다.」",
   "The names the King read at the Great Sunset rite for a hundred and forty years. The last page is blank. In the margin, the King's hand: \"No one is written this year. This book ends here.\""),unlock=["read_book_of_names"]),
 ex("archive_isern_formula",[13,3],"int","arcana",14,T("검산 기록","The Checked Sums"),
 T("궁정 마법사들이 이세른의 계산을 검산한 종이. 일곱 번 모두 '맞음'. 마지막 검산자의 서명 옆에 작은 글씨. 「맞는다. 그게 문제다. —오스렐」","The court mages' check of Isern's calculation. Seven times over: 'Correct.' Beside the last signature, in small letters: \"It is correct. That is the trouble. —Osrel\""),
 T("누군가의 계산을 여러 사람이 검산한 종이. 모두 '맞음'이라 적혀 있다.","Someone's calculation, checked by many hands. Every one of them wrote 'Correct.'"))]},
{"level":3,"wall_h":3.6,"floor":"floorboard","name":T("서고 2층 서가","Archive Stacks"),"rows":a2,
"props":[["bookshelf_tall","full",1,1],["bookshelf_tall","full_b",2,1],["bookshelf_tall","half",3,1],["bookshelf_tall","ladder",12,1],["bookshelf_tall","full",13,1],["bookshelf_tall","full_b",15,1]]+[["bookshelf_tall",["full","full_b","half"][(x+y)%3],x,y] for y in(3,5) for x in(5,6,7,9,10,11)]+[["desk","intact",10,8],["chair","n",10,9],["armchair","w",13,10],["carpet","green",12,9,W],["display_cabinet","curios",15,8],["ledger","stack",9,10],["books","tall",2,4,W],["scrolls","pile",14,4],["candelabra","lit",8,2]],
"light_sources":[L("stacks_lamp",8,1,3,3),L("stacks_lamp_b",3,7,3,3),L("librarian_lamp",12,8,3,2)],
"objects":[chest("librarian_chest",[15,10],15,{"gold":130,"spell_scroll_greater_restoration":1,"spell_scroll_dimension_door":1})],
"examines":[ex("librarian_note",[11,8],"wis","insight",10,T("사서의 쪽지","The Librarian's Note"),
 T("「책은 왕께서 직접 가져다 두고 가셨다. 울지 않으셨다. 이제 울지 않으실 거라고, 웃으며 말씀하셨다. 나는 그게 더 무서웠다.」","\"The King brought the book back himself. He did not weep. He told me, smiling, that he would not weep again. That frightened me more.\""))]}]}
# ── 물 관리청 28×14 + 하수로 ──
w1=["############################","#......#...........#.......#","#......#...........#.......#","#......d...........d.......#","#......#...........#.......#","########...........#########","#..........................#","#..........................#","#..........................#","#..........................#","#..........................#","#..........................#","#U.........................#","##############.#############"]
w1[12]="#N.........................#"
ws=["############################","#U....#.......#............#","#.....#.......#............#","#.............#.....###....#","#.....#.......#.....###....#","###.###.......#............#","#.....#...............######","#.....#.......#............#","#.............#............#","#.....#...######....###....#","#.....#...#....#....###....#","#######...#....#...........#","#..............d...........#","############################"]
# 하수로: 왼위 사다리 → 갈림길 → 오른쪽 넓은 저수조(거미) → 오른아래 끝(탑 지하)
sp=lambda i,c,m,f=(-1,0):{"id":i,"cell":c,"monster":m,"faction":"ca_sewer","facing":list(f)}
water={"id":"water_office","note_ko":"물 관리청 — 1층 사무실, 지하 = 칼레단 하수로(ca_sewer 거미 4 + 깊은 그림자 3 → 해시계탑 지하)","at":[64,88],"base":2,"style":"manor","material":"stone","lit":False,"roof":{"type":"ew","key":"slate","rise":0.42,"cross":[[78.5,4.2]],"chimneys":[[67.0,92.0],[88.6,92.0]]},
"storeys":[{"level":4,"wall_h":4.0,"floor":"paver","name":T("물 관리청","The Water Office"),"rows":w1,"zones":[{"id":"water_office","rect":[1,1,26,12]}],
"props":[["desk","cluttered",2,1],["bookshelf","full",4,1],["bookshelf","half",5,1],["chair","n",2,2],["cabinet","closed",1,4],["valve_wheel","rusted",10,1,W],["valve_wheel","idle",12,1,W],["valve_wheel","rusted",14,1,W],["shop_counter","closed",11,6],["shop_counter","tidy",15,6],["bench","base",4,9],["bench","base",20,9],["barrel","water",26,6],["barrel","water",25,6],["bed","made",21,1],["dresser","closed",23,1],["weapon_rack","half",26,1],["painting","landscape",22,6,W],["tapestry","bands",5,6,W],["ledger","open",24,9],["papers","a",13,8,W],["papers","b",16,10,W],["queue_posts","rope",12,8],["queue_posts","down",16,8,W],["crate","stack",26,11],["carpet","worn",13,11,W]],
"light_sources":[L("water_lamp_a",6,8,3,3),L("water_lamp_b",20,8,3,3),L("water_lamp_c",13,3,3,3)],
"objects":[crate("water_stores",[26,12],{"oil_flask":4,"gold":31,"antidote":2})],
"examines":[ex("water_plan",[13,4],"wis","survival",15,T("하수로 도면","The Sewer Plan"),
 T("벽 한 면이 도시 물길 도면이다. 먼지를 털고 물이 흐르는 쪽을 더듬어 보니, 가장 굵은 선 하나가 해시계탑 아래로 곧장 들어간다. 정문을 지나지 않고 탑 지하로 가는 길이다. 어디서 꺾어야 하는지 외웠다.",
   "One whole wall is a plan of the city's waterways. You brush off the dust and trace the flow: the thickest line of all runs straight beneath the Gnomon. A way into the tower's cellars that never passes the front gate. You memorize the turns."),
 T("벽 한 면이 도시 물길 도면이다. 선이 너무 많다. 어느 길이 어디로 가는지 알아보기 어렵다.","One whole wall is a plan of the city's waterways. Too many lines. Hard to tell which leads where."),unlock=["sewer_way_found"])]}],
"cellar":{"level":3,"wall_h":3.0,"floor":"paver","name":T("칼레단 하수로","The Calledan Sewers"),"rows":ws,"zones":[{"id":"sewer","rect":[1,1,26,12]}],
"props":[["wall_sewer","mossy",3,1,W],["sewer_outlet","grate",9,1],["mushroom","big",2,4],["mushroom","cluster_a",5,2,W],["toadstool","glow_a",12,2],["toadstool","glow_b",7,7],["mushroom","cluster_c",13,8,W],["toadstool","glow_violet",18,2],["web_cocoon","standing",24,1],["web_cocoon","cluster",26,8],["web_cocoon","standing",16,8],["cobweb","corner_l",15,1,W],["cobweb","corner_r",26,1,W],["cobweb","floor",19,8,W],["drain_grate","grate",10,4,W],["drain_grate","clogged",4,8,W],["barrel","broken",1,10],["crate","broken",5,10],["toadstool","glow_a",20,11],["toadstool","glow_b",25,3],["skeleton","sitting",12,10],["mushroom","cluster_b",8,10,W],["rubble","small",3,6,W],["toadstool","glow_a",3,12,W],["drain_grate","grate",18,6,W]],
"light_sources":[L("glow_sewer_a",12,2,1,3),L("glow_sewer_b",7,7,1,3),L("glow_sewer_c",18,2,1,3),L("glow_sewer_d",20,11,1,3),L("glow_sewer_e",25,3,1,3),L("glow_sewer_f",3,12,1,3),L("glow_sewer_exit",25,12,2,2),L("glow_sewer_g",2,4,1,2)],
"objects":[crate("sewer_pack",[11,10],{"potion_of_superior_healing":1,"gold":64,"spell_scroll_daylight":1})],
"examines":[ex("sewer_marks",[4,3],"wis","survival",12,T("벽의 발톱 자국","Claw Marks on the Wall"),
 T("벽에 낮게 그은 발톱 자국. 고블린 길 표시다. 화살 하나와 버섯 하나. 「이쪽, 먹지 마.」","Low claw marks on the wall. Goblin way-signs. One arrow, one mushroom. \"This way. Don't eat.\""))],
"spawns":[sp("sewer_spider_0",[18,4],"giant_spider"),sp("sewer_spider_1",[24,5],"giant_spider"),sp("sewer_spider_2",[17,7],"giant_spider"),sp("sewer_spider_3",[24,8],"giant_spider"),sp("sewer_shade_0",[19,10],"deep_shadow"),sp("sewer_shade_1",[25,10],"deep_shadow"),sp("sewer_shade_2",[22,7],"deep_shadow")]}}
houses=[inn,tower,arch,water]

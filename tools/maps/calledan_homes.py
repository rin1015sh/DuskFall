"""칼레단의 닫힌 집 스물두 채에 속을 넣는다(2026-12-27 — "들어가지 못하는 건물 없게"). 해시계탑만 예외(제 맵이 따로 있다).
 큰 해넘이제 날 그대로 굳은 집이 대부분이고, 산 사람은 넷(빈집털이·돌아온 아들·이름 적는 이·문지기 노릇을 하는 이)."""
from turned import Home, drop_closed
SKIN, HAIR = ["#c8a080", "#d8b088", "#8a5a3c", "#b08060", "#e0bc98"], ["#5a3a24", "#2a2220", "#8a8078", "#7a3a1e", "#c0a060"]
def L(i, tunic): return {"skin": SKIN[i % 5], "hair": HAIR[(i * 3) % 5], "tunic": tunic}
IDLE, POINT, STEP, RUN = ("idle", 0.0), ("cast_point", 0.3), ("walk", 0.12), ("walk", 0.5)
def look(h, id, u, v, name, ab, sk, dc, ok, no): return h.look_at("ch_" + id, u, v, name, ab, sk, dc, ok, no)

def gate_sw(h):
    h.fig("ch_weaver", -0.6, -0.6, L(1, "#6a4a6a"), POINT).fig("ch_weaver_boy", 1.6, 0.9, L(1, "#8a7a4a"), RUN, (-1, 0), 0.72)
    look(h, "loom", 0.6, -0.4, ("축제 옷", "Festival Coat"), "wis", "insight", 10, ("소매 하나만 남기고 다 꿰맨 아이 옷입니다. 바늘은 아직 실을 끌고 있고, 아이는 벌써 뛰어나가려는 참입니다.", "A child's coat, sewn up except for one sleeve. The needle is still pulling thread, and the child is already off and running."), ("짓다 만 아이 옷입니다. 소매가 하나뿐입니다.", "A child's coat, half made. It has only one sleeve."))
    h.loot("ch_weaver_chest", -2.2, 0.8, {"gold": 22}, dc=10)
def gate_se(h):
    h.fig("ch_supper_ma", -1.4, 0.6, L(0, "#7a5a3a"), POINT, (1, 0)).fig("ch_supper_pa", 1.6, 0.6, L(2, "#4a5a6a"), IDLE, (-1, 0)).fig("ch_supper_kid", 0.2, 1.3, L(0, "#a06a4a"), IDLE, (0, -1), 0.7)
    look(h, "supper", 0, -0.6, ("저녁상", "The Supper Table"), "wis", "perception", 10, ("그릇이 넷입니다. 굳은 사람은 셋이고요. 넷째 그릇 앞 의자는 밖으로 빼놓은 채이고, 문 쪽으로 난 발자국이 하나 있습니다. 누군가는 그날 저녁을 먹지 않고 나갔습니다.", "There are four bowls, and three people here. The chair by the fourth is pushed back, and a single line of footprints goes to the door. Someone got up from supper that evening and went out."), ("수프에서 김이 오르다 멈춰 있습니다. 숟가락을 대면 딱 소리가 납니다.", "Steam has stopped halfway up from the soup. Tap it with a spoon and it clicks."))
    h.loot("ch_supper_shelf", 3.2, -1.2, {"honeyed_ham": 1, "sourdough_bread": 2}, "crate")
def west1(h):
    h.npc("ch_looter", 0.8, 0.2, "st_looter", ("빈집 도는 셉", "Sepp the House-Picker"), "bandit", {"skin": "#b08060", "hair": "#3a2a20", "tunic": "#4a4a3a"}, when=["!square_blocked"])
    look(h, "looter_sack", -1.6, 0.8, ("반쯤 찬 자루", "Half-Full Sack"), "int", "investigation", 10, ("은촛대 둘, 숟가락 한 벌, 그리고 아이 신발 한 켤레입니다. 신발은 값이 나가지 않습니다. 따로 천에 싸여 있습니다.", "Two silver candlesticks, a set of spoons, and one pair of child's shoes. The shoes aren't worth anything. They're wrapped in cloth, apart from the rest."), ("자루 안에서 은그릇 부딪치는 소리가 납니다.", "Silver clinks inside the sack."))
    h.loot("ch_manor_box", 3.6, -1.0, {"gold": 64, "potion_of_healing": 1}, dc=15)
def west2(h):
    h.fig("ch_baker", 0.2, 0.0, L(3, "#c0b090"), POINT).fig("ch_baker_wife", -2.4, 0.2, L(1, "#8a6a5a"), IDLE, (1, 0))
    look(h, "oven", 0.8, -1.2, ("화덕", "The Oven"), "int", "nature", 10, ("화덕 속 빵이 딱 알맞게 부풀었습니다. 일 분만 더 있었으면 탔을 겁니다. 열다섯 해째, 일 분이 모자랍니다.", "The loaves have risen just right. One more minute and they'd have burned. For fifteen years they've been a minute short."), ("화덕 안의 불꽃이 손가락처럼 선 채 굳어 있습니다. 따뜻하기는 합니다.", "The flames stand up stiff as fingers in the oven. It is still warm, though."))
    h.loot("ch_bakery_shelf", 3.4, 0.9, {"butter_bun": 3, "berry_tart": 1}, "crate")
def west3(h):
    h.fig("ch_carpenter", -1.6, -0.4, L(2, "#6a5a3a"), POINT, (1, 0))
    look(h, "float_leg", 0.8, 0.2, ("꽃수레 바퀴", "Parade Wheel"), "int", "investigation", 10, ("축제 꽃수레에 달 바퀴입니다. 살 하나에 작은 글씨로 '아버지, 이번엔 안 빠집니다'라고 새겨 놓았습니다. 거리의 꽃수레는 바퀴 하나가 빠진 채 서 있습니다.", "A wheel for the festival float. On one spoke, in tiny letters, someone has carved 'It won't come off this time, Father.' The float out in the street is standing there one wheel short."), ("아직 칠이 마르지 않은 바퀴입니다. 손가락에 묻지는 않습니다.", "The paint on the wheel is still wet, but none comes off on your finger."))
    h.loot("ch_carpenter_box", 2.4, 0.8, {"thieves_tools": 1, "gold": 12}, "crate")
def east1(h):
    h.fig("ch_barber", 0.4, 0.0, L(4, "#5a6a7a"), POINT, (-1, 0)).fig("ch_customer", -0.8, 0.2, L(1, "#7a6a5a"), IDLE)
    look(h, "mirror", -1.6, -1.0, ("이발소 거울", "Barber's Mirror"), "wis", "perception", 10, ("거울 속 손님은 눈을 뜨고 있습니다. 의자에 앉은 손님은 감고 있고요. 다시 보니 둘 다 감고 있습니다.", "The customer in the mirror has his eyes open. The one in the chair has them shut. You look again, and both are shut."), ("거울에 김이 서려 있습니다. 닦아도 닦이지 않습니다.", "The mirror is fogged. It won't wipe clear."))
    h.loot("ch_barber_till", 2.6, 0.8, {"gold": 31}, "crate")
def east2(h):
    h.fig("ch_singer", 0.0, -0.4, L(3, "#8a3a4a"), POINT).fig("ch_listener_a", -1.6, 0.9, L(0, "#4a4a6a"), IDLE, (1, -1)).fig("ch_listener_b", 1.6, 0.9, L(2, "#6a7a5a"), IDLE, (-1, -1))
    look(h, "score", 0.9, -1.0, ("악보", "Sheet Music"), "cha", "performance", 10, ("큰 해넘이제에서 부를 노래입니다. 마지막 줄 음표에 동그라미를 치고 '여기서 숨 참지 말 것'이라고 적어 두었습니다. 굳은 가수는 바로 그 음을 부르고 있습니다.", "The song for the Great Sunset. The last line has a note circled, and beside it: 'don't hold your breath here.' That is the very note the singer is caught on."), ("축제 노래의 악보입니다. 귀퉁이에 찻잔 자국이 있습니다.", "It's the music for a festival song. There's a ring from a teacup in one corner."))
    h.loot("ch_singer_case", -2.6, -0.4, {"gold": 45, "potion_of_healing": 1}, dc=10)
def east3(h):
    h.fig("ch_gran", 0.6, 0.0, L(2, "#5a4a5a"), IDLE)
    look(h, "gran_note", -0.8, 0.6, ("문에 붙이려던 쪽지", "Note for the Door"), "int", "history", 10, ("「[letter]시끄러우니 축제는 다른 데 가서 하시오. / 꽃은 두고 가도 됨.[/letter]」 손에는 이미 꽃 한 송이가 들려 있습니다.", "\"[letter]TOO NOISY. HAVE YOUR FESTIVAL ELSEWHERE. / You may leave the flowers.[/letter]\" She's already holding one."), ("화가 난 글씨체입니다. 풀이 덜 말랐습니다.", "The handwriting is furious. The glue isn't dry."))
    h.loot("ch_gran_jar", 2.4, -0.6, {"homemade_cookies": 2, "gold": 9}, "crate")
def king1(h):
    h.fig("ch_clerk_a", -1.2, -0.6, L(1, "#3a4a5a"), POINT, (1, 0)).fig("ch_clerk_b", 1.6, 0.2, L(4, "#3a4a5a"), RUN, (0, 1))
    look(h, "order_copy", 0.0, 0.0, ("베끼다 만 명령서", "Half-Copied Order"), "int", "history", 15, ("「[letter]…해가 지기 전에 모든 성문을 닫을 것. 나오려는 자가 있거든[/letter]」 여기서 펜이 멎었습니다. 베끼던 서기는 다음 줄을 읽고 있습니다. 눈이 크게 뜨여 있습니다.", "\"[letter]...shut every gate before the sun goes down. Should anyone try to leave[/letter]\" The pen stops there. The clerk copying it has read ahead to the next line. The eyes are wide."), ("왕실 봉인이 찍힌 명령서의 사본입니다. 잉크가 번져 뒷부분은 읽을 수 없습니다.", "A copy of an order under the royal seal. The ink has run, and you can't make out the rest."))
    h.loot("ch_clerk_box", 3.6, -1.4, {"gold": 58, "spell_scroll_cure_wounds": 1}, dc=15)
def king2(h):
    h.fig("ch_bride", 0.0, 0.0, L(4, "#e8e0d0"), IDLE).fig("ch_dresser", -1.1, 0.4, L(0, "#6a5a4a"), POINT, (1, 0)).fig("ch_brother", 2.4, 0.9, L(4, "#4a5a4a"), STEP, (-1, 0))
    look(h, "veil", 1.0, -0.8, ("신부의 면사포", "The Veil"), "wis", "insight", 10, ("해가 질 때 식을 올릴 참이었습니다. 신부는 창밖의 해를 보면서 조금만 늦게 지라고 빌고 있습니다.", "The wedding was to be at sunset. The bride is looking at the sun through the window, asking it to take its time."), ("핀이 하나 덜 꽂힌 면사포입니다. 핀은 옆 사람의 입에 물려 있습니다.", "The veil is missing one pin. The dresser has it between her teeth."))
    h.loot("ch_dowry", -3.4, -1.2, {"gold": 90}, dc=15)
def palace(h):
    for i, u in enumerate((-9, -6, 6, 9)): h.fig("ch_courtier_%d" % i, u, 1.4, L(i, ["#5a3a4a", "#3a4a5a", "#6a5a3a", "#4a3a5a"][i]), [IDLE, POINT, STEP, IDLE][i], (1 if u < 0 else -1, 0))
    for (r, u, v) in [("armchair.s", 0, -4), ("carpet.red", 0, -1.5), ("carpet.red", 0, 1.5), ("candelabra.lit", -3, -3.4), ("candelabra.lit", 3, -3.4), ("bench.base", -7, -4), ("bench.base", 7, -4), ("bookshelf_tall.full", -10, -4.6), ("bookshelf_tall.full_b", 10, -4.6), ("potted_plant.fern", -11.6, 3), ("potted_plant.fern", 11.6, 3), ("long_table.set", 7.5, -0.6), ("long_table.set", -7.5, -0.6)]:
        try: h.put(r, u, v)
        except ValueError: pass
    h.npc("ch_namer", 1.4, 0.6, "st_namer", ("이름을 적는 도렌", "Doren, Who Writes Names"), "commoner", {"skin": "#8a5a3c", "hair": "#8a8078", "tunic": "#5a5a4a"})
    look(h, "balcony_book", -1.8, -2.0, ("이름의 발코니 명부", "Roll of the Naming Balcony"), "int", "history", 15, ("왕이 해마다 발코니에서 읽던 죽은 이들의 이름입니다. 마지막 해의 쪽에는 이름이 하나뿐입니다. '리세아.' 그 아래 빈 줄이 끝까지 이어집니다. 그날 왕은 다른 이름을 읽지 못했습니다.", "These are the names of the dead the king read from the balcony each year. The last year's page has only one. 'Lisea.' Below it the lines are empty all the way down. That day, the king couldn't read any of the others."), ("두꺼운 명부입니다. 쪽마다 이름이 빼곡한데, 맨 뒤쪽만 거의 비어 있습니다.", "A thick roll of names, every page crammed. Only the last is nearly empty."))
    h.loot("ch_palace_coffer", 11, -2.6, {"gold": 160, "potion_of_greater_healing": 1}, dc=20)
def north1(h):
    h.fig("ch_tax_a", -1.4, -0.4, L(2, "#4a4a4a"), POINT, (1, 0)).fig("ch_tax_b", 1.2, 1.4, L(0, "#7a6a4a"), IDLE, (0, -1))
    look(h, "tax_roll", 0.2, -1.2, ("세금 감면 청원서", "Petition for Relief"), "cha", "persuasion", 10, ("창구 앞 사람의 손에 청원서가 들려 있습니다. 서기는 도장을 들고 있고요. '허가' 도장입니다. 종이까지 손가락 두 마디가 남았습니다.", "The person at the counter is holding out a petition. The clerk has the stamp raised. It's the one that says GRANTED. It has two inches to go."), ("흉년을 이유로 세금을 줄여 달라는 청원서입니다.", "It asks for lower taxes, on account of a bad harvest."))
    h.loot("ch_tax_box", 4.0, -2.4, {"gold": 120}, dc=20)
def north2(h):
    h.fig("ch_judge", 0.0, -1.6, L(4, "#2a2a3a"), IDLE).fig("ch_accused", -0.8, 1.0, L(3, "#6a5a4a"), IDLE, (0, -1)).fig("ch_bailiff", 1.4, 1.2, L(1, "#4a3a3a"), STEP, (-1, 0))
    look(h, "verdict", 1.8, -0.8, ("선고문", "The Verdict"), "int", "investigation", 10, ("판사의 손에 든 종이에는 '무죄'라고 적혀 있습니다. 앞에 선 사람은 눈을 질끈 감고 있습니다. 열다섯 해째 모르고 있습니다.", "The paper in the judge's hand says 'not guilty.' The one standing before the bench has both eyes screwed shut, and for fifteen years hasn't known."), ("판사가 막 읽으려는 종이입니다. 각도가 나빠 글씨가 보이지 않습니다.", "It's the paper the judge is about to read. From this angle you can't see the words."))
    h.loot("ch_court_shelf", -4.0, -2.6, {"gold": 70, "spell_scroll_magic_missile": 1}, dc=15)
def observatory(h):
    h.fig("ch_star_boy", -1.0, 0.2, L(0, "#3a3a6a"), POINT, (0, -1), 0.8)
    look(h, "star_slate", 1.0, -0.4, ("천문원 석판", "The Observatory Slate"), "int", "arcana", 15, ("견습생이 풀던 셈입니다. 답은 맞았습니다. '해가 멈추면, 빛은 다른 곳에서 빌려야 한다.' 밑에 스승의 글씨로 이렇게 적혀 있습니다. '어디서?' 답 칸은 비어 있습니다.", "A sum an apprentice was working. The answer is right: 'If the sun stops, its light must be borrowed from elsewhere.' Below, in the master's hand: 'From where?' The space for the answer is blank."), ("숫자와 별 그림이 빼곡한 석판입니다. 반은 소매로 지워졌습니다.", "The slate is crammed with figures and stars. A sleeve has rubbed out half of it."))
    h.loot("ch_star_box", 3.4, -1.8, {"gold": 55, "potion_of_healing": 2}, dc=15)
def northeast(h):
    h.fig("ch_chaplain", 0.0, -0.8, L(2, "#d8d0b8"), POINT).fig("ch_kneeler", 0.9, 1.6, L(3, "#5a4a3a"), IDLE, (0, -1))
    look(h, "offertory", -1.2, 0.6, ("봉헌함", "Offering Box"), "wis", "religion", 10, ("동전 사이에 접은 종이가 하나 있습니다. '오늘 해가 지면 제 남편의 이름도 불러 주세요. 작년에 빠졌어요.' 봉헌한 돈은 구리 동전 셋입니다.", "There's a folded paper in among the coins. 'When the sun goes down today, please read my husband's name too. It was left out last year.' The offering was three coppers."), ("돌로 된 봉헌함입니다. 동전이 가득합니다.", "A stone offering box, full of coins."))
    h.loot("ch_vestry", 2.0, -2.8, {"holy_water": 2, "gold": 24}, dc=10)
def corner(h):
    h.fig("ch_apoth", 0.0, 0.0, L(4, "#4a6a4a"), POINT).fig("ch_patient", 0.4, 1.7, L(1, "#6a6a5a"), IDLE, (0, -1))
    look(h, "scales", 1.2, 0.2, ("약저울", "Apothecary's Scale"), "wis", "medicine", 10, ("저울에 오른 것은 잠드는 약이고, 양이 많습니다. 약사는 손님의 얼굴을 보고 있습니다. 한 손이 약봉지를 도로 덮고 있습니다.", "It's a sleeping draught on the scale, and a great deal of it. The apothecary is looking at the customer's face. One hand is already folding the paper shut."), ("흰 가루가 저울에 올라 있습니다. 저울은 수평이 되기 직전입니다.", "There's white powder on the scale. It's a hair short of level."))
    h.loot("ch_apoth_drawer", -3.0, -2.2, {"potion_of_healing": 2, "potion_of_greater_healing": 1}, dc=15)
def southeast(h):
    h.fig("ch_printer", -0.8, 0.2, L(0, "#4a3a2a"), POINT, (1, 0))
    look(h, "headline", 0.6, -0.4, ("내일 자 소식지", "Tomorrow's Broadsheet"), "int", "investigation", 10, ("「[letter]큰 해넘이제 무사히 끝나 / 왕께서 눈물 보이시다 / 내일 날씨 맑음[/letter]」 하루 먼저 찍어 둔 소식지입니다. 삼백 장이 쌓여 있습니다.", "\"[letter]GREAT SUNSET ENDS WITHOUT INCIDENT / KING SEEN TO WEEP / FAIR WEATHER TOMORROW[/letter]\" They printed it a day ahead. There are three hundred copies."), ("잉크 냄새가 나는 종이 더미입니다. 큰 글씨만 겨우 보입니다. '무사히 끝나.'", "A stack of paper smelling of ink. You can only make out the big letters. 'ENDS WITHOUT INCIDENT.'"))
    h.loot("ch_printer_till", 2.6, -2.0, {"gold": 38}, dc=10)
def south1(h):
    h.npc("ch_returned_son", 0.8, 0.6, "st_returned_son", ("돌아온 아들 하인", "Hein, the Son Come Home"), "commoner", {"skin": "#d8b088", "hair": "#7a3a1e", "tunic": "#5a5a6a"}, (-1, 0))
    h.fig("ch_hein_ma", -0.6, 0.6, L(3, "#8a5a4a"), POINT, (1, 0))
    look(h, "height_marks", 2.8, 0.8, ("문설주의 금", "Marks on the Doorpost"), "int", "investigation", 10, ("키를 잰 금이 열둘입니다. 열한 개는 오래됐고, 맨 위의 것은 방금 그었습니다. 옆에 '27'이라고 적혀 있습니다.", "There are twelve height marks. Eleven are old. The topmost was cut just now, with '27' beside it."), ("아이 키를 잰 금이 여럿 있습니다.", "Someone kept marks here of a growing child."))
    h.loot("ch_hein_pantry", -4.0, -1.6, {"salmon_pie": 1, "hard_cheese_wheel": 1}, "crate")
def south2(h):
    for i, (u, v, p) in enumerate([(-2.8, 0.2, IDLE), (-1.2, 1.0, POINT), (2.6, 0.0, POINT), (0.4, -1.2, IDLE)]): h.fig("ch_tavern_%d" % i, u, v, L(i + 1, ["#6a4a3a", "#4a6a5a", "#7a5a2a", "#5a4a6a"][i]), p, (1 if u < 0 else -1, 0) if i < 3 else (0, 1))
    look(h, "tab", 1.4, -1.0, ("외상 장부", "The Tab"), "int", "investigation", 10, ("맨 끝 줄은 이렇습니다. '전부 — 오늘은 내가 낸다. 해 지는 거 보러들 가라.' 주인의 서명이 있습니다. 아무도 나가지 않았습니다. 술이 공짜라서요.", "The last line reads: 'Everyone. It's on me today. Go and watch the sunset.' The owner has signed it. No one left. The drinks were free."), ("이름과 금액이 빼곡합니다. 맨 끝 줄만 크게 적혀 있습니다.", "Names and sums, line after line. The last is written larger than the rest."))
    h.loot("ch_tavern_till", 4.6, -1.8, {"gold": 52, "stout_stew": 1}, dc=10)
def yard1(h):
    h.fig("ch_washer", -0.4, 0.4, L(1, "#6a7a8a"), IDLE)
    look(h, "wash", 1.0, 0.2, ("빨래 통", "Washtub"), "wis", "perception", 10, ("거품 하나가 물 위에 떠 있습니다. 들여다보니 거품 겉에 이 방과 당신이 거꾸로 비칩니다. 당신 뒤로 문이 열려 있습니다. 거품 속의 문 앞에는 누가 서 있는데, 돌아보면 아무도 없습니다.", "One bubble floats on the water. The whole room is in it upside down, with you there too, and the door open behind you. In the bubble someone is standing in that doorway. You turn around, and no one's there."), ("비누 거품이 그대로 굳었습니다. 찌르면 유리 소리가 납니다.", "The suds have set hard. Poke one and it rings like glass."))
    h.loot("ch_washer_box", 2.6, -0.8, {"gold": 14}, "crate")
def yard2(h):
    h.fig("ch_armorer", 0.2, 0.6, L(2, "#4a3a2a"), POINT, (-1, 0))
    look(h, "blade", -1.4, 0.8, ("벼리던 칼", "Blade on the Anvil"), "str", "athletics", 10, ("칼날에 이름을 새기다 말았습니다. '카스에게'까지입니다. 불꽃 몇 개가 모루 위에 떠 있어서 손으로 헤치고 봐야 합니다.", "Someone was engraving the blade and got as far as 'For Kas.' A few sparks hang over the anvil, and you have to push them aside to read it."), ("아직 벌건 칼입니다. 가까이 가면 뺨이 뜨겁습니다.", "The blade is still red. You can feel it on your cheek."))
    h.loot("ch_armorer_chest", 3.8, -0.8, {"longsword_plus_1": 1, "gold": 30}, dc=20)
def yard3(h):
    h.npc("ch_porter", 0.6, 0.6, "st_porter", ("문 닫아 주는 앤", "Ann, Who Shuts Doors"), "commoner", {"skin": "#e0bc98", "hair": "#8a8078", "tunic": "#6a5a4a"})
    look(h, "porter_list", -1.2, 0.2, ("집집마다 적은 종이", "A List of Houses"), "int", "investigation", 10, ("집집마다 사람 수와 '창문 닫음', '촛불 끔', '아이 이불 덮어 줌' 같은 말이 적혀 있습니다. 서른여섯 집입니다. 굳은 사람은 추위를 모르는데도요.", "It lists houses, how many live in each, and notes: 'window shut,' 'candle out,' 'blanket on the child.' Thirty-six houses. People set in amber don't feel the cold, but there it is."), ("깨알 같은 글씨로 집 이름을 적은 종이입니다.", "A sheet of house names in a tiny hand."))
    h.loot("ch_porter_crate", 2.2, -0.6, {"vegetable_soup": 2, "supply_pack": 1}, "crate")

LIST = [("성문 남서 집", "gate_sw", "Weaver's House by the Gate", 12, "weaver", gate_sw), ("성문 남동 집", "gate_se", "Family House by the Gate", -11, "family", gate_se),
        ("축제 거리 서 1", "west1", "Town House on Festival Street", 0, "music", west1), ("축제 거리 서 2", "west2", "Bakery on Festival Street", 0, "baker", west2), ("축제 거리 서 3", "west3", "Carpenter's Shop", 0, "carpenter", west3),
        ("축제 거리 동 1", "east1", "Barber's Shop", 0, "store", east1), ("축제 거리 동 2", "east2", "Singer's Rooms", 0, "music", east2), ("축제 거리 동 3", "east3", "Quiet House", 0, "poor", east3),
        ("왕의 길 북 1", "king1", "Copyists' Office", 7, "scribe", king1), ("왕의 길 북 2", "king2", "House of the Wedding", -7, "family", king2), ("옛 왕궁 앞채(이름의 발코니)", "palace", "Old Palace, the Naming Balcony", 0, "chapel", palace),
        ("북쪽 관청 1", "north1", "Tax Office", -8, "office", north1), ("북쪽 관청 2", "north2", "Courthouse", 9, "office", north2), ("천문원 탑", "observatory", "Observatory Tower", 0, "scribe", observatory), ("북동 관청", "northeast", "Chapel of the Offices", -12, "chapel", northeast),
        ("왕의 길 모퉁이", "corner", "Corner Apothecary", -10, "apothecary", corner), ("광장 동남 집", "southeast", "Broadsheet Printer", 14, "scribe", southeast),
        ("남쪽 거리 집 1", "south1", "Hein's House", 9, "family", south1), ("남쪽 거리 집 2", "south2", "The Last Round", -8, "tavern", south2),
        ("뜰 옆 집 1", "yard1", "Washhouse", 0, "poor", yard1), ("뜰 옆 집 2", "yard2", "Armorer's Shop", 6, "smith", yard2), ("뜰 옆 집 3", "yard3", "Ann's House", -8, "poor", yard3)]
def homes(d):
    for note, id, en, turn, kind, fill in LIST:
        if any(h["id"] == "ch_" + id for h in d["houses"]): d["houses"] = [h for h in d["houses"] if h["id"] != "ch_" + id]; b = OLD[note]
        else: b = drop_closed(d, note); OLD[note] = b
        h = Home("ch_" + id, note, b["rect"], turn, b["style"], b["base"], kind, outer=b["outer"], roof=b["roof"], en=en, seed=len(note)); fill(h); d["houses"].append(h.data())
    for h in d["houses"]:  # 지붕 길은 밑의 집에 들어가면 비켜 준다(deck_view)
        if h["id"] == "roof_walk":
            for st in h["storeys"]:
                if "deck" in st: st["deck"]["roof_of"] = ["slow_sun_inn", "ch_west1", "ch_west2", "ch_west3", "ch_east1", "ch_east2", "ch_east3"]
OLD = {}

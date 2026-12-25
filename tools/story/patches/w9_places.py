"""W9 함정 12곳과 얇은 맵(기획서 7-1). 함정: 꾀어 쓰는 것 7(싸움터 한가운데 — 던지거나 밀어 넣거나 꾀어 온다), 해제하면 부품이 나오는 것 5(yields)."""


def trap(m, id, cell, find, disarm, save, dc, art, spent, *fx, radius=1, yields=None):
    t = {"id": id, "cell": cell, "dc_find": find, "dc_disarm": disarm, "save": {"ability": save, "dc": dc}, "half_on_save": True, "radius": radius, "art": art, "art_spent": spent, "effects": list(fx)}
    if yields:
        t["yields"] = yields
    thing(m, "traps", t)


def dmg(dice, kind):
    return {"type": "damage", "dice": dice, "damage_type": kind}


def cond(id, turns):
    return {"type": "apply_condition", "id": id, "turns": turns}


FLAME, GAS, RUNE, PLATE, SPIKE = ("flame_nozzle.idle", "flame_nozzle.scorched"), ("gas_grate.idle", "gas_grate.stained"), ("rune_trap.armed", "rune_trap.spent"), ("pressure_plate.rune", "pressure_plate.rune_pressed"), ("spike_trap.half", "spike_trap.bloody")
# ── 꾀어 쓰는 함정 일곱 ──
trap("amber_fields", "crater_ember", [112, 48], 14, 15, "dex", 14, *FLAME, dmg("4d6", "fire"), radius=2)
trap("amber_fields", "field_noon_plate", [135, 110], 14, 14, "con", 14, *RUNE, dmg("4d6", "radiant"), radius=2)
trap("noonhold", "gorge_rockfall", [13, 67], 14, 14, "dex", 14, *PLATE, dmg("3d8", "bludgeoning"), cond("prone", 1), radius=2)
trap("seventh_gate", "gate_counterweight", [40, 52], 15, 15, "dex", 15, *PLATE, dmg("4d8", "bludgeoning"), radius=2)
trap("starwreck", "wreck_coil", [18, 21], 15, 16, "con", 15, *FLAME, dmg("4d8", "lightning"), radius=2)
trap("calledan", "festival_powder", [26, 80], 15, 15, "dex", 15, *FLAME, dmg("5d6", "fire"), radius=2)
trap("calledan", "quarter_ward", [111, 30], 16, 16, "wis", 15, *RUNE, dmg("5d6", "force"), radius=2)
# ── 풀면 부품이 나오는 함정 다섯 ──
trap("house_of_evening", "shelter_censer", [60, 14], 14, 14, "wis", 14, *GAS, cond("slowed", 3), dmg("2d6", "necrotic"), yields={"evening_incense": 2, "lost_hour": 1})
trap("lent_market", "vault_spring", [189, 28], 14, 15, "dex", 14, *SPIKE, dmg("4d6", "piercing"), radius=0, yields={"clear_spring": 3})
trap("lightless_gaol", "drain_blades", [57, 24], 14, 15, "dex", 14, *SPIKE, dmg("4d6", "slashing"), radius=0, yields={"clear_spring": 1, "construct_plate": 1})
trap("noonhold", "cellar_noon_glass", [174, 62], 15, 15, "con", 14, *RUNE, dmg("4d6", "radiant"), yields={"noon_glass": 3})
trap("olune_sanctum", "cloister_chime", [45, 47], 15, 15, "con", 15, *GAS, dmg("4d6", "thunder"), yields={"bell_chip": 3})

# ── 언덕길: 숯쟁이 부부(기획서 7-1). 재망토에게 물을 주고, 낙인자에게도 물을 준다 ──
spawn("ember_road", {"id": "kiln_man", "cell": [24, 64], "monster": "commoner", "team": "neutral", "faction": "kiln", "facing": [-1, 0], "name": T("숯쟁이 도반", "Dovan the Charcoal Burner"), "dialogue": "kiln_couple", "look": {"skin": "#c89068", "hair": "#4a4038", "tunic": "#3a3430", "weapon": ""}})
spawn("ember_road", {"id": "kiln_wife", "cell": [22, 65], "monster": "commoner", "team": "neutral", "faction": "kiln", "facing": [1, 0], "name": T("숯쟁이 메라", "Mera the Charcoal Burner"), "dialogue": "kiln_couple", "look": {"skin": "#d8a078", "hair": "#6a4a30", "tunic": "#5a4638", "weapon": ""}})
dialogue("kiln_couple", "언덕길 숯쟁이 부부(기획서 7-1) — 재망토 다섯에게 물을 준 사람들. ember_warned(매복을 안다) · kiln_message(안부 → 매복 대화 선택지) · kiln_told_on(재망토에게 팔림)", T("숯쟁이 부부", "The Charcoal Burners"),
    N("greet", "(가마에서 연기가 가늘게 오른다. 두 사람 다 손끝이 까맣다. 여자가 물 사발을 내밀다 당신 손등에서 멈춘다. 그래도 내민다) 길이 멀죠. 앉아요. 재 묻어요, 거긴.",
        "(A thin smoke goes up from the kiln. They both have black fingertips. The woman holds out a bowl of water, stops at the back of your hand, and holds it out all the same.) Long road. Sit down. Not there, you'll get ash on you.", [
        O("손등을 보고도 주네요.", "You saw my hand, and you're still offering.", "hand"),
        O("이 앞길에 뭐가 있어요?", "What's on the road ahead?", "ahead"),
        {"text": T("[통찰] 사발이 일곱 개예요. 두 분인데.", "[Insight] There are seven bowls here. And two of you."), "check": {"ability": "wis", "skill": "insight", "dc": 12}, "success": "bowls", "fail": "hand"},
        O("(물을 마시고 일어난다)", "(Drink, and get up)", "leave")],
        ),
    N("hand", "(남자가 웃는다. 이가 하나 없다) 우리 손은 뭐 하얗소? 물은 색을 안 가려요. 목이 마른가 안 마른가만 보지.",
        "(The man laughs. He's missing a tooth.) Are ours any whiter? Water doesn't look at colour. Only whether you're thirsty.", [O("…", "...", "greet")]),
    N("bowls", "(여자가 사발을 앞치마로 닦는다. 이미 깨끗한 것을) …다섯이 자고 갔어요. 재 묻은 망토에. 예의 바른 애들이에요. 설거지도 하고. (남편을 본다. 남편이 고개를 끄덕인다) 바위 위에 있어요. 양쪽에. 당신 같은 손을 기다려요.",
        "(The woman wipes a bowl on her apron. It was already clean.) ...Five of them slept here. Ashy cloaks. Nice manners. They did the washing up. (She looks at her husband. He nods.) They're up on the rocks. Both sides. Waiting for a hand like yours.", [
        O("왜 알려 줘요?", "Why are you telling me?", "why"),
        O("그 바위, 얼마나 단단해요?", "How solid are those rocks?", "rocks")], effects=[flag("ember_warned"), {"type": "xp", "add": 50}]),
    N("ahead", "(두 사람이 서로를 본다) 바위요. 바위가 많아요. (남자가 부지깽이로 재를 뒤적인다) 요즘은 바위를 잘 보고 다녀야 해요. 위쪽을.",
        "(They look at each other.) Rocks. Lots of rocks. (He stirs the ash with a poker.) You want to watch the rocks these days. The tops of them.", [
        O("위에 누가 있군요.", "There's someone up there.", "bowls"), O("…", "...", "greet")]),
    N("why", "걔들 활 드는 애가 물을 두 번 마시더라고요. 한 번은 목말라서. 한 번은 가기 싫어서. (사발을 엎어 놓는다) 안부 전해 줘요. 메라가 그랬다고. 죽 남았다고.",
        "The one with the bow drank twice. Once because she was thirsty. Once because she didn't want to go. (She sets the bowl upside down.) Give her my regards. Say Mera said so. Say there's porridge left.", [
        O("그 바위, 얼마나 단단해요?", "How solid are those rocks?", "rocks"), O("전할게요.", "I'll tell her.", "leave")], effects=[flag("kiln_message")]),
    N("rocks", "(남자가 갑자기 전문가의 얼굴이 된다) 길 서쪽 것 말이오, 쐐기 하나로 버텨요. 내가 받쳐 놨으니 알지. 동쪽 것도. 우리 마차 지나갈 때 구를까 봐. …빼면 굴러요. 그 말은 내가 안 한 걸로 합시다.",
        "(His face turns suddenly professional.) The one west of the road, that's held up by a single wedge. I should know, I put it there. Same on the east. So they wouldn't roll when our cart went by. ...Pull it, and it rolls. Let's say I never said that.", [
        O("왜 알려 줘요?", "Why are you telling me?", "why", requires=["!kiln_message"]), O("못 들은 걸로 할게요.", "Never heard a thing.", "leave")]),
    N("leave", "(뒤에서 여자가 사발을 헹군다. 일곱 개를 다)", "(Behind you, the woman rinses the bowls. All seven.)", end=True),
    N("after_truce", "(사발이 여덟 개로 늘었다. 여자가 하나를 채운다) 다 먹고 갔어요, 죽. 활 든 애가 세 그릇. 그 말 전한 사람도 먹으라고, 한 그릇 남겨 뒀어요.",
        "(There are eight bowls now. The woman fills one.) They finished the porridge. The one with the bow had three. She made them leave a bowl for whoever passed on the message.", [O("(먹는다)", "(Eat)", "eaten")]),
    N("eaten", "짜죠? 걔가 울면서 먹어서 그래요.", "Salty, isn't it? She was crying in it.", end=True, effects=[flag("kiln_porridge"), {"type": "give_item", "item": "stew_pot", "count": 1}]),
    N("after_slain", "(사발이 두 개다. 나머지 다섯은 씻어서 엎어 놓았다. 여자가 당신 신발의 피를 보고 고개를 돌린다. 그래도 물은 있다) …마시고 가요.",
        "(There are two bowls. The other five have been washed and turned over. She sees the blood on your boots and looks away. There's still water.) ...Drink, and go.", end=True),
    starts=[{"requires": ["ashcloak_truce", "kiln_message", "!kiln_porridge"], "node": "after_truce"}, {"requires": ["ashcloak_slain"], "node": "after_slain"}])
opt("ashcloak_ambush", "greet", O("메라가 안부 전하래요. 죽 남았다고.", "Mera sends her regards. There's porridge left.", "mera", requires=["kiln_message"]), 0)
node("ashcloak_ambush", N("mera", "(활시위가 천천히 풀린다. 바위 위에서 누군가 웃음을 참는다) …그 아주머니는 아무한테나 물을 줘. (긴 숨) 아무한테나는 아니지. 사람 볼 줄은 아니까. 좋아. 말해 봐. 짧게.",
    "(The bowstring slackens. Up on the rocks someone is trying not to laugh.) ...That woman gives water to anyone. (A long breath.) No. Not anyone. She knows people. All right. Talk. Keep it short.", [
    {"text": T("[설득] 죽 식기 전에 같이 내려가요.", "[Persuasion] Then come down with us before it gets cold."), "check": {"ability": "cha", "skill": "persuasion", "dc": 10}, "success": "truce", "fail": "decide"},
    O("왜 우릴 죽이려는 거예요?", "Why do you want us dead?", "why")]))

# ── 저녁의 집: 들어가기 전에 알아내는 사람 넷 ──
spawn_set("house_of_evening", "novice_1", {"dialogue": "house_doubter", "name": T("의심하는 수련자 유트", "Yut, a Doubting Novice")})
dialogue("house_doubter", "저녁의 집 예배당 동쪽의 어린 수련자(기획서 7-1) — house_wardens_away(회랑 경비 둘이 자리를 비운다) · house_saw_rows", T("의심하는 수련자 유트", "Yut, a Doubting Novice"),
    N("greet", "(등불 심지를 다듬는 손이 자꾸 헛나간다) 저녁은 기다려요. …기다려요, 가 아니라 기다립니다, 인가. 죄송해요. 온 지 석 달이에요.",
        "(The hand trimming the lamp wick keeps missing.) The evening waits. ...Is it \"waits,\" or \"will wait\"? Sorry. I've only been here three months.", [
        O("무슨 일 있어요?", "Is something wrong?", "wrong"),
        O("종이 있을 자리에 왜 등불이 있어요?", "Why's there a lamp where the bell should be?", "lamp"),
        O("(지나간다)", "(Walk on)", "leave")]),
    N("lamp", "종은 끝날 때 치는 거라서요. 여긴 끝나는 게 없대요. (심지를 또 놓친다) …저는 종소리가 좋았는데.",
        "Bells are for when something ends. They say nothing ends here. (Misses the wick again.) ...I liked bells.", [O("…", "...", "greet")]),
    N("wrong", "(회랑 쪽을 본다. 목소리가 낮아진다) 지난주에 처음 아래층에 내려갔어요. 앞줄 분들 옷을 갈아입히라고. (손을 편다) 소매에 팔을 넣는데… 팔이 소매보다 얇았어요. 팔 건너로 제 손이 보였어요.",
        "(They glance at the cloister. Their voice drops.) Last week they sent me downstairs for the first time. To change the front row's clothes. (They open a hand.) I was putting an arm through a sleeve, and... it was thinner than the sleeve. I could see my own hand through it.", [
        {"text": T("[설득] 그걸 본 사람이 당신 하나예요. 하나면 충분해요.", "[Persuasion] You're the only one who's seen it. One is enough."), "check": {"ability": "cha", "skill": "persuasion", "dc": 13}, "success": "helps", "fail": "scared"},
        {"text": T("[종교] 쉬게 한다는 말과 보내 준다는 말은 달라요. 여긴 하나만 하네요.", "[Religion] Giving rest and letting go aren't the same. This place only does the one."), "check": {"ability": "int", "skill": "religion", "dc": 12}, "success": "helps", "fail": "scared"},
        O("잘못 봤을 거예요.", "You must have been mistaken.", "mistaken")], effects=[flag("house_saw_rows")]),
    N("helps", "(심지를 내려놓는다. 이번에는 손이 떨리지 않는다) …회랑 순찰, 제가 저녁 기도 시간이라고 할게요. 두 분 다 예배당에 앉아서 안 일어나실 거예요. 원래 기도가 길거든요. (잠깐) 저, 종 치는 사람이 되고 싶었어요.",
        "(They put the wick down. This time the hand is steady.) ...I'll tell the cloister patrol it's evening prayer. They'll sit in the chapel, both of them, and they won't get up. It's a long prayer. (A pause.) I wanted to be a bell-ringer, you know.", effects=[flag("house_wardens_away"), {"type": "xp", "add": 150}], end=True),
    N("scared", "(고개를 젓는다) 아니에요. 제가 석 달밖에 안 돼서 그래요. 다들 익숙해진대요. (심지를 든다. 또 놓친다)", "(Shakes their head.) No. It's just that I've only been here three months. They say you get used to it. (Picks up the wick. Misses.)", end=True),
    N("mistaken", "…네. 그렇겠죠. (당신이 갈 때까지 그 손을 들여다본다)", "...Yes. That must be it. (They go on looking at that hand until you've gone.)", end=True),
    N("leave", "저녁은… 기다립니다. (이번엔 맞게 말했다. 표정은 그렇지 않다)", "The evening... will wait. (They got it right this time. Their face didn't.)", end=True),
    N("after", "(예배당에서 기도 소리가 끝도 없이 이어진다. 유트가 입술에 손가락을 댄다) 지금 셋째 장이에요. 아홉 장까지 있어요.", "(In the chapel the prayer goes on and on. Yut puts a finger to their lips.) That's the third chapter. There are nine.", end=True),
    N("freed", "(빈 종 자리에 양동이를 매달아 놓았다. 숟가락으로 한 번 친다. 소리가 나쁘다. 웃는다) 끝났다는 소리예요. 이제 있어야 할 것 같아서.", "(They've hung a bucket where the bell should be. They hit it once, with a spoon. It sounds awful. They laugh.) It means something's over. I thought we'd need one now.", end=True),
    starts=[{"requires": ["house_kept_freed"], "node": "freed"}, {"requires": ["house_wardens_away"], "node": "after"}])
for i in (0, 1):
    spawn_set("house_of_evening", "cloister_warden_%d" % i, {"when": ["!house_wardens_away"]})
    s = [x for x in gmap("house_of_evening")["spawns"] if x["id"] == "cloister_warden_%d" % i][0]
    spawn("house_of_evening", {"id": "praying_warden_%d" % i, "cell": [78 + 5 * i, 70], "monster": "priest", "team": "neutral", "faction": "house", "facing": [0, -1], "name": s["name"], "when": ["house_wardens_away"]})

spawn_set("house_of_evening", "pilgrim_3", {"facing": [-1, 1], "look": {"tunic": "#5a6450", "hair": "#a89c8c"}, "dialogue": "house_waiting", "name": T("차례를 기다리는 가렛", "Garet, Waiting for a Turn")})
spawn_set("house_of_evening", "pilgrim_2", {"cell": [97, 128], "facing": [1, 1], "look": {"tunic": "#7a4a3a", "hair": "#2e2420"}, "dialogue": "house_waiting", "name": T("차례를 기다리는 소프", "Soph, Waiting for a Turn")})
dialogue("house_waiting", "저녁의 집 문 앞에서 차례를 기다리는 두 사람(기획서 7-1) — waiting_sent_home(돌아감) · waiting_swapped(번호표를 바꿈) · waiting_went_in", T("차례를 기다리는 두 사람", "Two Waiting Pilgrims"),
    N("greet", "(두 사람이 번호표를 쥐고 있다. 삼백십사, 삼백십오. 둘 다 기침을 한다. 한 사람이 조금 더 한다) 앞에 한 분 남았어요. 한 달 기다렸는데 이제 한 분. …순서가 가까우니까 이상하네요.",
        "(They're each holding a numbered tag. Three hundred and fourteen, three hundred and fifteen. They both cough. One of them coughs a little more.) There's one person ahead of us. After a month, just one. ...Funny, how it feels, now it's close.", [
        O("안에서 뭘 하는지 알아요?", "Do you know what happens in there?", "know"),
        O("둘은 어떤 사이예요?", "How do you two know each other?", "pair"),
        O("앞줄 사람들은 닳고 있어요. 팔 건너로 손이 보여요.", "The front row's wearing away. You can see through their arms.", "truth", requires=["house_saw_rows|shelter_fading|house_truth_seen"]),
        O("(지나간다)", "(Walk on)", "leave")]),
    N("know", "안 아프대요. (그게 대답의 전부다)", "They say it doesn't hurt. (That's the whole of the answer.)", [O("…", "...", "greet")]),
    N("pair", "여기서 만났어요. (소프가 가렛의 담요를 당겨 덮는다) 그쪽은 가슴, 이쪽은 피. 의사가 둘 다 겨울까지랬어요. 겨울이 안 와서 이러고 있죠.",
        "We met here. (Soph pulls the blanket up over Garet.) One's got the chest, the other the blood. The doctor gave us both till winter. Winter never came, so here we are.", [
        O("그럼 겨울은 아직 안 온 거네요. 둘 다.", "Then winter hasn't come yet. For either of you.", "winter"), O("…", "...", "greet")], effects=[flag("waiting_known")]),
    N("truth", "(가렛이 번호표를 내려다본다. 오래) …닳는다고요. (소프가 먼저 웃는다. 기침이 섞인다) 그럼 여기서 닳으나 저기서 닳으나. 저기는 서서 닳네요.",
        "(Garet looks down at the tag for a long time.) ...Wearing away. (Soph laughs first, through a cough.) So we wear away out here, or we wear away in there. In there, you do it standing up.", [
        O("여기서는 말할 사람이 있잖아요.", "Out here, you've got someone to talk to.", "home", requires=["waiting_known"]),
        {"text": T("[의학] 피 쪽은 약이 있어요. 고요한 게 아니라 낫는 약이요.", "[Medicine] There's a remedy for the blood. The kind that cures you, not the kind that stills you."), "check": {"ability": "wis", "skill": "medicine", "dc": 13}, "success": "home", "fail": "unsure"},
        {"text": T("[손재주] (이야기하는 사이 번호표 둘을 맨 뒷번호와 바꿔 놓는다)", "[Sleight of Hand] (While you talk, switch both tags for the last ones in the pile)"), "check": {"ability": "dex", "skill": "sleight_of_hand", "dc": 13}, "success": "swapped", "fail": "unsure"},
        O("선택은 두 분이 하세요.", "It's your choice.", "choice")]),
    N("winter", "(둘이 서로를 본다. 그 생각은 안 해 본 얼굴이다)", "(They look at each other. That's not something they'd thought of.)", [O("…", "...", "greet")]),
    N("home", "(가렛이 번호표를 접는다. 배를 접는다) …바르탄까지 이틀이죠. 이틀은 가 봤으니까. 죽을 때 죽더라도 앉아서 죽어야지, 서서가 뭐야. (소프가 담요를 갠다)",
        "(Garet folds the tag. Folds it into a boat.) ...Two days back to Vartan. We've done two days before. If I'm going to die I'll do it sitting down. Standing up, honestly. (Soph folds the blanket.)", effects=[flag("waiting_sent_home"), {"type": "xp", "add": 150}, {"type": "standing", "community": "pilgrims", "add": 1, "why": T("저녁의 집 앞에서 두 사람을 돌려보냈다", "You turned two people back from the House of Evening")}], end=True),
    N("swapped", "(수사가 나와 번호를 부른다. 삼백십사. 아무도 일어서지 않는다. 가렛이 제 표를 본다. 사백이십칠) …어. 한참 남았네. (소프의 어깨에서 힘이 빠진다. 안도라는 걸 본인도 이제 안다)",
        "(A brother comes out and calls the number. Three hundred and fourteen. No one stands. Garet looks at the tag. Four hundred and twenty-seven.) ...Oh. That's ages away. (Soph's shoulders drop. It's relief, and Soph has only just found that out.)", effects=[flag("waiting_swapped"), {"type": "xp", "add": 150}], end=True),
    N("unsure", "고마워요. 그래도… (문을 본다) 한 달을 기다렸으니까요.", "Thank you. But... (a look at the door) it's been a month.", [O("선택은 두 분이 하세요.", "It's your choice.", "choice")]),
    N("choice", "(둘은 대답하지 않는다. 담요를 조금 더 당겨 덮을 뿐이다)", "(They don't answer. They only pull the blanket up a little more.)", effects=[flag("waiting_left_alone")], end=True),
    N("leave", "저녁은 기다려요. …우리도요.", "The evening waits. ...So do we.", end=True),
    N("still", "(사백이십칠. 둘은 번호표를 부채 삼아 부치고 있다) 아직 멀었대요. 어제는 둘이 노래를 했어요. 가사를 다 까먹어서 그냥 소리만.", "(Four hundred and twenty-seven. They're fanning themselves with the tags.) Not for ages yet, they say. We sang last night. We'd forgotten all the words, so it was just the noise.", end=True),
    starts=[{"requires": ["waiting_swapped"], "node": "still"}])
for p in ("pilgrim_2", "pilgrim_3"):
    spawn_set("house_of_evening", p, {"when": ["!waiting_sent_home"]})

spawn_set("house_of_evening", "cook", {"dialogue": "house_cook"})
dialogue("house_cook", "저녁의 집 부엌 수사(기획서 7-1) — house_bread_count(빵은 마흔, 자리는 삼백) → 세레이에게 내미는 말", T("부엌 수사", "Kitchen Brother"),
    N("greet", "(반죽을 친다. 큰 솥 네 개가 비어 있고 작은 솥 하나만 끓는다) 빵은 마흔 개. 매일 마흔 개. 예전엔 삼백을 구웠는데. 손목은 편하지, 뭐.",
        "(He's slapping dough. Four big pots stand empty; only one small one is on.) Forty loaves. Forty a day. Used to be three hundred. Kinder on the wrists, I suppose.", [
        O("손님이 줄었어요?", "Fewer guests?", "fewer"),
        O("원장님은 잘 드세요?", "Does the Abbess eat well?", "abbess"),
        O("하나 얻어도 돼요?", "Could I have one?", "bread", requires=["!house_bread_got"]),
        O("(나간다)", "(Go)", "leave")]),
    N("fewer", "늘었지. 아래층이 꽉 찼는데. (반죽을 멈춘다) …꽉 찼는데 안 먹어. 나는 부엌 사람이라 그것만 알아. 삼백이 들어갔는데 빵이 안 줄어. (다시 친다. 더 세게) 배고프단 소리를 한 번만 들었으면 좋겠어.",
        "More of them. Downstairs is full. (He stops.) ...Full, and they don't eat. I'm a kitchen man, that's all I know. Three hundred went in and the bread doesn't go down. (He starts again, harder.) I'd give a lot to hear one of them say they're hungry.", [O("…", "...", "greet")], effects=[flag("house_bread_count")]),
    N("abbess", "두 사람분을 올리라고 하셔. 한 접시는 늘 그대로 내려와. 누구 거냐고 물었더니, 올 사람이 있대. (목소리를 낮춘다) 십구 년째래. 전임 부엌 수사가 그랬어.",
        "She has me send up two plates. One always comes back untouched. I asked whose it was. Someone who's coming, she said. (He lowers his voice.) Nineteen years of it. The brother before me told me.", [O("…", "...", "greet")], effects=[flag("serei_second_plate")]),
    N("bread", "(제일 잘 부푼 걸 골라 준다. 고르는 데 한참 걸린다) 뜨거워. 지금 먹어. 지금. …그렇지. 그 소리. 바삭하는 거.", "(He picks out the best risen. It takes him a while.) It's hot. Eat it now. Now. ...There. That sound. That crunch.", [O("…", "...", "greet")], effects=[flag("house_bread_got"), {"type": "give_item", "item": "white_bread", "count": 1}]),
    N("leave", "(등 뒤에서 반죽 치는 소리. 마흔 번이면 멎는다)", "(The slap of dough behind you. It stops at forty.)", end=True),
    N("freed", "(솥 다섯 개가 다 끓는다. 밀가루를 뒤집어쓴 얼굴에 땀 자국이 두 줄 났다) 삼백 개! 모자라! 소금 좀 집어 줘, 거기!", "(All five pots are on. There are two tracks of sweat through the flour on his face.) Three hundred! It's not enough! Pass the salt, will you, there!", end=True),
    starts=[{"requires": ["house_kept_freed"], "node": "freed"}])
opt("abbess_serei", "shelter", {"text": T("[설득] 부엌에서 삼백 명 자리에 빵 마흔 개를 구워요. 아무도 배고프다고 안 하니까. 이분들이 배고프게 해 줘요.", "[Persuasion] There are three hundred down here, and the kitchen bakes forty loaves. No one's ever hungry. Let them be hungry."), "requires": ["house_bread_count"], "check": {"ability": "cha", "skill": "persuasion", "dc": 15}, "success": "freed_peace", "fail": "refuse"}, 4)

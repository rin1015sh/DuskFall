#!/usr/bin/env python3
"""대화에 '내가 누구라서 할 수 있는 말'을 더한다(기획서 6-5절, 2026-12-25).

  python3 tools/story/talk_lines.py          # data/dialogues/에 써 넣는다(몇 번 돌려도 같다)
  python3 tools/story/talk_lines.py --count  # 클래스·종족·배경·기술마다 몇 마디인지

말은 여기 한곳에 모아 둔다 — 지역 생성기(tools/maps/*_story.py)가 대화 파일을 새로 써도 이것만 다시 돌리면 된다.
우리가 더한 노드는 이름이 tl_로 시작한다. 다시 돌리면 tl_ 노드와 그리로 가는 선택지를 걷어 내고 새로 단다.
선택지는 늘 목록 끝에 붙는다(실패한 판정이 번호로 저장되므로). 화면은 꼬리표가 있는 말을 앞에 보여 준다.
꼬리표([클레릭] 등)는 글에 적지 않는다 — 조건에서 만들어진다(scripts/rules/talk_tokens.gd).

원칙: 셋 중 하나는 결과가 다른 말. 공짜 성공이 아니라 다른 길. 판정은 설득보다 지식·지혜·근력.
"""
import collections
import json
import os
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
DLG = os.path.join(ROOT, "data", "dialogues")
AB = {"athletics": "str", "acrobatics": "dex", "stealth": "dex", "sleight_of_hand": "dex", "arcana": "int", "history": "int",
      "investigation": "int", "nature": "int", "religion": "int", "animal_handling": "wis", "insight": "wis", "medicine": "wis",
      "perception": "wis", "survival": "wis", "deception": "cha", "intimidation": "cha", "performance": "cha", "persuasion": "cha"}
LINES = []


def T(ko, en):
    return {"ko": ko, "en": en}


def flag(f):
    return {"type": "set_flag", "flag": f}


def line(did, node, key, req, say, reply, to="", check=None, fail="", fx=(), opt_fx=(), again=False, more=()):
    """key: tl_<key>. req: 조건 목록. say/reply: (ko, en). to: 대답 뒤 이어질 원래 노드("" = 끝).
    check: (기술, DC) — 성공하면 대답, 실패하면 fail 노드. fx: 대답 노드의 효과. more: 더 넣을 노드(사전)."""
    LINES.append(dict(did=did, node=node, key="tl_" + key, req=list(req), say=say, reply=reply, to=to, check=check,
                      fail=fail, fx=list(fx), opt_fx=list(opt_fx), again=again, more=list(more)))


# ---------- 프롤로그: 무너진 감시탑 ----------

line("dying_merchant", "greet", "stay", ["class:cleric|class:paladin|prof:medicine"],
     ("끝까지 여기 있을게요. 이름이 뭐예요?", "I'll stay until the end. What's your name?"),
     ("(남자의 숨이 조금 느려진다.) 하몬. 하몬 텔. …마차 바닥 판자 하나가 들려. 딸 주려고 산 건데, 셈이 이상하게 됐네. 네가 가져.",
      "(The man's breathing slows a little.) Harmon. Harmon Tell. …One of the wagon's floorboards lifts up. Bought it for my daughter. The sums came out strange. You have it."),
     "wound", fx=[{"type": "give_item", "item": "potion_of_healing"}])
line("goblin_toll", "greet", "lift", ["class:barbarian|species:half_orc|species:dragonborn"],
     ("(통행세 상자를 한 팔로 들어 올린다) 이거 몇이서 날랐어?", "(Lift the toll chest with one arm) How many of you did it take to carry this?"),
     ("고블린 셋이 상자와 당신 팔을 번갈아 본다. 그루샥이 침을 삼킨다. …셋이서.",
      "Three goblins look from the chest to your arm and back. Grushak swallows. …Three."),
     "flee", check=("athletics", 12), fail="angry")
line("goblin_toll", "greet", "grave", ["class:cleric|class:paladin|background:acolyte"],
     ("저 돌무더기, 새로 쌓은 거네. 이름을 알려 주면 내가 불러 줄게.", "That pile of stones is new. Tell me the name and I'll say it for you."),
     ("그루샥이 한참 말이 없다. 피크. 빵을 제일 작게 먹던 놈. (당신이 이름을 부르자 고블린들이 귀를 접는다.) …그놈도 배고파서 죽었다. 우리도 배고프다.",
      "Grushak says nothing for a while. Pik. Ate the smallest piece of bread. (When you speak the name, the goblins fold their ears down.) …Hunger killed him. We're hungry too."),
     "hungry")
line("goblin_toll", "greet", "short", ["species:gnome|species:halfling|species:dwarf"],
     ("나도 키 큰 것들 사이에서 살아. 하루 종일 무릎만 보면서.", "I live among tall ones too. Nothing but knees all day."),
     ("…너도냐. 목 아프지. (그루샥이 손가락을 꼽는다. 두 번 틀린다.) 반값. 키 작은 값. 열 닢.",
      "…You too, huh. Neck hurts. (Grushak counts on his fingers. Gets it wrong twice.) Half price. Short price. Ten coins."),
     None, more=[{"id": "tl_short_paid", "text": T("히히. 키 작은 것끼리는 속이는 거 아니다. 한 닢은 도로 가져가라.", "Hee hee. Short ones don't cheat short ones. Take one coin back."),
                  "effects": [{"type": "gold", "add": -9}, flag("goblin_toll_passed"), {"type": "pacify"}], "end": True}],
     opt_fx=[({"text": T("(금화를 꺼낸다)", "(Take out the coins)"), "goto": "tl_short_paid", "cost_gold": 10}),
             ({"text": T("(다른 걸 묻는다)", "(Ask something else)"), "goto": "greet"})])

# ---------- 1막: 잿개울 ----------

line("bandit_toll", "greet", "spear", ["class:fighter|background:soldier"],
     ("창을 거꾸로 쥐었네. 수비대에서 며칠 있었어?", "You're holding that spear backwards. How long did you last in the guard?"),
     ("산적의 귀가 빨개진다. …석 달. 밥이 끊겨서 나왔고. 우리 두목은 스무 해 있었어. 취하면 옛 순찰 노래를 불러. 그 노래 아는 사람한테는 술도 줘. …가. 그냥 지나가.",
      "The bandit's ears go red. …Three months. Left when the food did. Our captain did twenty years. Sings the old patrol song when he's drunk. Pours a drink for anyone who knows it. …Go. Just go."),
     "let_pass", fx=[flag("captain_was_guard")])
line("bandit_toll", "greet", "sack", ["class:rogue|background:criminal|background:urchin"],
     ("자루 셋 중에 하나가 가볍네. 두목이 세 보면 누가 맞을까?", "One of those three sacks is light. When the captain counts it, who takes the beating?"),
     ("(자루 옆에 섰던 산적이 자루를 든다. 얼굴이 굳는다.) …언제부터 이랬지. (목소리를 낮춘다) 너희는 여기 안 왔어. 나는 자루를 안 들어 봤고.",
      "(The bandit beside the sacks lifts one. His face stiffens.) …Since when? (He lowers his voice.) You were never here. And I never picked this up."),
     "let_pass", check=("investigation", 12), fail="angry")
line("greyear_hollow", "greet", "spores", ["class:druid|class:ranger|prof:nature"],
     ("그 항아리, 종균이죠? 흙을 말리면 안 돼요. 그늘에 두고 물을 하루 두 번.", "That jar is spawn, isn't it? Don't let the soil dry. Shade, and water twice a day."),
     ("(니브가 항아리를 품에 당긴다. 그러다 천천히 도로 내려놓는다.) …할매의 할매 버섯이다. 굴에서 이거 하나 들고 뛰었다. 저녁이 쫓아왔다. 해가 안 지는 저녁. (당신 손의 흙을 본다) 너, 키만 큰 게 아니구나.",
      "(Niv pulls the jar close. Then, slowly, she sets it back down.) …My gran's gran's mushrooms. It's all I carried out of the warren. The evening came after us. The one that never ends. (She looks at the dirt on your hands.) You're not just tall."),
     "greet", fx=[flag("greyear_story_heard")])
line("greyear_hollow", "refuse", "deed", ["background:noble|background:sage|background:acolyte"],
     ("문서로 써 줄게요. 빈 농가를 서른 해 빌린다고. 그런 법이 옛 골짜기에 있어요.", "I'll put it in writing. A thirty-year lease on an empty farm. The old vale had a law for it."),
     ("(니브가 종이를 거꾸로 든다. 냄새를 맡는다. 한 귀퉁이를 씹어 본다.) …글씨는 모른다. 그런데 이거 쓰는 동안 네 손이 안 떨렸다. 키 큰 것들은 거짓말을 쓸 때 손을 떤다.",
      "(Niv holds the paper upside down. Smells it. Chews one corner.) …I can't read. But your hand didn't shake while you wrote. Tall ones shake when they write lies."),
     "resettle", check=("history", 12), fail="fight")
line("recruit_tis", "greet", "trade", ["class:bard|background:entertainer|background:charlatan"],
     ("마지막 음을 반 박자 끌었네. 좋은 손님은 거기서 지갑을 열지.", "You held that last note half a beat. That's where a good customer opens the purse."),
     ("(티스의 웃음이 멎는다. 그러다 진짜 웃음이 나온다. 조금 못생긴 웃음이다.) …동업자네. 어디서 배웠어? 아니, 말하지 마. 나도 안 할 거니까.",
      "(Tis's smile stops. Then a real one comes out, a slightly uglier one.) …You're in the trade. Where'd you learn? No, don't tell me. I'm not telling you either."),
     "caught")
line("recruit_tis", "greet", "stash", ["background:urchin|class:rogue"],
     ("점괘 판 밑에 동전 숨겼지? 나도 거기 숨겼어.", "The coins are under the fortune board, right? That's where I hid mine."),
     ("(티스가 판 위에 팔꿈치를 올린다. 너무 자연스럽게.) 무슨 소리야. …몇 살 때?", "(Tis rests an elbow on the board. Far too naturally.) No idea what you mean. …How old were you?"),
     "caught")
line("vartan_recruiter", "greet", "chains", ["species:half_orc|species:tiefling|species:drow|species:dwarf"],
     ("상관없다는 말, 나도 여러 번 들어 봤소. 그다음엔 늘 사슬이 나오더군.", "'We don't mind what you are.' I've heard it often. The chains always come next."),
     ("(브렉이 허리춤의 고리를 손으로 덮는다. 고리가 열두 개다.) …머릿수당이오. 내 머리도 세고 있소. 올해는 광산이 아니라 서쪽으로 보낸다더군. 나는 안 물었소.",
      "(Brek covers the rings at his belt with one hand. There are twelve.) …They pay by the head. They count mine too. This year they're sending them west, not to the mine. I didn't ask."),
     "greet", fx=[flag("vartan_recruiter_met"), ])

# ---------- 1막 끝: 헌납의 밤 ----------

line("tithe_night", "decide", "names", ["class:paladin|class:cleric|background:noble"],
     ("셈을 하셨다니 묻겠소. 저 줄에 선 사람 이름을 하나라도 대 보시오.", "You've done the sums, so tell me. Name one person in that line."),
     ("(오드릭이 입을 연다. 닫는다. 줄 끝에서 한 여자가 제 이름을 말한다. 그 옆 사람도 말한다. 이름이 줄을 따라 천천히 온다. 영주는 끝까지 듣는다.)",
      "(Odric opens his mouth. Closes it. At the end of the line a woman says her own name. Then the man beside her. The names come slowly down the line. The lord listens to every one.)"),
     "stand_down", check=("religion", 14), fail="help")
line("tithe_night", "decide", "signed", ["class:warlock"],
     ("나도 서명한 적 있어요. 적힌 값이 다인 계약은 없더군요. 뒷면은 읽어 봤어요?", "I've signed one too. The written price is never the whole of it. Did you read the back?"),
     ("(오드릭의 눈이 서고 창으로 간다.) …뒷면. '저녁이 땅을 비켜 가는 해마다 하나씩 더한다.' 내년은 열하나. 그다음은 열둘. (그가 줄을 다시 센다. 처음 보는 사람처럼.)",
      "(Odric's eyes go to the archive window.) …The back. 'One more for every year the evening passes by.' Eleven next year. Then twelve. (He counts the line again, as if seeing it for the first time.)"),
     "decide", fx=[flag("odric_doubts")])
line("tithe_night", "decide", "sum", ["odric_doubts"],
     ("[역사] 그럼 셈이 틀린 거요. 마흔 해 뒤엔 이 땅에 보낼 사람이 없소.", "[History] Then the sum is wrong. In forty years there'll be no one left here to send."),
     ("(그가 손가락으로 허공에 적는다. 지운다. 다시 적는다.) …마흔한 해. 내 딸이 예순넷이 되는 해요.",
      "(He writes in the air with a finger. Rubs it out. Writes it again.) …Forty-one years. My daughter would be sixty-four."),
     "stand_down", check=("history", 12), fail="help")

# ---------- 2막: 언덕길·들판 ----------

line("marok_camp", "greet", "wind", ["class:ranger|background:outlander|prof:survival"],
     ("천막 입구를 다 동쪽으로 냈네요. 잠깐 자다가도 보이게.", "Every tent opens east. So you can see it even half asleep."),
     ("(마로크가 처음으로 당신 얼굴을 제대로 본다.) 스무 해 버릇이다. 젊은 놈들은 바람 때문인 줄 안다. (발치의 화살통을 민다) 눈이 좋은 놈한테 주려고 남겨 둔 거다.",
      "(For the first time, Marok really looks at your face.) Twenty years' habit. The young ones think it's the wind. (He nudges a quiver over with his foot.) Been saving that for someone with eyes."),
     "greet", fx=[{"type": "give_item", "item": "arrow_of_fire", "count": 4}])
line("marok_camp", "greet", "muster", ["class:fighter|class:paladin|background:soldier"],
     ("단장. 신고합니다.", "Commander. Reporting."),
     ("(천막 밖 기사 하나가 저도 모르게 발뒤꿈치를 붙인다. 마로크가 콧숨을 내쉰다.) 쉬어. …그 말 들은 지 오래됐군. 여기 놈들은 이제 신고도 안 해. 다들 죽을 날만 세니까.",
      "(Outside the tent, a knight's heels come together before he can stop them. Marok breathes out through his nose.) At ease. …Been a while since I heard that. Nobody here reports in anymore. They're all just counting down."),
     "greet")
line("marok_camp", "vengeance", "rite", ["class:cleric|class:paladin|class:druid|background:acolyte"],
     ("그녀의 이름을 여기서 부르게 해 주십시오. 그다음에 저를 베셔도 됩니다.", "Let me speak her name here. You may cut me down after."),
     ("(당신이 이름을 부른다. 세 번. 재망토 기사들이 세 번째에 같이 부른다. 마로크의 손이 칼자루에서 미끄러진다.)",
      "(You speak the name. Three times. On the third the Ashcloak knights say it with you. Marok's hand slips from his hilt.)"),
     "forgave", check=("religion", 14), fail="fight")
line("abbess_serei", "greet", "prayer", ["class:cleric|background:acolyte|prof:religion"],
     ("종을 닦던 손이라면 저녁 기도의 마지막 구절도 아시겠네요.", "If you polished the bell, you must know the last line of the evening prayer."),
     ("올루네여, 오늘의 문을… (입술이 멎는다. 웃음은 그대로인데 눈이 흔들린다.) …이상하네요. 스무 해를 외웠는데. (작게) 마지막 말이 뭐였죠?",
      "Olune, close today's… (Her lips stop. The smile stays, but her eyes waver.) …How strange. I said it for twenty years. (Quietly) What was the last word?"),
     "greet", fx=[flag("serei_forgot_prayer")])
line("abbess_serei", "shelter", "breath", ["serei_forgot_prayer"],
     ("[종교] '닫아 주소서.' 마지막 말은 그거예요. 문을 연 채로 두면 아무도 못 쉬어요.", "[Religion] 'Close the door.' That's the last word. No one can rest with the door left open."),
     ("(세레이가 그 말을 입속에서 굴린다. 촛대가 기운다. 촛농이 손등에 떨어지는데 모른다.) 닫아 주소서. …그래요. 그거였어요. 나는 열어만 두고 있었네요.",
      "(Serei turns the words over in her mouth. The candlestick tilts. Wax drips on her hand and she doesn't notice.) Close the door. …Yes. That was it. All I ever did was hold it open."),
     "freed_peace", check=("religion", 13), fail="refuse")
line("abbess_serei", "shelter", "monk", ["class:monk"],
     ("숨이 들어가기만 하고 안 나오네요. 이건 쉬는 게 아니에요. 참는 거예요.", "The breath goes in and doesn't come out. This isn't rest. It's holding on."),
     ("(세레이가 맨 앞줄 노인의 입가에 손을 대 본다. 한참. 손을 뗀다.) …따뜻하지 않아요. 예전엔 따뜻했는데.",
      "(Serei holds a hand to the lips of an old man in the front row. A long time. She takes it away.) …It isn't warm. It used to be warm."),
     "shelter", fx=[{"type": "set_flag", "flag": "shelter_fading"}])

# ---------- 2막: 다섯 지역 ----------

line("gw_mother", "why", "taste", ["class:druid|class:ranger|class:warlock"],
     ("뿌리 끝이 하얗게 말랐네. 배부른 게 아니라 굶고 있잖아.", "Your root-tips are white and dry. You're not full. You're starving."),
     ("갓이 숨을 멈춘다. 「…너는 읽을 줄 아는구나. 꿈은 배가 차지 않아. 아무리 먹어도.」", "The cap stops breathing. 'You can read me. Dreams don't fill you. However many you eat.'"),
     "three", fx=[flag("gw_dreams_running_out")])
line("lm_salome", "debt", "seal", ["class:rogue|background:guild_crafter|background:criminal"],
     ("「그 저울, 검인이 열다섯 해째 없군요. 검인 없는 저울로 단 빚은 반이 원칙입니다.」", "'That scale has had no inspection seal for fifteen years. Debt weighed on an unsealed scale is owed at half. That's the rule.'"),
     ("살로메가 저울대 밑을 엄지로 쓸어 본다. 매끈하다. 「…조합 규약 아홉째 줄. 그걸 읽은 사람이 아직 있군요.」",
      "Salome runs a thumb under the beam. It's smooth. 'Ninth line of the guild bylaws. So somebody still reads them.'"),
     "half", check=("investigation", 13), fail="nohalf")
line("lm_salome", "greet", "patron", ["class:warlock"],
     ("「숨으로 셈하시는 분은 처음이 아닙니다. 제 쪽은 이자를 꿈으로 받더군요.」", "'You're not the first I've met who counts in breaths. Mine takes the interest in dreams.'"),
     ("바늘이 한 눈금 흔들린다. 「그쪽 조건이 낫군요.」 농담이 아닌 것 같다. 「계약을 아는 분이면 이것도 아시겠지요. 끝나는 날이 안 적힌 계약은 누구에게 좋은지.」",
      "The needle shivers one notch. 'Better terms than mine.' She doesn't seem to be joking. 'If you know contracts, you know this one too. Who profits when no end date is written.'"),
     "greet")
line("nh_harun", "greet", "own_light", ["class:sorcerer|species:astran|class:paladin"],
     ("(손바닥에 작은 빛을 켠다. 뜨겁지 않은 빛이다) 「빛은 태우지 않고도 비춥니다. 보세요. 여기 손을 올려 보세요.」",
      "(Light a small glow in your palm. It isn't hot.) 'Light can shine without burning. Look. Put your hand here.'"),
     ("하룬이 손을 올린다. 데지 않는다. 그는 제 손바닥을 뒤집어 보고, 돌판에 탄 손자국 스물둘을 본다. 「…안 뜨거울 수도 있었군요.」",
      "Harun puts his hand on it. It doesn't burn. He turns his palm over, then looks at the twenty-two hands scorched into the slab. 'So it could have been cool.'"),
     "yield", check=("arcana", 14), fail="rage")
line("nh_harun", "count", "counting", ["class:monk|background:haunted"],
     ("「숫자를 세면 더 못 잡니다. 저도 해 봤습니다. 이름으로 세십시오.」", "'Counting keeps you awake. I've tried it. Count by name.'"),
     ("하룬의 입이 움직인다. 소리는 나지 않는다. 열일곱에서 멈춘다. 「…다섯은 모르겠어요. 물어본 적이 없어요. 아이들이었는데.」",
      "Harun's mouth moves without a sound. It stops at seventeen. 'Five I don't know. I never asked. They were children.'"),
     "supper")
line("nh_hesta", "greet", "strap", ["background:guild_crafter|background:village_champion|species:gnome"],
     ("「끈이 모자라면 두 가닥을 엇갈려 꿰세요. 하나로도 버팁니다.」", "'If you're short on strap, cross two strands. One length will hold.'"),
     ("헤스타가 그대로 해 본다. 버틴다. 「…욜도 이렇게 했어요. 아, 이름을 말 안 했네요. 욜이에요. 욜 하른.」", "Hesta tries it. It holds. 'Yol did it this way too. Oh, I never told you the name. It's Yol. Yol Harn.'"),
     "down")
line("sw_ain", "years", "chart", ["class:wizard|background:sage|species:astran"],
     ("「별판이 열다섯 해 앞을 기준으로 틀어져 있습니다. 당신 계산은 맞았어요. 하늘이 틀렸습니다.」", "'Your chart is off by exactly fifteen years of sky. Your sums were right. The sky was wrong.'"),
     ("아인이 별판을 손끝으로 더듬는다. 한 칸, 한 칸. 「…맞았다고요.」 어깨가 내려간다. 스무 해 만에. 「나는 내가 틀려서 다들 죽은 줄 알았어요.」",
      "Ain traces the chart with a fingertip, notch by notch. 'Right,' and the shoulders come down for the first time in twenty years. 'I thought they all died because I got it wrong.'"),
     "crew", fx=[{"type": "xp", "add": 60}])
line("lg_bask", "terms", "relief", ["class:fighter|class:paladin|background:soldier"],
     ("「교대 신고. 인원 여섯, 이상 없음. 밤번 인수합니다.」", "'Relief reporting. Six prisoners, nothing to note. I'll take the night watch.'"),
     ("바스크가 일어선다. 저도 모르게. 열쇠 꾸러미를 반쯤 내밀다가 멈춘다. 「…스무 해를 기다린 말이군. 그 말을 할 사람이 안 와서 여기까지 왔다.」 꾸러미가 책상 위에 놓인다.",
      "Bask stands up before he knows it. The key ring is halfway across the desk when he stops. 'I waited twenty years to hear that. Nobody came to say it, and so here we are.' The keys come to rest on the desk."),
     "turn", check=("performance", 15), fail="fight")
line("lg_roen", "greet", "ink", ["class:wizard|class:bard|background:sage"],
     ("「서른 줄이면 종이 석 장. 잉크는 반 병. 나머지 반은 어디에 쓰셨습니까?」", "'Thirty lines is three sheets and half a bottle of ink. Where did the other half go?'"),
     ("판사가 처음으로 고개를 든다. 「…편지요. 부치지 못할 것들. 왕에게 여섯 통.」 서랍을 연다. 「판결은 공문이고, 이건 사문이오. 읽으려거든 읽으시오.」",
      "The judge looks up for the first time. 'Letters. The kind you can't send. Six of them, to the king.' He opens a drawer. 'The ruling is public. These are private. Read them if you like.'"),
     "trial", fx=[flag("tl_roen_letters"), {"type": "xp", "add": 60}])
line("db_oda", "greet", "hero", ["background:village_champion|background:haunted|class:bard"],
     ("「저도 마을에서 고맙다는 말을 많이 들었습니다. 듣기 싫은 고맙다는 말도 있더군요.」", "'I've been thanked by a village too. Some thanks are hard to hear.'"),
     ("오다의 손이 멎는다. 「…네. 해마다 그날이면 빵을 가져와요. 문 앞에. 열다섯 접시째예요. 먹은 적은 없어요.」", "Oda's hands go still. 'Yes. Every year on that day they leave bread at my door. Fifteen plates now. I've never eaten one.'"),
     "hands")
line("db_hagen", "greet", "last_note", ["class:bard|background:entertainer|prof:performance"],
     ("(종소리를 입으로 받는다. 한 음 낮게, 길게. 끝나는 소리로)", "(Answer the bell with your voice. One note lower, and long. The sound of an ending)"),
     ("노인의 손이 그 음을 따라 내려온다. 종장이는 안다. 이건 멎는 소리다. 추가 저 혼자 한 번 흔들리고, 벽에 닿지 않는다.",
      "The old man's hands follow the note down. A bell-founder knows. This is how a bell stops. The clapper swings once by itself and doesn't touch the wall."),
     "peace", check=("performance", 13), fail="rage")
line("db_hagen", "pull", "hold", ["class:barbarian|class:monk|species:half_orc|species:dragonborn"],
     ("(추를 두 팔로 안아 버틴다)", "(Wrap both arms around the clapper and hold)"),
     ("쇠가 가슴을 민다. 버틴다. 한 번. 두 번. 세 번째에는 밀지 않는다. 물이 고인 구덩이가 조용해진다. 열다섯 해 만이다. 노인이 당신 어깨를 두드린다. 일 잘하는 사람한테 하듯이.",
      "Iron shoves at your chest. You hold. Once. Twice. The third time it doesn't push. The pit goes quiet for the first time in fifteen years. The old man pats your shoulder, the way you would a good worker."),
     "peace", check=("athletics", 15), fail="rage")

# ---------- 3막 ----------

line("calledan_inn_orel", "greet", "ash", ["class:rogue|background:criminal|prof:perception"],
     ("문지방에 재를 뿌려 뒀네요. 누가 밤에 나가는지 보려고.", "There's ash on the doorsills. To see who goes out at night."),
     ("(오렐의 손이 멎는다. 잠깐.) …벌레가 들어서요. (빗자루를 가져온다. 쓸지는 않는다.) 원장님께는 벌레가 없다고 말씀드리겠습니다. 오늘 밤은요.",
      "(Orel's hands stop. Only for a moment.) …For the insects. (He fetches a broom. He doesn't use it.) I'll tell the abbess there were no insects. Tonight, at least."),
     "greet", fx=[flag("orel_watching")])
line("olune_last", "why", "seed", ["class:druid|class:ranger|class:monk"],
     ("씨앗도 저물어야 싹이 나요. 문을 닫는 건 끝내는 게 아니에요.", "A seed has to go dark before it sprouts. Closing the door isn't ending it."),
     ("(여신이 당신 손을 본다. 흙 묻은 손톱을.) 그래. 너는 아는구나. 닫는 손이 있어야 여는 손도 있지. 그걸 왕에게 말해 주렴. 나한테서 들었다고 하지 말고.",
      "(The goddess looks at your hands, at the dirt under the nails.) Yes. You know. There can't be a hand that opens without one that closes. Tell the king that. Don't say you heard it from me."),
     "voice", fx=[flag("olune_seed_told")])


# ---------- 써 넣기 ----------

def load(did):
    with open(os.path.join(DLG, did + ".json"), encoding="utf-8") as f:
        return json.load(f)


def dump(d):
    """지금 파일들처럼: 노드·선택지는 한 줄에 하나"""
    J = lambda x: json.dumps(x, ensure_ascii=False)
    out = ["{"]
    keys = [k for k in d if k != "nodes"]
    head = [k for k in keys if k != "source"]
    for k in head:
        out.append("  %s: %s," % (J(k), J(d[k])))
    out.append('  "nodes": [')
    for i, n in enumerate(d["nodes"]):
        opts = n.get("options")
        rest = {k: v for k, v in n.items() if k != "options"}
        s = "    " + J(rest)
        if opts:
            s = s[:-1] + ', "options": [\n      ' + ",\n      ".join(J(o) for o in opts) + "\n    ]}"
        out.append(s + ("," if i < len(d["nodes"]) - 1 else ""))
    out.append("  ],")
    out.append('  "source": %s' % J(d.get("source", "original")))
    return "\n".join(out) + "\n}\n"


def ours(o):
    return str(o.get("goto", "")).startswith("tl_") or str(o.get("success", "")).startswith("tl_")


def main():
    if "--count" in sys.argv:
        c = collections.Counter(k for l in LINES for r in l["req"] for k in r.lstrip("!").split("|"))
        for k, n in sorted(c.items()):
            print("%-28s %d" % (k, n))
        print("모두 %d마디, 대화 %d개" % (len(LINES), len({l["did"] for l in LINES})))
        return
    by = collections.defaultdict(list)
    for l in LINES:
        by[l["did"]].append(l)
    for did, ls in by.items():
        d = load(did)
        d["nodes"] = [n for n in d["nodes"] if not n["id"].startswith("tl_")]
        for n in d["nodes"]:
            if n.get("options"):
                n["options"] = [o for o in n["options"] if not ours(o)]
        ids = {n["id"]: n for n in d["nodes"]}
        for l in ls:
            seen = "%s_said" % l["key"]
            o = {"text": T(*l["say"]), "requires": l["req"] + ["!" + seen]}
            if l["check"]:
                sk, dc = l["check"]
                assert l["fail"] in ids, (did, l["fail"])
                o.update({"check": {"ability": AB[sk], "skill": sk, "dc": dc}, "success": l["key"], "fail": l["fail"]})
            else:
                o["goto"] = l["key"]
            assert l["node"] in ids, (did, l["node"])
            ids[l["node"]]["options"].append(o)
            node = {"id": l["key"], "text": T(*l["reply"]), "effects": [flag(seen)] + l["fx"]}
            if l["opt_fx"]:
                node["options"] = l["opt_fx"]
            elif l["to"]:
                assert l["to"] in ids, (did, l["to"])
                node["options"] = [{"text": T("…", "…"), "goto": l["to"]}]
            else:
                node["end"] = True
            d["nodes"].append(node)
            d["nodes"].extend(l["more"])
        with open(os.path.join(DLG, did + ".json"), "w", encoding="utf-8") as f:
            f.write(dump(d))
    print("말 %d마디를 대화 %d개에 달았다" % (len(LINES), len(by)))


if __name__ == "__main__":
    main()

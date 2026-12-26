#!/usr/bin/env python3
"""새 지역 여섯의 도착 장면(data/cutscenes/<지역>_arrive.json) 굽기 — 2026-12-25 연출 검토. 처음 들어설 때 한 번.
  python3 tools/maps/region_arrivals.py
한 장면 = 어두운 데서 열림 → 이곳만의 규칙이 보이는 자리 → 이름 → 파티로. 우두머리는 미리 보여 주지 않는다."""
import json

T = lambda ko, en: {"ko": ko, "en": en}


def arrive(name, title, sub, start, looks, light=None, sfx=None):
    first = {"cam": start, "zoom": 1.0, "cut": True, "fade": 1, "fade_sec": 0.0, "wait": 0.3}
    if sfx:
        first["sfx"] = sfx
    steps = [first]
    for i, (cam, sec, text) in enumerate(looks):
        s = {"cam": cam, "zoom": 1.0 if i == 0 else 0.5, "sec": sec, "text": text}
        if i == 0:
            s.update({"fade": 0, "fade_sec": 1.2})
        steps.append(s)
    last = {"cam": looks[-1][0], "zoom": 0.5, "sec": 2.6, "title": title, "sub": sub}
    if light:
        last.update({"light": light, "light_sec": 1.5})
    steps += [last, {"cam": "party", "zoom": 1.0, "sec": 1.6}]
    d = {"schema": "cutscene_v1", "id": name + "_arrive", "map": name, "on": {"arrive": True}, "steps": steps, "source": "original"}
    import os
    if os.path.exists("data/cutscenes/%s_arrive.json" % name):  # JSON이 원본(나중에 고친 글이 사라지지 않게 — 2026-12-26)
        return
    with open("data/cutscenes/%s_arrive.json" % name, "w") as f:
        json.dump(d, f, ensure_ascii=False, indent=1)
        f.write("\n")


arrive("drowned_bells", T("종골", "Bellhollow"), T("물 밑에서도 종은 때를 안다", "Even Under Water, a Bell Knows the Hour"), [80, 61], [
    ([76, 60], 3.0, T("길이 물속으로 들어간다. 지붕 몇 개가 물 위에 떠 있는 것처럼 보인다.", "The road walks into the water. A few roofs seem to float on it.")),
    ([48, 66], 3.6, T("바람이 없는데 종이 운다. 물 밑에서.", "There is no wind, and a bell is ringing. Under the water.")),
    ([59, 30], 3.6, T("골짜기 끝에 둑이 서 있다. 누군가 수문을 닫았고, 아무도 다시 열지 않았다.", "A dam stands at the head of the hollow. Someone shut the gates, and no one has opened them since."))], sfx="far_bell")
arrive("noonhold", T("한낮 수도원", "Noonhold"), T("그림자가 허락되지 않는 곳", "Where No Shadow Is Allowed"), [40, 88], [
    ([40, 86], 3.0, T("계단이 천 개. 난간마다 누가 이름을 새겨 놓았다. 중간부터는 이름이 없다.", "A thousand steps. Names are carved along the rail. Halfway up, the names stop.")),
    ([39, 72], 3.4, T("처마 밑에 순례자들이 앉아 있다. 다들 그늘 쪽 자리를 두고 다툰다.", "Pilgrims sit beneath the eaves. They quarrel over the places in the shade.")),
    ([39, 46], 3.8, T("위에서 거울 하나가 돌아간다. 빛이 벽을 훑고 지나간다.", "Above, a mirror turns. Light sweeps across the wall."))],
    light={"exposure": 1.15, "tint": [1.12, 1.06, 0.92]})
arrive("greyear_warren", T("회색귀 옛 굴", "The Old Greyear Warren"), T("숨 쉬는 것은 우리만이 아니다", "We Are Not the Only Ones Breathing"), [48, 21], [
    ([45, 21], 3.0, T("굴 어귀에 작은 발자국이 수백 개. 모두 나가는 쪽이다.", "Hundreds of small footprints at the mouth of the burrow. All of them leaving.")),
    ([34, 20], 3.8, T("숲 바닥의 버섯이 천천히 부풀었다가 꺼진다. 모두 같은 박자로.", "The mushrooms on the forest floor swell, slowly, and sink. All of them in time."))])
arrive("lent_market", T("하루장터", "The Lent Market"), T("값은 하루부터", "Prices Start at One Day"), [42, 4], [
    ([42, 14], 3.0, T("평원은 내내 조용했다. 여기는 시끄럽다. 사람 사는 소리다.", "The plain was silent the whole way. Here it is loud. The sound of people living.")),
    ([38, 34], 3.8, T("기둥마다 모래등이 걸려 있다. 모래가 떨어지는 동안만 등이 켜진다.", "A sand-lamp hangs on every post. Each burns only while its sand is falling.")),
    ([52, 53], 3.2, T("등 꺼진 골목에서는 사람들이 물속처럼 걷는다.", "In the unlit alley, people walk as if through water."))])
arrive("starwreck", T("별배 무덤", "The Starwreck"), T("마지막 한 시간이 끝나지 않는다", "The Last Hour Will Not End"), [30, 44], [
    ([33, 43], 3.0, T("벼랑이 갈라져 있다. 번개 자국이 아니다. 무언가 위에서 떨어졌다.", "The cliff is split. Lightning did not do this. Something fell.")),
    ([35, 29], 4.0, T("배다. 물 한 방울 없는 벼랑 위에.", "A ship. On a cliff without a drop of water.")),
    ([35, 20], 3.4, T("갑판에 불이 켜져 있고, 누가 구령을 부른다. 잠시 뒤 같은 구령을 또 부른다.", "There are lights on the deck, and someone calling orders. A moment later they call the same orders again."))])
arrive("lightless_gaol", T("빛 없는 옥", "The Lightless Gaol"), T("등불을 든 쪽이 간수다", "Whoever Holds the Lamp Is the Warden"), [10, 43], [
    ([10, 43], 3.2, T("우물 바닥은 말라 있다. 벽에 손톱으로 그은 줄이 스무 개.", "The bottom of the well is dry. Twenty lines are scratched into the wall, with a fingernail.")),
    ([20, 38], 3.8, T("저 앞에서 등불 하나가 흔들리며 지나간다. 등불 밖에는 아무것도 보이지 않는다.", "Ahead, a single lamp swings past. Outside its light there is nothing at all."))],
    light={"exposure": 0.86, "tint": [0.86, 0.94, 1.1]})
arrive("charcoal_wood", T("숯굽는 숲", "Charcoal Wood"), T("추운 쪽이 불을 피운다", "The Cold Ones Tend the Fire"), [30, 48], [
    ([29, 46], 3.0, T("나무 타는 냄새가 난다. 숲은 타고 있지 않다.", "You smell burning wood. The forest isn't on fire.")),
    ([28, 29], 3.8, T("흙무더기 넷이 숨을 쉰다. 하나는 희게, 하나는 누렇게, 하나는 푸르게. 하나는 숨을 쉬지 않는다.", "Four mounds of earth are breathing. One breathes white, one yellow, one blue. One isn't breathing at all.")),
    ([18, 16], 3.2, T("울타리 너머에서 투구 쓴 자가 숯 자루를 센다. 조심스럽게, 달걀을 세듯이.", "Beyond the stakes, someone in a helmet is counting sacks of charcoal, as carefully as if they were eggs."))])
arrive("frozen_ford", T("얼어붙은 여울", "The Frozen Ford"), T("새벽이 오기 한 시각 전", "One Hour Before Dawn"), [31, 55], [
    ([31, 52], 3.0, T("눈송이가 떨어지다 말고 떠 있다. 손으로 밀면 밀린다.", "The snowflakes have stopped halfway down. Push one with your finger and it moves.")),
    ([33, 34], 3.8, T("강이 통째로 얼었다. 그 가운데에 나룻배가 한 척. 뱃사공이 손을 흔든다. 계속, 흔든다.", "The whole river is frozen. There's a ferry in the middle of it, and a ferryman, waving. He never stops. He never moves.")),
    ([38, 18], 3.4, T("건너편 둑에 언덕이 하나 앉아 있다. 언덕이 숨을 쉰다.", "On the far bank there sits a hill. The hill is breathing."))])
arrive("giant_stair", T("거인의 돌계단", "The Giant's Stair"), T("해까지 사천백 년", "Four Thousand Years from the Sun"), [30, 74], [
    ([30, 66], 3.2, T("계단이다. 한 단이 집채만 하다. 그 옆구리에 누가 사람이 디딜 만한 계단을 따로 파 놓았다.", "It's a stair, and every step is as tall as a house. Someone has cut smaller steps into the side, just the right size for people.")),
    ([30, 40], 3.4, T("위로 갈수록 돌빛이 새것이다. 망치 소리가 난다. 한 번, 그리고 먼지를 부는 숨 한 번.", "The stone gets newer the higher you look. You can hear a hammer. One tap, then one breath to blow away the dust.")),
    ([30, 18], 3.8, T("계단은 멈춘 해를 향해 똑바로 올라가다가, 세 단이 모자란 자리에서 끊겨 있다.", "It climbs straight toward the stopped sun. Then it breaks off, three steps short of the top."))])
arrive("name_library", T("이름의 서고", "The Library of Names"), T("번호표를 뽑아 주십시오", "Please Take a Number"), [23, 37], [
    ([23, 36], 3.0, T("왕립 서고 아래에 서고가 하나 더 있다. 책장 넘기는 소리와 동전 세는 소리가 난다.", "Beneath the Royal Archive there's another library. You can hear pages turning, and someone counting coins.")),
    ([23, 23], 3.4, T("쇠로 된 사서가 발소리도 없이 책을 꽂는다. 벽에 글이 붙어 있다. 정숙.", "An iron librarian is shelving books without a sound. There's a sign on the wall. Silence.")),
    ([6, 24], 3.8, T("긴 의자마다 사람들이 앉아 있다. 이름을 부르면 일어날 텐데, 아무도 부르지 않는다. 부를 이름이 없다.", "People are sitting on every bench. They'd get up if someone called their names. But no one can. They don't have any."))])
arrive("memory_arena", T("기억의 투기장", "The Arena of Memory"), T("왕이 이긴 싸움들 — 여덟 장", "The Victories of the King, in Eight Pages"), [26, 43], [
    ([26, 40], 3.0, T("발밑에서 글자가 바스락거린다. 문장 하나를 지나자 모래가 된다.", "Letters crackle under your feet. One sentence further on, they turn into sand.")),
    ([26, 26], 3.4, T("투기장이다. 관중석이 꽉 찼는데 아무도 소리를 내지 않는다. 소리는 아직 안 적혔다.", "It's an arena. Every seat is taken, and no one makes a sound. The sound hasn't been written yet.")),
    ([26, 12], 3.6, T("높은 자리에서 젊은 왕이 손을 든다. 이 책에서 그는 한 번도 지지 않는다.", "High above, a young king raises his hand. In this book, he never loses."))])

#!/usr/bin/env python3
"""바르탄, 먹힌 뒤(기획서 7-2 ⑤) — 1막 바르탄(data/maps/vartan_march.json)의 지형·집을 그대로 두고 사람·빛·물건만 바꾼 두 번째 상태를 굽는다.
  python3 tools/story/vartan_swallowed.py  →  data/maps/vartan_swallowed.json (손으로 고치지 않는다 — 1막 지도를 고치면 다시 돌린다)
뒤에 godot --headless --path . -s res://tools/bake_terrain.gd -- --map=vartan_swallowed. 대화·퀘스트·들머리는 tools/story/patches/w10_vartan.py.
"""
import json
import os

os.chdir(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
T = lambda ko, en: {"ko": ko, "en": en}
m = json.load(open("data/maps/vartan_march.json", encoding="utf-8"))
m.update(id="vartan_swallowed", name=T("바르탄, 먹힌 뒤", "Vartan, After"), area_level=8, world_rect=[29, 0, 131, 140],
         note_ko="다섯째 종 뒤 경계가 삼킨 바르탄(기획서 7-2 ⑤) — tools/story/vartan_swallowed.py가 vartan_march에서 굽는다. 1막의 선택(보냄·살림·미룸)에 따라 굳어 있는 사람이 다르다. 전투 둘: 헌납 집결지의 사냥개, 장원 홀의 호박 망령(등불을 켜거나 등을 들고 들어가면 싸우지 않는다).")
for k in ("private_zones", "flag_effects", "collapses", "traps", "zone_rewards", "discoveries", "examines"):
    m.pop(k, None)

# ── 땅: 경계의 장막은 이제 서쪽(장원 너머)에 선다 ──
m["layers"] += [
    {"type": "flags", "note_ko": "지나간 경계의 장막 — 서쪽 끝(지나갈 수 없다)", "points": [[29, 1], [32, 1], [32, 138], [29, 138]], "flags": ["impassable"]},
    {"type": "light", "note_ko": "장원 본채 그늘 — 망령이 움직이는 곳. 홀의 등을 켜면 굳는다", "points": [[56, 21], [81, 21], [81, 38], [56, 38]], "light": "dim"}]
m["art"]["moods"] = [{"exposure": 1.0, "tint": [1.3, 1.0, 0.66], "shadow": [1.06, 0.82, 0.8]}]
m["art"]["music"] = {"explore": "border"}
m["art"]["air"] = {"motes": [["dust", 2.6]], "density": 0.9, "haze": 0.1, "mist_col": [0.86, 0.68, 0.4]}
m["art"]["stories"] = [{"scene": "last_stand", "at": [134, 60]}, {"scene": "wayside_grave", "at": [46, 118]}]
m["movers"] = [x for x in m["movers"] if not x["id"].startswith("border_")] + [
    {"id": "border_%d" % i, "kind": "custom", "file": "march_mesh", "fn": "curtain", "cell": [31.5, 6.5 + 14 * i], "y": 0.0, "len": 14, "h": 13.0, "fold": 1.5, "streak": 0.35, "flip": True} for i in range(10)]
m["light_sources"] = [x for x in m["light_sources"] if x["id"].startswith(("gallery", "tithe"))] + [
    {"id": "vs_porch_lamp", "cell": [70, 38], "bright": 3, "dim": 2}, {"id": "vs_hall_lamp", "cell": [68, 33], "bright": 6, "dim": 2, "off": True}, {"id": "vs_study_lamp", "cell": [75, 25], "bright": 2, "dim": 2}]
m["zones"] = [z for z in m["zones"] if z["id"] in ("manor", "tithe_gate", "camp", "border", "mine_gallery")]
m["zone_rewards"] = [{"zone": "tithe_gate", "step": "combat_close_major"}, {"zone": "manor", "step": "combat_close_major"}]
m["discoveries"] = [{"zone": "camp", "size": "medium", "name": T("멈춘 캠프", "The Stopped Camp")}, {"zone": "manor", "size": "medium", "name": T("등을 켜 둔 장원", "The Manor with a Lamp Lit")}]
m["flag_effects"] = [{"flag": "vs_lamp_carried", "effects": [{"type": "link", "link": {"light": "vs_porch_lamp", "do": "off"}}, {"type": "link", "link": {"light": "vs_hall_lamp", "do": "on"}}]}]
m["waypoints"] = [{"id": "east_gate", "cell": [96, 94], "name": T("헌납 동문", "The Tithe Gate")}, {"id": "manor_gate", "cell": [68, 56], "name": T("장원 정문", "The Manor Gate")}]
OUT = T("호박 평원으로", "To the Amber Fields")
m["transitions"] = [{"cell": [153, y], "to": "amber_fields", "spawn": "vartan_after_entry", "name": OUT} for y in (91, 92, 93)]

# ── 물건: 문·장치만 남긴다(상자는 1막에서 이미 열렸다) ──
KEEP = {"manor_door", "servant_door", "hall_chandelier", "gate_boulder_n", "gate_wedge_n", "gate_boulder_s", "gate_wedge_s", "tithe_oil_a", "tithe_oil_b", "tithe_oil_c"}
m["objects"] = [o for o in m["objects"] if o["id"] in KEEP] + [
    {"cell": [66, 31], "id": "vs_hall_lever", "material": "metal", "art": "lever.left", "hp": 20, "ac": 19, "lever": {"on": False, "art_off": "lever.left", "art_on": "lever.right", "links": [{"light": "vs_hall_lamp"}]}},
    {"cell": [58, 100], "id": "vs_camp_box", "material": "wood", "hp": 12, "ac": 15, "blocks_movement": True, "art": "chest.closed", "art_open": "chest.open", "loot": {"potion_of_greater_healing": 2, "gold": 60}},
    {"cell": [269, 3], "id": "vs_cradle_box", "material": "wood", "hp": 12, "ac": 15, "blocks_movement": True, "art": "chest.closed", "art_open": "chest.open", "loot": {"gold": 40}}]

# ── 굳은 사람들 ──
SAVED, GIVEN, HOME = "act1_refugees_saved", "act1_refugees_given", "act1_odric_blackmailed"
def fig(id, cell, tunic, hair, pose, facing=(0, 1), when=None, size=1.0, skin="#d8a880"):
    f = {"id": id, "cell": list(cell), "look": {"skin": skin, "hair": hair, "tunic": tunic}, "facing": list(facing), "pose": pose, "size": size}
    if when:
        f["when"] = when
    return f
m["figures"] = [
    fig("vs_guard_0", (65, 48), "#5a4a6a", "#3a2a20", ["walk", 0.12], (0, 1)), fig("vs_guard_1", (73, 52), "#5a4a6a", "#6a4a2a", ["walk", 0.35], (1, 1)),
    fig("vs_guard_2", (70, 60), "#5a4a6a", "#2a2420", ["cast_point", 0.3], (0, 1)),
    fig("vs_steward", (70, 38), "#3a3440", "#c8c4bc", ["idle", 0.0], (0, 1), ["vs_steward_rested"]), fig("vs_cook", (59, 36), "#8a7a60", "#a8a098", ["idle", 0.0], (0, 1)), fig("vs_maid", (65, 40), "#6a5a50", "#7a4a2a", ["walk", 0.12], (0, 1)),
    fig("vs_wraith_0f", (66, 34), "#6a4a20", "#4a3020", ["cast_point", 0.3], (0, 1), ["vs_lamp_carried"]), fig("vs_wraith_1f", (70, 34), "#6a4a20", "#5a3a20", ["walk", 0.2], (0, 1), ["vs_lamp_carried"]),
    fig("vs_wraith_2f", (70, 31), "#6a4a20", "#3a2a20", ["idle", 0.0], (-1, 0), ["vs_lamp_carried"]),
    fig("vs_wraith_3f", (58, 35), "#6a4a20", "#8a8078", ["walk", 0.3], (1, 0), ["vs_lamp_carried"]), fig("vs_wraith_4f", (76, 34), "#6a4a20", "#4a3a30", ["cast_point", 0.2], (-1, 0), ["vs_lamp_carried"])]
CAMP = [(64, 96), (67, 98), (59, 104), (74, 99), (71, 105), (62, 92), (78, 95), (56, 98)]
for i, c in enumerate(CAMP):  # 올해는 아무도 보내지 않았다 → 다들 집에 있었다
    m["figures"].append(fig("vs_home_%d" % i, c, ["#7a6a50", "#6a7a5a", "#8a5a4a"][i % 3], ["#4a3020", "#8a6a40", "#a09890"][i % 3], [["idle", 0.0], ["walk", 0.12], ["cast_point", 0.3]][i % 3], [(0, 1), (1, 0), (-1, 0)][i % 3], [HOME], skin=["#d8a880", "#a87850", "#e0b898"][i % 3]))

# ── 산 것들 ──
def foe(id, cell, mon, when=None):
    s = {"id": id, "cell": list(cell), "monster": mon}
    if when:
        s["when"] = when
    return s
ent = [(147, 91), (147, 92), (146, 91), (146, 92)]
m["spawns"] = [{"id": r, "cell": list(c)} for r, c in zip(("fighter", "rogue", "cleric", "wizard"), ent)] + [{"id": "amber_entry", "cell": [147, 92]},
    foe("vs_hound_0", (108, 90), "dusk_hound"), foe("vs_hound_1", (110, 97), "dusk_hound"), foe("vs_hound_2", (105, 94), "dusk_hound"), foe("vs_wight", (103, 93), "wight"),
    foe("vs_wraith_0", (66, 34), "amber_wraith", ["!vs_lamp_carried"]), foe("vs_wraith_1", (70, 34), "amber_wraith", ["!vs_lamp_carried"]), foe("vs_wraith_2", (70, 31), "amber_wraith", ["!vs_lamp_carried"]),
    foe("vs_wraith_3", (58, 35), "amber_wraith", ["!vs_lamp_carried"]), foe("vs_wraith_4", (76, 34), "amber_wraith", ["!vs_lamp_carried"]), foe("vs_shadow", (72, 26), "deep_shadow"),
    {"id": "emric", "cell": [70, 38], "monster": "commoner", "team": "neutral", "name": T("집사 엠릭", "Emric the Steward"), "dialogue": "vartan_steward", "facing": [0, 1], "faction": "vartan_after", "look": {"skin": "#d8b090", "hair": "#c8c4bc", "tunic": "#3a3440", "weapon": "apprentice_acid_staff"}, "when": ["!vs_steward_rested"]}]

# ── 읽는 것 ──
def ex(id, cell, name, ability, skill, dc, ok, no, when=None, unlock=None):
    e = {"id": id, "cell": list(cell), "ability": ability, "skill": skill, "dc": dc, "name": name, "success": {"text": ok}, "fail": {"text": no}}
    if unlock:
        e["success"]["unlock"] = unlock; e["fail"]["unlock"] = unlock
    if when:
        e["requires"] = when
    return e
PAGE, PAGE_NO = T("마지막 장", "The Last Page"), T("글씨가 떨려 있다. 천천히 읽는다. ", "The writing shakes. You read it slowly. ")
def page(id, when, ko, en):
    return ex(id, (76, 25), PAGE, "int", "investigation", 5, T(ko, en), T(PAGE_NO["ko"] + ko, PAGE_NO["en"] + en), when, ["vartan_last_page"])
def look(id, cell, name, ko, en, when=None, dc=10, no=None):
    return ex(id, cell, name, "wis", "perception", dc, T(ko, en), no or T(ko.split(". ")[0] + ".", en.split(". ")[0] + "."), when)
m["examines"] = [
    page("vs_page_given", [GIVEN], "「11년째: 70명. 경계 멈춤 확인. (그 줄을 그었다) 종이 다섯 번 울리고 왔다. 일흔으로 종 셋을 샀다. (줄이 하나 비어 있다) 레오닉에게 말할 것.」 마지막 줄에만 밑줄이 두 번 그어져 있다.",
         "\"Year 11: 70. Border halt confirmed. (That line is struck out.) The bell rang a fifth time and it came. Seventy, for three bells. (One line is left blank.) Tell Leonic.\" Only the last line is underlined, twice."),
    page("vs_page_home", [HOME, "!" + GIVEN], "「11년째: 0명. (0을 여러 번 덧썼다) 경계가 하루에 석 달 치를 왔다. 캠프에 여덟이 남아 있었다. 이름은 엠릭이 안다. 나는 모른다.」",
         "\"Year 11: 0. (The zero has been written over, several times.) The border came three months in a day. There were eight still in the camp. Emric knows their names. I don't.\""),
    page("vs_page_saved", ["!" + HOME, "!" + GIVEN], "「11년째: 일흔이 걸어서 나갔다. 헌납 없음. 경계가 왔다. 이천이 나갔다. 장원에 여섯이 남았다. 내가 부르면 나올 사람들이었다. (줄 끝에서 펜이 오래 멈춘 자국) 부르지 않고 나왔다.」",
         "\"Year 11: the seventy walked out. No tithe. The border came. Two thousand got out. Six stayed in the manor. They would have come if I had called. (A blot, where the pen rested a long time.) I left without calling.\""),
    look("vs_portrait", (70, 30), T("영주 일가 초상", "The Family Portrait"), "칼로 그은 얼굴 위에 종이가 덧대어져 있다. 누가 서툰 솜씨로 얼굴을 다시 그렸다. 눈이 짝짝이다. 풀이 아직 마르지 않았다.",
         "There's paper pasted over the slashed face. Someone who can't draw has drawn it back in. The eyes don't match. The paste is still wet."),
    look("vs_flame", (64, 31), T("난로 불", "The Hearth"), "불꽃이 서 있다. 손을 대면 따뜻하기는 하다. 장작은 줄지 않는다. 그 위의 주전자는 끓기 직전이다. 앞으로도.",
         "The flames are standing still. They're warm, if you put a hand out. The logs aren't going down. The kettle above is just about to boil. It will go on being."),
    look("vs_guard", (66, 49), T("굳은 경비병", "A Frozen Guard"), "정문 쪽으로 뛰고 있었다. 왼손에 투구, 오른손에 남의 아이 신발 한 짝. 신발 주인은 여기 없다. 나간 모양이다.",
         "Running for the gate. A helmet in one hand; in the other, a single child's shoe that isn't theirs. The shoe's owner isn't here. They must have got out."),
    look("vs_camp_saved", (62, 100), T("빈 캠프", "The Empty Camp"), "천막은 걷다 만 것이 없다. 다 걷었거나 그냥 두었거나다. 우물가에 분필 글씨. '물 맛있었음. 우리 감.' 옆에 다른 글씨로 '고맙'. 거기서 분필이 떨어졌다.",
         "No tent here is half packed. They either struck it or left it. There's chalk by the well: 'Water was good. We're off.' And beside it, in another hand, 'Than'. The chalk ran out there.", ["!" + GIVEN, "!" + HOME]),
    look("vs_camp_given", (62, 100), T("빈 캠프", "The Empty Camp"), "자리가 일흔 개다. 이불은 다 개켜져 있다. 데려가는 사람들이 기다려 준 모양이다. 베개 하나 위에 동전이 놓여 있다. 방세다.",
         "There are seventy places. Every blanket is folded; whoever took them must have waited for that. On one pillow, a coin has been left. It's rent.", [GIVEN]),
    look("vs_camp_home", (65, 97), T("멈춘 저녁", "A Stopped Evening"), "국을 뜨던 사람, 받으려고 그릇을 내민 사람. 국물이 국자와 그릇 사이에 걸려 있다. 둘 다 웃고 있다. 올해는 아무도 이름이 불리지 않았으니까.",
         "One of them was ladling soup, the other holding out a bowl. The soup hangs between the ladle and the bowl. They're both smiling. Nobody's name was called this year.", [HOME, "!" + GIVEN]),
    look("vs_roll", (100, 90), T("집결지의 밧줄", "The Rope at the Gate"), "사슬 고리 일흔 개가 줄에 꿰여 있다. 짐승 이빨 자국이 있다. 남은 냄새를 물고 놓지 않은 모양이다.",
         "Seventy shackles threaded on a line, with tooth marks in them. Something bit down on the smell that was left, and wouldn't let go."),
    look("vs_stone", (151, 90), T("넘어진 표지석", "The Fallen Marker"), "'여기부터 경계'라고 적힌 돌이 누워 있다. 이제 여기부터가 아니다.", "A stone that reads THE BORDER BEGINS HERE, lying on its side. It doesn't, any more.")]

# ── 집: 어머니의 방(본채 2층 숨은 방) ──
for h in m["houses"]:
    h.pop("lit", None)
    for s in h["storeys"]:
        for k in ("examines", "objects", "light_sources"):
            if k in s and h["id"] != "manor_east":
                s.pop(k)
    if h["id"] == "manor_east":
        for s in h["storeys"]:
            s.pop("objects", None); s.pop("light_sources", None); s.pop("examines", None)
        h["storeys"][0]["examines"] = [look("vs_cradle", (1, 3), T("요람", "The Cradle"), "다른 물건의 딱지는 그대로인데 요람의 딱지만 다 떼어졌다. 뗀 조각은 반으로 접혀 요람 안에 있다. 뒷면에 '팔지 않음'.",
            "Everything else still has its tag. The cradle's has been peeled right off, folded in half and left inside. On the back: NOT FOR SALE.")]
    if h["id"] == "vartan_manor":
        up = h["storeys"][1]
        up["examines"] = [ex("vs_mother_letter", (3, 2), T("부치지 않은 편지", "An Unsent Letter"), "int", "investigation", 5,
            T("「레오닉에게. 네 아버지가 첫 명단을 만들었다. 첫 줄이 비어 있기에 내 이름을 적었다. 남의 이름으로 시작하는 명단은 끝나지 않을 것 같아서. 그이가 내 얼굴을 미워하게 되면, 그건 그래야 다음 줄을 쓸 수 있어서다. 셈을 배우거든 1부터 세지 말고 하나부터 세라.」",
              "\"To Leonic. Your father has drawn up the first list. The top line was blank, so I put my name on it. It seemed to me that a list that begins with someone else's name would never end. If he comes to hate my face, it's because he couldn't write the next line otherwise. When you learn to count, don't start from the number one. Start from one person.\""),
            T("「레오닉에게. 네 아버지가 첫 명단을 만들었다. 첫 줄이 비어 있기에 내 이름을 적었다. …셈을 배우거든 1부터 세지 말고 하나부터 세라.」", "\"To Leonic. Your father has drawn up the first list. The top line was blank, so I put my name on it. ...When you learn to count, don't start from the number one. Start from one person.\""), None, ["vartan_mother_letter"])]
json.dump(m, open("data/maps/vartan_swallowed.json", "w", encoding="utf-8"), ensure_ascii=False, separators=(",", ":"))
s = json.dumps(m, ensure_ascii=False)
print("vartan_swallowed.json — 생물 %d, 굳은 사람 %d, 조사 %d" % (len(m["spawns"]), len(m["figures"]), len(m["examines"])))

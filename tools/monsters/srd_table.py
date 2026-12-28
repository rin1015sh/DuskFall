#!/usr/bin/env python3
"""새 몬스터 표(2026-12-28): SRD 이름 → 한글 이름·외형·특수 능력. 숫자는 srd_block.py가 원문에서 읽는다.

  python3 tools/monsters/srd_table.py [id ...]     # data/monsters/<id>.json 을 쓴다(이름을 주면 그것만)

표를 고치고 다시 돌리면 된다. 여기 있는 몬스터의 JSON은 손으로 고치지 않는다.
"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from srd_block import draft, snake, ROOT

# 행동 이름
KO = {"Rend": "할퀴어 찢기", "Gore": "들이받기", "Bite": "물기", "Claw": "할퀴기", "Swallow": "삼키기", "Roar": "포효", "Ram": "뿔로 받기", "Constrict": "조이기",
      "Sting": "독침", "Beak": "부리", "Trample": "짓밟기", "Fist": "주먹", "Rock": "돌 던지기", "Acid Spray": "산 뿜기", "Petrifying Bite": "굳히는 부리",
      "Web Strand": "거미줄", "Luring Song": "홀리는 노래", "Tail Spike": "꼬리 가시", "Snake Hair": "뱀 머리칼", "Poison Ray": "독 광선", "Pseudopod": "위족",
      "Abyssal Glaive": "심연의 언월도", "Tentacle": "촉수", "Antennae": "더듬이", "Proboscis": "주둥이 침", "Cold Breath": "냉기 숨결", "Dissolving Pseudopod": "녹이는 위족",
      "Fetid Cloud": "악취 구름", "Fire Breath": "화염 숨결", "Scare": "겁주기", "Shred": "갈가리 찢기", "Spores": "독 포자", "Stunning Screech": "얼빠지는 비명",
      "Hooves": "발굽", "Thunderous Slam": "천둥 후려치기", "Whirlwind": "회오리", "Burning Hammer": "불타는 망치", "Touch": "불손", "Flame Spear": "불꽃 창",
      "Frost Breath": "서리 숨결", "Withering Touch": "시드는 손길", "Horrific Visage": "끔찍한 얼굴", "Rotting Fist": "썩은 주먹", "Dreadful Glare": "소름 끼치는 눈빛",
      "Draining Swipe": "힘 앗는 손", "Life Drain": "생명 흡수", "Shock": "감전", "Slam": "후려치기", "Slash": "베기", "Tree Club": "통나무 몽둥이", "Trash Lob": "오물 던지기",
      "Nightmare Ray": "악몽 광선", "Charged Tendril": "전기 덩굴", "Hail of Bark": "나무껍질 우박", "Rotting Touch": "썩히는 손길", "Shortsword": "쇼트소드",
      "Light Crossbow": "경쇠뇌", "Heavy Crossbow": "중쇠뇌", "Hand Crossbow": "손쇠뇌", "Greataxe": "그레이트액스", "Spear": "창", "Shield Bash": "방패 후려치기",
      "Greatsword": "그레이트소드", "Longsword": "롱소드", "Javelin": "투창", "Longbow": "장궁", "Mace": "철퇴", "Morningstar": "모닝스타", "Arcane Burst": "비전 폭발",
      "Scratch": "할퀴기", "Needle Sword": "바늘 검", "Enchanting Bow": "홀리는 활", "Mockery": "비웃음", "Vine Lash": "덩굴 채찍", "Thorn Burst": "가시 터뜨리기",
      "Engulf": "집어삼키기", "Deadly Leap": "덮쳐 내려찍기"}


def N(ko, en):
    return {"ko": ko, "en": en}


def dmg(dice, t, **k):
    return dict({"type": "damage", "dice": dice, "damage_type": t}, **k)


def cond(i, turns=None, **k):
    return dict({"type": "apply_condition", "id": i}, **({"turns": turns} if turns is not None else {}), **k)


def charge(tiles, extra=None, size="large"):
    """달려와 받으면 더 아프고 넘어진다"""
    return ([dict(extra, charged_tiles=tiles)] if extra else []) + [cond("prone", charged_tiles=tiles, max_size=size)]


def stiff(dc):
    return cond("stiffening", 10, repeat_save={"ability": "con", "dc": dc, "on_fail_apply": "petrified"})


PACK = ("pack_tactics", "무리 전술", "Pack Tactics")
FLYBY = ("flyby", "스쳐 날기", "Flyby")
MAGIC = ("magic_resistance", "마법 저항", "Magic Resistance")
SUN = ("sunlight_sensitivity", "햇빛 민감", "Sunlight Sensitivity")
FRENZY = ("bloodied_frenzy", "피투성이 광란", "Bloodied Fury")
NIMBLE = {"id": "nimble_escape", "name": N("날렵한 탈출", "Nimble Escape"), "kind": "bonus_action", "options": ["disengage", "hide"]}


def bonus(i, ko, en, **k):
    return dict({"id": i, "name": N(ko, en), "kind": "bonus_action"}, **k)


def gaze(dc, tiles):
    return bonus("petrifying_gaze", "굳히는 눈빛", "Petrifying Gaze", type="save", ability="con", dc=dc, range_tiles=tiles, recharge="5-6",
                 area={"shape": "cone", "length_tiles": tiles}, fail=[stiff(dc)])


def quad(skull, skin, skin2, hair, shape, body=(), feet="claw", tail="whip", kind="fur", ex=(), eye="#d8b030", **k):
    an = {"skull": skull, "feet": feet, "tail": tail, "body": list(body)}
    an.update(k.pop("an", {}))
    d = {"body": "quad", "skin": skin, "skin2": skin2, "hair": hair, "shape": shape, "skin_kind": kind, "eye_color": eye, "anatomy": an}
    if ex:
        d["extras"] = list(ex)
    d.update(k)
    return d


def odd(body, skull, skin, skin2, hair, shape, **k):
    """거미·새·지렁이·무른 몸"""
    return dict({"body": body, "skin": skin, "skin2": skin2, "hair": hair, "shape": shape}, **({"anatomy": {"skull": skull}} if skull else {}), **k)


def man(skull, skin, hair="#00000000", tunic=None, body=(), feet=None, hands=None, stance=None, weight=None, horns=None, tail=None, ex=(), mul=None, **k):
    an = {"skull": skull} if skull else {}
    for key, v in (("feet", feet), ("hands", hands), ("horns", horns), ("tail", tail), ("weight", weight)):
        if v:
            an[key] = v
    if body:
        an["body"] = list(body)
    if stance:
        an["stance"] = stance
    d = {"skin": skin, "hair": hair, "anatomy": an}
    if tunic:
        d["tunic"] = tunic
    else:
        d["bare"] = True
    if ex:
        d["extras"] = list(ex)
    if mul:
        d["body_mul"] = mul
    d.update(k)
    return d


def folk(skin, hair, tunic, **k):
    return dict({"skin": skin, "hair": hair, "tunic": tunic}, **k)


GLOW = {"eye_doll": {"white": False}}
SHADE = dict(feet="none", hands="claw", body=["wraith"], weight="float")

# id를 안 적으면 영어 이름. acts: 행동 id → 덮어쓸 값(None이면 뺀다), multi: (번수, 행동들)
T = {}


def add(srd, ko, cat, kg, doll, ai="melee", role=None, **k):
    T[k.pop("id", snake(srd))] = dict(k, srd=srd, ko=ko, cat=cat, kg=kg, doll=doll, ai=dict({"style": ai}, **({"role": role} if role else {})))


# ---------- 짐승 ----------
add("Black Bear", "흑곰", "pack", 150, quad("bear", "#2c2826", "#6a5442", "#1c1918", {"len": 20, "girth": 6.4, "leg": 9.5, "leg_r": 2.2, "head_r": 4.4, "snout": 3.4, "tail": 2}, ["shag"], eye="#8a5a2a"), role="brute", multi=(2, ["rend"]))
add("Giant Boar", "큰멧돼지", "combatant", 320, quad("boar", "#4a3a30", "#7a6252", "#241c18", {"len": 22, "girth": 7.4, "leg": 8.5, "leg_r": 1.9, "head_r": 4.6, "snout": 4, "neck": 3, "neck_tilt": 70, "tail": 6}, ["bristle"], "hoof", "tuft", ex=["tusks"], eye="#d04a2a"), role="brute",
    traits=[FRENZY], acts={"gore": {"on_hit": charge(4, dmg("2d6", "piercing"))}})
add("Giant Rat", "큰쥐", "pack", 6, quad("canine", "#5a5048", "#8a7a6c", "#3a332e", {"len": 17, "girth": 4.6, "leg": 5, "leg_r": 1.1, "neck": 3, "neck_tilt": 70, "head_r": 3.4, "snout": 5, "tail": 18, "tail_r": 0.8, "tail_tilt": -96}, ["bristle"], ex=["ears_round"], eye="#d83a2a"), role="skirmisher", traits=[PACK])
add("Giant Bat", "큰박쥐", "pack", 30, odd("bird", "bat", "#3e3230", "#6e5648", "#5a3e3c", {"len": 8, "girth": 4, "leg": 5, "head_r": 3.4, "wing": 21}, eye_color="#e8a030"), role="skirmisher", traits=[FLYBY])
add("Giant Crab", "큰게", "pack", 60, odd("spider", "crab", "#9a4a34", "#d8b090", "#6a2e22", {"girth": 5.4, "leg": 8, "leg_r": 1.1, "head_r": 3}, eye_color="#201814"), role="defender")
add("Giant Toad", "왕두꺼비", "combatant", 220, quad("frog", "#5c6a3a", "#b8b078", "#3e4a28", {"len": 15, "girth": 7.4, "leg": 5.5, "leg_r": 1.8, "neck": 2, "neck_tilt": 60, "head_r": 5.4, "snout": 2, "tail": 0.1}, ["scales"] and [], kind="leather", eye="#e8b030"),
    acts={"swallow": {"type": "save", "ability": "str", "dc": 12, "range_tiles": 1, "needs_held": True, "fail": [cond("swallowed", -1, escape_dc=12, dice="3d6", max_size="medium")]}}, extra={"swallow_release": 15},
    note="삼키기는 원문에 내성이 없다 → 붙든 상대가 근력 내성 DC 12(물기 풀기와 같은 값). 한 번에 15 이상 다치면 뱉는다.")
add("Crocodile", "악어", "combatant", 260, quad("saurian", "#4c5638", "#a89c6c", "#38402a", {"len": 28, "girth": 5.6, "leg": 4, "leg_r": 1.7, "neck": 3, "neck_tilt": 84, "head_r": 3.8, "snout": 9, "tail": 20, "tail_r": 2.2, "tail_tilt": -94}, ["scutes"], tail="spike", kind="leather", eye="#d8c040", horn_color="#6a6a48"), role="assassin")
add("Lion", "사자", "combatant", 190, quad("lion", "#b08a50", "#d8c090", "#6a4426", {"len": 22, "girth": 5.4, "leg": 11.5, "head_r": 4.4, "snout": 2.6, "tail": 15}, ["ruff"], tail="tuft", eye="#e0a830"), traits=[PACK], multi=(2, ["rend", "roar"]),
    acts={"roar": {"fail": [cond("frightened", 1)], "replaces_attack": True, "recharge": "5-6"}})
add("Tiger", "호랑이", "combatant", 220, quad("feline", "#c07a34", "#e8d8b8", "#2a1c16", {"len": 24, "girth": 5.4, "leg": 10.5, "head_r": 4.3, "snout": 2.6, "tail": 16}, ["stripes"], ex=["ears_round"], eye="#d8c840"), role="assassin", bonus=[NIMBLE])
add("Giant Elk", "큰뿔사슴", "combatant", 700, quad("equine", "#7a5a3c", "#c8b08a", "#4a3422", {"len": 23, "girth": 5.6, "leg": 15, "leg_r": 1.5, "neck": 10, "neck_tilt": 34, "head_r": 3.4, "snout": 4.4, "tail": 4}, ["ruff"], "hoof", "tuft", ex=["antlers"], eye="#f0e0a0", horn_color="#d8c8a0"), role="brute",
    acts={"ram": {"on_hit": charge(4, dmg("2d4", "bludgeoning"), "huge")}})
add("Giant Venomous Snake", "큰독사", "pack", 40, odd("worm", "snake", "#6a7a2e", "#d8cc88", "#2c2a18", {"len": 44, "girth": 2.8, "seg": 11, "head_r": 3.4, "lift": 13}, eye_color="#e0b020", extras=["hood"]), role="assassin")
add("Giant Constrictor Snake", "왕뱀", "combatant", 380, odd("worm", "snake", "#6e5632", "#c8b080", "#33261a", {"len": 50, "girth": 4.6, "seg": 11, "head_r": 4.2, "lift": 9}, eye_color="#d8c050"), role="brute", multi=(2, ["bite", "constrict"]),
    acts={"constrict": {"fail": [dmg("2d8+4", "bludgeoning"), cond("restrained", escape_dc=14, grapple=True, max_size="large")], "replaces_attack": True, "recharge": "5-6"}})
add("Giant Scorpion", "큰전갈", "combatant", 300, odd("spider", "scorpion", "#4a3428", "#8a6040", "#2a1c18", {"girth": 5, "leg": 8, "leg_r": 1.1, "head_r": 3}, eye_color="#e05a20", horn_color="#1c1210"), role="brute", multi=(3, ["claw", "claw", "sting"]))
add("Giant Wasp", "큰말벌", "pack", 25, odd("bird", "wasp", "#3a2a1c", "#d8a020", "#d8d8c8", {"len": 8, "girth": 3.6, "leg": 5, "head_r": 3, "wing": 13}, eye_color="#b03020"), role="skirmisher", traits=[FLYBY])
add("Giant Centipede", "큰지네", "pack", 8, odd("worm", "centipede", "#7a3a22", "#d8a050", "#3a1a14", {"len": 42, "girth": 2.8, "seg": 11, "head_r": 3.2}, eye_color="#f0d040"), role="skirmisher")
add("Giant Fire Beetle", "불딱정벌레", "pack", 12, odd("spider", "beetle", "#3a2420", "#8a4a2a", "#241614", {"girth": 4.6, "leg": 6.5, "leg_r": 0.9, "head_r": 2.8}, eye_color="#f08030", glow="#ffb040"))
add("Giant Hyena", "큰하이에나", "combatant", 160, quad("canine", "#9a8258", "#c8b48a", "#3a2c20", {"len": 20, "girth": 5.6, "leg": 11, "neck": 7, "neck_tilt": 40, "head_r": 4.4, "snout": 3.6, "tail": 7}, ["bristle", "stripes"], tail="tuft", ex=["ears_round", "fangs"], eye="#e08a20"),
    bonus=[bonus("rampage", "광폭", "Rampage", per_day=1, rampage={"attack": "bite"})])
add("Giant Eagle", "큰수리", "combatant", 60, odd("bird", "", "#6a4a2c", "#e8e0cc", "#4a3220", {"len": 10, "girth": 4.6, "leg": 5.5, "head_r": 3.3, "wing": 14, "tail": 8}, eye_color="#f0c030", horn_color="#e0a830"), role="skirmisher", multi=(2, ["rend"]))
add("Blood Hawk", "붉은매", "pack", 2, odd("bird", "", "#8a2a22", "#d8a888", "#5a1c1a", {"len": 7, "girth": 3.4, "leg": 4, "head_r": 2.7, "wing": 10, "tail": 7}, eye_color="#f0d030", horn_color="#3a2a20"), role="skirmisher", traits=[PACK])
add("Mammoth", "매머드", "elite", 6000, quad("mammoth", "#5e4230", "#8a6a4e", "#3a281c", {"len": 24, "girth": 9.6, "leg": 14, "leg_r": 3.3, "neck": 4, "neck_tilt": 48, "head_r": 6, "snout": 2, "tail": 8}, ["shag"], "hoof", "tuft", ex=["hump"], eye="#c08030"), role="brute", multi=(2, ["gore"]),
    acts={"gore": {"on_hit": charge(4, None, "huge")}}, bonus=[bonus("trample", "짓밟기", "Trample", type="save", ability="dex", dc=18, range_tiles=1, needs_condition="prone", fail=[dmg("4d10+7", "bludgeoning")], success=[dmg("4d10+7", "bludgeoning", scale=0.5)])], extra={"push_immune": True})
add("Ape", "유인원", "pack", 160, man("brute", "#4a3c34", "#2a2220", body=["fur", "muscle"], feet="bare", hands="fist", stance={"crouch": 26, "splay": 12, "arms": 16, "neck": 18}, weight="heavy", hunch=26, skin_kind="fur", mul={"arm": 1.35, "arm_r": 1.35, "leg": 0.75, "shoulder": 1.2, "chest": 1.15}, eye_color="#c08030"), role="brute", multi=(2, ["fist"]))
add("Giant Lizard", "큰도마뱀", "pack", 180, quad("saurian", "#7a6a3a", "#c8b880", "#a05a2a", {"len": 24, "girth": 4.6, "leg": 5.5, "leg_r": 1.4, "neck": 5, "neck_tilt": 66, "head_r": 3.6, "snout": 4.4, "tail": 20, "tail_r": 1.6, "tail_tilt": -98}, ["crest"], kind="leather", eye="#e8c840"))
add("Rhinoceros", "코뿔소", "combatant", 1800, quad("rhino", "#7a7268", "#9a9084", "#5a544c", {"len": 25, "girth": 8.2, "leg": 8.5, "leg_r": 2.7, "neck": 4, "neck_tilt": 72, "head_r": 4.8, "snout": 5, "tail": 6}, [], "hoof", "tuft", kind="leather", eye="#5a3a20", horn_color="#c8bca0"), role="brute", acts={"gore": {"on_hit": charge(4, dmg("2d8", "piercing"))}})

# ---------- 괴물 ----------
add("Ankheg", "땅굴벌레", "combatant", 350, odd("spider", "beetle", "#7a6a34", "#b0a060", "#4a3e20", {"girth": 5.4, "leg": 9.5, "leg_r": 1.4, "head_r": 4}, eye_color="#30201a", horn_color="#3a2a18"), role="assassin",
    bonus=[bonus("burrow", "땅굴 파기", "Burrow", recharge="5-6", tunnel_tiles=6)])
add("Basilisk", "바실리스크", "combatant", 140, quad("saurian", "#5a6a54", "#b0a878", "#7a4a34", {"len": 26, "girth": 6, "leg": 5, "leg_r": 1.8, "neck": 4, "neck_tilt": 72, "head_r": 4.6, "snout": 4, "tail": 18, "tail_r": 2, "tail_tilt": -96}, ["scutes", "crest"], tail="spike", kind="stone", eye="#50ff90", horn_color="#a09878"), bonus=[gaze(12, 6)])
add("Bulette", "땅상어", "elite", 2400, quad("saurian", "#6a7280", "#a8a090", "#4a505c", {"len": 24, "girth": 9, "leg": 7, "leg_r": 2.6, "neck": 3, "neck_tilt": 80, "head_r": 6.2, "snout": 5.5, "tail": 9, "tail_r": 2.4}, ["plates"], kind="stone", eye="#e8d040", horn_color="#c8c0b0"), role="brute", multi=(2, ["bite"]),
    acts={"deadly_leap": {"range_tiles": 3, "area": {"shape": "sphere", "radius_tiles": 1}, "recharge": "5-6", "fail": [dmg("3d12", "bludgeoning"), cond("prone", max_size="large")]}},
    bonus=[bonus("burrow", "땅속 헤엄", "Burrow", recharge="5-6", tunnel_tiles=8)])
add("Cockatrice", "코카트리스", "combatant", 4, odd("bird", "", "#8a8a5a", "#c8c098", "#5a5a38", {"len": 9, "girth": 3.8, "leg": 6, "head_r": 2.8, "wing": 9, "tail": 11}, eye_color="#70ff80", horn_color="#c05030"), role="skirmisher",
    acts={"petrifying_bite": {"on_hit": [dict(stiff(11), save={"ability": "con", "dc": 11})]}})
add("Death Dog", "쌍두견", "combatant", 60, quad("canine", "#4a2a24", "#7a4a3a", "#1e1412", {"len": 20, "girth": 4.8, "leg": 11, "neck": 7, "head_r": 3.7, "snout": 4.6, "tail": 11}, ["bristle"], ex=["ears_pointed", "fangs"], eye="#ff4030", an={"side_heads": [{"skull": "canine", "skin": "#4a2a24", "skin2": "#7a4a3a", "eye_color": "#ff4030", "side": 1, "size": 0.96}]}), multi=(2, ["bite"]),
    acts={"bite": {"on_hit": [cond("poisoned", 10, save={"ability": "con", "dc": 12})]}})
add("Ettercap", "거미사람", "combatant", 80, man("insect", "#5a4668", "#2e2436", body=["belly", "fur"], feet="claw", hands="claw", stance={"crouch": 24, "splay": 10, "arms": 14, "neck": 20}, weight="light", hunch=24, eye_color="#e0e040", mul={"arm": 1.25, "waist": 1.25}, **GLOW), role="assassin", multi=(2, ["bite", "claw"]),
    acts={"web_strand": {"fail": [cond("restrained", escape_dc=12, max_size="large")]}}, bonus=[bonus("reel", "거미줄 당기기", "Reel", type="save", ability="str", dc=12, range_tiles=6, needs_condition="restrained", recharge="5-6", fail=[{"type": "push", "toward": True, "tiles": 5}])],
    note="거미줄 당기기: 원문은 내성 없이 끌려온다 → 근력 내성 DC 12.")
add("Griffon", "그리폰", "combatant", 420, quad("beak", "#a88050", "#d8c8a0", "#e8e0cc", {"len": 22, "girth": 5.6, "leg": 11, "neck": 7, "neck_tilt": 40, "head_r": 4.2, "snout": 3, "tail": 14, "wing": 24}, ["ruff"], tail="tuft", ex=["wings"], eye="#f0c030", horn_color="#e0a830", wing_color="#7a5a38"), role="skirmisher", multi=(2, ["rend"]))
add("Harpy", "하피", "combatant", 45, man("", "#c09a84", "#5a4650", "#4a3a44", ["feathers"], "claw", "claw", {"crouch": 16, "arms": 18, "neck": 10}, "light", ex=["wings"], wing_color="#5a4650", wing_span=22, armor="leather_armor", hair_style="hair_long", eye_color="#e0d040"), role="assassin",
    acts={"luring_song": {"type": "save", "ability": "wis", "dc": 11, "range_tiles": 0, "area": {"shape": "sphere", "radius_tiles": 8}, "recharge": "6",
          "fail": [cond("lured", 10, repeat_save={"ability": "wis", "dc": 11}), {"type": "push", "toward": True, "tiles": 3}]}},
    note="홀리는 노래: 원문 300피트 → 8칸, 매 턴 끌려가는 대신 처음에 3칸 끌려온다.")
add("Hydra", "히드라", "miniboss", 6000, quad("saurian", "#3e6a5a", "#a8b880", "#8a4a34", {"len": 26, "girth": 8.6, "leg": 8, "leg_r": 2.6, "neck": 14, "neck_r": 2.3, "neck_tilt": 42, "head_r": 3.8, "snout": 5, "tail": 20, "tail_r": 2.6}, ["scutes"], tail="spike", kind="leather", eye="#f0d040", horn_color="#c8b888",
    an={"side_heads": [{"skull": "saurian", "skin": s, "skin2": "#a8b880", "eye_color": "#f0d040", "side": sd, "size": z} for s, sd, z in (("#48745e", -0.55, 0.92), ("#48745e", 0.55, 0.92), ("#365e50", -1.15, 0.84), ("#365e50", 1.15, 0.84))]}), role="brute", multi=(5, ["bite"]),
    traits=[{"id": "regeneration", "name": N("머리가 다시 돋음", "Heads Regrow"), "amount": 20, "stopped_by": ["fire"], "hook": "on_hp_zero", "script": "regeneration"}], extra={"push_immune": True},
    note="머리 다섯 = 물기 다섯 번. 머리가 잘리고 두 개씩 돋는 규칙은 턴 시작 HP 20 회복(불에 다치면 멈춤)으로 옮겼다.")
add("Manticore", "만티코어", "combatant", 450, quad("lion", "#a06a44", "#c8a078", "#4a241c", {"len": 23, "girth": 5.8, "leg": 11, "head_r": 4.4, "snout": 2.4, "tail": 18, "wing": 22}, ["ruff"], tail="spike", ex=["wings", "fangs"], eye="#ff9030", wing_color="#5a2a24", horn_color="#e0d0b0"), "skirmisher", multi=(3, ["rend", "tail_spike"]))
add("Medusa", "메두사", "miniboss", 65, man("", "#7a9a78", "#3a5a34", "#5a3a5a", armor="charmspeakers_robe", hair_style="hair_messy", eye_color="#d0ff50", outfit_parts=["chain"], accent="#c8a040", weapon="dagger", hands="claw", **GLOW), "skirmisher", multi=(3, ["claw", "snake_hair", "poison_ray"]), bonus=[gaze(13, 6)])
add("Mimic", "미믹", "combatant", 120, odd("ooze", "chest", "#7a5230", "#a87848", "#8a8070", {"girth": 10, "len": 15}, eye_color="#f0d040"), role="assassin", push=False,
    note="들러붙기: 위족에 맞으면 속박(탈출 DC 13).")
add("Minotaur of Baphomet", "미노타우로스", "elite", 380, man("shaggy", "#5a3a28", "#2e1e16", "#3a2a22", ["muscle", "mane", "loin"], "hoof", "fist", {"crouch": 12, "splay": 10, "arms": 12, "neck": 14}, "heavy", "wide", "tuft" and None, horn_color="#d8ccb0", mul={"shoulder": 1.3, "chest": 1.2, "arm_r": 1.35, "leg_r": 1.25}, weapon="halberd", eye_color="#ff5030", hunch=10), id="minotaur", role="brute",
    acts={"gore": {"on_hit": charge(2, dmg("3d6", "piercing")), "type": "attack"}})
add("Phase Spider", "위상거미", "combatant", 280, odd("spider", "", "#4a5a8a", "#c8d8ff", "#38406a", {"girth": 5, "leg": 9.5, "abdomen": 7.5}, eye_color="#a0f0ff"), role="assassin", multi=(2, ["bite"]), bonus=[bonus("ethereal_jaunt", "에테르 건너뛰기", "Ethereal Jaunt", teleport_tiles=10)])
add("Roper", "바위촉수", "elite", 2000, odd("ooze", "trunk", "#6a6058", "#8a7a68", "#4a4440", {"girth": 9, "len": 36}, eye_color="#f0d040"), role="brute", multi=(4, ["tentacle", "bite"]), extra={"push_immune": True},
    acts={"tentacle": {"reach_tiles": 12, "damage": [], "on_hit": [cond("poisoned", 1), cond("restrained", escape_dc=14, grapple=True), {"type": "push", "toward": True, "tiles": 6}]}})
add("Rust Monster", "녹먹이", "combatant", 90, odd("spider", "beetle", "#9a5a2e", "#d89a58", "#6a3820", {"girth": 5, "leg": 7.5, "leg_r": 1.2, "head_r": 3.6}, eye_color="#f0e0a0", horn_color="#d8a070"),
    acts={"antennae": {"type": "save", "ability": "dex", "dc": 11, "range_tiles": 1, "targets": 1, "fail": [cond("rusted", 10)], "recharge": "5-6"}},
    note="더듬이: 장비가 영구히 삭는 대신 '녹슮' 10턴(AC −1·무기 명중 −1).")
add("Stirge", "피모기", "pack", 1, odd("bird", "stinger", "#7a3a30", "#c88070", "#b89a8a", {"len": 7, "girth": 3.4, "leg": 5, "head_r": 2.6, "wing": 12}, eye_color="#f0c030"), role="skirmisher",
    acts={"proboscis": {"not_while_holding": True, "on_hit": [cond("bled_dry", 10, escape_dc=10, exclude={"creature_type": ["construct", "elemental", "plant", "ooze", "undead"]})]}})
add("Winter Wolf", "겨울늑대", "combatant", 200, quad("canine", "#dce4ec", "#f4f8fc", "#a8bccc", {"len": 22, "girth": 5.6, "leg": 13, "head_r": 4.5, "snout": 4.8, "tail": 13, "tail_tilt": -120}, ["ruff", "bristle"], tail="brush", ex=["ears_pointed", "fangs"], eye="#60c8ff"), role="assassin", traits=[PACK])

# ---------- 점액 ----------
add("Black Pudding", "검은 푸딩", "elite", 1500, odd("ooze", "blob", "#1e1a24", "#4a4258", "#120e18", {"girth": 11, "len": 16}), role="brute", acts={"dissolving_pseudopod": {"on_hit": [cond("acid", 2)]}}, extra={"retaliate": {"dice": "1d8", "damage_type": "acid"}})
add("Gelatinous Cube", "젤라틴 큐브", "combatant", 3000, odd("ooze", "cube", "#7ab08a", "#b8e8c0", "#5a8a6a", {"girth": 10, "len": 20}), role="brute", extra={"push_immune": True},
    acts={"engulf": {"range_tiles": 1, "targets": 1, "area": None, "recharge": "5-6", "fail": [dmg("3d6", "acid"), cond("engulfed", -1, escape_dc=12, max_size="large")], "success": [dmg("3d6", "acid", scale=0.5)]}})
add("Gray Ooze", "회색 점액", "pack", 200, odd("ooze", "blob", "#6a6e72", "#a0a8ac", "#4a4e52", {"girth": 8.5, "len": 10}), acts={"pseudopod": {"on_hit": [cond("acid", 2)]}})
add("Ochre Jelly", "황토 젤리", "combatant", 1200, odd("ooze", "blob", "#b07a2a", "#e8c060", "#7a5020", {"girth": 10, "len": 14}), role="brute")

# ---------- 악마 ----------
add("Dretch", "드레치", "pack", 60, man("troll", "#8a7a5a", body=["belly", "wounds"], feet="claw", hands="claw", stance={"crouch": 22, "splay": 14, "arms": 14, "neck": 16}, weight="light", template="small", eye_color="#e0c040", hunch=16, mul={"waist": 1.4, "arm": 1.2}, **GLOW),
    acts={"fetid_cloud": {"type": "save", "ability": "con", "dc": 11, "range_tiles": 0, "area": {"shape": "sphere", "radius_tiles": 2}, "recharge": "6", "fail": [cond("poisoned", 1)]}})
add("Hell Hound", "지옥견", "combatant", 80, quad("canine", "#3a1c18", "#a83a1c", "#ff7a28", {"len": 20, "girth": 5, "leg": 12, "head_r": 4, "snout": 4.8, "tail": 11}, ["bristle"], ex=["ears_pointed", "fangs"], eye="#ffb030"), role="assassin", traits=[PACK], multi=(2, ["bite"]))
add("Imp", "임프", "pack", 8, man("devil", "#a03a30", body=["scales"], feet="claw", hands="claw", stance={"crouch": 14, "arms": 10}, weight="light", horns="up", tail="spike", template="small", ex=["wings", "tail"], wing_color="#5a1c1c", wing_span=18, horn_color="#2a1a18", eye_color="#ffd040", **GLOW), role="assassin", traits=[MAGIC],
    spells={"ability": "cha", "dc": 12, "uses": [{"id": "invisibility", "per_day": 1, "spells": ["invisibility"]}]}, note="모습 바꾸기는 뺐다. 투명은 원문 무제한 → 하루 1회.")
add("Quasit", "쿼짓", "pack", 6, man("devil", "#5a7a3a", body=["spines"], feet="claw", hands="claw", stance={"crouch": 24, "splay": 10, "arms": 12, "neck": 12}, weight="light", horns="wide", tail="spike", template="small", ex=["tail"], horn_color="#3a3a20", eye_color="#ff5030", hunch=14, **GLOW), role="assassin", traits=[MAGIC],
    acts={"scare": {"fail": [cond("frightened", 10, repeat_save={"ability": "wis", "dc": 10})], "recharge": "6"}}, note="모습 바꾸기·투명은 뺐다(겁주기 하루 1회 → 6턴마다).")
add("Vrock", "브록", "elite", 300, man("owl", "#7a6a62", "#4a3c3a", body=["feathers", "muscle"], feet="claw", hands="claw", stance={"crouch": 18, "splay": 8, "arms": 16, "neck": 22}, weight="light", ex=["wings", "beak"], wing_color="#4a3a36", wing_span=26, eye_color="#ff4030", hunch=18, mul={"arm": 1.2, "shoulder": 1.15}, **GLOW), role="brute", traits=[MAGIC], multi=(2, ["shred"]),
    acts={"spores": {"range_tiles": 0, "area": {"shape": "sphere", "radius_tiles": 4}, "fail": [cond("wracked", 10, repeat_save={"ability": "con", "dc": 15})]},
          "stunning_screech": {"range_tiles": 0, "area": {"shape": "sphere", "radius_tiles": 4}, "recharge": "6", "fail": [dmg("3d6", "thunder"), cond("stunned", 1)]}}, note="비명 하루 1회 → 6턴마다.")
add("Nightmare", "나이트메어", "combatant", 550, quad("equine", "#1c181e", "#3a2a30", "#ff7a28", {"len": 23, "girth": 5.8, "leg": 15, "leg_r": 1.6, "neck": 10, "neck_tilt": 38, "head_r": 3.6, "snout": 4.8, "tail": 14}, ["bristle"], "hoof", "brush", eye="#ff5020"), role="brute")

# ---------- 원소 ----------
add("Air Elemental", "공기 정령", "elite", 100, odd("vortex", "wave", "#a8b8c4", "#e8f0f4", "#8898a8", {"len": 30, "girth": 7.5, "head_r": 4.4}, eye_color="#80e0ff"), role="skirmisher", multi=(2, ["thunderous_slam"]),
    acts={"whirlwind": {"range_tiles": 1, "targets": 1, "area": None, "fail": [dmg("4d10+2", "thunder"), {"type": "push", "tiles": 4}, cond("prone", max_size="medium")], "success": [dmg("4d10+2", "thunder", scale=0.5)]}})
add("Azer Sentinel", "아제르 파수병", "combatant", 130, man("", "#a8623a", "#ff8a30", "#4a2a20", weight="heavy", ex=["beard"], armor="chain_mail", weapon="warhammer", offhand="shield", skin_kind="metal", eye_color="#ffd060", helmet="#a8602a", mul={"leg": 0.8, "shoulder": 1.15, "waist": 1.15}, **GLOW), role="defender",
    extra={"auras": [{"name": N("불꽃 오라", "Fire Aura"), "when": "turn_end", "radius_tiles": 1, "damage": [{"dice": "1d10", "damage_type": "fire"}]}]})
add("Gargoyle", "가고일", "combatant", 900, man("devil", "#6e7076", body=["muscle"], feet="claw", hands="claw", stance={"crouch": 24, "splay": 12, "arms": 14, "neck": 14}, weight="heavy", horns="up", tail="spade", ex=["wings", "tail"], wing_color="#54565c", wing_span=22, horn_color="#4a4c52", skin_kind="stone", eye_color="#ff8a40", hunch=16, **GLOW), role="brute", traits=[FLYBY], multi=(2, ["claw"]))
add("Magmin", "마그민", "pack", 20, man("goblin", "#d85a20", "#ffb040", body=["rocks"], feet="claw", hands="claw", stance={"crouch": 16, "splay": 10, "arms": 14}, weight="light", template="small", eye_color="#fff0a0", **GLOW),
    acts={"touch": {"on_hit": [cond("burning")]}}, extra={"death_burst": {"name": N("죽음의 폭발", "Death Burst"), "radius_tiles": 2, "ability": "dex", "dc": 11, "damage": [{"dice": "2d6", "damage_type": "fire"}]}})
add("Salamander", "샐러맨더", "elite", 180, man("drake", "#b03a20", "#ff9030", body=["wraith", "scales", "spines"], hands="claw", feet="none", stance={"arms": 14, "neck": 10}, weight="light", ex=["snout"], horn_color="#ffb040", weapon="spear", eye_color="#ffe060", mul={"shoulder": 1.2, "arm_r": 1.2}, tunic="#7a2418", **GLOW), role="brute", multi=(2, ["flame_spear", "constrict"]),
    acts={"constrict": {"fail": [dmg("2d6+4", "bludgeoning"), dmg("2d6", "fire"), cond("restrained", escape_dc=14, grapple=True, max_size="large")], "replaces_attack": True, "recharge": "5-6"}},
    extra={"auras": [{"name": N("불꽃 오라", "Fire Aura"), "when": "turn_end", "radius_tiles": 1, "damage": [{"dice": "2d6", "damage_type": "fire"}]}]})
add("Xorn", "조른", "elite", 270, man("rock", "#7a6a58", body=["rocks", "belly"], feet="block", hands="claw", stance={"crouch": 10, "splay": 18, "arms": 26}, weight="heavy", skin_kind="stone", eye_color="#f0b040", mul={"leg": 0.65, "leg_r": 1.4, "waist": 1.6, "depth": 1.5, "head_r": 1.35, "arm": 1.1}, **GLOW), role="brute", multi=(4, ["bite", "claw"]), bonus=[bonus("earth_glide", "땅속 미끄러지기", "Earth Glide", tunnel_tiles=8)])
for nm, ko, sk, hair, wing, breath in (("Ice Mephit", "얼음 메피트", "#a8d0e4", "#e8f8ff", "#7aa8c0", "frost_breath"), ("Magma Mephit", "용암 메피트", "#5a2a20", "#ff8a30", "#ff6a20", "fire_breath")):
    add(nm, ko, "pack", 15, man("devil", sk, hair, body=["spines"], feet="claw", hands="claw", stance={"crouch": 18, "arms": 14, "neck": 10}, weight="light", horns="up", template="small", ex=["wings", "tail"], tail="spike", wing_color=wing, wing_span=18, horn_color=hair, eye_color="#ffffff" if "Ice" in nm else "#ffe060", **GLOW), role="skirmisher",
        extra={"death_burst": {"name": N("죽음의 폭발", "Death Burst"), "radius_tiles": 1, "ability": "con" if "Ice" in nm else "dex", "dc": 10 if "Ice" in nm else 11, "damage": [{"dice": "2d4", "damage_type": "cold"} if "Ice" in nm else {"dice": "2d6", "damage_type": "fire"}]}},
        **({"spells": {"ability": "cha", "dc": 10, "uses": [{"id": "fog_cloud", "per_day": 1, "spells": ["fog_cloud"]}]}} if "Ice" in nm else {}))

# ---------- 언데드 ----------
add("Ghast", "가스트", "combatant", 75, man("gaunt", "#7a7088", "#2a2430", "#33282c", ["wounds", "spines"], "claw", "claw", {"crouch": 28, "splay": 10, "arms": 16, "neck": 26}, "light", hunch=26, eye_color="#ff5040", mul={"arm": 1.25, "arm_r": 0.95, "shoulder": 1.15}, **GLOW), multi=(2, ["claw", "bite"]) and None,
    acts={"claw": {"on_hit": [cond("paralyzed", 1, save={"ability": "con", "dc": 10}, exclude={"creature_type": ["undead"]})]}},
    extra={"auras": [{"name": N("악취", "Stench"), "when": "foe_turn_start", "radius_tiles": 1, "save": {"ability": "con", "dc": 10}, "conditions": [{"id": "poisoned", "turns": 1}], "once": True}]})
add("Ghost", "유령", "elite", 1, man("shade", "#c8d8e0", tunic="#a8bcc8", eye_color="#ffffff", arms_forward=True, **SHADE, **GLOW), role="assassin", multi=(2, ["withering_touch"]),
    acts={"horrific_visage": {"fail": [dmg("2d6+3", "psychic"), cond("frightened", 1)], "recharge": "6", "range_tiles": 6, "area": {"shape": "cone", "length_tiles": 6}}, "possession": None}, note="빙의는 뺐다(플레이어 몸을 빼앗는 창구가 없다). 끔찍한 얼굴 60피트 → 6칸.")
add("Mummy", "미라", "combatant", 50, man("corpse", "#b8a888", tunic="#a89878", feet="bare", hands="claw", body=["wounds"], stance={"arms": 20, "neck": 10}, weight="rigid", arms_forward=True, outfit_parts=["shawl"], accent="#8a7a5c", eye_color="#ff9030", **GLOW), role="brute", multi=(2, ["rotting_fist"]),
    acts={"rotting_fist": {"on_hit": [cond("rotting_curse", 10)]}, "dreadful_glare": {"type": "save", "ability": "wis", "dc": 11, "range_tiles": 12, "targets": 1, "fail": [cond("frightened", 1)], "recharge": "6"}}, note="썩는 저주는 10턴 동안 회복 불가(원문은 풀 때까지).")
add("Shadow", "그림자", "pack", 1, man("shade", "#1a1624", tunic="#120f1a", eye_color="#c8c0ff", **SHADE, **GLOW), role="assassin", traits=[SUN], acts={"draining_swipe": {"on_hit": [cond("sapped_strength", 3)]}}, note="근력 감소는 '힘이 빠져나감' 3턴(공격·근력 내성 불리)으로 옮겼다.")
add("Specter", "망령", "pack", 1, man("shade", "#7aa89a", tunic="#4a6a62", eye_color="#d8ffe0", arms_forward=True, **SHADE, **GLOW), role="skirmisher", traits=[SUN], acts={"life_drain": {"damage": [{"dice": "2d6", "damage_type": "necrotic"}], "on_hit": []}}, note="최대 HP 감소는 뺐다(낮은 레벨 무리 — 와이트·악령만 남긴다).")
add("Wraith", "악령", "elite", 1, man("shade", "#2a2230", tunic="#1c1822", eye_color="#ff5060", cloak="cloak_of_protection", cloak_color="#141018", head={"shape": "hood", "color": "#141018"}, scale=1.15, **SHADE, **GLOW), role="brute", traits=[SUN],
    acts={"life_drain": {"damage": [], "on_hit": [dmg("4d8+3", "necrotic", reduce_hp_max=True)]}})
add("Will-o'-Wisp", "도깨비불", "combatant", 1, odd("ooze", "orb", "#6ac8e8", "#c8f4ff", "#3a88c0", {"girth": 4, "len": 18}), id="will_o_wisp", role="assassin")
add("Vampire Spawn", "흡혈귀 수하", "elite", 75, man("", "#c8c0c4", "#1a1418", "#4a1420", armor="studded_leather_armor", cloak="cloak_of_protection", cloak_color="#2a0c14", hair_style="hair_swept", eye_color="#ff2030", hands="claw", outfit_parts=["high_collar"], accent="#7a1424", stance={"arms": 10, "neck": 6}, **GLOW), role="assassin", multi=(3, ["claw", "bite"]),
    acts={"bite": {"type": "save", "ability": "con", "dc": 14, "range_tiles": 1, "targets": 1, "needs_held": True, "replaces_attack": True, "recharge": "5-6", "fail": [dmg("1d4+3", "piercing"), dmg("3d6", "necrotic", heal_self=True, reduce_hp_max=True)]}})
add("Minotaur Skeleton", "미노타우로스 해골", "combatant", 160, man("skull", "#d8ceb0", body=["bones"], feet="hoof", hands="bone", horns="wide", stance={"crouch": 14, "splay": 10, "arms": 12, "neck": 16}, horn_color="#a89878", mul={"shoulder": 1.3, "arm_r": 0.8, "leg_r": 0.8, "waist": 0.8, "chest": 1.2}, eye_color="#ff8030", ex=["ribs"], weapon="greataxe", **GLOW), role="brute", acts={"gore": {"on_hit": charge(4, dmg("2d8", "piercing"))}})
add("Warhorse Skeleton", "해골 군마", "pack", 200, quad("husk", "#d0c6aa", "#8a8068", "#4a4438", {"len": 22, "girth": 4, "leg": 15, "leg_r": 1.1, "neck": 9, "neck_r": 1.6, "neck_tilt": 38, "head_r": 3.4, "snout": 5, "tail": 12, "tail_r": 0.6}, ["bristle"], "hoof", "brush", eye="#70d0ff"), role="brute", acts={"hooves": {"on_hit": charge(4)}})
add("Ogre Zombie", "오우거 좀비", "combatant", 280, man("corpse", "#6a7a5a", tunic="#4a4034", feet="bare", hands="fist", body=["belly", "wounds", "loin"], stance={"crouch": 10, "splay": 12, "arms": 16, "neck": 16}, weight="heavy", arms_forward=True, mul={"shoulder": 1.3, "waist": 1.4, "depth": 1.3, "arm_r": 1.3, "leg_r": 1.3, "head_r": 0.85}, eye_color="#d8d8b0", hunch=14, **GLOW), role="brute",
    traits=[{"id": "undead_fortitude", "name": N("언데드의 끈질김", "Undead Fortitude"), "hook": "on_hp_zero", "script": "undead_fortitude"}])

# ---------- 구조체 ----------
add("Animated Armor", "움직이는 갑옷", "combatant", 60, man("helm", "#7a7e88", armor="plate_armor", tunic="#5a5e68", feet="block", hands="fist", weight="rigid", stance={"splay": 6, "arms": 10}, skin_kind="metal", eye_color="#60d0ff", **GLOW), role="defender", multi=(2, ["slam"]))
add("Animated Flying Sword", "나는 칼", "pack", 4, odd("ooze", "blade", "#b8c4d0", "#e8f0f8", "#c09040", {"girth": 5.6, "len": 34}, eye_color="#60d0ff"), role="skirmisher", id="flying_sword")
add("Clay Golem", "진흙 골렘", "elite", 1200, man("block", "#9a6a44", body=["blocks"], feet="block", hands="fist", stance={"splay": 10, "arms": 12}, weight="rigid", skin_kind="stone", eye_color="#ffe080", mul={"shoulder": 1.35, "waist": 1.35, "depth": 1.35, "arm_r": 1.5, "leg_r": 1.45}, **GLOW), role="brute", traits=[MAGIC, ("acid_absorption", "산 흡수", "Acid Absorption")], multi=(2, ["slam"]), extra={"push_immune": True},
    acts={"slam": {"damage": [{"dice": "1d10+5", "damage_type": "bludgeoning"}], "on_hit": [dmg("1d12", "acid", reduce_hp_max=True)]}})
add("Flesh Golem", "살 골렘", "elite", 200, man("corpse", "#8a9a80", "#1e1a18", "#3a2e28", ["muscle", "wounds"], "bare", "fist", {"splay": 10, "arms": 14, "neck": 8}, "heavy", mul={"shoulder": 1.35, "chest": 1.2, "arm_r": 1.4, "leg_r": 1.3}, eye_color="#e0ff80", scale=1.15, **GLOW), role="brute", traits=[MAGIC, ("lightning_absorption", "번개 흡수", "Lightning Absorption"), FRENZY], multi=(2, ["slam"]),
    extra={"when_hurt": [{"types": ["fire"], "condition": {"id": "weak_grip", "turns": 1}}]}, note="광란(원문은 아무나 때린다)은 피투성이 광란(공격 유리)으로 옮겼다.")
add("Homunculus", "호문쿨루스", "pack", 2, man("gaunt", "#8a6a54", body=["wounds"], feet="claw", hands="claw", stance={"crouch": 24, "arms": 14, "neck": 14}, weight="light", template="small", ex=["wings", "fangs"], wing_color="#6a4a3c", wing_span=16, eye_color="#d8f060", hunch=12, **GLOW), role="skirmisher", acts={"bite": {"damage": [{"dice": "1", "damage_type": "piercing"}], "on_hit": [cond("poisoned", 2, save={"ability": "con", "dc": 12})]}})

# ---------- 거인·오니 ----------
add("Hill Giant", "언덕거인", "elite", 2300, man("brute", "#a8805c", "#4a3422", "#5a4630", ["belly", "loin", "muscle"], "bare", "fist", {"crouch": 10, "splay": 12, "arms": 14, "neck": 10}, "heavy", ex=["beard"], armor="hide_armor", weapon="greatclub", mul={"shoulder": 1.25, "waist": 1.35, "depth": 1.25, "arm_r": 1.3, "leg_r": 1.3, "head_r": 0.82}, eye_color="#5a3a20"), role="brute", multi=(2, ["tree_club", "trash_lob"]))
add("Oni", "오니", "miniboss", 320, man("devil", "#3a5a8a", "#e8e0d8", "#5a2a24", ["muscle", "loin"], "claw", "claw", {"splay": 10, "arms": 12, "neck": 6}, "heavy", "up", ex=["tusks"], armor="half_plate_armor", weapon="glaive", horn_color="#e8d8b0", mul={"shoulder": 1.25, "arm_r": 1.2, "leg_r": 1.15}, hair_style="hair_messy", eye_color="#ffd040", **GLOW), role="brute", multi=(2, ["claw", "nightmare_ray"]),
    acts={"nightmare_ray": {"on_hit": [cond("frightened", 1)]}}, traits=[{"id": "regeneration", "name": N("재생", "Regeneration"), "amount": 10, "stopped_by": []}], spells={"ability": "cha", "dc": 13, "uses": [{"id": "sleep", "per_day": 1, "spells": ["sleep"]}, {"id": "charm_person", "per_day": 1, "spells": ["charm_person"]}]}, note="모습 바꾸기·투명은 뺐다.")

# ---------- 식물 ----------
add("Awakened Tree", "깨어난 나무", "combatant", 3000, man("shaggy", "#6a5236", "#4a6a2e", body=["fur", "mane", "spines"], feet="block", hands="claw", stance={"splay": 10, "arms": 24}, weight="rigid", skin_kind="wood", eye_color="#ffd060", mul={"arm": 1.3, "arm_r": 0.9, "leg": 0.8, "leg_r": 1.4, "waist": 1.1}, horn_color="#5a4630", **GLOW), role="brute")
add("Shambling Mound", "썩은 덩굴무지", "elite", 600, man("shaggy", "#3e5230", "#5a7a34", body=["fur", "mane", "belly", "rocks"], feet="block", hands="fist", stance={"crouch": 14, "splay": 14, "arms": 20, "neck": 14}, weight="heavy", skin_kind="fur", eye_color="#e8f070", mul={"shoulder": 1.4, "waist": 1.6, "depth": 1.5, "arm": 1.2, "arm_r": 1.7, "leg_r": 1.6, "leg": 0.8}, **GLOW), role="brute", multi=(3, ["charged_tendril"]), traits=[("lightning_absorption", "번개 흡수", "Lightning Absorption")],
    acts={"charged_tendril": {"on_hit": [{"type": "push", "toward": True, "tiles": 1}]}, "engulf": {"range_tiles": 1, "targets": 1, "recharge": "5-6", "fail": [cond("engulfed", -1, escape_dc=14, dice="3d6", max_size="medium")]}}, note="갇힌 이가 받는 피해는 번개 대신 산(같은 3d6).")
add("Treant", "나무지기", "miniboss", 6000, man("shaggy", "#5a4630", "#3e5a2a", body=["fur", "mane", "spines", "rocks"], feet="block", hands="fist", stance={"splay": 12, "arms": 18}, weight="heavy", ex=["beard"], skin_kind="wood", eye_color="#ffc850", horn_color="#4a3a26", mul={"shoulder": 1.3, "arm": 1.25, "arm_r": 1.3, "leg_r": 1.6, "leg": 0.85, "waist": 1.25}, **GLOW), role="brute", multi=(2, ["slam"]), extra={"push_immune": True}, note="나무 깨우기는 뺐다 — 곁에 깨어난 나무를 함께 둔다.")
add("Violet Fungus", "보랏빛 균사", "pack", 60, odd("ooze", "trunk", "#6a3a7a", "#b878c8", "#4a2458", {"girth": 5.5, "len": 22}, eye_color="#d8a0ff"), role="defender", multi=(2, ["rotting_touch"]))

# ---------- 사람 ----------
MOVE = "skirmisher"
add("Assassin", "암살자", "miniboss", 70, folk("#a8886c", "#1c1618", "#1e1c26", armor="studded_leather_armor", cloak="cloak_of_protection", cloak_color="#14121a", head={"shape": "hood", "color": "#14121a"}, weapon="shortsword", ranged="light_crossbow", outfit_parts=["muffler", "bandolier"], accent="#6a1420"), MOVE, "assassin", multi=(3, ["shortsword", "light_crossbow"]), bonus=[NIMBLE])
add("Berserker", "광전사", "combatant", 95, folk("#b88a68", "#8a4a2a", "#5a4030", armor="hide_armor", weapon="greataxe", extras=["beard"], hair_style="hair_messy", eye_style="eye_fierce", outfit_parts=["fur_mantle"], accent="#6a5a48", face_marks=[{"x": -0.5, "y": 0.0, "rows": ["R", "R"], "color": "#a83028"}]), role="brute", traits=[FRENZY])
add("Gladiator", "검투사", "miniboss", 95, folk("#8a6248", "#1e1614", "#7a2a22", armor="breastplate", weapon="spear", offhand="shield", helmet="#a8803a", outfit_parts=["great_pauldrons"], accent="#a8803a", body_mul={"arm_r": 1.2, "shoulder": 1.1}), role="brute", multi=(3, ["spear", "shield_bash"]),
    acts={"shield_bash": {"fail": [dmg("2d4+4", "bludgeoning"), cond("prone", max_size="medium")], "replaces_attack": True, "recharge": "5-6"}})
add("Knight", "기사", "elite", 95, folk("#c8a488", "#6a4a2a", "#3a4a6a", armor="plate_armor", weapon="greatsword", ranged="heavy_crossbow", helmet="#8a909a", outfit_parts=["tabard"], accent="#3a5a8a", accent2="#d8c070"), role="defender", multi=(2, ["greatsword", "heavy_crossbow"]))
add("Mage", "마법사", "elite", 65, folk("#c8a890", "#8a8478", "#2e2a5a", armor="robe_of_woven_arcana", weapon="quarterstaff", extras=["beard"], outfit_parts=["stole"], accent="#7a6ad0", accent2="#c8b8ff", hair_style="hair_long"), MOVE, "caster", multi=(3, ["arcane_burst"]),
    spells={"ability": "int", "dc": 14, "attack": 6, "at_will": ["light", "mage_hand"], "uses": [{"id": "fireball", "per_day": 2, "spells": ["fireball"]}, {"id": "cone_of_cold", "per_day": 1, "spells": ["cone_of_cold"]}, {"id": "misty_step", "per_day": 3, "spells": ["misty_step"], "cost": "bonus_action"}, {"id": "shield", "per_day": 3, "spells": ["shield", "counterspell"]}]})
add("Scout", "척후", "pack", 68, folk("#a07a5a", "#3a2a1e", "#4a5a34", armor="leather_armor", cloak="cloak_of_protection", cloak_color="#3a4a2a", weapon="shortsword", ranged="longbow", outfit_parts=["quiver"], accent="#5a4a30"), MOVE, multi=(2, ["shortsword", "longbow"]))
add("Spy", "첩자", "combatant", 65, folk("#b89478", "#2a2222", "#3a3a40", armor="leather_armor", weapon="shortsword", ranged="hand_crossbow", outfit_parts=["coat"], accent="#2a2a34"), MOVE, "assassin", bonus=[NIMBLE])
add("Guard", "경비병", "pack", 78, folk("#b88c6c", "#3a2a22", "#5a4a3a", armor="chain_shirt", weapon="spear", offhand="shield", helmet="#7a7e84", outfit_parts=["tabard"], accent="#6a5a3a"), role="defender")
add("Guard Captain", "경비대장", "elite", 88, folk("#a87a5a", "#2a1e1a", "#6a2a26", armor="splint_armor", weapon="longsword", offhand="shield", ranged="javelin", cloak="cloak_of_protection", cloak_color="#6a2420", extras=["beard"], outfit_parts=["great_pauldrons"], accent="#a88a40"), role="defender", multi=(2, ["longsword", "javelin"]))
add("Tough", "왈패", "pack", 90, folk("#b08460", "#4a3020", "#6a4a34", armor="leather_armor", weapon="mace", ranged="heavy_crossbow", hair_style="hair_short", eye_style="eye_fierce", outfit_parts=["glove_left"], accent="#4a2a22"), traits=[PACK])
add("Werewolf", "늑대인간", "elite", 110, man("hyena", "#4a4650", "#2a2830", "#5a4638", ["mane", "fur", "muscle"], "claw", "claw", {"crouch": 22, "splay": 8, "arms": 14, "neck": 18}, "light", ex=["snout", "ears_pointed"], snout_len=1.9, skin_kind="fur", hunch=16, mul={"arm": 1.2, "shoulder": 1.2}, eye_color="#ffd030", **GLOW), role="assassin", traits=[PACK], multi=(2, ["bite", "scratch"]), acts={"longbow": None}, note="늘 반늑대 모습. 옮는 저주는 뺐다.")
add("Wererat", "쥐인간", "combatant", 60, man("hyena", "#6a5a4c", "#3a322c", "#4a4434", feet="claw", hands="claw", stance={"crouch": 24, "splay": 6, "arms": 10, "neck": 20}, weight="light", ex=["snout", "ears_round", "tail"], snout_len=1.7, skin_kind="fur", hunch=22, armor="leather_armor", ranged="hand_crossbow", eye_color="#ff5030", **GLOW), MOVE, "assassin", multi=(2, ["bite", "scratch", "hand_crossbow"]), note="늘 반쥐 모습. 옮는 저주는 뺐다.")
add("Hobgoblin Captain", "홉고블린 대장", "elite", 100, folk("#b0603a", "#1e1614", "#7a201c", extras=["ears_pointed", "tusks"], anatomy={"skull": "orc", "stance": {"splay": 6, "arms": 6}}, armor="half_plate_armor", weapon="greatsword", ranged="longbow", cloak="cloak_of_protection", cloak_color="#5a1816", outfit_parts=["great_pauldrons"], accent="#c09030", eye_color="#ffb020"), role="support", multi=(2, ["greatsword", "longbow"]),
    bonus=[bonus("aura_of_authority", "호령", "Aura of Authority", recharge="5-6", rally={"condition": "war_cry", "turns": 1, "radius_tiles": 2})])
add("Bugbear Stalker", "버그베어 추적자", "elite", 145, folk("#6a4a30", "#2e2018", "#3a3428", extras=["ears_big"], anatomy={"skull": "shaggy", "feet": "claw", "hands": "claw", "body": ["fur", "mane"], "stance": {"crouch": 22, "splay": 8, "arms": 14, "neck": 16}, "weight": "heavy"}, body_mul={"arm": 1.35, "shoulder": 1.2, "arm_r": 1.25}, hunch=16, armor="studded_leather_armor", weapon="morningstar", ranged="javelin", eye_color="#e8a020"), role="assassin", multi=(2, ["morningstar", "javelin"]),
    bonus=[bonus("quick_grapple", "재빨리 붙잡기", "Quick Grapple", type="save", ability="dex", dc=13, range_tiles=2, recharge="5-6", fail=[cond("restrained", escape_dc=13, grapple=True, max_size="medium")])])

# ---------- 요정 ----------
add("Blink Dog", "깜빡개", "pack", 30, quad("canine", "#c89a50", "#f0e0b8", "#a07030", {"len": 19, "girth": 4.6, "leg": 11, "head_r": 4.1, "snout": 4, "tail": 12, "tail_tilt": -130}, ["ruff"], tail="brush", ex=["ears_pointed"], eye="#80e0ff"), role="skirmisher", bonus=[bonus("teleport", "깜빡이기", "Teleport", recharge="5-6", teleport_tiles=8)])
add("Sprite", "스프라이트", "pack", 1, folk("#c8d8a0", "#e8c060", "#4a7a3a", template="small", extras=["wings", "ears_pointed"], wing_color="#b8e8d8", wing_span=17, weapon="dagger", ranged="shortbow", hair_style="hair_bun", eye_color="#60c0a0"), MOVE, "assassin", acts={"enchanting_bow": {"damage": [{"dice": "1", "damage_type": "piercing"}], "on_hit": [cond("charmed", 1)]}, "heart_sight": None})
add("Satyr", "사티로스", "combatant", 65, folk("#c0906a", "#6a4026", "#5a6a3a", extras=["beard", "ears_pointed", "horns"], anatomy={"horns": "ram", "feet": "hoof", "body": ["fur"], "stance": {"crouch": 16}}, horn_color="#a89070", hair_style="hair_messy", eye_color="#90b040"), MOVE, "support", traits=[MAGIC],
    acts={"hooves": {"on_hit": [{"type": "push", "tiles": 2}]}, "mockery": {"recharge": "5-6"}})
add("Dryad", "드라이어드", "combatant", 45, folk("#8aa060", "#c86a30", "#5a6a34", armor="leather_armor", extras=["ears_pointed"], hair_style="hair_long", outfit_parts=["shawl"], accent="#a8642a", eye_color="#ffd060"), MOVE, "support", traits=[MAGIC], spells={"ability": "cha", "dc": 14, "uses": [{"id": "entangle", "per_day": 1, "spells": ["entangle"]}]})
add("Green Hag", "녹색 마귀할멈", "miniboss", 65, man("goblin", "#6a8a4a", "#3a4a2e", "#3a2e2a", feet="claw", hands="claw", stance={"crouch": 16, "arms": 12, "neck": 20}, weight="light", hunch=22, hair_style="hair_messy", outfit_parts=["shawl"], accent="#4a3a2a", eye_color="#ffb030", mul={"arm": 1.2}, **GLOW), role="assassin", multi=(2, ["claw"]),
    spells={"ability": "wis", "dc": 12, "attack": 4, "uses": [{"id": "ray_of_sickness", "per_day": 2, "spells": ["ray_of_sickness"]}, {"id": "invisibility", "per_day": 1, "spells": ["invisibility"]}]}, note="마귀할멈의 흉내·변장은 뺐다.")


def make(i):
    t = T[i]
    d = draft(t["srd"])
    d["id"] = i
    en = {"minotaur": "Minotaur", "flying_sword": "Flying Sword"}.get(i, t["srd"])
    d["name"] = N(t["ko"], en)
    d["xp_category"] = t["cat"]
    acts = {a["id"]: a for a in d["actions"]}
    for k, v in t.get("acts", {}).items():
        if v is None:
            acts.pop(k, None)
            continue
        a = acts.setdefault(k, {"id": k, "name": {"ko": None, "en": k.replace("_", " ").title()}})
        a.update(v)
        if a.get("area", 0) is None:
            del a["area"]
        if a.get("type") == "save":
            for x in ("bonus", "kind", "reach_tiles"):
                a.pop(x, None)
            if v.get("fail") and "success" in a and "success" not in v:
                a["success"] = [dict(e, scale=0.5) for e in v["fail"] if e["type"] == "damage"]
    for a in acts.values():
        a["name"]["ko"] = KO[a["name"]["en"]]
    d["actions"] = list(acts.values())
    if t.get("traits"):
        d["traits"] = [x if isinstance(x, dict) else {"id": x[0], "name": N(x[1], x[2])} for x in t["traits"]]
    if t.get("multi"):
        d["multiattack"] = {"count": t["multi"][0], "actions": t["multi"][1]}
    if t.get("bonus"):
        d["bonus_actions"] = t["bonus"]
    if t.get("spells"):
        d["spellcasting"] = t["spells"]
    d.update(t.get("extra", {}))
    d["weight_kg"] = t["kg"]
    d["weight_note_ko"] = "SRD에 무게가 없어 크기·종류로 추정(밀치기·던지기 한계용)."
    d["sight_cone_tiles"] = 8
    d["art"] = {"doll": t["doll"]}
    d["ai"] = t["ai"]
    if t.get("note"):
        d["notes_ko"] = t["note"]
    d["source"] = "SRD 5.2.1"
    return d


if __name__ == "__main__":
    want = sys.argv[1:] or list(T)
    for i in want:
        with open(os.path.join(ROOT, "data/monsters", i + ".json"), "w", encoding="utf-8") as f:
            f.write(json.dumps(make(i), ensure_ascii=False, indent=2) + "\n")
    print(len(want), "마리")

# 무리의 얼굴(기획서 6-8 — B12·C6): 한 종류만 서 있던 구역 일곱에 역할 하나씩. 적 수는 거의 그대로, 종류만.
#   와이트를 섞어 경험치 합을 똑같이 맞춰 보았더니 승률이 98% → 27%(일곱째 관문)까지 무너졌다(체력 82에 활까지). 그래서 약한 역할 하나만 바꾼다.
def swap(m, sid, monster, name=None, **k):
    v = {"monster": monster}
    if name:
        v["name"] = name
    v.update(k)
    spawn_set(m, sid, v)


CRIER, GHOUL = "bell_crier", "ghoul"
swap("amber_fields", "field_wraith_a_2", CRIER, T("새참을 알리던 이", "The One Who Rang for Supper"))
swap("calledan", "fest_wraith_2", CRIER, T("축제 종지기", "Festival Ringer"))
swap("seventh_gate", "square_wraith_4", GHOUL, T("성문 밑에서 굶던 이", "The One Who Starved Below the Gate"))
swap("vartan_march", "amber_wraith_2", GHOUL, T("돌아오지 못한 말몰이", "The Drover Who Never Came Back"))
# 긴 그림자 둘(200) = 종 울리는 망자 하나(200): 등불을 끄러 다니던 이
swap("amber_fields", "lamp_shade_2", CRIER, T("등불 끄던 이", "The Snuffer"))
gmap("amber_fields")["spawns"][:] = [s for s in gmap("amber_fields")["spawns"] if s["id"] != "lamp_shade_4"]
# 부서진 짐마차(ember_road)·올루네 회랑(olune_sanctum)은 그대로 둔다: 하나만 바꿔도 92% → 60%, 23% → 12~15%로 떨어졌다
# 비탈의 고블린: 전사 하나(50) = 졸개 둘(50)
swap("forest_ford", "plateau_goblin_b", "goblin_minion")
spawn("forest_ford", {"id": "plateau_goblin_c", "cell": [50, 9], "monster": "goblin_minion", "facing": [-1, 1], "faction": "ford_goblins"})
# 마른 협곡: 순례자 둘(400) = 이끄는 이 하나(450)
swap("noonhold", "gorge_ash_3", "cultist_fanatic", T("재가 되라고 말하던 이", "The One Who Preached the Ash"))
gmap("noonhold")["spawns"][:] = [s for s in gmap("noonhold")["spawns"] if s["id"] != "gorge_ash_2"]

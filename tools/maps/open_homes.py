"""물에 잠긴 종·꿔준 시장·얼어붙은 여울의 닫힌 집 열일곱 채를 연다(2026-12-27). (cd tools/maps && python3 open_homes.py [--try 맵])
 이미 연 집은 옛 겉모습 데이터가 없으므로 건너뛴다. 다시 만들려면 맵을 되돌리고 돌린다."""
import json, os, sys
from mapdump import dump
from turned import Home, drop_closed
from calledan_homes import L, look, IDLE, POINT, STEP, RUN
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../data/maps")


def oda(h):
    look(h, "oda_draft", 0.8, 0.0, ("공고문 초안", "Drafts of a Notice"), "wis", "insight", 10, ("같은 공고문을 열한 번 고쳐 썼습니다. 처음 장에는 '바엘 둔이 닫았다'라고 되어 있고, 셋째 장부터 '망가뜨렸다'로 바뀝니다. 다섯째 장의 그 낱말만 종이가 찢어지도록 눌러 썼습니다.", "The same notice, written eleven times. The first sheet says Bael Dun 'closed' it. From the third on, the word is 'broke.' On the fifth, the pen has torn through the paper at that word."), ("마을 공고문을 여러 번 고쳐 쓴 종이입니다. 귀퉁이가 그을렸습니다.", "Drafts of the village notice. The corners are scorched."))
    h.loot("db_oda_chest", 2.6, -0.6, {"gold": 40}, dc=15)
def renna(h):
    look(h, "renna_loom", -0.6, -0.2, ("짜다 만 천", "Cloth on the Loom"), "wis", "perception", 10, ("물빛 천에 지붕들이 짜여 있습니다. 못 밑의 마을입니다. 집집마다 창문에 노란 실을 한 올씩 넣었는데, 한 집만 빠져 있습니다.", "Rooftops are woven into the water-colored cloth. It's the village under the lake. Every house has one yellow thread in its window, except one."), ("푸른 천이 베틀에 반쯤 걸려 있습니다.", "Blue cloth, half finished on the loom."))
    h.loot("db_renna_basket", 1.8, 0.4, {"gold": 12, "bagel": 1}, "crate")
def nets(h):
    h.npc("db_net_widow", 0.0, 0.2, "st_net_widow", ("그물 집 사브", "Sabe of the Net House"), "commoner", {"skin": "#c8a080", "hair": "#8a8078", "tunic": "#4a5a6a"})
    look(h, "net_knots", 1.0, -0.4, ("벽의 그물", "Net on the Wall"), "dex", "sleight_of_hand", 10, ("매듭 묶은 손이 둘입니다. 하나는 왼손잡이였습니다. 왼손잡이의 매듭은 그물 가운데서 끊기고, 나머지는 다른 손이 끝까지 이어 묶었습니다.", "Two people tied these knots, and one was left-handed. The left-handed knots stop in the middle. The other hand carried on alone to the end."), ("촘촘하게 묶은 그물입니다. 한 군데도 터지지 않았습니다.", "A tight-knotted net without a single tear."))
def sunk(i):
    N = [
        lambda h: (h.fig("db_sunk_cook", -0.4, 0.2, L(1, "#5a6a6a"), POINT), look(h, "sunk_pot", 0.8, -0.4, ("진흙이 찬 솥", "Pot Full of Silt"), "int", "investigation", 10, ("솥 안 진흙을 걷어 내자 숟가락이 다섯 나옵니다. 넷은 크고 하나는 작습니다.", "You clear the silt from the pot and find five spoons. Four are large and one is small."), ("솥 안에 못 바닥 진흙이 굳어 있습니다.", "The mud of the lakebed has set hard in the pot.")), h.loot("db_sunk_box_0", 1.8, 0.4, {"gold": 18}, "crate")),
        lambda h: (h.fig("db_sunk_smith", 0.4, 0.0, L(2, "#4a4a4a"), IDLE, (-1, 0)), look(h, "sunk_wall", -1.4, 0.2, ("벽에 난 줄", "Lines on the Wall"), "int", "nature", 10, ("벽의 물자국이 세 줄입니다. 가장 낮은 줄에만 손톱 긁힌 자리가 있습니다. 물이 거기까지 찼을 때, 이 집에는 아직 움직이는 사람이 있었습니다.", "There are three waterlines on the wall. Only the lowest has fingernail marks beside it. When the water was that high, someone in this house could still move."), ("물이 빠지며 남긴 줄이 벽에 여럿 나 있습니다.", "The falling water left several lines on the wall.")), h.loot("db_sunk_box_1", 2.2, -0.4, {"gold": 26, "potion_of_healing": 1}, dc=15)),
        lambda h: (h.fig("db_sunk_kid", 0.2, 0.4, L(0, "#7a6a4a"), IDLE, (0, 1), 0.7), look(h, "sunk_boat", -0.8, 0.6, ("종이배", "Paper Boat"), "wis", "insight", 10, ("아이의 손바닥에 종이배가 놓여 있습니다. 열다섯 해를 물속에 있었는데 젖지 않았습니다. 호박빛이 배까지 함께 감쌌습니다.", "A paper boat rests on the child's palm. It spent fifteen years underwater and never got wet. The amber closed over it, too."), ("아이가 무언가를 두 손에 받쳐 들고 있습니다.", "The child is holding something up in both hands.")), h.loot("db_sunk_box_2", 1.6, -0.2, {"gold": 7}, "crate")),
        lambda h: (h.fig("db_sunk_pair_a", -0.6, 0.2, L(3, "#6a4a4a"), POINT, (1, 0)), h.fig("db_sunk_pair_b", 0.8, 0.2, L(4, "#4a5a4a"), POINT, (-1, 0)), look(h, "sunk_ring", 0.2, 0.8, ("바닥의 가락지", "Ring on the Floor"), "wis", "insight", 10, ("마주 선 두 사람 사이에 가락지가 떨어져 있습니다. 던진 것인지, 끼워 주려다 놓친 것인지는 알 수 없습니다. 둘의 표정은 양쪽 다 어울립니다.", "A ring lies between the two of them. Thrown, or dropped on its way to a finger? You can't say. Their faces would fit either."), ("진흙 속에서 무언가 반짝입니다.", "Something glints in the mud.")), h.loot("db_sunk_box_3", 2.2, -0.4, {"gold": 33}, dc=10)),
        lambda h: (h.npc("db_mud_digger", 0.2, 0.2, "st_mud_digger", ("진흙 파는 토비", "Tobb, Up to the Elbows"), "commoner", {"skin": "#b08060", "hair": "#2a2220", "tunic": "#5a4a3a"}), look(h, "sunk_bed", -1.2, -0.2, ("뒤집힌 침대", "Upturned Bed"), "str", "athletics", 10, ("침대를 들추자 나무 병정 하나와 짝 없는 양말 다섯이 나옵니다. 침대 밑은 어느 집이나 같습니다.", "You heave the bed up and find one wooden soldier and five odd socks. It's the same under every bed."), ("침대가 진흙에 단단히 박혀 있습니다.", "The bed is stuck fast in the mud."))),
        lambda h: (h.fig("db_sunk_old", 0.0, 0.2, L(2, "#5a5a6a"), IDLE), look(h, "sunk_letter", 0.8, 0.4, ("병 속의 편지", "Letter in a Bottle"), "int", "history", 10, ("「[letter]물이 들면 북쪽 언덕으로 갈 것. 나는 무릎이 아프니 기다리지 말 것. / 기다리면 혼난다.[/letter]」 병마개는 단단히 막혀 있습니다.", "\"[letter]If the water comes, make for the north hill. My knees are bad, so don't wait for me. / Wait and you'll catch it.[/letter]\" The bottle is stoppered tight."), ("진흙에 반쯤 묻힌 병 속에 종이가 있습니다.", "There's paper in a bottle half buried in the mud.")), h.loot("db_sunk_box_5", 1.4, -0.2, {"gold": 15}, "crate")),
    ]
    return N[i]
def weights(h):
    h.npc("lm_weigher", 0.0, -0.2, "st_weigher", ("저울추 깎는 놀", "Noll, Who Cuts Weights"), "commoner", {"skin": "#d8b088", "hair": "#8a8078", "tunic": "#5a5a4a"})
    look(h, "weight_set", 1.0, 0.2, ("추 한 벌", "A Set of Weights"), "int", "investigation", 10, ("'한 시간'이라고 새긴 추가 둘입니다. 하나가 조금 가볍습니다. 가벼운 쪽에 '회관 납품'이라는 꼬리표가 달려 있습니다.", "Two weights are stamped 'one hour,' and one is a little lighter. The light one is tagged 'for the Hall.'"), ("놋쇠 추가 크기대로 늘어서 있습니다.", "Brass weights, lined up by size."))
def lamps(h):
    h.npc("lm_lamplighter", 0.4, -0.2, "st_lamplighter", ("등잔 가게 미라", "Mira of the Lamp Shop"), "commoner", {"skin": "#8a5a3c", "hair": "#2a2220", "tunic": "#7a4a3a"})
    h.loot("lm_lamp_crate", -2.0, 0.2, {"oil_flask": 2, "gold": 10}, "crate")
def clock(h):
    h.npc("lm_clockmaker", 0.0, 0.2, "st_clockmaker", ("늙은 시계공 하르", "Old Harr the Clockmaker"), "commoner", {"skin": "#c8a080", "hair": "#d0c8b8", "tunic": "#4a4a5a"})
    look(h, "clock_wall", 1.0, -0.2, ("벽에 걸린 시계들", "Clocks on the Wall"), "wis", "perception", 10, ("시계 열셋이 저마다 다른 때를 가리킵니다. 귀를 기울이니 하나만 소리가 나지 않습니다. 멈춘 게 아닙니다. 그 하나만 다른 것들보다 아주 느리게 갑니다.", "Thirteen clocks tell thirteen times. Listen, and one of them makes no sound. It hasn't stopped. It's only going very much slower than the rest."), ("똑딱 소리가 겹쳐서 빗소리처럼 들립니다.", "There's so much ticking it sounds like rain."))
def eatery(h):
    h.npc("lm_cook", 0.0, -0.4, "st_market_cook", ("밥집 도나", "Donna of the Eating House"), "commoner", {"skin": "#e0bc98", "hair": "#7a3a1e", "tunic": "#a06a4a"})
    h.loot("lm_eatery_shelf", 2.2, 0.0, {"stout_stew": 1, "white_bread": 2}, "crate")
def empty(h):
    look(h, "empty_bill", 0.0, 0.2, ("문에 붙은 딱지", "Bill on the Door"), "int", "investigation", 10, ("「[letter]세 들어 살던 이 — 이레치 밀림. 이레 가져감.[/letter]」 이 방에 살던 사람은 방세 대신 한 주를 냈습니다. 침대의 이불은 반듯이 개어져 있습니다.", "\"[letter]TENANT: SEVEN DAYS IN ARREARS. SEVEN DAYS COLLECTED.[/letter]\" Whoever lived here paid the rent with a week. The blanket on the bed is neatly folded."), ("조합 도장이 찍힌 딱지입니다. 반은 뜯겨 나갔습니다.", "A slip with the Guild's stamp. Half of it has been torn away."))
    h.loot("lm_empty_box", 1.6, -0.2, {"gold": 6}, "crate")
def double(h):
    h.npc("lm_shift_day", -0.8, 0.2, "st_shift_day", ("낮에 자는 로브", "Rob, Who Sleeps Days"), "commoner", {"skin": "#b08060", "hair": "#5a3a24", "tunic": "#6a5a4a"}, (1, 0))
    look(h, "double_bed", 1.0, -0.2, ("침대에 그은 분필 줄", "Chalk Line on the Bed"), "wis", "insight", 10, ("분필 줄로 침대를 반 갈라 놓았습니다. 한쪽에 '낮', 다른 쪽에 '밤'. 줄 위에 사탕이 하나 놓여 있고 '밤 사람 먹어요'라고 적혀 있습니다.", "A chalk line divides the bed. One half says DAY, the other NIGHT. On the line sits a boiled sweet, with a note: 'For Night.'"), ("침대 한가운데 분필 줄이 그어져 있습니다.", "There's a chalk line down the middle of the bed."))
def ruin(h):
    h.fig("lm_sand_tenant", 0.2, 0.2, L(1, "#8a7a5a"), IDLE)
    look(h, "sand_floor", -0.8, 0.6, ("바닥의 모래", "Sand on the Floor"), "wis", "survival", 10, ("모래 위에 비질한 자국이 있습니다. 문가에 모래 한 무더기가 단정하게 쌓여 있습니다.", "The sand has been swept. There's a neat little pile by the door."), ("바닥이 온통 모래입니다. 발이 빠집니다.", "The floor is all sand. Your feet sink in."))
    h.loot("lm_ruin_box", 1.8, -0.2, {"gold": 11}, "crate")
def elke(h):
    look(h, "elke_mittens", 0.0, 0.0, ("벙어리장갑 한 짝", "One Mitten"), "wis", "insight", 10, ("열다섯 해 동안 해마다 한 짝씩 떴습니다. 모두 왼손입니다. 오른손 것은 그 사람이 끼고 나갔습니다.", "One mitten a year for fifteen years, every one a left. He was wearing the right ones when he went out."), ("털실로 뜬 벙어리장갑이 상자에 가득합니다.", "The box is full of knitted mittens."))

JOBS = {
    "drowned_bells": [("촌장 댁", "db_h_oda", "Elder Belm's House", 0, "scribe", oda), ("베 짜는 집", "db_h_renna", "Renna's Weaving House", 0, "weaver", renna), ("그물 집", "db_h_nets", "The Net House", 0, "fisher", nets)] + [("물에 잠겼던 집 %d" % i, "db_h_sunk_%d" % i, "Drowned House", 0, k, sunk(i)) for i, k in enumerate(["family", "store", "poor", "family", "poor", "fisher"])],
    "lent_market": [("저울추 가게", "lm_h_weights", "Weight-Cutter's Shop", 0, "smith", weights), ("등잔 가게", "lm_h_lamps", "Lamp Shop", 0, "store", lamps), ("늙은 시계공 집", "lm_h_clock", "Clockmaker's House", 0, "music", clock), ("밥집", "lm_h_eatery", "Eating House", 0, "tavern", eatery),
                    ("빈 쪽방", "lm_h_empty", "Empty Room", 0, "poor", empty), ("겹친 쪽방", "lm_h_double", "The Shared Room", 0, "poor", double), ("무너져 가는 쪽방", "lm_h_ruin", "Crumbling Room", 0, "poor", ruin)],
    "frozen_ford": [("엘케의 집", "ff_h_elke", "Elke's House", 0, "fisher", elke)],
}
SIDE = {"stopped_0": [15, 37], "stopped_1": [27, 39], "stopped_2": [46, 52], "stopped_3": [45, 62], "stopped_4": [32, 59]}
if __name__ == "__main__":
    for m, jobs in JOBS.items():
        d = json.load(open(os.path.join(ROOT, m + ".json")))
        for note, id, en, turn, kind, fill in jobs:
            if not any(b.get("closed") and b["note_ko"] == note for b in d["art"]["buildings"]): continue
            b = drop_closed(d, note); h = Home(id, note, b["rect"], turn, b["style"], b["base"], kind, outer=b["outer"], roof=b["roof"], en=en, seed=len(id))
            if "sunk" in id: h.cold()
            fill(h); d.setdefault("houses", []).append(h.data())
        for f in d.get("figures", []):  # 문간에 굳은 사람은 문 옆으로 반 걸음(들어갈 수 있게)
            if f["id"] in SIDE: f["cell"] = SIDE[f["id"]]
        if "--try" in sys.argv: m, d["id"] = "zz_" + m, "zz_" + m
        with open(os.path.join(ROOT, m + ".json"), "w") as f: f.write(dump(d))
        print(m)

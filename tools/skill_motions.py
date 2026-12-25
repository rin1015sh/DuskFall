#!/usr/bin/env python3
"""무기 스킬 동작 만들기(2026-12-12): data/rules/weapon_actions.json의 무기 액션마다 인형 동작 키를 짜서
data/rules/body_templates.json 보통 체형(medium) doll_anims에 `<액션 id>`(+ 두손 무기 `<id>_2h`)로 써 넣는다.

  python3 tools/skill_motions.py          # 써 넣기(같은 이름은 덮어씀)
  python3 tools/skill_motions.py --check  # 빠진 액션만 알림

박자(vfx.gd): 근접 = 0.26초에 맞음(SWING_HIT), 원거리 = 0.5초에 놓음(SHOT_RELEASE). 공격 굴림이 없는 것(자세·지휘·재정비·조롱·회피·끈기)은 자유.
키 = 관절 → [초, [x, y, z 도]] (doll_rig 관례: 어깨 x −90 = 앞으로 수평·−180 = 머리 위, 오른팔 z − = 바깥, 가슴 y + = 왼쪽으로 틂,
hips_pos = 엉덩이 이동[옆, 위, 앞], weapon_r x 120 = 쥔 각·180 = 팔을 곧게 이음), spin = 몸 돌기(도 — doll_rig._yaw).
키 자리마다 적지 않은 관절은 앞 키 값을 이어 쓴다(처음·끝은 쉬는 자세). 두손 변형(_2h)은 쉬는 자세만 두손 쥔 자세로, 왼팔은 IK가 자루를 쥔다.
"""
import json
import sys

PATH = "data/rules/body_templates.json"
REST = {
    "shoulder_r": [-4, 0, -6], "shoulder_l": [-4, 0, 6], "elbow_r": [-14, 0, 0], "elbow_l": [-10, 0, 0],
    "weapon_r": [120, 0, 0], "chest": [0, 0, 0], "head": [0, 0, 0], "hips_pos": [0, 0, 0],
    "hip_l": [0, 0, 0], "hip_r": [0, 0, 0], "knee_l": [0, 0, 0], "knee_r": [0, 0, 0], "foot_r": [0, 0, 0], "foot_l": [0, 0, 0],
}
REST_2H = {"shoulder_r": [-35, 25, 0], "elbow_r": [-70, 0, 0], "weapon_r": [100, 0, 45]}
BOW_REST = {"weapon_l": [0, 0, 0]}

# 다리 묶음
LUNGE = {"hip_l": [-40, 0, 0], "knee_l": [30, 0, 0], "hip_r": [24, 0, 0], "knee_r": [12, 0, 0], "foot_r": [18, 0, 0], "hips_pos": [0, -2, 3.4]}
DEEP_LUNGE = {"hip_l": [-55, 0, 0], "knee_l": [45, 0, 0], "hip_r": [30, 0, 0], "knee_r": [20, 0, 0], "foot_r": [22, 0, 0], "hips_pos": [0, -3, 4.6]}
STEP = {"hip_l": [-20, 0, 0], "knee_l": [18, 0, 0], "hip_r": [10, 0, 0], "knee_r": [6, 0, 0], "hips_pos": [0, -1, 1.4]}
CROUCH = {"hip_l": [-28, 0, 0], "knee_l": [40, 0, 0], "hip_r": [-20, 0, 0], "knee_r": [40, 0, 0], "hips_pos": [0, -3.5, 0]}
WIDE = {"hip_l": [-14, 0, 16], "knee_l": [26, 0, 0], "hip_r": [12, 0, -16], "knee_r": [22, 0, 0], "hips_pos": [0, -2.5, 0]}
KNEEL = {"hip_l": [-70, 0, 0], "knee_l": [75, 0, 0], "hip_r": [18, 0, 0], "knee_r": [105, 0, 0], "foot_r": [30, 0, 0], "hips_pos": [0, -6, 0]}
STAND = {"hip_l": [0, 0, 0], "knee_l": [0, 0, 0], "hip_r": [0, 0, 0], "knee_r": [0, 0, 0], "foot_r": [0, 0, 0], "foot_l": [0, 0, 0], "hips_pos": [0, 0, 0]}

# 팔 묶음(오른손 무기)
WIND_HIGH = {"shoulder_r": [-155, -45, -10], "elbow_r": [-65, 0, 0], "chest": [-6, -26, 0], "head": [0, 18, 0], "weapon_r": [150, 0, 0]}
SLASH_DOWN = {"shoulder_r": [-55, 40, 0], "elbow_r": [-8, 0, 0], "chest": [12, 24, 0], "head": [4, -16, 0], "weapon_r": [172, 0, 0]}
CHAMBER = {"shoulder_r": [-55, 0, -12], "elbow_r": [-125, 0, 0], "chest": [-6, -28, 0], "head": [0, 22, 0], "weapon_r": [100, 0, 0]}
THRUST = {"shoulder_r": [-92, 8, 0], "elbow_r": [-2, 0, 0], "chest": [14, 22, 0], "head": [0, -18, 0], "weapon_r": [178, 0, 0]}
OVERHEAD = {"shoulder_r": [-195, 0, -10], "elbow_r": [-70, 0, 0], "shoulder_l": [-195, 0, 10], "elbow_l": [-70, 0, 0], "chest": [-14, 0, 0], "head": [-8, 0, 0], "weapon_r": [170, 0, 0]}
GUARD_L = {"shoulder_l": [-60, 0, -10], "elbow_l": [-95, 0, 0]}
BAL_L = {"shoulder_l": [-30, 0, 40], "elbow_l": [-30, 0, 0]}


def M(*a: dict) -> dict:
    out = {}
    for d in a:
        out.update(d)
    return out


def melee(length: float, keys: list, spin: list | None = None, ranged: bool = False) -> dict:
    return {"length": length, "loop": False, "fps": 12, "keys": keys, "spin": spin, "ranged": ranged}


def bow(length: float, keys: list, spin: list | None = None) -> dict:
    return {"length": length, "loop": False, "fps": 12, "keys": keys, "spin": spin, "bow": True}


# 활 쏘기 바탕(attack_ranged): 몸을 틀고 왼팔 겨눔 → 시위 당김 → 0.5 놓음 → 손이 뒤로 튐
def bow_keys(aim=None, draw=None, rel=None, after=None, pre=None, t_draw=0.15, aim_x=-88.0) -> list:
    aim = aim or {}
    base_aim = M({"chest": [-4, -35, 0], "head": [0, 30, 0], "shoulder_l": [aim_x, 0, 0], "elbow_l": [-6, 0, 0], "weapon_l": [90, 0, 0],
                  "shoulder_r": [-88, 0, 0], "elbow_r": [-40, 0, 0], "hip_l": [-14, 0, 0], "hip_r": [10, 0, 0], "knee_l": [8, 0, 0], "hips_pos": [0, -0.6, 0]}, aim)
    # draw = 시위 당김(doll_bow.draw — x 0 시위 제자리 ~ 1 턱밑, y 1 = 놓음): 당기는 동안 오른손은 IK가 시위에 붙인다(2026-12-13)
    base_aim["draw"] = [0.05, 0, 0]
    full = M(base_aim, {"shoulder_r": [aim_x + 8, 0, -10], "elbow_r": [-135, 0, 0], "draw": [1, 0, 0]}, draw or {})
    release = M(full, {"shoulder_r": [aim_x + 4, 0, -14], "elbow_r": [-125, 0, 0], "chest": [base_aim["chest"][0] - 2, base_aim["chest"][1] - 3, 0],
                       "draw": [1, 1, 0]}, rel or {})
    out = []
    if pre:
        out += pre
    out += [(t_draw, base_aim), (0.45, full), (0.5, full), (0.54, release), (0.6, {"draw": [1, 1, 0]})]
    # 놓은 뒤 따라 빠진 손(IK)이 동작 키 자세로 돌아오는 박자: 놓을 때·뒤에 팔 동작(rel·after의 shoulder_r)이 있으면 빨리(0.66),
    # 없으면 끝까지 천천히(build가 길이 직전에 [0, 1, 0]) — 0.61에 바로 키 자세로 튀면 팔이 몸 뒤로 숨어 사라져 보였다
    if "shoulder_r" in (rel or {}) or any("shoulder_r" in p for _, p in (after or [])):
        out += [(0.66, {"draw": [0, 1, 0]})]
    if after:
        out += after
    return out


MOTIONS = {
    # ---------- 무기별 ----------
    "wa_crushing_blow": melee(0.85, [  # 웅크렸다 뛰어올라 머리 위에서 온몸으로 내려찍기
        (0.1, M(CROUCH, {"hips_pos": [0, -2, -0.5], "shoulder_r": [30, 0, -10], "shoulder_l": [30, 0, 10], "chest": [16, 0, 0]})),
        (0.18, M(OVERHEAD, {"hips_pos": [0, 4, 1], "hip_l": [-25, 0, 0], "knee_l": [20, 0, 0], "hip_r": [-10, 0, 0], "knee_r": [30, 0, 0], "chest": [-18, 0, 0], "head": [-10, 0, 0]})),
        (0.26, {"hips_pos": [0, -4.2, 2.6], "hip_l": [-48, 0, 0], "knee_l": [55, 0, 0], "hip_r": [12, 0, 0], "knee_r": [45, 0, 0],
                "shoulder_r": [-28, 0, 8], "elbow_r": [-6, 0, 0], "shoulder_l": [-28, 0, -8], "elbow_l": [-6, 0, 0], "chest": [38, 0, 0], "head": [14, 0, 0], "weapon_r": [176, 0, 0]}),
        (0.36, {"chest": [33, 0, 0], "hips_pos": [0, -3.6, 2.6]}), (0.44, {"chest": [36, 0, 0], "hips_pos": [0, -4, 2.6]}), (0.6, {})]),
    "wa_set_stance": melee(1.0, [  # 발을 넓게 박고 자루를 낮게 앞으로 겨눔 — 버팀
        (0.15, M(WIDE, {"chest": [8, -18, 0], "head": [0, 14, 0], "shoulder_r": [-58, 10, 0], "elbow_r": [-60, 0, 0], "weapon_r": [215, 0, 0], "shoulder_l": [-60, 0, -10], "elbow_l": [-40, 0, 0]})),
        (0.3, {"hips_pos": [0, -3.2, 0], "foot_r": [12, 0, 0]}), (0.75, {"hips_pos": [0, -3, 0]})]),
    "wa_sweep": melee(0.8, [  # 팔을 옆으로 뻗고 한 바퀴 돌며 휩쓸기
        (0.12, M(WIDE, {"shoulder_r": [-80, -50, -40], "elbow_r": [-20, 0, 0], "chest": [10, -30, 0], "weapon_r": [175, 0, 0], "shoulder_l": [-40, 0, 50]})),
        (0.26, {"shoulder_r": [-85, 20, -30], "chest": [16, 10, 0]}), (0.4, {"shoulder_r": [-80, 45, -15], "chest": [16, 25, 0]}),
        (0.55, M(WIDE, {"chest": [8, 10, 0]})), (0.62, {})],
        spin=[[0, [0, 0, 0]], [0.12, [-40, 0, 0]], [0.26, [130, 0, 0]], [0.4, [290, 0, 0]], [0.55, [360, 0, 0]], [0.8, [360, 0, 0]]]),
    "wa_ringing_blow": melee(0.78, [  # 머리 높이 옆치기 → 종처럼 울리는 떨림
        (0.14, {"shoulder_r": [-100, -70, -25], "elbow_r": [-50, 0, 0], "chest": [0, -36, 0], "head": [0, 24, 0], "weapon_r": [150, 0, 0], "hips_pos": [0, -0.8, -0.6]}),
        (0.26, M(STEP, {"shoulder_r": [-95, 48, 0], "elbow_r": [-8, 0, 0], "chest": [4, 32, 0], "head": [0, -18, 0], "weapon_r": [178, 0, 0]})),
        (0.32, {"chest": [2, 20, 0]}), (0.38, {"chest": [4, 28, 0]}), (0.44, {"chest": [2, 22, 0]}), (0.5, {"chest": [3, 26, 0]})]),
    "wa_crippling_cut": melee(0.78, [  # 낮게 웅크리며 다리를 베기
        (0.14, M(WIND_HIGH, {"hips_pos": [0, -1, -0.5]})),
        (0.26, {"hips_pos": [0, -4.5, 2.6], "hip_l": [-55, 0, 0], "knee_l": [60, 0, 0], "hip_r": [15, 0, 0], "knee_r": [55, 0, 0],
                "chest": [40, 16, 0], "head": [-16, -10, 0], "shoulder_r": [-12, 32, 0], "elbow_r": [-5, 0, 0], "weapon_r": [176, 0, 0], "shoulder_l": [-20, 0, 40]}),
        (0.46, {})]),
    "wa_knock_aside": melee(0.72, [  # 아래 왼쪽에서 위 오른쪽으로 쳐 올림
        (0.14, {"shoulder_r": [-22, 42, 10], "elbow_r": [-30, 0, 0], "chest": [10, 25, 0], "head": [0, -15, 0], "weapon_r": [160, 0, 0], "hips_pos": [0, -1.6, 0], "knee_l": [18, 0, 0], "knee_r": [18, 0, 0]}),
        (0.26, M(STEP, {"shoulder_r": [-160, -30, -25], "elbow_r": [-10, 0, 0], "chest": [-10, -25, 0], "head": [-8, 15, 0], "weapon_r": [178, 0, 0], "hips_pos": [0, 0.5, 1.5]})),
        (0.46, {})]),
    "wa_feint": melee(0.76, [  # 왼쪽으로 속이고 반대로 빠르게 베기
        (0.08, {"chest": [4, 30, 0], "head": [0, -20, 0], "shoulder_r": [-80, 40, 0], "elbow_r": [-60, 0, 0], "hips_pos": [1.6, -1, 0], **BAL_L}),
        (0.16, {"chest": [-4, -30, 0], "head": [0, 20, 0], "shoulder_r": [-140, -40, -10], "elbow_r": [-50, 0, 0], "hips_pos": [-1.6, -1, -0.5]}),
        (0.26, M(LUNGE, SLASH_DOWN)), (0.42, {})]),
    "wa_sternum_strike": melee(0.66, [  # 왼손 막고 가슴 높이로 곧게 지르기
        (0.14, M(CHAMBER, {"weapon_r": [150, 0, 0], "shoulder_l": [-75, 0, 10], "elbow_l": [-40, 0, 0], "hips_pos": [0, -1, -1]})),
        (0.26, M(LUNGE, THRUST, {"shoulder_r": [-86, 6, 0], "shoulder_l": [-40, 0, 20], "elbow_l": [-90, 0, 0], "chest": [16, 14, 0]})),
        (0.32, {"chest": [10, 14, 0]}), (0.42, {})]),
    "wa_rending_cut": melee(0.86, [  # 내려벤 뒤 거꾸로 올려 찢기(맞음 = 두 번째)
        (0.1, WIND_HIGH), (0.17, SLASH_DOWN),
        (0.26, M(LUNGE, {"shoulder_r": [-135, -50, -25], "elbow_r": [-10, 0, 0], "chest": [0, -30, 0], "head": [0, 18, 0], "weapon_r": [176, 0, 0]})),
        (0.46, {})]),
    "wa_impale": melee(0.86, [  # 깊게 찔러 비틀고 뽑기
        (0.14, M(CHAMBER, {"hips_pos": [0, -1, -1.6]})), (0.26, M(DEEP_LUNGE, THRUST, {"chest": [18, 22, 0]})),
        (0.36, {"weapon_r": [178, 70, 0], "chest": [18, 30, 0]}), (0.44, {}),
        (0.54, M(STEP, {"shoulder_r": [-70, 0, -10], "elbow_r": [-75, 0, 0], "chest": [0, -6, 0], "weapon_r": [150, 0, 0], "hips_pos": [0, -1.4, 0.6]}))]),
    "wa_pommel": melee(0.66, [  # 칼을 뒤집어 손잡이로 내리찍기
        (0.12, {"shoulder_r": [-150, 0, -10], "elbow_r": [-95, 0, 0], "weapon_r": [10, 0, 0], "chest": [-8, -10, 0], "hips_pos": [0, -0.6, -0.6]}),
        (0.26, M(LUNGE, {"shoulder_r": [-62, 10, 0], "elbow_r": [-22, 0, 0], "weapon_r": [15, 0, 0], "chest": [22, 10, 0], "head": [8, -8, 0], **GUARD_L})),
        (0.42, {})]),
    "wa_gather_strength": melee(1.1, [  # 웅크려 힘을 모았다가 무기를 머리 위로 치켜들고 포효
        (0.2, M(CROUCH, {"chest": [26, 0, 0], "head": [14, 0, 0], "shoulder_r": [12, 0, -22], "shoulder_l": [12, 0, 22], "elbow_r": [-40, 0, 0], "elbow_l": [-40, 0, 0]})),
        (0.45, M(STAND, OVERHEAD, {"hips_pos": [0, 1, 0], "chest": [-16, 0, 0], "head": [-22, 0, 0], "shoulder_r": [-190, 0, -16], "shoulder_l": [-190, 0, 16], "elbow_r": [-35, 0, 0], "elbow_l": [-35, 0, 0], "weapon_r": [178, 0, 0]})),
        (0.6, {"chest": [-12, 0, 3]}), (0.7, {"chest": [-16, 0, -3]}), (0.8, {"chest": [-12, 0, 3]}), (0.9, {"chest": [-15, 0, 0]})]),
    "wa_charging_thrust": melee(0.72, [  # 두 걸음 달려 들어 크게 찌름
        (0.06, {"hip_r": [-40, 0, 0], "knee_r": [60, 0, 0], "hip_l": [28, 0, 0], "chest": [22, 0, 0], "shoulder_r": [-40, 0, -10], "elbow_r": [-90, 0, 0], "weapon_r": [150, 0, 0], "hips_pos": [0, -1, 0.5], "shoulder_l": [30, 0, 10]}),
        (0.14, {"hip_l": [-40, 0, 0], "knee_l": [60, 0, 0], "hip_r": [28, 0, 0], "knee_r": [10, 0, 0], "hips_pos": [0, 0.2, 1.6], "shoulder_l": [-40, 0, 10]}),
        (0.26, M(DEEP_LUNGE, THRUST, {"hips_pos": [0, -2.6, 5.2], "chest": [24, 15, 0], "shoulder_l": [20, 0, 25]})), (0.46, {})]),
    "wa_follow_through": melee(0.6, [  # 빗나간 뒤 어깨로 몸통 박기(빗나감 뒤에 재생)
        (0.1, {"chest": [0, -30, 0], "hips_pos": [0, -1, -0.6]}),
        (0.22, M(LUNGE, {"chest": [20, 36, 0], "head": [10, -16, 0], "shoulder_r": [-30, 50, 0], "shoulder_l": [-20, 0, 35], "hips_pos": [0, -1.6, 3]})),
        (0.36, {})]),
    "wa_topple": melee(0.78, [  # 한 무릎 낮추며 발목 높이로 지팡이를 휘둘러 걸기
        (0.12, {"shoulder_r": [-60, -60, -40], "elbow_r": [-30, 0, 0], "chest": [10, -30, 0], "weapon_r": [175, 0, 0], "hips_pos": [0, -1.5, 0]}),
        (0.26, {"hips_pos": [0, -5.5, 1], "hip_l": [-60, 0, 0], "knee_l": [70, 0, 0], "hip_r": [10, 0, 0], "knee_r": [95, 0, 0], "foot_r": [25, 0, 0],
                "chest": [32, 30, 0], "head": [-12, -18, 0], "shoulder_r": [-25, 60, 0], "elbow_r": [-6, 0, 0], "weapon_r": [178, 0, 0]}),
        (0.46, {})],
        spin=[[0, [0, 0, 0]], [0.12, [-30, 0, 0]], [0.26, [40, 0, 0]], [0.46, [40, 0, 0]], [0.78, [0, 0, 0]]]),
    "wa_wrist_strike": melee(0.52, [  # 작게 들었다 손목만 탁 꺾어 내리침
        (0.1, {"shoulder_r": [-110, 0, -10], "elbow_r": [-70, 0, 0], "chest": [-4, -10, 0], "weapon_r": [110, 0, 0]}),
        (0.26, M(STEP, {"shoulder_r": [-66, 10, 0], "elbow_r": [-15, 0, 0], "weapon_r": [205, 0, 0], "chest": [8, 8, 0]})),
        (0.32, {"weapon_r": [165, 0, 0], "shoulder_r": [-78, 10, 0]})]),
    "wa_steady_aim": bow(1.1, bow_keys(aim=M(KNEEL, {"hips_pos": [0, -6, 0]}), t_draw=0.25)[:1] + [
        (0.5, {"chest": [-8, -35, 0]}), (0.75, {"chest": [-4, -35, 0]}), (0.9, {})]),
    "wa_hamstring": bow(0.82, bow_keys(aim=M(CROUCH, {"chest": [18, -35, 0], "head": [-10, 30, 0]}), aim_x=-62.0)),
    "wa_running_shot": melee(0.82, ranged=True, keys=[  # 옆으로 달리며 한 손으로 겨눠 쏨(손 석궁)
        (0.1, {"hips_pos": [-1.5, -0.5, 0], "hip_l": [-30, 0, 0], "knee_l": [40, 0, 0], "hip_r": [20, 0, 0], "chest": [4, -20, 0], "head": [0, 20, 0],
               "shoulder_r": [-88, 0, 0], "elbow_r": [-6, 0, 0], "weapon_r": [180, 0, 0], "shoulder_l": [-20, 0, 30]}),
        (0.22, {"hips_pos": [-3, 0.4, 0], "hip_l": [20, 0, 0], "knee_l": [10, 0, 0], "hip_r": [-30, 0, 0], "knee_r": [40, 0, 0]}),
        (0.34, {"hips_pos": [-4.5, -0.5, 0], "hip_l": [-30, 0, 0], "knee_l": [40, 0, 0], "hip_r": [20, 0, 0], "knee_r": [0, 0, 0]}),
        (0.5, {"hips_pos": [-5, -1, 0], "hip_l": [-10, 0, 0], "knee_l": [20, 0, 0]}),
        (0.56, {"shoulder_r": [-104, 0, 0], "elbow_r": [-22, 0, 0], "chest": [-6, -24, 0]}), (0.66, {"hips_pos": [-3, -0.5, 0]})]),
    "wa_piercing_bolt": melee(0.86, ranged=True, keys=[  # 넓게 버티고 두 손으로 석궁을 어깨에 — 놓는 순간 크게 반동
        (0.15, M(WIDE, {"chest": [6, -12, 0], "head": [4, 10, 0], "shoulder_r": [-88, 0, 8], "elbow_r": [-10, 0, 0], "weapon_r": [180, 0, 0],
                         "shoulder_l": [-82, 0, -28], "elbow_l": [-45, 0, 0]})),
        (0.45, {"chest": [8, -12, 0]}), (0.5, {}),
        (0.56, {"chest": [-14, -16, 0], "head": [-10, 10, 0], "hips_pos": [0, -2, -2.4], "shoulder_r": [-102, 0, 8], "elbow_r": [-24, 0, 0], "shoulder_l": [-96, 0, -28]}),
        (0.66, {})]),
    # ---------- 기법(배틀 마스터) ----------
    "wa_m_commanders_strike": melee(0.92, [  # 무기를 치켜들었다 대상을 가리키고 왼팔로 지시
        (0.15, {"shoulder_r": [-170, 0, -10], "elbow_r": [-20, 0, 0], "weapon_r": [178, 0, 0], "chest": [-8, 0, 0], "head": [-10, 0, 0]}),
        (0.35, M(STEP, {"shoulder_r": [-100, 0, 0], "elbow_r": [-4, 0, 0], "shoulder_l": [-80, 0, 60], "elbow_l": [-10, 0, 0], "chest": [6, 15, 0], "head": [-6, -10, 0]})),
        (0.65, {})]),
    "wa_m_disarming_attack": melee(0.76, [  # 낮게 겨눴다 찔러 걸고 위로 낚아챔
        (0.14, {"shoulder_r": [-50, 30, 0], "elbow_r": [-60, 0, 0], "weapon_r": [150, 0, 0], "chest": [6, 20, 0], "head": [0, -12, 0]}),
        (0.26, M(LUNGE, {"shoulder_r": [-100, -10, 0], "elbow_r": [-5, 0, 0], "weapon_r": [178, 0, -40], "chest": [12, 10, 0]})),
        (0.36, {"shoulder_r": [-160, -20, -20], "weapon_r": [178, 0, 30], "chest": [-10, -20, 0], "hips_pos": [0, -1, 1.6]}), (0.5, {})]),
    "wa_m_distracting_strike": melee(0.8, [  # 왼손을 눈앞에 흔들어 시선을 끌고 벰
        (0.1, {"shoulder_l": [-130, 0, 40], "elbow_l": [-60, 0, 0], "chest": [0, 15, 0], "shoulder_r": [-20, -20, -20], "elbow_r": [-50, 0, 0]}),
        (0.18, {"shoulder_l": [-130, 0, 10], "shoulder_r": [-140, -40, -10]}),
        (0.26, M(LUNGE, SLASH_DOWN, {"shoulder_l": [-60, 0, 50], "elbow_l": [-20, 0, 0]})), (0.5, {})]),
    "wa_m_evasive_footwork": melee(0.82, [  # 뒤로 뛰어 물러났다 좌우로 발을 놀리며 막는 자세
        (0.1, {"hips_pos": [0, 1, -2.5], "knee_l": [20, 0, 0], "knee_r": [20, 0, 0], "shoulder_r": [-70, 20, 0], "elbow_r": [-70, 0, 0], "weapon_r": [130, 0, 0], **GUARD_L}),
        (0.25, {"hips_pos": [2.5, -1.5, -2], "chest": [0, -20, -10], "hip_l": [-10, 0, 12], "knee_l": [30, 0, 0], "knee_r": [20, 0, 0]}),
        (0.4, {"hips_pos": [-2.5, -1.5, -1.5], "chest": [0, 20, 10], "hip_l": [0, 0, 0], "hip_r": [10, 0, -12]}),
        (0.55, {"hips_pos": [0, -1, -1], "chest": [0, 0, 0], "hip_r": [0, 0, 0]})]),
    "wa_m_feinting_attack": melee(0.8, [  # 낮게 찌르는 척 → 일어서며 머리 위에서 내려침
        (0.1, {"hips_pos": [0, -3, 1], "knee_l": [30, 0, 0], "knee_r": [30, 0, 0], "chest": [25, 0, 0], "shoulder_r": [-40, 20, 0], "elbow_r": [-40, 0, 0], "weapon_r": [160, 0, 0]}),
        (0.18, M(STAND, {"hips_pos": [0, 0.5, 0], "shoulder_r": [-170, -20, -10], "elbow_r": [-50, 0, 0], "chest": [-10, -15, 0]})),
        (0.26, M(LUNGE, {"shoulder_r": [-40, 20, 5], "elbow_r": [-8, 0, 0], "chest": [22, 10, 0], "weapon_r": [176, 0, 0]})), (0.46, {})]),
    "wa_m_goading_attack": melee(0.96, [  # 가볍게 치고 물러나 손짓으로 도발
        (0.14, {"shoulder_r": [-120, -20, -10], "elbow_r": [-60, 0, 0], "chest": [-4, -15, 0]}),
        (0.26, M(STEP, {"shoulder_r": [-60, 30, 0], "elbow_r": [-10, 0, 0], "weapon_r": [170, 0, 0], "chest": [8, 15, 0]})),
        (0.45, M(STAND, {"shoulder_r": [-30, 10, -10], "elbow_r": [-40, 0, 0], "weapon_r": [130, 0, 0], "chest": [-6, 0, 0],
                         "shoulder_l": [-80, 0, 10], "elbow_l": [-20, 0, 0], "head": [-8, 0, 12]})),
        (0.55, {"elbow_l": [-100, 0, 0]}), (0.65, {"elbow_l": [-20, 0, 0]}), (0.75, {"elbow_l": [-100, 0, 0]})]),
    "wa_m_manoeuvring_attack": melee(0.9, [  # 베고 나서 왼팔을 크게 휘저어 아군에게 길을 가리킴
        (0.14, WIND_HIGH), (0.26, M(LUNGE, SLASH_DOWN)),
        (0.45, {"shoulder_l": [-90, 0, 70], "elbow_l": [-6, 0, 0], "chest": [0, -20, 0], "head": [0, 40, 0]}),
        (0.6, {"shoulder_l": [-90, -40, 70]}), (0.7, {})]),
    "wa_m_menacing_attack": melee(0.96, [  # 가슴을 펴고 포효 → 무기를 들어 내리찍고 노려봄
        (0.1, {"chest": [-18, 0, 0], "head": [-25, 0, 0], "shoulder_r": [-60, 0, -60], "shoulder_l": [-60, 0, 60], "elbow_r": [-20, 0, 0], "elbow_l": [-20, 0, 0]}),
        (0.18, {"shoulder_r": [-190, 0, -10], "elbow_r": [-60, 0, 0], "head": [-15, 0, 0]}),
        (0.26, M(LUNGE, {"shoulder_r": [-30, 10, 8], "elbow_r": [-6, 0, 0], "chest": [30, 0, 0], "head": [10, 0, 0], "weapon_r": [176, 0, 0], "hips_pos": [0, -3, 2]})),
        (0.5, {}), (0.62, {"head": [-10, 0, 0], "chest": [18, 0, 0]}), (0.75, {})]),
    "wa_m_precision_attack": melee(0.72, [  # 왼손으로 겨누고 숨을 멈춘 뒤 한 점을 찌름
        (0.14, {"shoulder_r": [-85, 0, -5], "elbow_r": [-90, 0, 0], "weapon_r": [150, 0, 0], "chest": [0, -15, 0], "head": [6, 10, 0],
                "shoulder_l": [-80, 0, 20], "elbow_l": [-50, 0, 0]}),
        (0.2, {}), (0.26, M(LUNGE, {"elbow_r": [-2, 0, 0], "weapon_r": [180, 0, 0], "chest": [10, 0, 0], "shoulder_l": [-40, 0, 30]})), (0.46, {})]),
    "wa_m_pushing_attack": melee(0.86, [  # 베고 이어서 어깨·손바닥으로 밀쳐냄
        (0.14, WIND_HIGH), (0.26, M(LUNGE, SLASH_DOWN)),
        (0.36, {"hips_pos": [0, -2, 4.6], "chest": [22, -20, 0], "shoulder_l": [-85, 0, -5], "elbow_l": [-8, 0, 0]}), (0.52, {})]),
    "wa_m_rally": melee(1.1, [  # 무기를 높이 치켜들고 왼 주먹을 흔들어 북돋움
        (0.2, {"shoulder_r": [-175, 0, -5], "elbow_r": [-5, 0, 0], "weapon_r": [178, 0, 0], "chest": [-10, 0, 0], "head": [-15, 0, 0], "hips_pos": [0, 1.2, 0]}),
        (0.4, {"shoulder_l": [-150, 0, 20], "elbow_l": [-110, 0, 0]}), (0.55, {"shoulder_l": [-170, 0, 20], "elbow_l": [-50, 0, 0]}),
        (0.7, {"shoulder_l": [-150, 0, 20], "elbow_l": [-110, 0, 0]}), (0.9, {})]),
    "wa_m_riposte": melee(0.72, [  # 머리 위로 막아낸 뒤 곧장 맞받아 찌름
        (0.1, {"shoulder_r": [-140, 30, -10], "elbow_r": [-70, 0, 0], "weapon_r": [90, 0, 0], "chest": [-8, -15, 0], "hips_pos": [0, -1, -1.5], "knee_l": [15, 0, 0]}),
        (0.18, CHAMBER), (0.26, M(LUNGE, THRUST)), (0.46, {})]),
    "wa_m_sweeping_attack": melee(0.82, [  # 낮게 반 바퀴 돌며 앞쪽을 쓸어 벰
        (0.12, M(CROUCH, {"shoulder_r": [-80, -60, -30], "elbow_r": [-20, 0, 0], "chest": [20, -30, 0], "weapon_r": [176, 0, 0], "shoulder_l": [-30, 0, 45]})),
        (0.26, {"shoulder_r": [-72, 55, 0], "chest": [22, 26, 0]}), (0.4, {"shoulder_r": [-60, 60, 0]}), (0.55, {})],
        spin=[[0, [0, 0, 0]], [0.12, [-50, 0, 0]], [0.26, [60, 0, 0]], [0.4, [90, 0, 0]], [0.82, [0, 0, 0]]]),
    "wa_m_trip_attack": melee(0.82, [  # 낮게 숙여 발목을 걸고 뒤로 잡아당김
        (0.14, {"hips_pos": [0, -3, 1], "knee_l": [35, 0, 0], "knee_r": [35, 0, 0], "shoulder_r": [-30, 20, 0], "elbow_r": [-20, 0, 0], "weapon_r": [175, 0, 0], "chest": [30, 0, 0]}),
        (0.26, M(DEEP_LUNGE, {"hips_pos": [0, -4, 2.6], "shoulder_r": [-15, 30, -5], "weapon_r": [178, 0, -30], "chest": [36, 6, 0], "head": [-14, 0, 0]})),
        (0.38, M(CROUCH, {"hips_pos": [0, -2, -1.6], "shoulder_r": [10, 0, -10], "elbow_r": [-40, 0, 0], "chest": [6, -20, 0], "head": [0, 0, 0]})), (0.55, {})]),
    # ---------- 비전 사격(활) ----------
    "wa_a_banishing": bow(0.86, bow_keys(aim={"weapon_l": [90, 0, 35], "chest": [-12, -35, 0], "head": [-8, 30, 0]}, aim_x=-104.0,
                                         after=[(0.66, {"shoulder_r": [-165, 0, -30], "elbow_r": [-10, 0, 0]})])),
    "wa_a_beguiling": bow(0.9, bow_keys(pre=[(0.1, {"hips_pos": [0, 1, 0], "shoulder_l": [-60, 0, 50], "shoulder_r": [-60, 0, -50]})],
                                        t_draw=0.26, rel={"shoulder_r": [-80, 0, -85], "elbow_r": [-4, 0, 0]}),
                        spin=[[0, [0, 0, 0]], [0.26, [360, 0, 0]], [0.9, [360, 0, 0]]]),
    "wa_a_bursting": bow(0.9, bow_keys(aim=M(CROUCH, {"chest": [10, -40, 0], "head": [-6, 34, 0]}),
                                       rel={"hips_pos": [0, -2, -2.6], "chest": [-14, -40, 0], "head": [-10, 34, 0], "shoulder_l": [-112, 0, 0]})),
    "wa_a_enfeebling": bow(0.9, bow_keys(aim={"chest": [22, -30, 0], "head": [-15, 30, 0], "hips_pos": [0, -1.2, 0]}, t_draw=0.22,
                                         rel={"shoulder_r": [-20, 0, -20], "elbow_r": [-10, 0, 0]})),
    "wa_a_grasping": bow(0.9, bow_keys(aim=M(KNEEL, {"chest": [12, -35, 0]}), aim_x=-74.0,
                                       after=[(0.66, {"shoulder_r": [-60, 0, -30], "elbow_r": [-120, 0, 0]})])),
    "wa_a_piercing": bow(0.86, bow_keys(aim=WIDE, draw={"shoulder_r": [-80, 0, -25], "elbow_r": [-150, 0, 0]},
                                        rel={"shoulder_r": [-60, 0, -90], "elbow_r": [-4, 0, 0]})),
    "wa_a_seeking": bow(0.86, bow_keys(aim={"chest": [-14, -35, 0], "head": [-18, 30, 0]}, aim_x=-125.0,
                                       after=[(0.7, {"shoulder_l": [-100, 0, 0]})])),
    "wa_a_shadow": bow(0.9, bow_keys(aim=M(CROUCH, {"chest": [16, -55, 0], "head": [-6, 45, 0], "hips_pos": [0, -3.8, 0]}),
                                     after=[(0.66, {"hips_pos": [0, -4.6, -0.8]})])),
    # ---------- 지저분한 수법 ----------
    "wa_d_flick": melee(0.62, [  # 손목으로 무기를 한 바퀴 돌려 튕겨 침, 왼손은 허리
        (0.08, {"weapon_r": [240, 0, 0], "shoulder_r": [-70, 10, -10], "elbow_r": [-60, 0, 0], "shoulder_l": [10, 0, 25], "elbow_l": [-100, 0, 0], "chest": [-4, -10, 0]}),
        (0.16, {"weapon_r": [360, 0, 0]}),
        (0.26, M(STEP, {"weapon_r": [540, 0, 0], "shoulder_r": [-78, 30, 0], "elbow_r": [-10, 0, 0], "chest": [8, 14, 0]})), (0.4, {}),
        (0.62, {"weapon_r": [480, 0, 0]})]),
    "wa_d_sand": melee(0.76, [  # 웅크려 왼손으로 흙을 쥐어 얼굴로 뿌림
        (0.12, M(CROUCH, {"hips_pos": [0, -4, 0.5], "chest": [36, 0, 0], "head": [-10, 0, 0], "shoulder_l": [-12, 0, 10], "elbow_l": [-10, 0, 0], "shoulder_r": [-40, 0, -20], "elbow_r": [-80, 0, 0]})),
        (0.26, M(STEP, {"shoulder_l": [-125, 0, -10], "elbow_l": [-8, 0, 0], "chest": [0, 12, 0], "head": [-6, 0, 0]})), (0.46, {})]),
    "wa_d_mockery": melee(1.2, [  # 허리에 손 얹고 고개 젖혀 웃다가 손을 휘저어 깔봄
        (0.2, {"shoulder_r": [10, 0, -35], "elbow_r": [-110, 0, 0], "shoulder_l": [10, 0, 35], "elbow_l": [-110, 0, 0], "chest": [-12, 0, 0], "head": [-18, 0, 0]}),
        (0.35, {"head": [-10, 15, 0], "hips_pos": [0, 0.5, 0]}), (0.5, {"head": [-18, -15, 0], "hips_pos": [0, -0.5, 0]}),
        (0.65, {"head": [-10, 15, 0], "hips_pos": [0, 0.5, 0]}),
        (0.8, {"head": [0, 0, 0], "hips_pos": [0, 0, 0], "shoulder_l": [-90, 0, 30], "elbow_l": [-30, 0, 0], "chest": [-4, 0, 0]}),
        (0.95, {"shoulder_l": [-90, -40, 30]}), (1.05, {})]),
    # ---------- 묘기(바드) ----------
    "wa_f_defensive": melee(0.86, [  # 베고 곧장 무기를 가로로 들어 막는 자세
        (0.14, WIND_HIGH), (0.26, M(LUNGE, SLASH_DOWN)),
        (0.4, M(STAND, {"hips_pos": [0, -1.5, -1], "knee_l": [14, 0, 0], "knee_r": [14, 0, 0], "shoulder_r": [-80, 40, -10], "elbow_r": [-90, 0, 0], "weapon_r": [90, 0, 0], "chest": [0, 0, 0], "head": [0, 0, 0], **GUARD_L})),
        (0.66, {})]),
    "wa_f_slashing": melee(0.86, [  # 돌며 두 번 휘둘러 앞쪽 둘을 벰
        (0.1, WIND_HIGH), (0.2, M(LUNGE, SLASH_DOWN)),
        (0.26, {"shoulder_r": [-110, -40, -30], "elbow_r": [-10, 0, 0], "chest": [10, -20, 0], "weapon_r": [176, 0, 0]}),
        (0.38, {"shoulder_r": [-80, 50, 0], "chest": [12, 26, 0]}), (0.55, {})],
        spin=[[0, [0, 0, 0]], [0.1, [-30, 0, 0]], [0.26, [180, 0, 0]], [0.38, [360, 0, 0]], [0.86, [360, 0, 0]]]),
    "wa_f_mobile": melee(0.92, [  # 치고 나서 뒤로 뛰어 물러남
        (0.14, WIND_HIGH), (0.26, M(LUNGE, SLASH_DOWN)),
        (0.38, M(CROUCH, {"hips_pos": [0, -3, 1], "chest": [20, 0, 0]})),
        (0.5, {"hips_pos": [0, 5.5, -3.5], "hip_l": [-60, 0, 0], "knee_l": [90, 0, 0], "hip_r": [-50, 0, 0], "knee_r": [90, 0, 0], "chest": [-18, 0, 0],
               "shoulder_r": [-150, 0, -30], "shoulder_l": [-150, 0, 30], "elbow_r": [-20, 0, 0], "elbow_l": [-20, 0, 0]}),
        (0.64, M(CROUCH, {"hips_pos": [0, -3, -4], "chest": [18, 0, 0], "shoulder_r": [-50, 0, -20], "shoulder_l": [-50, 0, 20]})), (0.76, {})]),
    # 원거리 무기로 쓰는 기법·묘기(아무 무기 'any')는 이 사격 — 활을 비껴 들고 재빨리 쏜 뒤 무기를 돌려 거둠
    "wa_shot": bow(0.86, bow_keys(aim={"weapon_l": [90, 0, -25]}, t_draw=0.2, rel={"shoulder_r": [-100, 0, -60]},
                                  after=[(0.68, {"weapon_l": [90, 0, 30], "shoulder_l": [-60, 0, 10]})])),
}

# 아이템 동작(2026-12-13 — 무기 대신 손 소품 doll_prop, 두손 변형 없음). 박자는 scenes/battle/vfx_items.gd 상수와 맞춘다:
# 마시기는 동작 없음(2026-12-13) · 먹이기 0.55(FEED_AT) · 바르기 0.6(COAT_AT) · 던지기·들어 던지기·흩뿌리기 0.3에 손을 떠남(THROW_RELEASE).
ITEM_MOTIONS = {
    "item_feed": melee(1.0, [  # 다가서며 숙이고 병을 대상 입께로 내밈
        (0.2, M(STEP, {"shoulder_r": [-55, 0, -8], "elbow_r": [-90, 0, 0], "chest": [6, 0, 0]})),
        (0.45, M(LUNGE, {"shoulder_r": [-88, 6, 0], "elbow_r": [-25, 0, 0], "chest": [14, 0, 0], "head": [6, 0, 0],
                         "shoulder_l": [-30, 0, 20], "elbow_l": [-30, 0, 0]})),
        (0.7, M(LUNGE, {"shoulder_r": [-95, 6, 0], "elbow_r": [-35, 0, 0], "chest": [15, 0, 0]})),
        (0.88, M(STAND, {"shoulder_r": [-30, 0, -8], "elbow_r": [-60, 0, 0], "chest": [0, 0, 0], "head": [0, 0, 0],
                         "shoulder_l": [-4, 0, 6], "elbow_l": [-10, 0, 0]}))]),
    "item_coat": melee(1.0, [  # 무기를 앞으로 눕혀 들고 왼손 병을 날 따라 기울여 바름
        (0.2, {"shoulder_r": [-55, 30, -4], "elbow_r": [-70, 0, 0], "weapon_r": [100, 0, -60], "chest": [6, 10, 0], "head": [10, 0, 0],
               "shoulder_l": [-50, -10, 6], "elbow_l": [-100, 0, 0]}),
        (0.4, {"shoulder_l": [-70, -30, 0], "elbow_l": [-80, 0, 0]}),
        (0.6, {"shoulder_l": [-78, -15, 0], "elbow_l": [-45, 0, 0], "head": [12, 0, 0]}),
        (0.75, {"shoulder_l": [-72, -28, 0], "elbow_l": [-70, 0, 0]}),
        (0.9, {"shoulder_r": [-4, 0, -6], "elbow_r": [-14, 0, 0], "weapon_r": [120, 0, 0], "chest": [0, 0, 0], "head": [0, 0, 0],
               "shoulder_l": [-4, 0, 6], "elbow_l": [-10, 0, 0]})]),
    "item_throw": melee(0.8, [  # 어깨 위로 젖혔다가 앞으로 던지고 따라 숙임
        (0.16, M({"hip_l": [-8, 0, 0], "hip_r": [14, 0, 0], "hips_pos": [0, -0.6, -0.8]},
                 {"shoulder_r": [-165, -30, -22], "elbow_r": [-95, 0, 0], "chest": [-10, -28, 0], "head": [0, 20, 0],
                  "shoulder_l": [-70, 0, 20], "elbow_l": [-20, 0, 0]})),
        (0.3, M(LUNGE, {"shoulder_r": [-105, 18, -4], "elbow_r": [-12, 0, 0], "chest": [14, 20, 0], "head": [2, -14, 0],
                        "shoulder_l": [-20, 0, 25], "elbow_l": [-30, 0, 0]})),
        (0.45, M(LUNGE, {"shoulder_r": [-55, 30, 0], "elbow_r": [-18, 0, 0], "chest": [18, 26, 0], "head": [4, -18, 0]})),
        (0.66, {})]),
    "item_heave": melee(0.9, [  # 무거운 것: 두 손으로 머리 위로 들어 올려 앞으로 내던짐
        (0.18, M(CROUCH, {"shoulder_r": [-190, 0, -12], "elbow_r": [-60, 0, 0], "shoulder_l": [-190, 0, 12], "elbow_l": [-60, 0, 0],
                          "chest": [-14, 0, 0], "head": [-6, 0, 0]})),
        (0.3, M(LUNGE, {"shoulder_r": [-100, 0, -10], "elbow_r": [-10, 0, 0], "shoulder_l": [-100, 0, 10], "elbow_l": [-10, 0, 0],
                        "chest": [18, 0, 0], "head": [4, 0, 0]})),
        (0.48, M(LUNGE, {"shoulder_r": [-60, 0, -10], "shoulder_l": [-60, 0, 10], "chest": [22, 0, 0]})),
        (0.72, {})]),
    "item_toss": melee(0.7, [  # 아래로 흔들어 흩뿌림
        (0.15, M(STEP, {"shoulder_r": [24, 0, -10], "elbow_r": [-20, 0, 0], "chest": [8, 0, 0]})),
        (0.3, M(STEP, {"shoulder_r": [-72, 0, -6], "elbow_r": [-12, 0, 0], "chest": [4, 0, 0]})),
        (0.42, {"shoulder_r": [-90, 0, -4], "elbow_r": [-8, 0, 0]}),
        (0.58, {})]),
}


def build(m: dict, two: bool) -> dict:
    rest = dict(REST)
    if two:
        rest.update(REST_2H)
    if m.get("bow"):
        rest.update(BOW_REST)
    keys = m["keys"]
    joints = set(rest.keys())
    for _, p in keys:
        joints |= set(p.keys())
    if two:
        joints -= {"shoulder_l", "elbow_l"}  # 두손: 왼팔은 IK가 자루를 쥔다
    out = {j: [[0, rest.get(j, [0, 0, 0])]] for j in joints}
    cur = {j: rest.get(j, [0, 0, 0]) for j in joints}
    for t, p in keys:
        for j in joints:
            if j in p:
                cur[j] = p[j]
            if out[j][-1][1] != cur[j] or True:
                out[j].append([t, cur[j]])
    for j in joints:
        out[j].append([m["length"], rest.get(j, [0, 0, 0])])
        # 같은 값이 이어지는 가운데 키는 줄인다(처음·끝·값이 바뀌는 앞뒤는 남김)
        ks = out[j]
        slim = [ks[0]]
        for i in range(1, len(ks) - 1):
            if not (ks[i][1] == ks[i - 1][1] == ks[i + 1][1]):
                slim.append(ks[i])
        slim.append(ks[-1])
        out[j] = slim
        if all(k[1] == rest.get(j, [0, 0, 0]) for k in slim) and j not in REST:
            del out[j]
    if "draw" in out:  # 시위 키: 같은 값이 이어지는 키는 빼고(놓은 뒤 줄어드는 박자를 지키게), 놓은 채 끝나면 길이 직전까지 천천히 줄임
        ks = [k for i, k in enumerate(out["draw"]) if k[0] <= 0.6 or k[1] != out["draw"][i - 1][1]]
        if len(ks) >= 2 and ks[-2][1] == [1, 1, 0]:
            ks.insert(len(ks) - 1, [round(m["length"] - 0.01, 3), [0, 1, 0]])
        out["draw"] = ks
    if m.get("spin"):
        out["spin"] = m["spin"]
    a = {"length": m["length"], "loop": False, "fps": m["fps"], "keys": {j: out[j] for j in sorted(out)}}  # 관절 순서 고정(다시 만들어도 diff가 작게)
    if m.get("bow") or m.get("ranged"):
        a["ranged"] = True  # 원거리 무기로 쓰는 동작(actor_view가 공격 종류와 맞을 때만 고른다)
    return a


# 마법 물품이 주는 행동(wa_g_*, 2026-12-25): 새로 짜지 않고 뜻이 비슷한 동작을 같이 쓴다
GEAR_SAME = {
    "wa_sternum_strike": ["shield_bash", "bull_rush", "guard_trade", "hurl_shoe", "unseen_grip", "shadow_noose", "clockwork_link"],
    "wa_m_riposte": ["rebuke", "counter_palm", "duel_riposte", "true_riposte"],
    "wa_gather_strength": ["spore_burst", "death_howl", "ember_guard", "giant_form", "dark_pact", "blade_shriek", "arcane_battery", "celestial_haste",
                           "favour_fire", "favour_cold", "favour_lightning", "scarlet_feast", "traitors_recovery"],
    "wa_set_stance": ["lunar_bulwark", "mirror_shell", "draw_focus", "wake_focus", "arcane_rounds"],
    "wa_m_rally": ["dusk_veil", "dark_mantle", "incense", "blade_song", "evening_dark"],
    "wa_crushing_blow": ["rough_leap"],
    "wa_m_commanders_strike": ["commanders_strike", "duel_call", "dark_curse", "storm_call", "moon_motes", "flare", "ember_glare", "blinding_beam", "web_shot"],
    "wa_m_menacing_attack": ["menace", "invigorate"],
    "wa_sweep": ["whirlwind", "cutting_wind", "storm_rush"],
    "wa_m_precision_attack": ["balanced_strike", "corrosive_strike"],
    "wa_crippling_cut": ["tendon_cut"],
    "wa_impale": ["gut", "blood_boil"],
    "wa_m_disarming_attack": ["lash", "reel_in"],
    "wa_pommel": ["haft_blow"],
    "wa_a_piercing": ["celestial_shot", "holy_bolt", "poison_mist"],
    "wa_a_banishing": ["blinding_shot", "shoving_shot"],
}
for _base, _names in GEAR_SAME.items():
    for _n in _names:
        MOTIONS["wa_g_" + _n] = MOTIONS[_base]


def main() -> None:
    acts = [e["id"] for e in json.load(open("data/rules/weapon_actions.json"))["actions"]]
    missing = [a for a in acts if a not in MOTIONS]
    if missing:
        print("동작이 없는 무기 액션:", missing)
    if "--check" in sys.argv:
        sys.exit(1 if missing else 0)
    d = json.load(open(PATH))
    tpl = [t for t in d["templates"] if t["id"] == "medium"][0]
    anims = tpl["doll_anims"]
    for name, m in MOTIONS.items():
        anims[name] = build(m, False)
        if not m.get("bow") and not m.get("ranged"):
            anims[name + "_2h"] = build(m, True)
    for name, m in ITEM_MOTIONS.items():
        a = build(m, False)
        a.pop("ranged", None)
        anims[name] = a  # 아이템 동작: 손 소품을 쥐니 두손 변형 없음
    with open(PATH, "w") as f:
        json.dump(d, f, ensure_ascii=False, indent=2)
        f.write("\n")
    print("동작 %d개(+ 두손 변형) · 아이템 동작 %d개 → %s" % (len(MOTIONS), len(ITEM_MOTIONS), PATH))


if __name__ == "__main__":
    main()

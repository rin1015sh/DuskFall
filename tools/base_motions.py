#!/usr/bin/env python3
"""기본 동작 만들기(2026-12-23 캐릭터 개편): 달리기·살금살금·멈춤·상호작용·무기 바꿔 들기, 무기별 공격(도끼·단검·맨손·할퀴기·석궁·투석),
갈래별 시전, 세기·종류별 피격, 상태 자세(엎드림·기절·공포·지침), 쓰러지는 갈래 — data/rules/body_templates.json 보통 체형 doll_anims에 써 넣는다.

  python3 tools/base_motions.py          # 써 넣기(같은 이름은 덮어씀 — 옛 동작 idle·walk·attack_slash… 은 건드리지 않는다)

박자·관절 관례는 tools/skill_motions.py와 같다(근접 0.26초에 맞음 · 원거리 0.5초에 놓음 · 시전 0.3초에 나감). hips_pos는 다리 길이에 맞춰 줄어든다(doll_rig).
"""
import copy
import json

from skill_motions import (BAL_L, CHAMBER, CROUCH, GUARD_L, KNEEL, LUNGE, M, OVERHEAD, PATH, REST, SLASH_DOWN, STAND, STEP, THRUST, WIDE, WIND_HIGH, build,
                           melee)

PALM_UP = {"shoulder_l": [-120, 0, 12], "elbow_l": [-30, 0, 0]}

# ---------- 공격 (0.26초에 맞음) ----------
ATTACKS = {
    # 도끼: 온몸으로 머리 위에서 찍고, 날이 박힌 채 버티다 뽑는다
    "attack_chop": melee(0.72, [(0.14, M(STEP, OVERHEAD, {"chest": [-16, -14, 0], "hips_pos": [0, 0.6, -1.4]})),
                                (0.2, M(STEP, {"shoulder_r": [-150, 0, 0], "elbow_r": [-30, 0, 0], "shoulder_l": [-100, 0, 0], "elbow_l": [-60, 0, 0], "chest": [4, -4, 0]})),
                                (0.26, M(LUNGE, {"shoulder_r": [-42, 14, 0], "elbow_r": [-4, 0, 0], "shoulder_l": [-20, 0, 16], "elbow_l": [-50, 0, 0], "chest": [30, 10, 0], "head": [-14, -6, 0], "weapon_r": [176, 0, 0]})),
                                (0.44, M(LUNGE, {"shoulder_r": [-34, 14, 0], "elbow_r": [-10, 0, 0], "chest": [32, 10, 0], "head": [-16, -6, 0], "weapon_r": [170, 0, 0]})),
                                (0.56, M(STEP, {"shoulder_r": [-50, 0, -6], "elbow_r": [-70, 0, 0], "chest": [6, 0, 0], "head": [0, 0, 0], "weapon_r": [130, 0, 0]}))]),
    # 되베기: 왼쪽에서 오른쪽으로 거꾸로(연속 공격의 둘째)
    "attack_slash_b": melee(0.56, [(0.12, M(STEP, {"shoulder_r": [-80, 75, 0], "elbow_r": [-75, 0, 0], "chest": [4, 34, 0], "head": [0, -26, 0], "weapon_r": [150, 0, 0]}, GUARD_L)),
                                   (0.2, M(STEP, {"shoulder_r": [-90, 30, 0], "elbow_r": [-20, 0, 0], "chest": [8, 6, 0], "head": [0, -6, 0], "weapon_r": [168, 0, 0]})),
                                   (0.26, M(LUNGE, {"shoulder_r": [-88, -30, -12], "elbow_r": [-4, 0, 0], "chest": [8, -20, 0], "head": [0, 16, 0], "weapon_r": [174, 0, 0]}, BAL_L)),
                                   (0.4, M(LUNGE, {"shoulder_r": [-70, -55, -20], "elbow_r": [-12, 0, 0], "chest": [4, -28, 0], "head": [0, 22, 0], "weapon_r": [165, 0, 0]}, BAL_L))]),
    # 단검: 낮게 파고들어 아래에서 위로 짧게 찌르고 곧바로 뺀다
    "attack_stab": melee(0.44, [(0.1, M(CROUCH, {"shoulder_r": [20, 0, -14], "elbow_r": [-105, 0, 0], "chest": [16, -26, 0], "head": [-10, 20, 0], "weapon_r": [110, 0, 0]}, GUARD_L)),
                                (0.2, M(LUNGE, {"shoulder_r": [-40, 0, 0], "elbow_r": [-70, 0, 0], "chest": [16, 0, 0], "weapon_r": [140, 0, 0]}, GUARD_L)),
                                (0.26, M(LUNGE, {"shoulder_r": [-78, 10, 0], "elbow_r": [-10, 0, 0], "chest": [12, 26, 0], "head": [-4, -20, 0], "weapon_r": [174, 0, 0]}, {"shoulder_l": [20, 0, 20], "elbow_l": [-60, 0, 0]})),
                                (0.34, M(STEP, {"shoulder_r": [-20, 0, -8], "elbow_r": [-100, 0, 0], "chest": [8, -6, 0], "head": [0, 4, 0], "weapon_r": [110, 0, 0]}, GUARD_L))]),
    # 맨손: 앞손 막고 뒷손 곧은 지르기
    "attack_unarmed": melee(0.46, [(0.1, M(STEP, {"shoulder_r": [10, 0, -16], "elbow_r": [-120, 0, 0], "shoulder_l": [-70, 0, 0], "elbow_l": [-70, 0, 0], "chest": [4, -28, 0], "head": [0, 24, 0]})),
                                   (0.26, M(LUNGE, {"shoulder_r": [-92, 6, 0], "elbow_r": [0, 0, 0], "shoulder_l": [10, 0, 14], "elbow_l": [-115, 0, 0], "chest": [10, 32, 0], "head": [0, -26, 0]})),
                                   (0.34, M(LUNGE, {"shoulder_r": [-80, 0, 0], "elbow_r": [-30, 0, 0], "shoulder_l": [-10, 0, 14], "elbow_l": [-110, 0, 0], "chest": [8, 20, 0], "head": [0, -16, 0]}))]),
    # 맨손 둘째: 돌려차기
    "attack_kick": melee(0.56, [(0.12, M({"shoulder_r": [-50, 0, -14], "elbow_r": [-100, 0, 0], "shoulder_l": [-60, 0, 10], "elbow_l": [-90, 0, 0], "chest": [-6, 20, 0], "head": [0, -14, 0],
                                         "hip_r": [-60, 0, -8], "knee_r": [100, 0, 0], "hip_l": [4, 0, 0], "knee_l": [12, 0, 0], "hips_pos": [0, -0.4, 0]})),
                                (0.26, M({"shoulder_r": [20, 0, -40], "elbow_r": [-50, 0, 0], "shoulder_l": [-60, 0, 14], "elbow_l": [-90, 0, 0], "chest": [-24, 8, 0], "head": [14, -6, 0],
                                         "hip_r": [-98, 0, -6], "knee_r": [6, 0, 0], "foot_r": [-10, 0, 0], "hip_l": [14, 0, 0], "knee_l": [8, 0, 0], "hips_pos": [0, 0, 2.0]})),
                                (0.38, M({"hip_r": [-60, 0, -8], "knee_r": [70, 0, 0], "chest": [-8, 6, 0], "hips_pos": [0, 0, 1.0], "shoulder_r": [-30, 0, -18], "elbow_r": [-90, 0, 0]}))]),
    # 할퀴기·물기(무기 없는 괴물): 두 팔을 벌려 들었다가 덮쳐 내리긁는다
    "attack_claw": melee(0.6, [(0.14, M(WIDE, {"shoulder_r": [-150, 0, -46], "elbow_r": [-50, 0, 0], "shoulder_l": [-130, 0, 50], "elbow_l": [-50, 0, 0], "chest": [-14, 0, 0], "head": [-10, 0, 0], "hips_pos": [0, -1.0, -1.6]})),
                               (0.26, M(LUNGE, {"shoulder_r": [-55, 26, 0], "elbow_r": [-20, 0, 0], "shoulder_l": [-50, -26, 0], "elbow_l": [-20, 0, 0], "chest": [30, 0, 0], "head": [-18, 0, 0]})),
                               (0.4, M(LUNGE, {"shoulder_r": [-20, 34, 0], "elbow_r": [-30, 0, 0], "shoulder_l": [-18, -34, 0], "elbow_l": [-30, 0, 0], "chest": [32, 0, 0], "head": [-20, 0, 0]}))]),
}
# ---------- 시전 (0.3초에 나감) — 갈래마다 몸짓이 다르다 ----------
CASTS = {
    # 회복·신성: 한 손을 가슴에 모았다가 하늘로 들어 올린다
    "cast_raise": melee(0.85, [(0.12, M(STAND, {"shoulder_r": [-50, 40, 0], "elbow_r": [-120, 0, 0], "shoulder_l": [-50, -40, 0], "elbow_l": [-120, 0, 0], "chest": [8, 0, 0], "head": [16, 0, 0], "hips_pos": [0, -0.8, 0]})),
                               (0.3, M(STAND, {"shoulder_r": [-172, 0, -8], "elbow_r": [-4, 0, 0], "shoulder_l": [-55, -40, 0], "elbow_l": [-115, 0, 0], "chest": [-8, 0, 0], "head": [-20, 0, 0], "hips_pos": [0, 0.8, 0]})),
                               (0.6, M(STAND, {"shoulder_r": [-166, 0, -10], "elbow_r": [-8, 0, 0], "shoulder_l": [-55, -40, 0], "elbow_l": [-115, 0, 0], "chest": [-6, 0, 0], "head": [-16, 0, 0]}))]),
    # 원뿔·선: 두 손을 허리에 모았다가 앞으로 밀어 부채처럼 편다
    "cast_sweep": melee(0.8, [(0.14, M(STEP, {"shoulder_r": [24, 0, -10], "elbow_r": [-110, 0, 0], "shoulder_l": [10, -30, 0], "elbow_l": [-110, 0, 0], "chest": [2, -34, 0], "head": [0, 28, 0], "hips_pos": [0, -1.6, -1.2]})),
                              (0.3, M(LUNGE, {"shoulder_r": [-90, 14, 0], "elbow_r": [-6, 0, 0], "shoulder_l": [-90, -14, 0], "elbow_l": [-6, 0, 0], "chest": [12, 0, 0], "head": [-4, 0, 0]})),
                              (0.56, M(LUNGE, {"shoulder_r": [-86, -16, 0], "elbow_r": [-4, 0, 0], "shoulder_l": [-86, 16, 0], "elbow_l": [-4, 0, 0], "chest": [10, 0, 0], "head": [-2, 0, 0]}))]),
    # 땅·범위 공격: 높이 든 두 손을 땅으로 내리친다
    "cast_slam": melee(0.9, [(0.14, M(STAND, {"shoulder_r": [-178, 0, -14], "elbow_r": [-20, 0, 0], "shoulder_l": [-178, 0, 14], "elbow_l": [-20, 0, 0], "chest": [-14, 0, 0], "head": [-16, 0, 0], "hips_pos": [0, 1.0, 0]})),
                             (0.3, M(KNEEL, {"shoulder_r": [-58, 0, -10], "elbow_r": [-4, 0, 0], "shoulder_l": [-58, 0, 10], "elbow_l": [-4, 0, 0], "chest": [36, 0, 0], "head": [-20, 0, 0], "hips_pos": [0, -7, 0]})),
                             (0.62, M(KNEEL, {"shoulder_r": [-54, 0, -12], "elbow_r": [-8, 0, 0], "shoulder_l": [-54, 0, 12], "elbow_l": [-8, 0, 0], "chest": [34, 0, 0], "head": [-24, 0, 0], "hips_pos": [0, -7, 0]}))]),
    # 정신·저주·조종: 한 손은 관자놀이, 다른 손은 손가락을 굽혀 움켜쥔다
    "cast_hex": melee(0.8, [(0.12, M(STAND, {"shoulder_l": [-100, -34, 0], "elbow_l": [-138, 0, 0], "shoulder_r": [-20, 0, -20], "elbow_r": [-90, 0, 0], "chest": [6, -14, 0], "head": [14, 8, 0]})),
                            (0.3, M(STEP, {"shoulder_l": [-100, -34, 0], "elbow_l": [-138, 0, 0], "shoulder_r": [-96, -10, 0], "elbow_r": [-24, 0, 0], "chest": [8, 14, 0], "head": [6, -8, 0]})),
                            (0.42, M(STEP, {"shoulder_l": [-100, -34, 0], "elbow_l": [-138, 0, 0], "shoulder_r": [-90, 20, 0], "elbow_r": [-64, 0, 0], "chest": [6, 10, 0], "head": [8, -6, 0]})),
                            (0.6, M(STEP, {"shoulder_l": [-90, -30, 0], "elbow_l": [-130, 0, 0], "shoulder_r": [-80, 10, 0], "elbow_r": [-70, 0, 0], "chest": [4, 4, 0], "head": [6, 0, 0]}))]),
    # 자기·아군 강화·방호: 두 손으로 앞에 원을 그려 감싼다
    "cast_ward": melee(0.85, [(0.12, M(STAND, {"shoulder_r": [-60, 34, 0], "elbow_r": [-70, 0, 0], "shoulder_l": [-60, -34, 0], "elbow_l": [-70, 0, 0], "chest": [10, 0, 0], "head": [10, 0, 0], "hips_pos": [0, -1.2, 0]})),
                              (0.22, M(STAND, {"shoulder_r": [-140, 10, -20], "elbow_r": [-40, 0, 0], "shoulder_l": [-140, -10, 20], "elbow_l": [-40, 0, 0], "chest": [-4, 0, 0], "head": [-4, 0, 0]})),
                              (0.3, M(STAND, {"shoulder_r": [-80, 0, -70], "elbow_r": [-20, 0, 0], "shoulder_l": [-80, 0, 70], "elbow_l": [-20, 0, 0], "chest": [-8, 0, 0], "head": [-6, 0, 0], "hips_pos": [0, 0.6, 0]})),
                              (0.6, M(STAND, {"shoulder_r": [-50, 0, -50], "elbow_r": [-40, 0, 0], "shoulder_l": [-50, 0, 50], "elbow_l": [-40, 0, 0], "chest": [-2, 0, 0], "head": [0, 0, 0]}))]),
}
# ---------- 피격 — 세기·종류·방향 ----------
STAGGER = {"hip_l": [14, 0, 0], "knee_l": [24, 0, 0], "hip_r": [-24, 0, 0], "knee_r": [30, 0, 0], "hips_pos": [0, -2.4, -4.2]}
HITS = {
    "hit_heavy": melee(0.62, [(0.06, M(STAGGER, {"chest": [-26, 16, 6], "head": [18, 0, 0], "shoulder_r": [40, 0, -60], "elbow_r": [-30, 0, 0], "shoulder_l": [40, 0, 60], "elbow_l": [-30, 0, 0]})),
                              (0.2, M(STAGGER, {"chest": [18, 8, 0], "head": [16, 0, 0], "shoulder_r": [-10, 0, -26], "elbow_r": [-50, 0, 0], "shoulder_l": [-30, -30, 0], "elbow_l": [-90, 0, 0]})),
                              (0.42, M(CROUCH, {"chest": [20, 4, 0], "head": [4, 0, 0], "shoulder_l": [-30, -30, 0], "elbow_l": [-95, 0, 0], "hips_pos": [0, -3, -2.4]}))]),
    "hit_crit": melee(0.85, [(0.05, M(STAGGER, {"chest": [-34, 34, 10], "head": [26, 24, 0], "shoulder_r": [60, 0, -80], "elbow_r": [-20, 0, 0], "shoulder_l": [30, 0, 80], "elbow_l": [-20, 0, 0], "hips_pos": [0, -1.2, -5]})),
                             (0.2, M(STAGGER, {"chest": [-10, 44, 0], "head": [10, 20, 0], "shoulder_r": [20, 0, -40], "shoulder_l": [-20, 0, 40], "hips_pos": [0, -3, -5.4]})),
                             (0.36, M(KNEEL, {"chest": [34, 10, 0], "head": [22, 0, 0], "shoulder_r": [-30, 0, -10], "elbow_r": [-30, 0, 0], "shoulder_l": [-40, -30, 0], "elbow_l": [-100, 0, 0], "hips_pos": [0, -7, -3]})),
                             (0.62, M(KNEEL, {"chest": [26, 4, 0], "head": [6, 0, 0], "shoulder_r": [-26, 0, -10], "elbow_r": [-30, 0, 0], "shoulder_l": [-36, -30, 0], "elbow_l": [-95, 0, 0], "hips_pos": [0, -6.5, -2]}))]),
    "hit_back": melee(0.42, [(0.06, M(STEP, {"chest": [26, -10, 0], "head": [-24, 0, 0], "shoulder_r": [36, 0, -30], "elbow_r": [-30, 0, 0], "shoulder_l": [36, 0, 30], "elbow_l": [-30, 0, 0], "hips_pos": [0, -1, 3]})),
                             (0.2, M(STEP, {"chest": [16, -4, 0], "head": [-6, 0, 0], "hips_pos": [0, -0.6, 1.8]}))]),
    "hit_shock": melee(0.6, [(t, M(WIDE, {"chest": [-10 * s, 8 * s, 0], "head": [-14, 12 * s, 8 * s], "shoulder_r": [-20, 0, -58 - 8 * s], "elbow_r": [-40 - 14 * s, 0, 0],
                                          "shoulder_l": [-20, 0, 58 - 8 * s], "elbow_l": [-40 + 14 * s, 0, 0], "hips_pos": [0.6 * s, -1.2, 0]})) for t, s in
                             [(0.04, 1), (0.12, -1), (0.2, 1), (0.28, -1), (0.36, 1), (0.44, -0.4)]]),
    "hit_burn": melee(0.7, [(0.06, M(STEP, {"chest": [-14, 0, 0], "head": [-16, 0, 0], "shoulder_r": [-120, 0, -30], "elbow_r": [-100, 0, 0], "shoulder_l": [-120, 0, 30], "elbow_l": [-100, 0, 0], "hips_pos": [0, -1, -2]})),
                            (0.2, M(STEP, {"chest": [10, 24, 0], "head": [10, 10, 0], "shoulder_r": [-50, 40, 0], "elbow_r": [-100, 0, 0], "shoulder_l": [-90, 0, 40], "elbow_l": [-90, 0, 0], "hips_pos": [0.8, -1.2, -1.4]})),
                            (0.34, M(STEP, {"chest": [10, -24, 0], "head": [10, -10, 0], "shoulder_r": [-90, 0, -40], "elbow_r": [-90, 0, 0], "shoulder_l": [-50, -40, 0], "elbow_l": [-100, 0, 0], "hips_pos": [-0.8, -1.2, -1.0]})),
                            (0.5, M(STEP, {"chest": [8, 10, 0], "head": [6, 0, 0], "shoulder_r": [-40, 20, 0], "elbow_r": [-80, 0, 0], "shoulder_l": [-40, -20, 0], "elbow_l": [-80, 0, 0], "hips_pos": [0, -0.6, 0]}))]),
    "hit_chill": melee(0.7, [(0.08, M(CROUCH, {"chest": [22, 0, 0], "head": [16, 0, 0], "shoulder_r": [-46, 56, 0], "elbow_r": [-112, 0, 0], "shoulder_l": [-46, -56, 0], "elbow_l": [-112, 0, 0], "hips_pos": [0, -3, -1]})),
                             (0.5, M(CROUCH, {"chest": [22, 0, 0], "head": [18, 0, 0], "shoulder_r": [-46, 56, 0], "elbow_r": [-112, 0, 0], "shoulder_l": [-46, -56, 0], "elbow_l": [-112, 0, 0], "hips_pos": [0, -3, -1]}))]),
    "hit_retch": melee(0.75, [(0.08, M(STEP, {"chest": [-8, 0, 0], "head": [-10, 0, 0], "shoulder_l": [-40, -40, 0], "elbow_l": [-100, 0, 0], "hips_pos": [0, -0.6, -1.4]})),
                              (0.26, M(CROUCH, {"chest": [48, 0, 0], "head": [18, 0, 0], "shoulder_l": [-60, -40, 0], "elbow_l": [-100, 0, 0], "shoulder_r": [-50, 0, -8], "elbow_r": [-20, 0, 0], "hips_pos": [0, -4, -1]})),
                              (0.52, M(CROUCH, {"chest": [42, 0, 0], "head": [8, 0, 0], "shoulder_l": [-60, -40, 0], "elbow_l": [-100, 0, 0], "shoulder_r": [-46, 0, -8], "elbow_r": [-24, 0, 0], "hips_pos": [0, -3.6, -1]}))]),
    "hit_mind": melee(0.75, [(0.06, M(STEP, {"chest": [-16, 0, 0], "head": [-18, 0, 0], "shoulder_r": [-128, 26, 0], "elbow_r": [-128, 0, 0], "shoulder_l": [-128, -26, 0], "elbow_l": [-128, 0, 0], "hips_pos": [0, -0.6, -2]})),
                             (0.24, M(CROUCH, {"chest": [26, 10, 0], "head": [24, 10, 0], "shoulder_r": [-126, 26, 0], "elbow_r": [-130, 0, 0], "shoulder_l": [-126, -26, 0], "elbow_l": [-130, 0, 0], "hips_pos": [0, -3, -1]})),
                             (0.54, M(CROUCH, {"chest": [26, -10, 0], "head": [24, -10, 0], "shoulder_r": [-126, 26, 0], "elbow_r": [-130, 0, 0], "shoulder_l": [-126, -26, 0], "elbow_l": [-130, 0, 0], "hips_pos": [0, -3, -1]}))]),
}
# ---------- 생활 동작 ----------
LIFE = {
    "interact": melee(0.7, [(0.2, M(STEP, {"shoulder_r": [-74, 8, 0], "elbow_r": [-22, 0, 0], "chest": [12, 14, 0], "head": [8, -8, 0]})),
                            (0.34, M(STEP, {"shoulder_r": [-66, 24, 0], "elbow_r": [-40, 0, 0], "chest": [14, 18, 0], "head": [10, -10, 0]})),
                            (0.48, M(STEP, {"shoulder_r": [-74, 4, 0], "elbow_r": [-22, 0, 0], "chest": [12, 12, 0], "head": [8, -8, 0]}))]),
    "pickup": melee(0.85, [(0.26, M(KNEEL, {"shoulder_r": [-70, 6, 0], "elbow_r": [-6, 0, 0], "shoulder_l": [-20, 0, 10], "elbow_l": [-50, 0, 0], "chest": [44, 6, 0], "head": [6, 0, 0], "hips_pos": [0, -7.5, 0]})),
                           (0.42, M(KNEEL, {"shoulder_r": [-66, 12, 0], "elbow_r": [-20, 0, 0], "shoulder_l": [-20, 0, 10], "elbow_l": [-50, 0, 0], "chest": [42, 6, 0], "head": [6, 0, 0], "hips_pos": [0, -7.5, 0]})),
                           (0.62, M(STEP, {"shoulder_r": [-40, 30, 0], "elbow_r": [-95, 0, 0], "chest": [12, 4, 0], "head": [10, 0, 0]}))]),
    # 무기 바꿔 들기: 손을 허리(등)로 가져갔다가 뽑아 든다 — 0.24초에 그림이 바뀐다(actor_motion.EQUIP_SWAP)
    "equip": melee(0.6, [(0.2, M(STAND, {"shoulder_r": [24, 60, 0], "elbow_r": [-105, 0, 0], "shoulder_l": [-10, 0, 10], "elbow_l": [-40, 0, 0], "chest": [8, 26, 0], "head": [14, -16, 0]})),
                         (0.36, M(STEP, {"shoulder_r": [-95, -20, -20], "elbow_r": [-30, 0, 0], "chest": [-4, -14, 0], "head": [0, 10, 0], "weapon_r": [165, 0, 0]}))]),
    "stop": melee(0.26, [(0.06, M(STEP, {"hip_l": [-32, 0, 0], "knee_l": [14, 0, 0], "hip_r": [18, 0, 0], "knee_r": [34, 0, 0], "chest": [-10, 0, 0], "head": [6, 0, 0], "shoulder_r": [10, 0, -16], "shoulder_l": [10, 0, 16], "hips_pos": [0, -1.8, -0.8]}))]),
}
# ---------- 멀리 쏘기(0.5초에 놓음) ----------
AIM_X = {"shoulder_r": [-84, 18, 0], "elbow_r": [-24, 0, 0], "shoulder_l": [-84, -30, 0], "elbow_l": [-22, 0, 0], "weapon_r": [184, 0, 0], "chest": [2, -8, 0], "head": [10, 8, 0]}
SHOTS = {
    # 석궁: 어깨에 대고 겨눔 → 발사 반동 → 앞코를 땅으로 내려 시위를 당겨 다시 건다
    "attack_crossbow": melee(1.25, [(0.16, M(WIDE, AIM_X)), (0.48, M(WIDE, AIM_X)),
                                    (0.54, M(WIDE, AIM_X, {"shoulder_r": [-96, 18, 0], "shoulder_l": [-96, -30, 0], "chest": [-8, -8, 0], "hips_pos": [0, -2.5, -1.4]})),
                                    (0.66, M(STEP, {"shoulder_r": [-44, 16, 0], "elbow_r": [-40, 0, 0], "shoulder_l": [-50, -34, 0], "elbow_l": [-30, 0, 0], "weapon_r": [205, 0, 0], "chest": [24, 0, 0], "head": [14, 0, 0]})),
                                    (0.86, M(STEP, {"shoulder_r": [-44, 16, 0], "elbow_r": [-40, 0, 0], "shoulder_l": [10, -20, 0], "elbow_l": [-112, 0, 0], "weapon_r": [205, 0, 0], "chest": [14, 10, 0], "head": [14, 0, 0]})),
                                    (1.02, M(STAND, {"shoulder_r": [-40, 10, 0], "elbow_r": [-50, 0, 0], "shoulder_l": [-20, 0, 0], "elbow_l": [-60, 0, 0], "weapon_r": [180, 0, 0], "chest": [6, 0, 0], "head": [6, 0, 0]}))], ranged=True),
    # 투석끈: 머리 위에서 돌리다 놓는다
    "attack_sling": melee(0.85, [(t, M(STEP, {"shoulder_r": [-168 + dx, dy, -14], "elbow_r": [-30, 0, 0], "shoulder_l": [-70, 0, 0], "elbow_l": [-20, 0, 0], "chest": [-6, -18, 0], "head": [0, 14, 0], "weapon_r": [150, a, 0]}))
                                 for t, dx, dy, a in [(0.12, 0, -20, 0), (0.2, 14, 0, 90), (0.28, 0, 20, 180), (0.36, -14, 0, 270), (0.44, 0, -20, 360)]]
                          + [(0.5, M(LUNGE, {"shoulder_r": [-88, 12, 0], "elbow_r": [-4, 0, 0], "shoulder_l": [10, 0, 16], "elbow_l": [-40, 0, 0], "chest": [16, 24, 0], "head": [0, -18, 0], "weapon_r": [178, 360, 0]})),
                             (0.64, M(LUNGE, {"shoulder_r": [-50, 26, 0], "elbow_r": [-10, 0, 0], "chest": [18, 26, 0], "head": [0, -18, 0], "weapon_r": [170, 360, 0]}))], ranged=True),
}

# ---------- 쓰러짐(끝 자세 그대로 — hold) ----------
LIE_FWD = {"hips_pos": [0, -20.5, 1], "hips": [88, 0, 0], "chest": [2, 0, 0], "head": [-6, 60, 0], "shoulder_r": [-150, 0, -30], "elbow_r": [-40, 0, 0], "shoulder_l": [-20, 0, 30], "elbow_l": [-20, 0, 0],
           "hip_r": [4, 0, 4], "hip_l": [-2, 0, -8], "knee_r": [10, 0, 0], "knee_l": [4, 0, 0]}
LIE_BACK = {"hips_pos": [0, -20.5, -1], "hips": [-90, 0, 0], "chest": [0, 0, 0], "head": [-14, 30, 0], "shoulder_r": [0, 0, -75], "elbow_r": [-30, 0, 0], "shoulder_l": [-10, 0, 60], "elbow_l": [-50, 0, 0],
            "hip_r": [-4, 0, 6], "hip_l": [-12, 0, -6], "knee_r": [8, 0, 0], "knee_l": [20, 0, 0]}


def fall(length: float, keys: list) -> dict:
    out: dict = {}
    for t, pose in keys:
        for k, v in pose.items():
            out.setdefault(k, [[0, REST.get(k, [0, 0, 0]) if k != "weapon_r" else [120, 0, 0]]]).append([t, v])
    return {"length": length, "loop": False, "hold": True, "fps": 12, "keys": {k: out[k] for k in sorted(out)}}


DOWNS = {
    # 등을 맞음: 앞으로 고꾸라짐
    "down_fwd": fall(0.7, [(0.14, {"hips_pos": [0, -4, 3], "hips": [18, 0, 0], "chest": [20, 0, 0], "head": [-20, 0, 0], "shoulder_r": [30, 0, -40], "shoulder_l": [30, 0, 40], "hip_r": [10, 0, 0], "hip_l": [-40, 0, 0], "knee_r": [30, 0, 0], "knee_l": [60, 0, 0]}),
                           (0.42, LIE_FWD), (0.7, LIE_FWD)]),
    # 기력이 다함(출혈·독·작은 상처): 무릎을 꿇었다가 옆으로 무너진다
    "down_kneel": fall(1.05, [(0.2, M(KNEEL, {"hips": [0, 0, 0], "hip_l": [-20, 0, 0], "knee_l": [100, 0, 0], "hip_r": [-20, 0, 0], "knee_r": [100, 0, 0], "hips_pos": [0, -11, -1], "chest": [20, 0, 0], "head": [26, 0, 0], "shoulder_r": [-8, 0, -8], "shoulder_l": [-30, -30, 0], "elbow_l": [-90, 0, 0]})),
                              (0.55, {"hips": [4, 0, 0], "hips_pos": [0, -12, 0], "chest": [32, 0, 0], "head": [34, 0, 0], "shoulder_r": [-4, 0, -6], "shoulder_l": [-12, 0, 6], "elbow_l": [-20, 0, 0], "hip_l": [-20, 0, 0], "knee_l": [100, 0, 0], "hip_r": [-20, 0, 0], "knee_r": [100, 0, 0], "foot_r": [30, 0, 0]}),
                              (0.85, M(LIE_FWD, {"foot_r": [0, 0, 0]})), (1.05, M(LIE_FWD, {"foot_r": [0, 0, 0]}))]),
    # 강하게 맞음: 뒤로 떠서 날아가 떨어지고 한 번 튄다
    "down_fly": fall(0.9, [(0.08, {"hips_pos": [0, 3, -3], "hips": [-30, 0, 0], "chest": [-20, 0, 0], "head": [24, 0, 0], "shoulder_r": [-60, 0, -70], "shoulder_l": [-60, 0, 70], "hip_r": [-40, 0, 0], "hip_l": [-55, 0, 0], "knee_r": [20, 0, 0], "knee_l": [30, 0, 0]}),
                           (0.3, M(LIE_BACK, {"hips_pos": [0, -12, -5], "hips": [-78, 0, 0], "hip_r": [-40, 0, 6], "hip_l": [-50, 0, -6], "head": [20, 0, 0]})),
                           (0.42, M(LIE_BACK, {"hips_pos": [0, -20.5, -5]})), (0.52, M(LIE_BACK, {"hips_pos": [0, -17.5, -5.5], "hip_r": [-20, 0, 6], "hip_l": [-26, 0, -6]})),
                           (0.64, M(LIE_BACK, {"hips_pos": [0, -20.5, -5.5]})), (0.9, M(LIE_BACK, {"hips_pos": [0, -20.5, -5.5]}))]),
}


def still(idle: dict, pose: dict, dots: dict | None = None, length: float = 3.2) -> dict:
    """머물러 있는 상태 자세: 관절은 가만히, 숨은 idle의 도트 옮기기(부위 안 도트가 지글거리지 않게)"""
    a = copy.deepcopy(idle)
    k = length / a["length"]
    a["length"] = length
    for v in a["keys"].values():
        for kf in v:
            kf[0] = round(kf[0] * k, 3)
    for j, v in pose.items():
        a["keys"][j] = [[0, v]]
    a["keys"].update(dots or {})
    a["keys"] = {j: a["keys"][j] for j in sorted(a["keys"])}
    return a


STATES = {
    # 엎드림(넘어짐): 배를 깔고 팔꿈치로 상체를 세운다
    "prone": ({"hips_pos": [0, -20.0, 0], "hips": [84, 0, 0], "chest": [-26, 0, 0], "neck": [-24, 0, 0], "head": [-20, 0, 0], "shoulder_r": [-62, 0, -16], "elbow_r": [-96, 0, 0], "shoulder_l": [-62, 0, 16], "elbow_l": [-96, 0, 0],
               "hip_r": [6, 0, 6], "hip_l": [2, 0, -8], "knee_r": [8, 0, 0], "knee_l": [30, 0, 0], "foot_r": [40, 0, 0], "foot_l": [40, 0, 0]}, 3.2),
    # 기절·무력: 무릎이 풀리고 고개와 팔이 축 늘어진다
    "stunned": ({"hips_pos": [0, -3.4, 0], "hip_r": [-24, 0, -4], "knee_r": [44, 0, 0], "hip_l": [-18, 0, 6], "knee_l": [40, 0, 0], "chest": [26, 0, 6], "neck": [8, 0, 0], "head": [22, 0, 10], "shoulder_r": [-22, 0, -4], "elbow_r": [-8, 0, 0], "shoulder_l": [-24, 0, 4], "elbow_l": [-8, 0, 0]}, 2.0),
    # 공포: 몸을 뒤로 빼고 두 팔로 앞을 막는다
    "frightened": ({"hips_pos": [0, -2.4, -1.6], "hip_r": [16, 0, -6], "knee_r": [20, 0, 0], "hip_l": [-26, 0, 6], "knee_l": [30, 0, 0], "chest": [-12, 14, 0], "head": [6, -12, 0], "shoulder_r": [-84, 26, 0], "elbow_r": [-96, 0, 0], "shoulder_l": [-92, -22, 0], "elbow_l": [-86, 0, 0]}, 1.2),
    # 중독·출혈·지침: 허리를 굽히고 한 손으로 배를 감싼다
    "weary": ({"hips_pos": [0, -1.4, 0], "hip_r": [-12, 0, -4], "knee_r": [18, 0, 0], "hip_l": [-10, 0, 4], "knee_l": [16, 0, 0], "chest": [22, 6, 0], "head": [-4, 0, 0], "shoulder_l": [-34, -44, 0], "elbow_l": [-94, 0, 0], "shoulder_r": [-22, 0, -8], "elbow_r": [-14, 0, 0]}, 2.6),
    # 숨어 멈춤: 무릎을 굽혀 낮추고 어깨를 움츠린다(걷기 sneak과 이어진다)
    "sneak_idle": ({"hips_pos": [0, -2.4, 0], "hip_r": [-30, 0, -4], "knee_r": [44, 0, 0], "foot_r": [-10, 0, 0], "hip_l": [-14, 0, 4], "knee_l": [34, 0, 0], "foot_l": [-14, 0, 0], "chest": [18, 4, 0], "head": [-10, -4, 0], "shoulder_r": [-8, 0, -6], "elbow_r": [-46, 0, 0], "shoulder_l": [-14, 0, 6], "elbow_l": [-46, 0, 0]}, 2.8),
}


def gait(length: float, n: int, hip: list, knee: list, foot: list, sh_amp: float, elbow: float, chest: float, dots: list, out: float = 4.0) -> dict:
    """걸음 고리: 오른다리 n칸 각도, 왼다리는 반 고리 뒤. dots = 엉덩이 오르내림(정수 도트)"""
    keys: dict = {}
    for sd, off, s in [("r", 0, -1), ("l", n // 2, 1)]:
        keys["hip_" + sd] = [[round(length * i / n, 4), [hip[(i + off) % n], 0, 0]] for i in range(n + 1)]
        keys["knee_" + sd] = [[round(length * i / n, 4), [knee[(i + off) % n], 0, 0]] for i in range(n + 1)]
        keys["foot_" + sd] = [[round(length * i / n, 4), [foot[(i + off) % n], 0, 0]] for i in range(n + 1)]
        lo, hi = min(hip), max(hip)
        keys["shoulder_" + sd] = [[round(length * i / n, 4), [round(((hip[(i + off + n // 2) % n] - lo) / (hi - lo) * 2 - 1) * sh_amp, 1), 0, s * out]] for i in range(n + 1)]
        keys["elbow_" + sd] = [[0, [elbow, 0, 0]]]
    keys["chest"] = [[0, [chest, 0, 0]]]
    keys["head"] = [[0, [-chest * 0.6, 0, 0]]]
    keys["hips_dot"] = [[round(length * i / n, 4), [0, dots[i % n], 0]] for i in range(n + 1)]
    return {"length": length, "loop": True, "fps": round(n / length, 3), "keys": {k: keys[k] for k in sorted(keys)}}


# 달리기: 앞발 착지 → 밀어냄 → 뒤로 차올림 → 무릎 들어 앞으로. 두 발이 다 뜨는 박자(dots 1)가 한 고리에 두 번
RUN = gait(0.64, 8, hip=[-42, -22, 4, 34, 38, 8, -34, -56], knee=[14, 26, 18, 14, 58, 104, 96, 50], foot=[6, 0, -4, -22, -30, -10, 0, 8], sh_amp=52, elbow=-86, chest=17,
           dots=[0, -1, 0, 1, 0, -1, 0, 1], out=7.0)
# 숨어 걷기(2026-12-28 다듬음 — 사용자 "살짝 수그리고, 과하거나 어색하지 않게"): 무릎을 조금 굽히고 상체만 살짝 숙여 발끝으로
SNEAK = gait(1.0, 8, hip=[-38, -28, -17, -4, 5, -12, -33, -44], knee=[28, 32, 32, 30, 36, 56, 60, 42], foot=[8, 0, 0, -8, -18, -6, 0, 8], sh_amp=10, elbow=-44, chest=19, dots=[0, 0, -1, 0, 0, 0, -1, 0])
SNEAK["keys"]["hips_pos"] = [[0, [0, -2.4, 0]]]


# ---------- 일감(마을 사람 — daily.gd·town_life.gd): 처음과 끝이 같은 고리 ----------
def cycle(length: float, keys: list) -> dict:
    joints = {j for _, p in keys for j in p} | set(REST.keys())
    joints.discard("weapon_r")
    out: dict = {j: [[t, p.get(j, REST.get(j, [0, 0, 0]))] for t, p in keys] + [[length, keys[0][1].get(j, REST.get(j, [0, 0, 0]))]] for j in sorted(joints)}
    return {"length": length, "loop": True, "fps": 10, "keys": out}


SEAT = {"hip_l": [-82, 0, 8], "knee_l": [84, 0, 0], "hip_r": [-78, 0, -8], "knee_r": [80, 0, 0], "hips_pos": [0, -11.5, -1]}
CHORES = {
    "chore_sweep": cycle(1.5, [(0.0, M(STEP, {"shoulder_r": [-52, 34, 0], "elbow_r": [-46, 0, 0], "shoulder_l": [-66, -10, 0], "elbow_l": [-40, 0, 0], "chest": [20, 20, 0], "head": [10, -6, 0]})),
                               (0.75, M(STEP, {"shoulder_r": [-46, -22, 0], "elbow_r": [-34, 0, 0], "shoulder_l": [-58, -44, 0], "elbow_l": [-52, 0, 0], "chest": [22, -20, 0], "head": [10, 8, 0]}))]),
    "chore_draw": cycle(1.4, [(0.0, M(STAND, {"shoulder_r": [-104, 6, 0], "elbow_r": [-14, 0, 0], "shoulder_l": [-62, -6, 0], "elbow_l": [-64, 0, 0], "chest": [12, 6, 0], "head": [12, 0, 0]})),
                              (0.7, M(CROUCH, {"shoulder_r": [-62, 6, 0], "elbow_r": [-66, 0, 0], "shoulder_l": [-106, -6, 0], "elbow_l": [-12, 0, 0], "chest": [18, -6, 0], "head": [14, 0, 0], "hips_pos": [0, -2.6, 0]}))]),
    "chore_tend": cycle(1.8, [(0.0, M(KNEEL, {"shoulder_r": [-66, 8, 0], "elbow_r": [-18, 0, 0], "shoulder_l": [-56, -8, 0], "elbow_l": [-34, 0, 0], "chest": [32, 4, 0], "head": [8, 0, 0], "hips_pos": [0, -7, 0]})),
                              (0.9, M(KNEEL, {"shoulder_r": [-54, 20, 0], "elbow_r": [-44, 0, 0], "shoulder_l": [-66, -12, 0], "elbow_l": [-20, 0, 0], "chest": [28, -6, 0], "head": [10, 4, 0], "hips_pos": [0, -7, 0]}))]),
    "chore_mend": cycle(1.6, [(0.0, M(SEAT, {"shoulder_r": [-40, 26, 0], "elbow_r": [-84, 0, 0], "shoulder_l": [-40, -26, 0], "elbow_l": [-84, 0, 0], "chest": [14, 0, 0], "head": [20, 0, 0]})),
                              (0.8, M(SEAT, {"shoulder_r": [-58, -10, -14], "elbow_r": [-78, 0, 0], "shoulder_l": [-40, -26, 0], "elbow_l": [-84, 0, 0], "chest": [12, -4, 0], "head": [18, 4, 0]}))]),
    "chore_talk": cycle(2.6, [(0.0, M(STAND, {"shoulder_r": [-8, 0, -10], "elbow_r": [-24, 0, 0], "head": [0, 0, 0]})),
                              (0.6, M(STAND, {"shoulder_r": [-44, 0, -24], "elbow_r": [-74, 0, 0], "chest": [2, 6, 0], "head": [-4, -4, 4]})),
                              (1.1, M(STAND, {"shoulder_r": [-34, -14, -30], "elbow_r": [-58, 0, 0], "chest": [2, -2, 0], "head": [6, 4, 0]})),
                              (1.7, M(STAND, {"shoulder_r": [-10, 0, -10], "elbow_r": [-28, 0, 0], "shoulder_l": [-26, 0, 16], "elbow_l": [-54, 0, 0], "head": [2, 0, -4]}))]),
    "chore_sit": cycle(3.6, [(0.0, M(SEAT, {"shoulder_r": [-34, 10, 0], "elbow_r": [-52, 0, 0], "shoulder_l": [-34, -10, 0], "elbow_l": [-52, 0, 0], "chest": [16, 0, 0], "head": [10, 0, 0]})),
                             (1.8, M(SEAT, {"shoulder_r": [-34, 10, 0], "elbow_r": [-52, 0, 0], "shoulder_l": [-34, -10, 0], "elbow_l": [-52, 0, 0], "chest": [19, 0, 0], "head": [14, 8, 0]}))]),
    "chore_pray": cycle(3.4, [(0.0, M(KNEEL, {"shoulder_r": [-52, 28, 0], "elbow_r": [-104, 0, 0], "shoulder_l": [-52, -28, 0], "elbow_l": [-104, 0, 0], "chest": [10, 0, 0], "head": [22, 0, 0], "hips_pos": [0, -7, 0]})),
                              (1.7, M(KNEEL, {"shoulder_r": [-52, 28, 0], "elbow_r": [-104, 0, 0], "shoulder_l": [-52, -28, 0], "elbow_l": [-104, 0, 0], "chest": [16, 0, 0], "head": [28, 0, 0], "hips_pos": [0, -7.3, 0]}))]),
    "chore_look": cycle(4.0, [(0.0, M(STAND, {"head": [-4, -26, 0], "chest": [0, -6, 0]})),
                              (1.4, M(STAND, {"shoulder_r": [-118, 20, 0], "elbow_r": [-108, 0, 0], "head": [-10, 6, 0], "chest": [-3, 0, 0]})),
                              (2.6, M(STAND, {"shoulder_r": [-118, 20, 0], "elbow_r": [-108, 0, 0], "head": [-10, 26, 0], "chest": [-3, 6, 0]}))]),
}


# ---------- 대화 몸짓(talk_pose.gd) — 한 번 하고 선 자세로. 말하는 사람이 노드가 바뀔 때 ----------
_ARMS = {"shoulder_r": [-6, 0, -8], "elbow_r": [-22, 0, 0], "shoulder_l": [-6, 0, 8], "elbow_l": [-22, 0, 0]}
_FOLD = {"shoulder_r": [-46, 42, 0], "elbow_r": [-92, 0, 0], "shoulder_l": [-40, -42, 0], "elbow_l": [-98, 0, 0]}
TALKS = {
    "say_a": melee(1.5, [(0.3, M(STAND, _ARMS, {"shoulder_r": [-46, 0, -26], "elbow_r": [-78, 0, 0], "chest": [3, 6, 0], "head": [-4, -4, 3]})),
                         (0.7, M(STAND, _ARMS, {"shoulder_r": [-34, -12, -34], "elbow_r": [-56, 0, 0], "chest": [2, -2, 0], "head": [5, 3, 0]})),
                         (1.1, M(STAND, _ARMS, {"shoulder_r": [-42, 4, -22], "elbow_r": [-70, 0, 0], "chest": [2, 2, 0], "head": [-2, -2, 0]}))]),
    "say_b": melee(1.6, [(0.35, M(STAND, {"shoulder_r": [-34, 0, -30], "elbow_r": [-64, 0, 0], "shoulder_l": [-34, 0, 30], "elbow_l": [-64, 0, 0], "chest": [4, 0, 0], "head": [-3, 0, -5]})),
                         (0.8, M(STAND, {"shoulder_r": [-26, 0, -44], "elbow_r": [-46, 0, 0], "shoulder_l": [-26, 0, 44], "elbow_l": [-46, 0, 0], "chest": [-3, 0, 0], "head": [-6, 0, 5]})),
                         (1.15, M(STAND, {"shoulder_r": [-30, 0, -26], "elbow_r": [-58, 0, 0], "shoulder_l": [-20, 0, 18], "elbow_l": [-40, 0, 0], "chest": [2, 0, 0], "head": [4, 0, 0]}))]),
    "nod": melee(1.0, [(0.18, M(STAND, _ARMS, {"head": [20, 0, 0], "chest": [5, 0, 0]})), (0.38, M(STAND, _ARMS, {"head": [-4, 0, 0]})), (0.6, M(STAND, _ARMS, {"head": [18, 0, 0], "chest": [4, 0, 0]}))]),
    "shake": melee(1.1, [(0.18, M(STAND, _ARMS, {"head": [6, 26, 0], "chest": [2, 5, 0]})), (0.42, M(STAND, _ARMS, {"head": [6, -26, 0], "chest": [2, -5, 0]})), (0.66, M(STAND, _ARMS, {"head": [6, 18, 0]}))]),
    "fold": melee(2.6, [(0.4, M(STAND, _FOLD, {"chest": [-4, 0, 0], "head": [2, 0, 4]})), (1.4, M(STAND, _FOLD, {"chest": [-5, 0, 0], "head": [6, 0, 6]})), (2.2, M(STAND, _FOLD, {"chest": [-4, 0, 0], "head": [2, 0, 4]}))]),
    "point": melee(1.4, [(0.25, M(STEP, _ARMS, {"shoulder_r": [-88, -26, 0], "elbow_r": [-6, 0, 0], "chest": [6, -14, 0], "head": [0, -8, 0]})),
                         (0.95, M(STEP, _ARMS, {"shoulder_r": [-90, -28, 0], "elbow_r": [-2, 0, 0], "chest": [6, -16, 0], "head": [0, 10, 0]}))]),
    "bow": melee(1.7, [(0.4, M(STAND, {"shoulder_r": [-44, 46, 0], "elbow_r": [-84, 0, 0], "shoulder_l": [16, 0, 14], "elbow_l": [-16, 0, 0], "chest": [28, 0, 0], "head": [18, 0, 0], "hips_pos": [0, -0.6, -1.6]})),
                       (1.0, M(STAND, {"shoulder_r": [-44, 46, 0], "elbow_r": [-84, 0, 0], "shoulder_l": [16, 0, 14], "elbow_l": [-16, 0, 0], "chest": [30, 0, 0], "head": [20, 0, 0], "hips_pos": [0, -0.6, -1.6]}))]),
    "startle": melee(1.0, [(0.1, M(STEP, {"shoulder_r": [-60, 0, -34], "elbow_r": [-96, 0, 0], "shoulder_l": [-60, 0, 34], "elbow_l": [-96, 0, 0], "chest": [-14, 0, 0], "head": [-10, 0, 0], "hips_pos": [0, 0.4, -2.4]})),
                           (0.5, M(STAND, {"shoulder_r": [-40, 0, -22], "elbow_r": [-90, 0, 0], "shoulder_l": [-40, 0, 22], "elbow_l": [-90, 0, 0], "chest": [-6, 0, 0], "head": [-2, 0, 0], "hips_pos": [0, 0, -1.2]}))]),
}
# ---------- 만지는 몸짓(scene_explore._reach) — 무엇을 만지느냐에 따라 ----------
TOUCH = {
    # 장치: 두 손으로 자루를 쥐고 몸무게로 끌어내린다
    "pull": melee(0.95, [(0.2, M(STEP, {"shoulder_r": [-120, 10, 0], "elbow_r": [-20, 0, 0], "shoulder_l": [-116, -10, 0], "elbow_l": [-22, 0, 0], "chest": [4, 0, 0], "head": [-8, 0, 0]})),
                         (0.34, M(STEP, {"shoulder_r": [-116, 10, 0], "elbow_r": [-30, 0, 0], "shoulder_l": [-112, -10, 0], "elbow_l": [-32, 0, 0], "chest": [0, 0, 0], "head": [-6, 0, 0], "hips_pos": [0, -0.6, -1.0]})),
                         (0.6, M(CROUCH, {"shoulder_r": [-44, 8, 0], "elbow_r": [-40, 0, 0], "shoulder_l": [-42, -8, 0], "elbow_l": [-42, 0, 0], "chest": [18, 0, 0], "head": [4, 0, 0], "hips_pos": [0, -3.4, -2.0]}))]),
    # 자물쇠: 무릎 꿇고 눈높이에서 두 손끝을 놀린다
    "pick_lock": melee(1.5, [(0.3, M(KNEEL, {"shoulder_r": [-62, 16, 0], "elbow_r": [-52, 0, 0], "shoulder_l": [-62, -16, 0], "elbow_l": [-52, 0, 0], "chest": [12, 0, 0], "head": [10, 0, 0], "hips_pos": [0, -7, 0]})),
                             (0.6, M(KNEEL, {"shoulder_r": [-68, 10, 0], "elbow_r": [-44, 0, 0], "shoulder_l": [-62, -16, 0], "elbow_l": [-52, 0, 0], "chest": [14, 3, 0], "head": [12, 8, 0], "hips_pos": [0, -7, 0]})),
                             (0.85, M(KNEEL, {"shoulder_r": [-60, 20, 0], "elbow_r": [-56, 0, 0], "shoulder_l": [-66, -12, 0], "elbow_l": [-46, 0, 0], "chest": [14, -3, 0], "head": [12, -6, 0], "hips_pos": [0, -7, 0]})),
                             (1.15, M(KNEEL, {"shoulder_r": [-70, 8, 0], "elbow_r": [-40, 0, 0], "shoulder_l": [-62, -16, 0], "elbow_l": [-52, 0, 0], "chest": [12, 0, 0], "head": [8, 0, 0], "hips_pos": [0, -7, 0]}))]),
    # 상자: 뚜껑을 두 손으로 들어 올리고 들여다본다
    "open_lid": melee(1.0, [(0.22, M(CROUCH, {"shoulder_r": [-52, 8, 0], "elbow_r": [-14, 0, 0], "shoulder_l": [-52, -8, 0], "elbow_l": [-14, 0, 0], "chest": [30, 0, 0], "head": [4, 0, 0], "hips_pos": [0, -3.4, -1.0]})),
                            (0.5, M(STEP, {"shoulder_r": [-104, 6, 0], "elbow_r": [-24, 0, 0], "shoulder_l": [-104, -6, 0], "elbow_l": [-24, 0, 0], "chest": [10, 0, 0], "head": [16, 0, 0]})),
                            (0.72, M(STEP, {"shoulder_r": [-96, 6, 0], "elbow_r": [-24, 0, 0], "shoulder_l": [-60, -6, 0], "elbow_l": [-24, 0, 0], "chest": [20, 0, 0], "head": [18, 0, 0]}))]),
    # 뒤지기: 한 무릎 꿇고 두 손을 번갈아 넣는다
    "search": melee(1.4, [(0.26, M(KNEEL, {"shoulder_r": [-64, 6, 0], "elbow_r": [-10, 0, 0], "shoulder_l": [-30, 0, 8], "elbow_l": [-60, 0, 0], "chest": [38, 8, 0], "head": [6, 0, 0], "hips_pos": [0, -7.5, 0]})),
                          (0.56, M(KNEEL, {"shoulder_r": [-34, 0, -8], "elbow_r": [-56, 0, 0], "shoulder_l": [-64, -6, 0], "elbow_l": [-10, 0, 0], "chest": [38, -8, 0], "head": [8, 0, 0], "hips_pos": [0, -7.5, 0]})),
                          (0.86, M(KNEEL, {"shoulder_r": [-66, 8, 0], "elbow_r": [-8, 0, 0], "shoulder_l": [-40, 0, 8], "elbow_l": [-50, 0, 0], "chest": [40, 6, 0], "head": [6, 0, 0], "hips_pos": [0, -7.5, 0]})),
                          (1.12, M(STEP, {"shoulder_r": [-40, 30, 0], "elbow_r": [-95, 0, 0], "chest": [12, 4, 0], "head": [10, 0, 0]}))]),
    # 읽기·살피기: 허리를 굽혀 손끝으로 줄을 따라간다
    "read": melee(1.5, [(0.3, M(STEP, {"shoulder_r": [-62, 18, 0], "elbow_r": [-46, 0, 0], "shoulder_l": [-14, 0, 10], "elbow_l": [-60, 0, 0], "chest": [20, 6, 0], "head": [12, 10, 0]})),
                        (0.9, M(STEP, {"shoulder_r": [-62, -16, 0], "elbow_r": [-36, 0, 0], "shoulder_l": [-14, 0, 10], "elbow_l": [-60, 0, 0], "chest": [20, -4, 0], "head": [12, -10, 0]})),
                        (1.2, M(STAND, {"shoulder_r": [-40, 24, 0], "elbow_r": [-110, 0, 0], "chest": [6, 0, 0], "head": [10, 0, 0]}))]),
}


def main() -> None:
    d = json.load(open(PATH))
    anims = [t for t in d["templates"] if t["id"] == "medium"][0]["doll_anims"]
    n = 0
    for group in (ATTACKS, CASTS, HITS, LIFE, SHOTS, TALKS, TOUCH):
        for name, m in group.items():
            a = build(m, False)
            if group is not SHOTS:
                a.pop("ranged", None)
            anims[name] = a
            n += 1
            if name in ("attack_chop", "attack_slash_b"):
                anims[name + "_2h"] = build(m, True)
    anims.update(DOWNS)
    anims.update(CHORES)
    for name, (pose, length) in STATES.items():
        anims[name] = still(anims["idle"], pose, None, length)
    for name, a in (("run", RUN), ("sneak", SNEAK)):
        anims[name] = a
        b = copy.deepcopy(a)
        for j in ("shoulder_r", "elbow_r", "shoulder_l", "elbow_l"):  # 두손 무기: 자루를 쥔 팔은 가만히(왼팔은 IK)
            if j in anims["walk_2h"]["keys"]:
                b["keys"][j] = copy.deepcopy(anims["walk_2h"]["keys"][j])[:1]
            else:
                b["keys"].pop(j, None)
        if "weapon_r" in anims["walk_2h"]["keys"]:
            b["keys"]["weapon_r"] = copy.deepcopy(anims["walk_2h"]["keys"]["weapon_r"])
        anims[name + "_2h"] = b
    with open(PATH, "w") as f:
        json.dump(d, f, ensure_ascii=False, indent=2)
        f.write("\n")
    print("기본 동작 %d개 → %s" % (n + len(DOWNS) + len(CHORES) + len(STATES) + 2, PATH))


if __name__ == "__main__":
    main()

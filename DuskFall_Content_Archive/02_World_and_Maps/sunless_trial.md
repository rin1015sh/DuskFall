# 해 없는 시험 (sunless_trial)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Sunless Trial |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 93×42칸(층·굴 자리 포함, 바깥 48×42) |
| 권장 레벨 | 8(진행표 레벨 8, 경험치 배율 1.0) |
| 빛 | dim |
| 실행 확인 | 줄거리 시뮬레이션이 들르지 않음(맵 짓기는 엔진에서 확인) |
| 원본 | `data/maps/sunless_trial.json` |
| 기획 메모(원본 note_ko) | 퍼즐 스테이지(2026-12-26, 48×42, 숙영 금지) — 올루네 사원 납골당의 우는 석상 뒤 계단에서 내려온다. 가운데 방에서 네 방으로 갈라지고, 빛 조각 넷을 모으면 북쪽 문이 열린다. 네 방의 규칙은 문 옆 벽 글(examines)에 적혀 있다. |

## 배치도

![해 없는 시험 배치도](images/sunless_trial.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 납골당으로 올라가기 [23, 39] | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | `trial_entry` | 조건 없음(항상) | `data/maps/sunless_trial.json:31` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 우는 석상 뒤 계단으로 내려가기 | 조건 없음(항상) |

## 안의 장소

### 시험의 들머리

`tl_entry` · 구역 · 이동 지점 시험의 들머리 · `data/maps/sunless_trial.json:451`

- 살펴볼 것: 남서쪽 문의 글(종교 DC 12), 남동쪽 문의 글(종교 DC 12)

### 네 별의 방

`tl_hub` · 구역 · `data/maps/sunless_trial.json:216`

- 살펴볼 것: 서쪽 문의 글(종교 DC 12), 동쪽 문의 글(종교 DC 12)

### 그림자 걷기

`tl_shadow` · 구역 · `data/maps/sunless_trial.json:217`

- 물체·장치: 장치 1개(`tl_shard_shadow`); 부수면 일이 생기는 물체 3개(`tl_winch_a`, `tl_winch_b`, `tl_winch_c`)

### 믿고 딛기

`tl_star` · 구역 · `data/maps/sunless_trial.json:69`

- 물체·장치: 장치 1개(`tl_shard_star`)

### 네 사람의 무게

`tl_weight` · 구역 · `data/maps/sunless_trial.json:219`

- 물체·장치: 장치 1개(`tl_shard_weight`); 문(잠김) 1개(`tl_grate`)

### 거울 앞의 나

`tl_mirror` · 구역 · `data/maps/sunless_trial.json:220`

- 사람: [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md) (`tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`))
- 물체·장치: 장치 1개(`tl_shard_mirror`)
- 사건: 대화 [trial_mirror](../04_Dialogue_Database/trial_mirror.md)

### 올루네의 그늘

`tl_altar` · 구역 · `data/maps/sunless_trial.json:221`

- 사건: 대화 [trial_end](../04_Dialogue_Database/trial_end.md)

### 해 없는 시험

`trial` · 건물 1층 · 이동 지점 시험의 들머리 · `data/maps/sunless_trial.json:357`

도면 메모: 해 없는 시험 — 들머리·가운데 방·네 방·제단

- 사람: [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md) (`tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`))
- 살펴볼 것: 서쪽 문의 글(종교 DC 12), 동쪽 문의 글(종교 DC 12), 남서쪽 문의 글(종교 DC 12), 남동쪽 문의 글(종교 DC 12)
- 물체·장치: 장치 4개(`tl_shard_shadow`, `tl_shard_star`, `tl_shard_weight`, `tl_shard_mirror`); 부수면 일이 생기는 물체 3개(`tl_winch_a`, `tl_winch_b`, `tl_winch_c`); 문(잠김) 3개(`tl_grate`, `tl_door_a`, `tl_door_b`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md) | 거울 앞의 나 | 39,36 | tl_mirror | `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`) | [trial_mirror](../04_Dialogue_Database/trial_mirror.md) | `17` |

## 적

없다.

## 살펴보기

**서쪽 문의 글** `tl_verse_1` — 종교 DC 12 · 칸 18,25 · 네 별의 방 · `data/maps/sunless_trial.json:147`

- 성공: 「첫째 방. 빛은 네가 어디 있는지만 안다. 빛이 모르는 곳에 있어라.」 아래에 누가 못으로 긁어 덧붙였습니다. 「사슬 감개를 부수면 등이 떨어진다. 화살 한 대면 됨.」
- 실패: 첫째 방에 대한 글입니다. 빛은 당신이 어디 있는지만 안다고 합니다. 빛이 모르는 곳에 있으라는군요.

**동쪽 문의 글** `tl_verse_2` — 종교 DC 12 · 칸 29,25 · 네 별의 방 · `data/maps/sunless_trial.json:162`

- 성공: 「둘째 방. 별이 놓인 대로 걸어라. 눈은 바닥이 없다고 할 것이다.」 그 옆에 다른 글씨가 있습니다. 「못 믿겠으면 돌부터 던져 봐라. 돌은 겁이 없다.」
- 실패: 둘째 방에 대한 글입니다. 별이 놓인 대로 걸으라고 합니다. 눈이 하는 말은 믿지 말라는군요.

**남서쪽 문의 글** `tl_verse_3` — 종교 DC 12 · 칸 19,36 · 시험의 들머리 · `data/maps/sunless_trial.json:179`

- 성공: 「셋째 방. 넷이 함께 서라.」 아래에 긁은 글씨가 있습니다. 「우리는 셋이었다. 항아리를 하나 올렸다. 여신은 웃으셨을 거다.」
- 실패: 셋째 방에 대한 글은 한 줄뿐입니다. 넷이 함께 서라고 합니다.

**남동쪽 문의 글** `tl_verse_4` — 종교 DC 12 · 칸 28,36 · 시험의 들머리 · `data/maps/sunless_trial.json:194`

- 성공: 「넷째 방. 너보다 센 사람은 없다. 너보다 약한 사람도 없다. 먼저 그만두는 쪽이 이긴다.」 이 글 아래에는 아무도 덧붙이지 않았습니다. 대신 바닥에 오래된 칼이 여러 자루 놓여 있군요. — 켜지는 태그 [`tl_verse_four`](../10_World_State_and_Flags/flags_stuv.md#tl_verse_four)
- 실패: 넷째 방에는 당신보다 센 사람도, 약한 사람도 없다고 합니다. 그 아래 한 줄은 닳아서 읽을 수 없습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `tl_shard_shadow` | 장치 | 그림자 걷기 | 2,14 | 작동 → 깃발 `tl_shade` 켬<br>작동 → 깃발 `tl_open` 켬(tl_shards 4.0개를 모두 하면)<br>내구 30 · AC 19 | `37` |
| `tl_winch_a` | 부수면 일이 생기는 물체 | 그림자 걷기 | 2,30 | 부수면 → 깃발 `tl_lamp_a` 켬<br>내구 9 · AC 12 | `53` |
| `tl_winch_b` | 부수면 일이 생기는 물체 | 그림자 걷기 | 15,20 | 부수면 → 깃발 `tl_lamp_b` 켬<br>내구 9 · AC 12 | `54` |
| `tl_winch_c` | 부수면 일이 생기는 물체 | 그림자 걷기 | 2,17 | 부수면 → 깃발 `tl_lamp_c` 켬<br>내구 9 · AC 12 | `55` |
| `tl_shard_star` | 장치 | 믿고 딛기 | 39,12 | 작동 → 깃발 `tl_star` 켬<br>작동 → 깃발 `tl_open` 켬(tl_shards 4.0개를 모두 하면)<br>내구 30 · AC 19 | `57` |
| `tl_shard_weight` | 장치 | 네 사람의 무게 | 8,32 | 작동 → 깃발 `tl_heavy` 켬<br>작동 → 깃발 `tl_open` 켬(tl_shards 4.0개를 모두 하면)<br>내구 30 · AC 19 | `74` |
| `tl_grate` | 문(잠김) | 네 사람의 무게 | 8,33 | 잠김 DC 20<br>내구 40 · AC 17 | `91` |
| `tl_shard_mirror` | 장치 | 거울 앞의 나 | 45,37 | 쓸 수 있는 조건: `tl_mirror_done`<br>작동 → 깃발 `tl_self` 켬<br>작동 → 깃발 `tl_open` 켬(tl_shards 4.0개를 모두 하면)<br>내구 30 · AC 19 | `105` |
| `tl_door_a` | 문(잠김) | 해 없는 시험 | 23,14 | 잠김 DC 25<br>내구 40 · AC 17 | `123` |
| `tl_door_b` | 문(잠김) | 해 없는 시험 | 24,14 | 잠김 DC 25<br>내구 40 · AC 17 | `134` |

그 밖에 부술 수 있기만 한 물체 3개(목록은 maps.json).

## 숨은 것과 함정

- 압력판 `tl_plate_0` 칸 3,34 — 깃발 `tl_pressed` 켬(tl_plates 4.0개를 모두 하면)(누르고 있는 동안)
- 압력판 `tl_plate_1` 칸 15,34 — 깃발 `tl_pressed` 켬(tl_plates 4.0개를 모두 하면)(누르고 있는 동안)
- 압력판 `tl_plate_2` 칸 3,36 — 깃발 `tl_pressed` 켬(tl_plates 4.0개를 모두 하면)(누르고 있는 동안)
- 압력판 `tl_plate_3` 칸 15,36 — 깃발 `tl_pressed` 켬(tl_plates 4.0개를 모두 하면)(누르고 있는 동안)
- 판정으로만 드러나는 단서: 남동쪽 문의 글(종교 DC 12) → `tl_verse_four`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`tl_open`](../10_World_State_and_Flags/flags_stuv.md#tl_open) | 장치 | {"link": {"do": "open", "door": [23.0, 14.0]}} | `data/maps/sunless_trial.json:267` |
| 깃발이 켜지면 [`tl_open`](../10_World_State_and_Flags/flags_stuv.md#tl_open) | 장치 | {"link": {"do": "open", "door": [24.0, 14.0]}} | `data/maps/sunless_trial.json:267` |
| 깃발이 켜지면 [`tl_open`](../10_World_State_and_Flags/flags_stuv.md#tl_open) | 지도 표시 | 열린 북쪽 문 {"object": "tl_door_a"} | `data/maps/sunless_trial.json:267` |
| 깃발이 켜지면 [`tl_pressed`](../10_World_State_and_Flags/flags_stuv.md#tl_pressed) | 장치 | {"link": {"do": "open", "door": [8.0, 33.0]}} | `data/maps/sunless_trial.json:275` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| 꺼짐(`tl_lamp_a`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_a_pool`(custom) — 이 나타남 |
| 꺼짐(`tl_lamp_a`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_a`(custom) — 이 나타남 |
| 꺼짐(`tl_lamp_b`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_b_pool`(custom) — 이 나타남 |
| 꺼짐(`tl_lamp_b`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_b`(custom) — 이 나타남 |
| 꺼짐(`tl_lamp_c`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_c_pool`(custom) — 이 나타남 |
| 꺼짐(`tl_lamp_c`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_c`(custom) — 이 나타남 |
| (`veil_tl_34_23` 또는 `tl_star`) | 배경 `tl_step_33_22`(custom) — 이 나타남 |
| (`veil_tl_34_22` 또는 `tl_star`) | 배경 `tl_step_33_21`(custom) — 이 나타남 |
| (`veil_tl_35_21` 또는 `tl_star`) | 배경 `tl_step_34_20`(custom) — 이 나타남 |
| (`veil_tl_36_21` 또는 `tl_star`) | 배경 `tl_step_35_20`(custom) — 이 나타남 |
| (`veil_tl_37_20` 또는 `tl_star`) | 배경 `tl_step_36_19`(custom) — 이 나타남 |
| (`veil_tl_38_20` 또는 `tl_star`) | 배경 `tl_step_37_19`(custom) — 이 나타남 |
| (`veil_tl_39_21` 또는 `tl_star`) | 배경 `tl_step_38_20`(custom) — 이 나타남 |
| (`veil_tl_40_21` 또는 `tl_star`) | 배경 `tl_step_39_20`(custom) — 이 나타남 |
| (`veil_tl_41_20` 또는 `tl_star`) | 배경 `tl_step_40_19`(custom) — 이 나타남 |
| (`veil_tl_41_19` 또는 `tl_star`) | 배경 `tl_step_40_18`(custom) — 이 나타남 |
| (`veil_tl_40_18` 또는 `tl_star`) | 배경 `tl_step_39_17`(custom) — 이 나타남 |
| (`veil_tl_39_18` 또는 `tl_star`) | 배경 `tl_step_38_17`(custom) — 이 나타남 |
| (`veil_tl_38_17` 또는 `tl_star`) | 배경 `tl_step_37_16`(custom) — 이 나타남 |
| (`veil_tl_38_16` 또는 `tl_star`) | 배경 `tl_step_37_15`(custom) — 이 나타남 |
| `tl_shade` | 배경 `halo`(halo) — 이 나타남 |
| `tl_star` | 배경 `halo`(halo) — 이 나타남 |
| `tl_heavy` | 배경 `halo`(halo) — 이 나타남 |
| `tl_self` | 배경 `halo`(halo) — 이 나타남 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`tl_mirror_done`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_done) | 사라짐: 거울 속의 나 |
| [`tl_mirror_seen`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_seen) | 나타남: 거울 속의 나 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [trial_end](../04_Dialogue_Database/trial_end.md) | 구역 진입:  구역 「올루네의 그늘」(`tl_altar`) · 조건이 맞는 동안 되풀이 · 우선순위 20 — 꺼짐(`tl_prize`) |
| 대화 | [trial_mirror](../04_Dialogue_Database/trial_mirror.md) | 의 거울 속의 나에게 말 걸기(칸 39,36) — `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`); 구역 진입:  구역 「거울 앞의 나」(`tl_mirror`) · 조건이 맞는 동안 되풀이 · 우선순위 20 — 꺼짐(`tl_mirror_done`) |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) | 퀘스트 단계 heavy, 퀘스트 단계 hub, 퀘스트 단계 open, 퀘스트 단계 prize (완료), 퀘스트 단계 self, 퀘스트 단계 shade, 퀘스트 단계 star, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [별은 대검](../07_Item_and_Equipment_Database/magic_weapons.md#starsilver_greatsword) | 대화 [trial_end/got_starsilver_greatsword](../04_Dialogue_Database/trial_end.md#node-got_starsilver_greatsword) |
| [비전 위력 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#staff_of_arcane_might) | 대화 [trial_end/got_staff_of_arcane_might](../04_Dialogue_Database/trial_end.md#node-got_staff_of_arcane_might) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 거울 속의 나 `tl_reflection` — 조건: `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`) |
| [헌신의 향로 철퇴](../07_Item_and_Equipment_Database/magic_weapons.md#devout_censer_mace) | 대화 [trial_end/got_devout_censer_mace](../04_Dialogue_Database/trial_end.md#node-got_devout_censer_mace) |
| [혼 주먹 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_spirit_fist) | 대화 [trial_end/got_gloves_of_the_spirit_fist](../04_Dialogue_Database/trial_end.md#node-got_gloves_of_the_spirit_fist) |

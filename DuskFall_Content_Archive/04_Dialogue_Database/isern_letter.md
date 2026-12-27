# isern_letter — 이세른 몰라스

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 몰라스 / Isern Molas |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | [옛 천문관](../02_World_and_Maps/old_observatory.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 5(조건 0, 판정 1) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 2/5 방문 |
| 원본 | `data/dialogues/isern_letter.json` |
| 기획 메모(원본 note_ko) | [C-이세른-2] 옛 천문관 서랍. 15년 전 이세른이 자신에게 쓴 편지(진실 8). 봉인 깨기(isern_memory_restored)·태우기(isern_letter_burned). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [옛 천문관](../02_World_and_Maps/old_observatory.md) 구역 「calc_office」(`calc_office`) · 필요한 인물 `isern` · 우선순위 3 | `isern_pressed` 그리고 [동행: isern] 그리고 꺼짐(`isern_memory_restored`) 그리고 꺼짐(`isern_letter_burned`) | `data/dialogues/isern_letter.json:11` |
| 구역 진입: [옛 천문관](../02_World_and_Maps/old_observatory.md) 구역 「관측대」(`observatory_top`) · 필요한 인물 `isern` · 우선순위 3 | [동행: isern] 그리고 꺼짐(`isern_memory_restored`) 그리고 꺼짐(`isern_letter_burned`) | `data/dialogues/isern_letter.json:12` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/isern_letter.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이세른이 손을 대자 서랍이 저절로 열립니…"]
  n1["silent<br/>이세른은 편지를 쥔 채 꼼짝도 하지 않습…"]
  n2(["chose<br/>이세른이 편지의 마지막 줄을 손톱으로 짚…<br/>⚑isern_memory_restored<br/>⚑isern_chose_himself"])
  class n2 fin
  n3(["restored<br/>이세른이 봉인을 누르자 두 눈이 텅 비었…<br/>⚑isern_memory_restored"])
  class n3 fin
  n4(["burned<br/>편지가 타들어 갑니다. 이세른은 마지막 …<br/>⚑isern_letter_burned"])
  class n4 fin
  n0 -->|"1. 봉인을 깨요. 알아야 고칠 수 있…"| n3
  n0 -->|"2. 태워요. 지금의 당신으로 충분해요…"| n4
  n0 -->|"3. 성공: 당신이 당신한테 쓴 편지예요. 당…  통찰 지혜 DC 15 "| n2
  n0 -.->|"3. 실패: 당신이 당신한테 쓴 편지예요. 당…"| n1
  n1 -->|"1. 그럼 깨요."| n3
  n1 -->|"2. 그럼 태워요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/isern_letter.json:17` · 화자 이세른 몰라스

> 이세른이 손을 대자 서랍이 저절로 열립니다. 안에는 편지가 한 장 들어 있는데, 틀림없는 이세른의 필체입니다. 「[letter]이걸 읽는다면 너는 또 도망치는 데 실패했다. 사흘 전 해가 멈췄다. 계산은 정확했다. 오차는 일곱 점 모두 0.0001 이내. 사흘 동안 자랑스러웠다. / [b]셋째 닻은 마렌이다.[/b] 내가 계산을 뒤집지 못하게 왕이 골랐다. 알고도 끝냈다. 끝내면 놓아줄 줄 알았는데, 왕은 그런 약속을 한 적이 없다. / 그래서 네 기억을 떼어 낸다. 봉인은 서랍 바닥에 있다. 깨면 전부 돌아온다. [drop]깨지 마라.[/drop] / 너는 틀린 걸 고쳐 주면 고맙다고 하는 사람이다. 나는 그런 사람이 아니었다. — 이세른, 해가 멈춘 지 사흘째[/letter]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 봉인을 깨요. 알아야 고칠 수 있어요. | — | → [restored](#node-restored) | 구현 완료 — 엔진 실행 | `24` |
| 2 | 태워요. 지금의 당신으로 충분해요. | — | → [burned](#node-burned) | 구현 완료 — 엔진 실행 | `33` |
| 3 | 당신이 당신한테 쓴 편지예요. 당신이 정해요. | 🎲 통찰(지혜) DC 15 | 성공 → [chose](#node-chose)<br>실패 → [silent](#node-silent) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `42` |

### node silent

`data/dialogues/isern_letter.json:59` · 화자 이세른 몰라스

> 이세른은 편지를 쥔 채 꼼짝도 하지 않습니다. 「[sad][slow]…당신이 정해 줘요.[/slow] 내가 정해야 한다는 말은 옳지만, 나는 15년 전에도 남이 정한 대로 계산한 사람이에요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 깨요. | — | → [restored](#node-restored) | 구현 완료 — 엔진 실행 | `66` |
| 2 | 그럼 태워요. | — | → [burned](#node-burned) | 구현 완료 — 엔진 실행 | `74` |

### node chose

`data/dialogues/isern_letter.json:84` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 편지의 마지막 줄을 손톱으로 짚고 있습니다. 「깰게요. 마렌의 얼굴이 보고 싶어요. 더 그럴듯한 이유를 대고 싶은데, 그게 다라서 부끄럽네요.」 이세른이 서랍 바닥의 봉인을 누릅니다. 두 눈이 텅 비었다가, 잃었던 것이 밀려들듯 가득 찹니다. 「[surprise]아. 그래. 그랬지. [fade]그날 내가—[/fade][/surprise]」 이세른은 그 문장을 끝맺지 못합니다.

도착 효과: 깃발 켬: [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) / 깃발 켬: [`isern_chose_himself`](../10_World_State_and_Flags/flags_ghij.md#isern_chose_himself)

### node restored

`data/dialogues/isern_letter.json:102` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 봉인을 누르자 두 눈이 텅 비었다가 다시 가득 찹니다. 구부정하던 등이 곧게 펴져, 잠깐 다른 사람을 보는 것 같습니다. 「기억났어. 계산도, 마렌 얼굴도. [slow]그날 내가 웃은 것도.[/slow]」 이세른은 편지를 네모반듯하게 접습니다. 「[tired][shake]빌어먹게 정확했네.[/shake] …고맙다는 말은 아직 할 줄 아는지 모르겠어.[/tired]」

도착 효과: 깃발 켬: [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored)

### node burned

`data/dialogues/isern_letter.json:116` · 화자 이세른 몰라스 · **대화 끝**

> 편지가 타들어 갑니다. 이세른은 마지막 귀퉁이가 까맣게 말릴 때까지 눈을 떼지 않습니다. 「태운 게 맞았는지 이제 내 손으로는 검산할 수 없네요. 그러니 틀렸다 싶으면 당신이 고쳐 줘요.」

도착 효과: 깃발 켬: [`isern_letter_burned`](../10_World_State_and_Flags/flags_ghij.md#isern_letter_burned)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [chose](#node-chose) | greet「당신이 당신한테 쓴 편지예요. 당신이 정해요.」(성공) | 깃발 켬: [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored)<br>깃발 켬: [`isern_chose_himself`](../10_World_State_and_Flags/flags_ghij.md#isern_chose_himself) |
| [restored](#node-restored) | greet「봉인을 깨요. 알아야 고칠 수 있어요.」 | 깃발 켬: [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) |
| [burned](#node-burned) | greet「태워요. 지금의 당신으로 충분해요.」 | 깃발 켬: [`isern_letter_burned`](../10_World_State_and_Flags/flags_ghij.md#isern_letter_burned) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) | 대화 [bond_isern_1/greet](../04_Dialogue_Database/bond_isern_1.md#node-greet) — 조건부 대사<br>대화 [bond_isern_1/ask](../04_Dialogue_Database/bond_isern_1.md#node-ask) — 조건부 대사<br>대화 [bond_isern_1/spark](../04_Dialogue_Database/bond_isern_1.md#node-spark) — 조건부 대사<br>대화 [bond_isern_1/pal](../04_Dialogue_Database/bond_isern_1.md#node-pal) — 조건부 대사<br>대화 [bond_isern_2/heart](../04_Dialogue_Database/bond_isern_2.md#node-heart) — 조건부 대사<br>대화 [bond_isern_2/yes](../04_Dialogue_Database/bond_isern_2.md#node-yes) — 조건부 대사<br>대화 [bond_isern_2/no](../04_Dialogue_Database/bond_isern_2.md#node-no) — 조건부 대사<br>대화 [bond_isern_2/taken](../04_Dialogue_Database/bond_isern_2.md#node-taken) — 조건부 대사<br>대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 캠프 대화 조건<br>대화 [bond_isern_3/greet](../04_Dialogue_Database/bond_isern_3.md#node-greet) — 조건부 대사<br>대화 [bond_isern_3/pal](../04_Dialogue_Database/bond_isern_3.md#node-pal) — 조건부 대사<br>대화 [bond_isern_3/love](../04_Dialogue_Database/bond_isern_3.md#node-love) — 조건부 대사<br>대화 [bond_isern_3/good](../04_Dialogue_Database/bond_isern_3.md#node-good) — 조건부 대사<br>대화 [bond_isern_3/over](../04_Dialogue_Database/bond_isern_3.md#node-over) — 조건부 대사<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7 — 선택지 조건<br>대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [camp_isern_act2/student](../04_Dialogue_Database/camp_isern_act2.md#node-student) — 조건부 대사<br>대화 [camp_isern_act2/daily](../04_Dialogue_Database/camp_isern_act2.md#node-daily) — 조건부 대사<br>대화 [camp_isern_act3/maren](../04_Dialogue_Database/camp_isern_act3.md#node-maren) — 조건부 대사<br>대화 [camp_isern_act3/chalk](../04_Dialogue_Database/camp_isern_act3.md#node-chalk) — 조건부 대사<br>대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) — 조건부 대사<br>대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) — 조건부 대사<br>대화 [camp_last_night/isern_2](../04_Dialogue_Database/camp_last_night.md#node-isern_2) — 조건부 대사<br>대화 [camp_last_night/isern_3](../04_Dialogue_Database/camp_last_night.md#node-isern_3) — 조건부 대사<br>대화 [clash_leonic_isern](../04_Dialogue_Database/clash_leonic_isern.md) — 캠프 대화 조건<br>대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)(꺼져 있어야 함)<br>대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)<br>대화 [isern_maren/isern](../04_Dialogue_Database/isern_maren.md#node-isern) 선택지 1 — 선택지 조건<br>대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) — 조건부 대사(꺼져 있어야 함)<br>대화 [isern_maren/heir](../04_Dialogue_Database/isern_maren.md#node-heir) — 조건부 대사(꺼져 있어야 함)<br>대화 [osrel](../04_Dialogue_Database/osrel.md) — 구역 진입 대화 조건<br>대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) — 조건부 대사(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_a` — 장치 사용 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_b` — 장치 사용 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_c` — 장치 사용 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_d` — 장치 사용 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_e` — 장치 사용 조건<br>[옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 오스렐의 계산 `osrel_calc` — 살펴보기 조건(꺼져 있어야 함)<br>[옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 오스렐의 계산 `osrel_calc_isern` — 살펴보기 조건<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 시작<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 maren<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 restored<br>동료끼리의 말 `banter_i_knew` — 동료끼리의 말<br>동료끼리의 말 `banter_no_proof` — 동료끼리의 말(꺼져 있어야 함) |
| [`isern_chose_himself`](../10_World_State_and_Flags/flags_ghij.md#isern_chose_himself) | 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 chose |
| [`isern_letter_burned`](../10_World_State_and_Flags/flags_ghij.md#isern_letter_burned) | 대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 캠프 대화 조건<br>대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [isern_maren/isern](../04_Dialogue_Database/isern_maren.md#node-isern) 선택지 2 — 선택지 조건<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 burned |

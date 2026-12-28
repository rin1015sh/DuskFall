# 떼어 간 석 줄 (watch_inscription)

> 통행소 남쪽 길가의 국경 표석에서 누가 석 줄을 떼어 갔다. 엘프 학자가 남은 것을 베끼고 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Three Missing Lines |
| 영어 설명 | Someone has cut three lines out of the border stone south of the tollpost. An elven scholar is copying what is left. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 관련 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [언덕길](../02_World_and_Maps/ember_road.md) |
| 끝나는 단계 | `done`, `wagon` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:154` |

일지는 저장된 진행 번호가 아니라 깃발에서 그때그때 만들어진다. 그래서 단계에는 순서가 없고, 조건이 맞는 단계가 모두 적힌다. 완료 표시가 있는 단계가 하나라도 맞으면 끝난 일이 된다.

## 흐름도

초록은 완료, 빨강은 실패, 노랑은 켜는 곳이 없는 조건이다. 점선은 앞 단계의 깃발이 있어야 열리는 길이다.

```mermaid
flowchart TD
  classDef done fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef fail fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef bad fill:#fff2b8,stroke:#b08a00,stroke-dasharray:4 3,color:#111;
  classDef next fill:#e8def5,stroke:#6a4a9a,color:#111;
  Q(["퀘스트 시작<br/>떼어 간 석 줄"])
  p1["이세른 몰라스<br/>대화 recruit_isern/greet"]:::src
  p2["이세른 몰라스<br/>대화 recruit_isern_wagon/stranger"]:::src
  p3["잿개울 골짜기 살펴보기 국경 표석  border_stone "]:::src
  s_rune["비문 끝에 덧새긴 문양이 손등의 낙인과 같다."]
  p4["이세른 몰라스<br/>대화 recruit_isern/greet"]:::src
  s_scholar["이세른은 처음 보는 글자라면서 막힘없이 읽는다."]
  p5["이세른 몰라스<br/>대화 recruit_isern/greet"]:::src
  s_asked["이세른은 돌을 두고 떠나지 않는다. 떼어 간 돌은 이 골짜기의…"]
  p6["이세른 몰라스<br/>대화 recruit_isern/offer<br/>같이 갈래요? 혼자 있기엔 위험한 데예요."]:::src
  s_line_shrine["사당 문턱: '저녁이 오면 문을 닫고.'"]
  p7["잿개울 골짜기 살펴보기 글자가 있는 디딤돌  isern_lin…"]:::src
  s_line_farm["농가 울타리: '종이 울리면 열어라.'"]
  p8["잿개울 골짜기 살펴보기 농가 울타리의 고임돌  isern_li…"]:::src
  s_line_bridge["다리 옆 빨랫돌: '닫는 손은 안쪽에 남는다.'"]
  p9["잿개울 골짜기 살펴보기 다리 옆 빨랫돌  isern_line_…"]:::src
  s_done(["완료<br/>석 줄이 제자리를 찾았다. 순찰 수칙이 아니라 교대 순번이었다…"]):::done
  p10["이세른 몰라스<br/>대화 recruit_isern/whole<br/>세 줄이 다 모였어요. 이제 뭐라고 읽혀요?"]:::src
  p11["이세른 몰라스<br/>대화 recruit_isern/whole_cold<br/>세 줄이 다 모였어요. 이제 뭐라고 읽혀요?"]:::src
  s_wagon(["완료<br/>돌은 그대로 두고, 이세른과는 불탄 마차에서 길을 함께하게 되…"]):::done
  p12["이세른 몰라스<br/>대화 recruit_isern_wagon/join<br/>같은 방향이네요. 우연히."]:::src
  p13["이세른 몰라스<br/>대화 recruit_isern_wagon/join_cold<br/>표석에서 지어낸 말, 미안했어요. 같이 가요…"]:::src
  n_isern_lines_done{{"isern_lines_done 꺼져 있음"}}
  z1["이어지는 퀘스트<br/>부치지 못한 편지"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  n_isern_lines_done --> s_wagon
  p1 --> Q
  p10 --> s_done
  p10 --> s_wagon
  p11 --> s_done
  p12 --> s_wagon
  p13 --> s_wagon
  p2 --> Q
  p3 --> Q
  p4 --> s_rune
  p5 --> s_scholar
  p6 --> s_asked
  p7 --> s_line_shrine
  p8 --> s_line_farm
  p9 --> s_line_bridge
  s_wagon ==> z1
```

## 시작 조건

**`isern_met`**

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) · `data/dialogues/recruit_isern.json:10`
- 대화 [recruit_isern_wagon/stranger](../04_Dialogue_Database/recruit_isern_wagon.md#node-stranger) · `data/dialogues/recruit_isern_wagon.json:15`

**대화 태그 `border_stone_read`**

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 국경 표석 `border_stone` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1227`

## 단계와 풀이 길

### rune

일지 글: 비문 끝에 덧새긴 문양이 손등의 낙인과 같다.

영어: The symbol carved at the end matches the mark on the hand.

조건: 대화 태그 `inscription_dusk_rune`

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) → [`inscription_dusk_rune`](../10_World_State_and_Flags/flags_ghij.md#inscription_dusk_rune) · `data/dialogues/recruit_isern.json:10`

### scholar

일지 글: 이세른은 처음 보는 글자라면서 막힘없이 읽는다.

영어: Isern says she's never seen the script, yet she reads it without pause.

조건: 대화 태그 `isern_knows_script`

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) → [`isern_knows_script`](../10_World_State_and_Flags/flags_ghij.md#isern_knows_script) · `data/dialogues/recruit_isern.json:10`

### asked

일지 글: 이세른은 돌을 두고 떠나지 않는다. 떼어 간 돌은 이 골짜기의 문턱이나 담 밑, 물가에 쓰였을 것이다.

영어: Isern will not leave the stone. The missing pieces will be somewhere in the valley: a doorstep, under a wall, by the water.

조건: 깃발 `isern_asked`

- 대화 [recruit_isern/offer](../04_Dialogue_Database/recruit_isern.md#node-offer) 「같이 갈래요? 혼자 있기엔 위험한 데예요.」 (조건 꺼짐(`isern_asked`)) → [`isern_asked`](../10_World_State_and_Flags/flags_ghij.md#isern_asked) · `data/dialogues/recruit_isern.json:59`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### line_shrine

일지 글: 사당 문턱: '저녁이 오면 문을 닫고.'

영어: The shrine's doorstep: 'When evening comes, shut the gate.'

조건: 대화 태그 `isern_line_shrine`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 글자가 있는 디딤돌 `isern_line_a` (살펴보기 성공) → [`isern_line_shrine`](../10_World_State_and_Flags/flags_ghij.md#isern_line_shrine) · `data/maps/ashbrook_vale.json:1248`

### line_farm

일지 글: 농가 울타리: '종이 울리면 열어라.'

영어: The farm fence: 'When the bell rings, open it.'

조건: 대화 태그 `isern_line_farm`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 농가 울타리의 고임돌 `isern_line_b` (살펴보기 성공) → [`isern_line_farm`](../10_World_State_and_Flags/flags_ghij.md#isern_line_farm) · `data/maps/ashbrook_vale.json:1262`

### line_bridge

일지 글: 다리 옆 빨랫돌: '닫는 손은 안쪽에 남는다.'

영어: The washing stone by the bridge: 'The hand that shuts it stays inside.'

조건: 대화 태그 `isern_line_bridge`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 다리 옆 빨랫돌 `isern_line_c` (살펴보기 성공) → [`isern_line_bridge`](../10_World_State_and_Flags/flags_ghij.md#isern_line_bridge) · `data/maps/ashbrook_vale.json:1276`

### done — 완료

일지 글: 석 줄이 제자리를 찾았다. 순찰 수칙이 아니라 교대 순번이었다.

영어: The three lines are back in place. It was not a patrol order but a duty roster.

조건: 깃발 `isern_lines_done`

- 대화 [recruit_isern/whole](../04_Dialogue_Database/recruit_isern.md#node-whole) 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 (조건 `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 꺼짐([마음이 상함(호감 0 미만): isern])) → [`isern_lines_done`](../10_World_State_and_Flags/flags_ghij.md#isern_lines_done) · `data/dialogues/recruit_isern.json:82`
- 대화 [recruit_isern/whole_cold](../04_Dialogue_Database/recruit_isern.md#node-whole_cold) 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 (조건 `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 [마음이 상함(호감 0 미만): isern]) → [`isern_lines_done`](../10_World_State_and_Flags/flags_ghij.md#isern_lines_done) · `data/dialogues/recruit_isern.json:83`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용); 동료 영입: 이세른 몰라스
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### wagon — 완료

일지 글: 돌은 그대로 두고, 이세른과는 불탄 마차에서 길을 함께하게 되었다.

영어: The stone stays as it is. Isern joined us at the burnt wagon instead.

조건: (깃발 `isern_recruited` 그리고 아님 깃발 `isern_lines_done`)

- 대화 [recruit_isern/whole](../04_Dialogue_Database/recruit_isern.md#node-whole) 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 (조건 `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 꺼짐([마음이 상함(호감 0 미만): isern])) → [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) · `data/dialogues/recruit_isern.json:82`
- 대화 [recruit_isern_wagon/join](../04_Dialogue_Database/recruit_isern_wagon.md#node-join) 「같은 방향이네요. 우연히.」 (조건 `wreck_calc_found` 그리고 꺼짐([마음이 상함(호감 0 미만): isern])) → [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) · `data/dialogues/recruit_isern_wagon.json:29`
- 대화 [recruit_isern_wagon/join_cold](../04_Dialogue_Database/recruit_isern_wagon.md#node-join_cold) 「표석에서 지어낸 말, 미안했어요. 같이 가요.」 (조건 `wreck_calc_found` 그리고 [마음이 상함(호감 0 미만): isern] 그리고 `isern_lied`) → [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) · `data/dialogues/recruit_isern_wagon.json:30`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용); 동료 관계(본 일의 표식): 정직(`honesty`); 동료 영입: 이세른 몰라스
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk
- `isern_lines_done`이(가) 꺼져 있어야 한다

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`isern_at_wagon`](../10_World_State_and_Flags/flags_ghij.md#isern_at_wagon) | `inscription_dusk_rune`, `isern_asked`, `isern_knows_script`, `isern_lines_done` |
| [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) | `inscription_dusk_rune`, `isern_asked`, `isern_knows_script`, `isern_lines_done`, `isern_met` |

## 결과가 바꾸는 것

**`inscription_dusk_rune`** (단계 rune)

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 9 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 9 — 선택지 조건

**`isern_knows_script`** (단계 scholar)

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 10 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 10 — 선택지 조건

**`isern_asked`** (단계 asked)

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 6 — 선택지 조건
- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 11 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 1 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 2 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 3 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 6 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 11 — 선택지 조건(꺼져 있어야 함)

**`isern_line_shrine`** (단계 line_shrine)

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 1 — 선택지 조건

**`isern_line_farm`** (단계 line_farm)

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 2 — 선택지 조건

**`isern_line_bridge`** (단계 line_bridge)

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [recruit_isern/talk](../04_Dialogue_Database/recruit_isern.md#node-talk) 선택지 3 — 선택지 조건

**`isern_recruited`** (단계 wagon)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)
- [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)
- 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 시작
- 에필로그 `isern` — 에필로그 묶음 isern

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | `isern_recruited` — 퀘스트 시작 |

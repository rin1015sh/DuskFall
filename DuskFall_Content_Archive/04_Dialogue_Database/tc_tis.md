# tc_tis — 옆방의 하플링

| 항목 | 내용 |
|---|---|
| 화자 | 옆방의 하플링 / The Halfling Next Door |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **부분 구현** |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 56(조건 40, 판정 8) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 56/56 실행, 줄거리 시뮬레이션이 노드 6/10 방문 |
| 원본 | `data/dialogues/tc_tis.json` |
| 기획 메모(원본 note_ko) | 초소 지하 감방 — 옆방의 티스. 잠깐 함께 나가기로 한다(영입이 아니다 — 계단에서 떠난다, tc_tis_exit). 여기서 이미 플레이어를 잰다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [티스 마르로우](../03_NPC_Database/tis.md)에게 말 걸기(칸 9,4) | 조건 없음(항상) | `data/maps/tithe_cells.json:14` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tc_tis_met` | [again](#node-again) | `data/dialogues/tc_tis.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tc_tis.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" tc_tis_met "| n1
  n0["greet<br/>옆방 창살 사이로 손 하나가 나와 까딱거…<br/>⚑tc_tis_met"]
  n1["again<br/>「마음 바뀌었어? 내 문은 아직 열려 있…"]
  n2["where<br/>「낸들 알아? 자루 쓰고 마차에 실려 왔…<br/>⚑tc_asked_where"]
  n3["quake<br/>「느꼈지. 덕분에 내 문 걸쇠가 주저앉았…<br/>⚑tc_asked_quake"]
  n4["bait<br/>티스가 입을 벌렸다가 다뭅니다. 「…들켰…<br/>⚑tc_bait_said<br/>⚑tc_tis_caught_bait"]
  n5["no_bait<br/>「어머, 무슨 그런 섭섭한 소리를.」 웃…<br/>⚑tc_bait_said"]
  n6["tools<br/>「빌려주는 거야. 주는 거 아니고.」 티…<br/>⚑tc_tools<br/>＋thieves_tools"]
  n7["hint<br/>티스가 창살에 귀를 대고 손톱으로 하나씩…<br/>⚑tc_hint"]
  n8(["join<br/>티스가 문을 밀고 나와 당신 방 자물쇠에…<br/>⚑tc_tis_joined<br/>⚑tc_cell_open<br/>＋동료"])
  class n8 fin
  n9(["refuse<br/>「그래? 멋지네. 비석에 뭐라고 새겨 줄…"])
  class n9 fin
  n0 -->|"🔒1. 여기가 어디야? 저 사람들은 누구…"| n2
  n0 -->|"🔒2. 방금 하늘이 꿀렁한 거, 너도 느…"| n3
  n0 -->|"3. 같이 나가자. 내 문 좀 열어 줘…"| n8
  n0 -->|"🔒4. 공구만 빌려줘. 문은 내가 열게."| n6
  n0 -->|"🔒5. 창살을 힘으로 휘어 볼 건데, 어…"| n7
  n0 -->|"🔒6. 성공: 간수가 하나라며. 나를 미끼로 쓸…  통찰 지혜 DC 12 "| n4
  n0 -.->|"🔒6. 실패: 간수가 하나라며. 나를 미끼로 쓸…"| n5
  n0 -->|"7. 나는 혼자 갈게."| n9
  n1 -->|"🔒1. 여기가 어디야? 저 사람들은 누구…"| n2
  n1 -->|"🔒2. 방금 하늘이 꿀렁한 거, 너도 느…"| n3
  n1 -->|"3. 같이 나가자. 내 문 좀 열어 줘…"| n8
  n1 -->|"🔒4. 공구만 빌려줘. 문은 내가 열게."| n6
  n1 -->|"🔒5. 창살을 힘으로 휘어 볼 건데, 어…"| n7
  n1 -->|"🔒6. 성공: 간수가 하나라며. 나를 미끼로 쓸…  통찰 지혜 DC 12 "| n4
  n1 -.->|"🔒6. 실패: 간수가 하나라며. 나를 미끼로 쓸…"| n5
  n1 -->|"7. 나는 혼자 갈게."| n9
  n2 -.->|"🔒1. 여기가 어디야? 저 사람들은 누구…"| n2
  n2 -->|"🔒2. 방금 하늘이 꿀렁한 거, 너도 느…"| n3
  n2 -->|"3. 같이 나가자. 내 문 좀 열어 줘…"| n8
  n2 -->|"🔒4. 공구만 빌려줘. 문은 내가 열게."| n6
  n2 -->|"🔒5. 창살을 힘으로 휘어 볼 건데, 어…"| n7
  n2 -->|"🔒6. 성공: 간수가 하나라며. 나를 미끼로 쓸…  통찰 지혜 DC 12 "| n4
  n2 -.->|"🔒6. 실패: 간수가 하나라며. 나를 미끼로 쓸…"| n5
  n2 -->|"7. 나는 혼자 갈게."| n9
  n3 -->|"🔒1. 여기가 어디야? 저 사람들은 누구…"| n2
  n3 -.->|"🔒2. 방금 하늘이 꿀렁한 거, 너도 느…"| n3
  n3 -->|"3. 같이 나가자. 내 문 좀 열어 줘…"| n8
  n3 -->|"🔒4. 공구만 빌려줘. 문은 내가 열게."| n6
  n3 -->|"🔒5. 창살을 힘으로 휘어 볼 건데, 어…"| n7
  n3 -->|"🔒6. 성공: 간수가 하나라며. 나를 미끼로 쓸…  통찰 지혜 DC 12 "| n4
  n3 -.->|"🔒6. 실패: 간수가 하나라며. 나를 미끼로 쓸…"| n5
  n3 -->|"7. 나는 혼자 갈게."| n9
  n4 -->|"🔒1. 여기가 어디야? 저 사람들은 누구…"| n2
  n4 -.->|"🔒2. 방금 하늘이 꿀렁한 거, 너도 느…"| n3
  n4 -->|"3. 같이 나가자. 내 문 좀 열어 줘…"| n8
  n4 -->|"🔒4. 공구만 빌려줘. 문은 내가 열게."| n6
  n4 -->|"🔒5. 창살을 힘으로 휘어 볼 건데, 어…"| n7
  n4 -.->|"🔒6. 성공: 간수가 하나라며. 나를 미끼로 쓸…  통찰 지혜 DC 12 "| n4
  n4 -.->|"🔒6. 실패: 간수가 하나라며. 나를 미끼로 쓸…"| n5
  n4 -->|"7. 나는 혼자 갈게."| n9
  n5 -->|"🔒1. 여기가 어디야? 저 사람들은 누구…"| n2
  n5 -.->|"🔒2. 방금 하늘이 꿀렁한 거, 너도 느…"| n3
  n5 -->|"3. 같이 나가자. 내 문 좀 열어 줘…"| n8
  n5 -->|"🔒4. 공구만 빌려줘. 문은 내가 열게."| n6
  n5 -->|"🔒5. 창살을 힘으로 휘어 볼 건데, 어…"| n7
  n5 -.->|"🔒6. 성공: 간수가 하나라며. 나를 미끼로 쓸…  통찰 지혜 DC 12 "| n4
  n5 -.->|"🔒6. 실패: 간수가 하나라며. 나를 미끼로 쓸…"| n5
  n5 -->|"7. 나는 혼자 갈게."| n9
  n6 -->|"🔒1. 여기가 어디야? 저 사람들은 누구…"| n2
  n6 -->|"🔒2. 방금 하늘이 꿀렁한 거, 너도 느…"| n3
  n6 -->|"3. 같이 나가자. 내 문 좀 열어 줘…"| n8
  n6 -.->|"🔒4. 공구만 빌려줘. 문은 내가 열게."| n6
  n6 -->|"🔒5. 창살을 힘으로 휘어 볼 건데, 어…"| n7
  n6 -->|"🔒6. 성공: 간수가 하나라며. 나를 미끼로 쓸…  통찰 지혜 DC 12 "| n4
  n6 -.->|"🔒6. 실패: 간수가 하나라며. 나를 미끼로 쓸…"| n5
  n6 -->|"7. 나는 혼자 갈게."| n9
  n7 -->|"🔒1. 여기가 어디야? 저 사람들은 누구…"| n2
  n7 -->|"🔒2. 방금 하늘이 꿀렁한 거, 너도 느…"| n3
  n7 -->|"3. 같이 나가자. 내 문 좀 열어 줘…"| n8
  n7 -->|"🔒4. 공구만 빌려줘. 문은 내가 열게."| n6
  n7 -.->|"🔒5. 창살을 힘으로 휘어 볼 건데, 어…"| n7
  n7 -->|"🔒6. 성공: 간수가 하나라며. 나를 미끼로 쓸…  통찰 지혜 DC 12 "| n4
  n7 -.->|"🔒6. 실패: 간수가 하나라며. 나를 미끼로 쓸…"| n5
  n7 -->|"7. 나는 혼자 갈게."| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tc_tis.json:10` · 화자 옆방의 하플링

> 옆방 창살 사이로 손 하나가 나와 까딱거립니다. 끝이 잘린 장갑을 꼈습니다. 「[whisper]어이, 새 이웃. 일어났네. 사흘을 내리 자길래 죽은 줄 알았어. 나는 티스. 댁은 열일곱 번째.[/whisper]」

도착 효과: 깃발 켬: [`tc_tis_met`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디야? 저 사람들은 누구고? | 꺼짐(`tc_asked_where`) | → [where](#node-where) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 방금 하늘이 꿀렁한 거, 너도 느꼈어? | 꺼짐(`tc_asked_quake`) | → [quake](#node-quake) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 같이 나가자. 내 문 좀 열어 줘. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 공구만 빌려줘. 문은 내가 열게. | 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`) | → [tools](#node-tools) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 창살을 힘으로 휘어 볼 건데, 어디가 약해? | 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`) | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 간수가 하나라며. 나를 미끼로 쓸 생각이지? | `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>🎲 통찰(지혜) DC 12 | 성공 → [bait](#node-bait)<br>실패 → [no_bait](#node-no_bait) | 구현 완료 — 엔진 실행 | `10` |
| 7 | 나는 혼자 갈게. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `10` |

### node again

`data/dialogues/tc_tis.json:11` · 화자 옆방의 하플링

> 「[whisper]마음 바뀌었어? 내 문은 아직 열려 있는데.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디야? 저 사람들은 누구고? | 꺼짐(`tc_asked_where`) | → [where](#node-where) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 방금 하늘이 꿀렁한 거, 너도 느꼈어? | 꺼짐(`tc_asked_quake`) | → [quake](#node-quake) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 같이 나가자. 내 문 좀 열어 줘. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 공구만 빌려줘. 문은 내가 열게. | 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`) | → [tools](#node-tools) | 구현 완료 — 엔진 실행 | `11` |
| 5 | 창살을 힘으로 휘어 볼 건데, 어디가 약해? | 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`) | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `11` |
| 6 | 간수가 하나라며. 나를 미끼로 쓸 생각이지? | `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>🎲 통찰(지혜) DC 12 | 성공 → [bait](#node-bait)<br>실패 → [no_bait](#node-no_bait) | 구현 완료 — 엔진 실행 | `11` |
| 7 | 나는 혼자 갈게. | — | → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `11` |

### node where

`data/dialogues/tc_tis.json:12` · 화자 옆방의 하플링

> 「낸들 알아? 자루 쓰고 마차에 실려 왔는데. 저 사람들, 우리를 이름으로 안 부르고 번호로 세. [slow]사람을 번호로 세는 장사는 둘 중 하나야.[/slow] 팔 거거나, 넘길 거거나.」

도착 효과: 깃발 켬: [`tc_asked_where`](../10_World_State_and_Flags/flags_stuv.md#tc_asked_where)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디야? 저 사람들은 누구고? | 꺼짐(`tc_asked_where`) | → [where](#node-where) | 사용되지 않음 — 엔진 실행 | `12` |
| 2 | 방금 하늘이 꿀렁한 거, 너도 느꼈어? | 꺼짐(`tc_asked_quake`) | → [quake](#node-quake) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 3 | 같이 나가자. 내 문 좀 열어 줘. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `12` |
| 4 | 공구만 빌려줘. 문은 내가 열게. | 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`) | → [tools](#node-tools) | 구현 완료 — 엔진 실행 | `12` |
| 5 | 창살을 힘으로 휘어 볼 건데, 어디가 약해? | 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`) | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `12` |
| 6 | 간수가 하나라며. 나를 미끼로 쓸 생각이지? | `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>🎲 통찰(지혜) DC 12 | 성공 → [bait](#node-bait)<br>실패 → [no_bait](#node-no_bait) | 구현 완료 — 엔진 실행 | `12` |
| 7 | 나는 혼자 갈게. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `12` |

### node quake

`data/dialogues/tc_tis.json:13` · 화자 옆방의 하플링

> 「느꼈지. 덕분에 내 문 걸쇠가 주저앉았어. 봐, 열리잖아.」 티스가 문을 살짝 밀었다가 얼른 도로 당깁니다. 「근데 복도 끝에 간수가 하나 있거든. 그래서 [grin]이웃이 깨기만 기다렸지.[/grin]」 장갑 낀 손은 등 뒤로 감춥니다.

도착 효과: 깃발 켬: [`tc_asked_quake`](../10_World_State_and_Flags/flags_stuv.md#tc_asked_quake)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디야? 저 사람들은 누구고? | 꺼짐(`tc_asked_where`) | → [where](#node-where) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 방금 하늘이 꿀렁한 거, 너도 느꼈어? | 꺼짐(`tc_asked_quake`) | → [quake](#node-quake) | 사용되지 않음 — 엔진 실행 | `13` |
| 3 | 같이 나가자. 내 문 좀 열어 줘. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 4 | 공구만 빌려줘. 문은 내가 열게. | 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`) | → [tools](#node-tools) | 구현 완료 — 엔진 실행 | `13` |
| 5 | 창살을 힘으로 휘어 볼 건데, 어디가 약해? | 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`) | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `13` |
| 6 | 간수가 하나라며. 나를 미끼로 쓸 생각이지? | `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>🎲 통찰(지혜) DC 12 | 성공 → [bait](#node-bait)<br>실패 → [no_bait](#node-no_bait) | 구현 완료 — 엔진 실행 | `13` |
| 7 | 나는 혼자 갈게. | — | → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `13` |

### node bait

`data/dialogues/tc_tis.json:14` · 화자 옆방의 하플링

> 티스가 입을 벌렸다가 다뭅니다. 「[surprise]…들켰네. 보통은 달릴 때쯤 알던데.[/surprise] 좋아, 그럼 공평하게. 가다가 느린 쪽이 미끼. 나 다리 짧은 거 보이지? 이거 꽤 양보한 거야.」

도착 효과: 깃발 켬: [`tc_bait_said`](../10_World_State_and_Flags/flags_stuv.md#tc_bait_said) / 깃발 켬: [`tc_tis_caught_bait`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_caught_bait)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디야? 저 사람들은 누구고? | 꺼짐(`tc_asked_where`) | → [where](#node-where) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 방금 하늘이 꿀렁한 거, 너도 느꼈어? | 꺼짐(`tc_asked_quake`) | → [quake](#node-quake) | 사용되지 않음 — 엔진 실행 | `14` |
| 3 | 같이 나가자. 내 문 좀 열어 줘. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `14` |
| 4 | 공구만 빌려줘. 문은 내가 열게. | 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`) | → [tools](#node-tools) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 창살을 힘으로 휘어 볼 건데, 어디가 약해? | 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`) | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `14` |
| 6 | 간수가 하나라며. 나를 미끼로 쓸 생각이지? | `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>🎲 통찰(지혜) DC 12 | 성공 → [bait](#node-bait)<br>실패 → [no_bait](#node-no_bait) | 사용되지 않음 — 엔진 실행 | `14` |
| 7 | 나는 혼자 갈게. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `14` |

### node no_bait

`data/dialogues/tc_tis.json:15` · 화자 옆방의 하플링

> 「[smile]어머, 무슨 그런 섭섭한 소리를.[/smile]」 웃는 얼굴에서는 아무것도 읽히지 않습니다.

도착 효과: 깃발 켬: [`tc_bait_said`](../10_World_State_and_Flags/flags_stuv.md#tc_bait_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디야? 저 사람들은 누구고? | 꺼짐(`tc_asked_where`) | → [where](#node-where) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 방금 하늘이 꿀렁한 거, 너도 느꼈어? | 꺼짐(`tc_asked_quake`) | → [quake](#node-quake) | 사용되지 않음 — 엔진 실행 | `15` |
| 3 | 같이 나가자. 내 문 좀 열어 줘. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `15` |
| 4 | 공구만 빌려줘. 문은 내가 열게. | 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`) | → [tools](#node-tools) | 구현 완료 — 엔진 실행 | `15` |
| 5 | 창살을 힘으로 휘어 볼 건데, 어디가 약해? | 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`) | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `15` |
| 6 | 간수가 하나라며. 나를 미끼로 쓸 생각이지? | `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>🎲 통찰(지혜) DC 12 | 성공 → [bait](#node-bait)<br>실패 → [no_bait](#node-no_bait) | 사용되지 않음 — 엔진 실행 | `15` |
| 7 | 나는 혼자 갈게. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `15` |

### node tools

`data/dialogues/tc_tis.json:16` · 화자 옆방의 하플링

> 「[wary]빌려주는 거야. 주는 거 아니고.[/wary]」 티스가 머리핀 같은 쇠꼬챙이 둘을 창살 너머로 밀어 줍니다. 「하나 부러뜨려도 하나 남아. 둘 다 부러뜨리면 그냥 소리를 질러. 그럼 누가 열어 주긴 할 거야.」

도착 효과: 깃발 켬: [`tc_tools`](../10_World_State_and_Flags/flags_stuv.md#tc_tools) / 아이템 얻음: [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) ×2

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디야? 저 사람들은 누구고? | 꺼짐(`tc_asked_where`) | → [where](#node-where) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 방금 하늘이 꿀렁한 거, 너도 느꼈어? | 꺼짐(`tc_asked_quake`) | → [quake](#node-quake) | 구현 완료 — 엔진 실행 | `16` |
| 3 | 같이 나가자. 내 문 좀 열어 줘. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `16` |
| 4 | 공구만 빌려줘. 문은 내가 열게. | 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`) | → [tools](#node-tools) | 사용되지 않음 — 엔진 실행 | `16` |
| 5 | 창살을 힘으로 휘어 볼 건데, 어디가 약해? | 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`) | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `16` |
| 6 | 간수가 하나라며. 나를 미끼로 쓸 생각이지? | `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>🎲 통찰(지혜) DC 12 | 성공 → [bait](#node-bait)<br>실패 → [no_bait](#node-no_bait) | 구현 완료 — 엔진 실행 | `16` |
| 7 | 나는 혼자 갈게. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `16` |

### node hint

`data/dialogues/tc_tis.json:17` · 화자 옆방의 하플링

> 티스가 창살에 귀를 대고 손톱으로 하나씩 튕겨 봅니다. 「거기 녹슨 놈. 아래서 [b]세 번째 마디[/b]가 소리가 비어. 가운데 말고 거길 밀어. [whisper]난 힘쓰는 건 안 해. 보는 건 잘해.[/whisper]」

도착 효과: 깃발 켬: [`tc_hint`](../10_World_State_and_Flags/flags_stuv.md#tc_hint)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디야? 저 사람들은 누구고? | 꺼짐(`tc_asked_where`) | → [where](#node-where) | 구현 완료 — 엔진 실행 | `17` |
| 2 | 방금 하늘이 꿀렁한 거, 너도 느꼈어? | 꺼짐(`tc_asked_quake`) | → [quake](#node-quake) | 구현 완료 — 엔진 실행 | `17` |
| 3 | 같이 나가자. 내 문 좀 열어 줘. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `17` |
| 4 | 공구만 빌려줘. 문은 내가 열게. | 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`) | → [tools](#node-tools) | 구현 완료 — 엔진 실행 | `17` |
| 5 | 창살을 힘으로 휘어 볼 건데, 어디가 약해? | 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`) | → [hint](#node-hint) | 사용되지 않음 — 엔진 실행 | `17` |
| 6 | 간수가 하나라며. 나를 미끼로 쓸 생각이지? | `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`)<br>🎲 통찰(지혜) DC 12 | 성공 → [bait](#node-bait)<br>실패 → [no_bait](#node-no_bait) | 구현 완료 — 엔진 실행 | `17` |
| 7 | 나는 혼자 갈게. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `17` |

### node join

`data/dialogues/tc_tis.json:18` · 화자 옆방의 하플링 · **대화 끝**

> 티스가 문을 밀고 나와 당신 방 자물쇠에 꼬챙이를 넣습니다. 숨 두 번 쉴 동안 딸깍 소리가 납니다. 「[wary]밖에 나갈 때까지만이야. 나가면 남남이고, 서로 본 적 없는 거고.[/wary] 저기 남쪽 문이 우리한테서 뺏은 거 쌓아 두는 방. 열쇠는 저기 조는 아저씨 허리춤에 있고.」

도착 효과: 깃발 켬: [`tc_tis_joined`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_joined) / 깃발 켬: [`tc_cell_open`](../10_World_State_and_Flags/flags_stuv.md#tc_cell_open) / 동료 영입: 티스 마르로우

### node refuse

`data/dialogues/tc_tis.json:19` · 화자 옆방의 하플링 · **대화 끝**

> 「[proud]그래? 멋지네. 비석에 뭐라고 새겨 줄까?[/proud]」 말은 그렇게 하면서도 티스는 창살 앞을 떠나지 않습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | again「같이 나가자. 내 문 좀 열어 줘.」 | 깃발 켬: [`tc_tis_joined`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_joined)<br>깃발 켬: [`tc_cell_open`](../10_World_State_and_Flags/flags_stuv.md#tc_cell_open)<br>동료 영입: 티스 마르로우 |
| [refuse](#node-refuse) | again「나는 혼자 갈게.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tc_tis_met`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_met) | 대화 [recruit_tis](../04_Dialogue_Database/recruit_tis.md) — 시작 노드 갈림(tc_again) |
| [`tc_asked_where`](../10_World_State_and_Flags/flags_stuv.md#tc_asked_where) | 이 대화 안에서만 쓰임 |
| [`tc_asked_quake`](../10_World_State_and_Flags/flags_stuv.md#tc_asked_quake) | 이 대화 안에서만 쓰임 |
| [`tc_bait_said`](../10_World_State_and_Flags/flags_stuv.md#tc_bait_said) | 이 대화 안에서만 쓰임 |
| [`tc_tis_caught_bait`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_caught_bait) | ⚠ 쓰는 곳 없음 |
| [`tc_tools`](../10_World_State_and_Flags/flags_stuv.md#tc_tools) | 이 대화 안에서만 쓰임 |
| [`tc_hint`](../10_World_State_and_Flags/flags_stuv.md#tc_hint) | 이 대화 안에서만 쓰임 |
| [`tc_tis_joined`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_joined) | 대화 [tc_revolt/greet](../04_Dialogue_Database/tc_revolt.md#node-greet) — 조건부 대사<br>[초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [달려온 수금꾼](../03_NPC_Database/_groups.md#tithe_cellschaser_a)(`chaser_c`) — 인물·적 등장 조건<br>[초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_b)(`collector_b`) — 인물·적 등장 조건<br>퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 tis |
| [`tc_cell_open`](../10_World_State_and_Flags/flags_stuv.md#tc_cell_open) | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 맵 변화 `tc_cell_open` — 맵 변화: mark, unlock |

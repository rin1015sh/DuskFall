# tc_trapped — 코린과 베사

| 항목 | 내용 |
|---|---|
| 화자 | 코린과 베사 / Corin and Bessa |
| 인물 | [들보에 깔린 남자](../03_NPC_Database/tc_corin.md), [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md) |
| 상태 | **구현 완료** |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 8(조건 2, 판정 2) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/tc_trapped.json` |
| 기획 메모(원본 note_ko) | 무너진 통로 — 들보에 깔린 코린과 딸 베사. 첫 선택: 판정으로·다쳐 가며·티스와 함께 꺼내거나, 두고 간다. 실패해도 다른 길이 남는다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)에게 말 걸기(칸 9,26) | 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`) | `data/maps/tithe_cells.json:156` |
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md)에게 말 걸기(칸 10,26) | 꺼짐(`tc_freed_corin`) | `data/maps/tithe_cells.json:169` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tc_trapped.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>무너진 들보 밑에 남자가 깔려 있습니다.…"]
  n1["slips<br/>들보가 한 뼘 들렸다가 도로 내려앉습니다…"]
  n2(["lifted<br/>들보가 들리는 사이 아이가 아빠의 팔을 …<br/>⚑tc_freed_corin"])
  class n2 fin
  n3(["together<br/>「약속에 이런 건 없었는데.」 티스는 그…<br/>⚑tc_tis_helped<br/>⚑tc_freed_corin"])
  class n3 fin
  n4(["braced<br/>당신은 들보 밑으로 등을 밀어 넣습니다.…<br/>⚑tc_braced<br/>⚑tc_freed_corin"])
  class n4 fin
  n5(["left<br/>남자가 고개를 끄덕입니다. 처음부터 그럴…<br/>⚑tc_left_corin"])
  class n5 fin
  n0 -->|"1. 성공: (들보를 어깨로 밀어 올린다)  운동 근력 DC 12 "| n2
  n0 -.->|"1. 실패: (들보를 어깨로 밀어 올린다)"| n1
  n0 -->|"2. 성공: (부러진 창대를 지렛대로 쓴다)  조사 지능 DC 12 "| n2
  n0 -.->|"2. 실패: (부러진 창대를 지렛대로 쓴다)"| n1
  n0 -->|"🔒3. 티스, 반대쪽 좀 잡아."| n3
  n0 -->|"4. (등으로 들보를 받친다. 다치겠지…"| n4
  n0 -->|"5. 미안해요. 여기 있다간 다 죽어요…"| n5
  n1 -->|"🔒1. 티스, 반대쪽 좀 잡아."| n3
  n1 -->|"2. (등으로 들보를 받친다. 다치겠지…"| n4
  n1 -->|"3. 미안해요. 여기 있다간 다 죽어요…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tc_trapped.json:9` · 화자 코린과 베사

> 무너진 들보 밑에 남자가 깔려 있습니다. 옆에서 여자아이가 맨손으로 돌을 파내고 있습니다. 「[fear]아빠, 말하지 마. 말하면 먼지 들어가.[/fear]」 천장에서 또 흙이 쏟아집니다. 남자가 당신을 보고 말합니다. 「애만 데리고 가 줘요. 애만.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (들보를 어깨로 밀어 올린다) | 🎲 운동(근력) DC 12 | 성공 → [lifted](#node-lifted)<br>실패 → [slips](#node-slips) | 구현 완료 — 엔진 실행 | `9` |
| 2 | (부러진 창대를 지렛대로 쓴다) | 🎲 조사(지능) DC 12 | 성공 → [lifted](#node-lifted)<br>실패 → [slips](#node-slips) | 구현 완료 — 엔진 실행 | `9` |
| 3 | 티스, 반대쪽 좀 잡아. | [동행: tis] | → [together](#node-together) | 구현 완료 — 엔진 실행 | `9` |
| 4 | (등으로 들보를 받친다. 다치겠지만 틀림없이 된다) | — | → [braced](#node-braced) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `9` |
| 5 | 미안해요. 여기 있다간 다 죽어요. | — | → [left](#node-left) | 구현 완료 — 엔진 실행 | `9` |

### node slips

`data/dialogues/tc_trapped.json:10` · 화자 코린과 베사

> 들보가 한 뼘 들렸다가 도로 내려앉습니다. 남자가 이를 악뭅니다. 아이가 당신 소매를 잡습니다. 「[fear]한 번만 더요. 움직였어요. 방금 움직였어요.[/fear]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 티스, 반대쪽 좀 잡아. | [동행: tis] | → [together](#node-together) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (등으로 들보를 받친다. 다치겠지만 틀림없이 된다) | — | → [braced](#node-braced) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 미안해요. 여기 있다간 다 죽어요. | — | → [left](#node-left) | 구현 완료 — 엔진 실행 | `10` |

### node lifted

`data/dialogues/tc_trapped.json:11` · 화자 코린과 베사 · **대화 끝**

> 들보가 들리는 사이 아이가 아빠의 팔을 잡아당깁니다. 남자가 기어 나와 숨을 몰아쉽니다. 「코린이에요. 빵집을 해요. 했어요. …[slow]우리를 밀가루라고 부르더라고. 밀가루를 만지는 사람한테.[/slow]」 두 사람은 서로를 붙들고 계단 쪽으로 갑니다. 아이가 한 번 돌아봅니다.

도착 효과: 깃발 켬: [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin)

### node together

`data/dialogues/tc_trapped.json:12` · 화자 코린과 베사 · **대화 끝**

> 「[wary]약속에 이런 건 없었는데.[/wary]」 티스는 그러면서도 벌써 들보 반대쪽을 잡고 있습니다. 하나, 둘. 남자가 기어 나옵니다. 「코린이에요. 빵집을 했어요. 우리를 밀가루라고 부르더라고.」 아이가 티스의 장갑을 꼭 쥡니다. 티스는 그 손을 어떻게 해야 할지 모르는 얼굴입니다.

도착 효과: 깃발 켬: [`tc_tis_helped`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_helped) / 깃발 켬: [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin)

### node braced

`data/dialogues/tc_trapped.json:13` · 화자 코린과 베사 · **대화 끝**

> 당신은 들보 밑으로 등을 밀어 넣습니다. 어깨뼈에서 뚝 소리가 나지만 들보는 멈춥니다. 남자가 기어 나와 당신을 끌어냅니다. 「[surprise]왜… 모르는 사람한테 왜.[/surprise] 코린이에요. 빵집을 했어요. 잊지 않을게요.」

도착 효과: {"type": "hurt", "dice": "1d6", "ko": "{\"type\": \"hurt\", \"dice\": \"1d6\"}"} / 깃발 켬: [`tc_braced`](../10_World_State_and_Flags/flags_stuv.md#tc_braced) / 깃발 켬: [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin)

### node left

`data/dialogues/tc_trapped.json:14` · 화자 코린과 베사 · **대화 끝**

> 남자가 고개를 끄덕입니다. 처음부터 그럴 줄 알았다는 얼굴입니다. 아이는 돌아보지 않고 계속 돌을 파냅니다. 지금이라도 마음을 바꿀 수는 있습니다.

도착 효과: 깃발 켬: [`tc_left_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_left_corin)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [lifted](#node-lifted) | greet「(들보를 어깨로 밀어 올린다)」(성공) | 깃발 켬: [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) |
| [together](#node-together) | greet「티스, 반대쪽 좀 잡아.」 | 깃발 켬: [`tc_tis_helped`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_helped)<br>깃발 켬: [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) |
| [braced](#node-braced) | greet「(등으로 들보를 받친다. 다치겠지만 틀림없이 된…」 | {"type": "hurt", "dice": "1d6", "ko": "{\"type\": \"hurt\", \"dice\": \"1d6\"}"}<br>깃발 켬: [`tc_braced`](../10_World_State_and_Flags/flags_stuv.md#tc_braced)<br>깃발 켬: [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) |
| [left](#node-left) | greet「미안해요. 여기 있다간 다 죽어요.」 | 깃발 켬: [`tc_left_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_left_corin) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) | 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건<br>대화 [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) — 시작 노드 갈림(saved)<br>대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건<br>[초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md)(`bessa`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 corin<br>사건 장부 `d_tc_freed` — 사건 장부 |
| [`tc_tis_helped`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_helped) | ⚠ 쓰는 곳 없음 |
| [`tc_braced`](../10_World_State_and_Flags/flags_stuv.md#tc_braced) | 사건 장부 `d_tc_braced` — 사건 장부 |
| [`tc_left_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_left_corin) | 대화 [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) — 시작 노드 갈림(left) |

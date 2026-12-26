# sky_sinks — 관문 마을 사람

| 항목 | 내용 |
|---|---|
| 화자 | 관문 마을 사람 / Gate Villager |
| 인물 | [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) |
| 상태 | **구현 완료** |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 4(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/sky_sinks.json` |
| 기획 메모(원본 note_ko) | [2-13] 닻을 끊고 탑을 내려올 때: 하늘이 내려앉고 종이 한 번, 마을이 깨어난다. 자연 해넘이의 대가를 작게 먼저 보여 준다(knows_sunset_cost는 켜지 않는다). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 구역 「tower_foot」(`tower_foot`) · 우선순위 8 | `seventh_anchor_cut` | `data/dialogues/sky_sinks.json:12` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sky_sinks.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>하늘이 손가락 한 마디만큼 내려앉았습니다…"]
  n1["cost<br/>여자가 누운 사람들을 세어 봅니다. 다 …"]
  n2(["truth<br/>여자가 탑 꼭대기를 올려다봅니다. 「…카…"])
  class n2 fin
  n3(["quiet<br/>여자도 더 묻지 않습니다. 겉옷을 벗어 …"])
  class n3 fin
  n0 -->|"1. 저 사람들은 왜 누워 있어요?"| n1
  n0 -->|"2. 괜찮아요? 어디 다친 데는요?"| n1
  n1 -->|"1. 우리가 닻을 끊었어요. 그래서 해…"| n2
  n1 -->|"2. (말하지 못하고 누운 사람들을 본…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sky_sinks.json:21` · 화자 관문 마을 사람

> 하늘이 손가락 한 마디만큼 내려앉았습니다. 멀리 해시계탑에서 [gold]종[/gold]이 한 번 웁니다. 탑 밖에서는 사람들이 숨을 몰아쉬고 넘어지면서, 15년이나 늦어진 하루를 이어 가고 있습니다. 문가에는 바구니를 든 여자가 서 있습니다. 「[surprise]…방금까지 저녁이었는데. 아직 저녁이네요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저 사람들은 왜 누워 있어요? | — | → [cost](#node-cost) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk)* · 엔진 실행 | `28` |
| 2 | 괜찮아요? 어디 다친 데는요? | — | → [cost](#node-cost) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk)* · 엔진 실행 | `35` |

### node cost

`data/dialogues/sky_sinks.json:44` · 화자 관문 마을 사람

> 여자가 누운 사람들을 세어 봅니다. 다 세고 나서 다시 셉니다. 「[sad]저는 멀쩡해요. 저 사람들은… 15년 치가 한꺼번에 왔나 봐요. 깨자마자 졸리다고 하더니 눕고는… [tremble]안 일어나요.[/tremble] 버틴 사람이 반쯤. 나는 왜 버텼는지 모르겠어요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우리가 닻을 끊었어요. 그래서 해가 내려갔고요. | — | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `51` |
| 2 | (말하지 못하고 누운 사람들을 본다) | — | → [quiet](#node-quiet) | 구현 완료 — 엔진 실행 | `58` |

### node truth

`data/dialogues/sky_sinks.json:67` · 화자 관문 마을 사람 · **대화 끝**

> 여자가 탑 꼭대기를 올려다봅니다. 「[surprise]…카스 도련님이 저기 있었어요? 해 질 때마다 손을 흔들어 주던 분인데.[/surprise]」 그러고는 들고 있던 바구니를 내려놓습니다. 「[slow]그럼 이제 좀 쉬시겠네.[/slow]」

### node quiet

`data/dialogues/sky_sinks.json:75` · 화자 관문 마을 사람 · **대화 끝**

> 여자도 더 묻지 않습니다. 겉옷을 벗어 누운 사람 하나에게 덮어 줄 뿐입니다. 「문이 열려 있네요. 늘 열려 있었나요?」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [truth](#node-truth) | greet「저 사람들은 왜 누워 있어요?」 → cost「우리가 닻을 끊었어요. 그래서 해가 내려갔고요.」 | 변화 없음 |
| [quiet](#node-quiet) | greet「저 사람들은 왜 누워 있어요?」 → cost「(말하지 못하고 누운 사람들을 본다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

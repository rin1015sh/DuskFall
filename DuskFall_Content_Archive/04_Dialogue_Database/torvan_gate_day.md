# torvan_gate_day — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 6(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/torvan_gate_day.json` |
| 기획 메모(원본 note_ko) | 문을 닫은 날이 끝난 뒤(gate_day.gd finish가 연다). gate_day_tried면 한 발 뗀 이야기부터. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 「문을 닫은 날」을 마친 뒤 | `gate_day_done` | `data/content/gate_days.json` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `gate_day_tried` | [tried](#node-tried) | `data/dialogues/torvan_gate_day.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [still](#node-still) | `data/dialogues/torvan_gate_day.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n1
  S -->|" gate_day_tried "| n0
  n0["tried<br/>토르방은 아직 계단 아래를 보고 있습니다…"]
  n1["still<br/>토르방은 아직 계단 아래를 보고 있습니다…"]
  n2["where<br/>「모른다. 칼레단으로 간다는 놈도 있었고…"]
  n3(["below<br/>「있지. 선 자리까지 안다.」 토르방이 …"])
  class n3 fin
  n4(["stand<br/>토르방이 갑옷 끈을 두 번 확인합니다. …"])
  class n4 fin
  n0 -->|"1. 먼저 나간 사람들은 어떻게 됐어요…"| n2
  n0 -->|"2. (곁에 서 있는다)"| n4
  n1 -->|"1. 먼저 나간 사람들은 어떻게 됐어요…"| n2
  n1 -->|"2. (곁에 서 있는다)"| n4
  n2 -->|"1. 만나면 같이 물어봐요."| n4
  n2 -->|"2. 남은 사람들은 아래에 있겠네요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node tried

`data/dialogues/torvan_gate_day.json:21` · 화자 토르방 하르크

> 토르방은 아직 계단 아래를 보고 있습니다. 「한 발 뗐다. …한 발. 어깨에 손이 올라왔고, 나는 돌아섰다. 뿌리칠 수 있는 손이었어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 먼저 나간 사람들은 어떻게 됐어요? | — | → [where](#node-where) | 구현 완료 — 엔진 실행 | `28` |
| 2 | (곁에 서 있는다) | — | → [stand](#node-stand) | 구현 완료 — 엔진 실행 | `35` |

### node still

`data/dialogues/torvan_gate_day.json:47` · 화자 토르방 하르크

> 토르방은 아직 계단 아래를 보고 있습니다. 「뛰어 내려오는 건 봤다. 문도 보고 있었고. …둘 다 봤어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 먼저 나간 사람들은 어떻게 됐어요? | — | → [where](#node-where) | 구현 완료 — 엔진 실행 | `54` |
| 2 | (곁에 서 있는다) | — | → [stand](#node-stand) | 구현 완료 — 엔진 실행 | `61` |

### node where

`data/dialogues/torvan_gate_day.json:73` · 화자 토르방 하르크

> 「모른다. 칼레단으로 간다는 놈도 있었고, 장터로 간다는 놈도 있었다. 찾아본 적은 없다.」 토르방이 손바닥을 바지에 문지릅니다. 「만나면 뭐라고 하겠나. 잘 지냈냐고?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 만나면 같이 물어봐요. | — | → [stand](#node-stand) | 구현 완료 — 엔진 실행 | `80` |
| 2 | 남은 사람들은 아래에 있겠네요. | — | → [below](#node-below) | 구현 완료 — 엔진 실행 | `87` |

### node below

`data/dialogues/torvan_gate_day.json:96` · 화자 토르방 하르크 · **대화 끝**

> 「있지. 선 자리까지 안다.」 토르방이 먼저 계단을 내려갑니다.

### node stand

`data/dialogues/torvan_gate_day.json:104` · 화자 토르방 하르크 · **대화 끝**

> 토르방이 갑옷 끈을 두 번 확인합니다. 「…됐다. 됐어. 내려가자.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [below](#node-below) | tried「먼저 나간 사람들은 어떻게 됐어요?」 → where「남은 사람들은 아래에 있겠네요.」 | 변화 없음 |
| [stand](#node-stand) | tried「(곁에 서 있는다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

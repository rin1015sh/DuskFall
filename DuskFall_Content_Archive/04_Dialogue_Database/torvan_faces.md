# torvan_faces — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 8(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/torvan_faces.json` |
| 기획 메모(원본 note_ko) | [2-11] 관문 마을 들머리에서 토르방의 한마디 — 때리지 말라는 부탁과 빛 해법. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 구역 「village_lane」(`village_lane`) · 필요한 인물 `torvan` | [동행: torvan] 그리고 꺼짐(`seventh_anchor_cut`) | `data/dialogues/torvan_faces.json:12` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/torvan_faces.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>토르방이 갑자기 걸음을 멈춥니다. 골목 …"]
  n1["lamps<br/>「광장에 등잔이 셋 있다. 내가 저녁마다…"]
  n2["must<br/>「…알아.」 토르방이 칼자루를 쥐었다가 …"]
  n3["day<br/>토르방이 계단 아래를 봅니다. 여기서는 …"]
  n4(["quiet<br/>토르방이 갑옷 끈을 당겨 봅니다. 두 번…"])
  class n4 fin
  n0 -->|"1. 아는 사람들이군요. 그럼 어떻게 …"| n1
  n0 -->|"2. 아는 얼굴이라도, 덤비면 어쩔 수…"| n2
  n1 -->|"1. 그날 문 앞에는 누가 있었어요?"| n3
  n2 -->|"1. 그날 문 앞에는 누가 있었어요?"| n3
  n3 -->|"2. 말 안 해도 돼요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/torvan_faces.json:22` · 화자 토르방 하르크

> 토르방이 갑자기 걸음을 멈춥니다. 골목 끝의 긴 그림자 속에서 무언가가 이쪽으로 고개를 돌리고 있습니다. 「[sad][b]때리지 마라.[/b] 저 사람들… 내가 아는 얼굴이다. 저건 빵집 헨. 저건 야경꾼 둘째.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아는 사람들이군요. 그럼 어떻게 해요? | — | → [lamps](#node-lamps) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `29` |
| 2 | 아는 얼굴이라도, 덤비면 어쩔 수 없어요. | — | → [must](#node-must) | 구현 완료 — 엔진 실행 | `36` |

### node lamps

`data/dialogues/torvan_faces.json:46` · 화자 토르방 하르크

> 「광장에 등잔이 셋 있다. 내가 저녁마다 켰지. 빛이 닿으면 멈춘다. 그림자 밖으로 다니면 못 본 척해 줄 거고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그날 문 앞에는 누가 있었어요? | — | → [day](#node-day) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `46` |
| 2 | (광장 쪽으로 간다) | — | — | 구현 완료 — 엔진 실행 | `46` |

### node must

`data/dialogues/torvan_faces.json:47` · 화자 토르방 하르크

> 「[sad]…알아.[/sad]」 토르방이 칼자루를 쥐었다가 도로 놓습니다. 「광장 등잔을 켜면 멈춘다. 켤 수 있으면 켜라. [slow]부탁이다.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그날 문 앞에는 누가 있었어요? | — | → [day](#node-day) | 구현 완료 — 엔진 실행 | `47` |
| 2 | (광장 쪽으로 간다) | — | — | 구현 완료 — 엔진 실행 | `47` |

### node day

`data/dialogues/torvan_faces.json:48` · 화자 토르방 하르크

> 토르방이 계단 아래를 봅니다. 여기서는 성벽 윗줄만 보입니다. 「[tired]…여섯을 세겠다고 했다. 그 기사가. 여섯이면 몇 명인지 아나.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 말해 줘요. | — | {"type": "gate_day", "gate_day": "seventh_gate", "ko": "{\"type\": \"gate_day\", \"gate_day\": \"seventh_gate\"}"} | 구현 완료 — 엔진 실행 | `48` |
| 2 | 말 안 해도 돼요. | — | → [quiet](#node-quiet) | 구현 완료 — 엔진 실행 | `48` |

### node quiet

`data/dialogues/torvan_faces.json:49` · 화자 토르방 하르크 · **대화 끝**

> 토르방이 갑옷 끈을 당겨 봅니다. 두 번 당깁니다. 「됐다. …됐다. 내려가지.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [quiet](#node-quiet) | greet「아는 사람들이군요. 그럼 어떻게 해요?」 → lamps「그날 문 앞에는 누가 있었어요?」 → day「말 안 해도 돼요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

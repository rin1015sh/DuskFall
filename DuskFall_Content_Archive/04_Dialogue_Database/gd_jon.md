# gd_jon — 대장장이 욘

| 항목 | 내용 |
|---|---|
| 화자 | 대장장이 욘 / Jon the Smith |
| 인물 | [대장장이 욘](../03_NPC_Database/amber_fields__gd_jon.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 4(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/gd_jon.json` |
| 기획 메모(원본 note_ko) | 문을 닫은 날에 먼저 나간 사람 — 혼자서도 나갈 수 있었다고 원망한다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [대장장이 욘](../03_NPC_Database/amber_fields__gd_jon.md)에게 말 걸기(칸 149,130) | `gd_out_jon` | `data/maps/amber_fields.json:1479` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [동행: torvan] | [torvan](#node-torvan) | `data/dialogues/gd_jon.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gd_jon.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" 동행: torvan "| n2
  n0["greet<br/>대장장이가 말굽을 두드리다가 멈춥니다. …"]
  n1(["angry<br/>「그 손으로 딴 사람을 잡았으면 둘이 나…"])
  class n1 fin
  n2["torvan<br/>욘이 망치를 내려놓습니다. 욘: 「당신이…"]
  n3(["torvan2<br/>토르방: 「잘못 골랐다.」 욘이 다음 말…"])
  class n3 fin
  n4(["torvan3<br/>욘: 「당신한테 안 물었소.」 토르방이 …"])
  class n4 fin
  n0 -->|"1. 그래서 화가 나요?"| n1
  n2 -->|"1. (토르방이 대답하게 둔다)"| n3
  n2 -->|"2. 그때는 아무도 몰랐잖아요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gd_jon.json:21` · 화자 대장장이 욘

> 대장장이가 말굽을 두드리다가 멈춥니다. 「일곱째 관문? 난 제일 빨랐소. 스무 살이었고. 혼자 뛰어도 나갔을 거요.」 다시 망치질을 합니다. 「그런데 하사가 날 잡아 던졌지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래서 화가 나요? | — | → [angry](#node-angry) | 구현 완료 — 엔진 실행 | `28` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `35` |

### node angry

`data/dialogues/gd_jon.json:43` · 화자 대장장이 욘 · **대화 끝**

> 「그 손으로 딴 사람을 잡았으면 둘이 나갔소. 그게 다요.」 말굽은 이미 식었는데 욘은 계속 두드립니다.

### node torvan

`data/dialogues/gd_jon.json:51` · 화자 대장장이 욘

> 욘이 망치를 내려놓습니다. 욘: 「당신이군.」 토르방: 「그래.」 욘: 「[angry]난 혼자서도 나갔어. 왜 나였소? 왜 그 손을 나한테 썼냐고.[/angry]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방이 대답하게 둔다) | — | → [torvan2](#node-torvan2) | 구현 완료 — 엔진 실행 | `58` |
| 2 | 그때는 아무도 몰랐잖아요. | — | → [torvan3](#node-torvan3) | 구현 완료 — 엔진 실행 | `65` |

### node torvan2

`data/dialogues/gd_jon.json:74` · 화자 대장장이 욘 · **대화 끝**

> 토르방: 「잘못 골랐다.」 욘이 다음 말을 기다립니다. 토르방은 더 말하지 않습니다. 욘이 식은 말굽을 화덕에 도로 넣습니다. 욘: 「…끈 줘 보쇼. 버클이 다 닳았네.」

### node torvan3

`data/dialogues/gd_jon.json:82` · 화자 대장장이 욘 · **대화 끝**

> 욘: 「당신한테 안 물었소.」 토르방이 고개를 젓습니다. 토르방: 「나는 알았어야 했다. 문지기니까.」 욘은 대꾸 없이 망치를 듭니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [angry](#node-angry) | greet「그래서 화가 나요?」 | 변화 없음 |
| [torvan2](#node-torvan2) | torvan「(토르방이 대답하게 둔다)」 | 변화 없음 |
| [torvan3](#node-torvan3) | torvan「그때는 아무도 몰랐잖아요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

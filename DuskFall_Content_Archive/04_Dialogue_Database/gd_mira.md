# gd_mira — 미라

| 항목 | 내용 |
|---|---|
| 화자 | 미라 / Mira |
| 인물 | [미라](../03_NPC_Database/calledan__gd_mira.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 3(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/gd_mira.json` |
| 기획 메모(원본 note_ko) | 문을 닫은 날에 먼저 나간 사람 — 아이를 업은 어머니. 아이 토비는 열여섯이 됐다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [미라](../03_NPC_Database/calledan__gd_mira.md)에게 말 걸기(칸 34,121) | `gd_out_mira` | `data/maps/calledan.json:3861` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 33,121) | `gd_out_mira` | `data/maps/calledan.json:4012` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [동행: torvan] | [torvan](#node-torvan) | `data/dialogues/gd_mira.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gd_mira.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" 동행: torvan "| n2
  n0["greet<br/>여자가 키 큰 소년의 신발 끈을 다시 묶…"]
  n1(["know<br/>「그 사람이 등을 밀었어요. 멍이 한 달…"])
  class n1 fin
  n2["torvan<br/>여자가 키 큰 소년의 신발 끈을 묶다가 …"]
  n3(["torvan2<br/>토르방이 손을 들어 소년의 키를 재 보고…"])
  class n3 fin
  n0 -->|"1. 문을 닫던 하사를 알아요."| n1
  n2 -->|"1. (토르방을 본다)"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gd_mira.json:21` · 화자 미라

> 여자가 키 큰 소년의 신발 끈을 다시 묶어 주고 있습니다. 미라: 「일곱째 관문에서 나왔어요. 이 애는 그때 제 등에 있었고요.」 소년: 「저는 하나도 기억 안 나요. 엄마는 문 얘기만 나오면 제 신발 끈을 봐요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 문을 닫던 하사를 알아요. | — | → [know](#node-know) | 구현 완료 — 엔진 실행 | `28` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `35` |

### node know

`data/dialogues/gd_mira.json:43` · 화자 미라 · **대화 끝**

> 「그 사람이 등을 밀었어요. 멍이 한 달 갔죠.」 미라가 끈을 두 번 당겨 봅니다. 「전해 주세요. 애가 저만큼 컸다고.」

### node torvan

`data/dialogues/gd_mira.json:51` · 화자 미라

> 여자가 키 큰 소년의 신발 끈을 묶다가 토르방을 봅니다. 손이 멎습니다. 미라: 「…토비. 인사해. 엄마 등 민 아저씨야.」 소년이 꾸벅합니다. 토르방: 「몇 살이냐.」 소년: 「열여섯이요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방을 본다) | — | → [torvan2](#node-torvan2) | 구현 완료 — 엔진 실행 | `58` |

### node torvan2

`data/dialogues/gd_mira.json:67` · 화자 미라 · **대화 끝**

> 토르방이 손을 들어 소년의 키를 재 보고는 도로 내립니다. 토르방: 「…신발 끈은 네가 묶어라. 다 컸다.」 미라가 소리 내어 웃습니다. 눈은 닦지 않습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [know](#node-know) | greet「문을 닫던 하사를 알아요.」 | 변화 없음 |
| [torvan2](#node-torvan2) | torvan「(토르방을 본다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

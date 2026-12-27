# gd_osk — 오스크의 손녀

| 항목 | 내용 |
|---|---|
| 화자 | 오스크의 손녀 / Osk's Granddaughter |
| 인물 | [오스크의 손녀](../03_NPC_Database/calledan__gd_osk.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 4(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/gd_osk.json` |
| 기획 메모(원본 note_ko) | 문을 닫은 날에 먼저 나간 사람 — 영감은 세 해 더 살고 죽었다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오스크의 손녀](../03_NPC_Database/calledan__gd_osk.md)에게 말 걸기(칸 22,125) | `gd_out_osk` | `data/maps/calledan.json:3862` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [동행: torvan] | [torvan](#node-torvan) | `data/dialogues/gd_osk.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gd_osk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" 동행: torvan "| n2
  n0["greet<br/>젊은 여자가 지팡이를 들고 있습니다. 다…"]
  n1(["why<br/>「자기 걸음이 느려서 뒤에 둘은 못 나왔…"])
  class n1 fin
  n2["torvan<br/>젊은 여자가 지팡이로 토르방의 갑옷을 가…"]
  n3(["torvan2<br/>토르방: 「지팡이를 떨어뜨렸다. 줍지 말…"])
  class n3 fin
  n0 -->|"1. 왜요?"| n1
  n2 -->|"1. 그게 다예요?"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gd_osk.json:21` · 화자 오스크의 손녀

> 젊은 여자가 지팡이를 들고 있습니다. 다리는 멀쩡합니다. 「할아버지 거예요. 일곱째 관문에서 나와서 세 해 더 사셨어요. 저녁마다 문 쪽으로 의자를 돌려놓으셨고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜요? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `28` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `35` |

### node why

`data/dialogues/gd_osk.json:43` · 화자 오스크의 손녀 · **대화 끝**

> 「자기 걸음이 느려서 뒤에 둘은 못 나왔다고요. 세어 보셨대요.」 여자가 지팡이로 바닥을 한 번 짚습니다. 「저는 그 세 해가 좋았는데.」

### node torvan

`data/dialogues/gd_osk.json:51` · 화자 오스크의 손녀

> 젊은 여자가 지팡이로 토르방의 갑옷을 가리킵니다. 「그 끈. 할아버지가 말한 하사님 맞죠? 왜 할아버지였어요? 따지는 게 아니라 여쭤보는 거예요.」 토르방: 「앞에 있었다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그게 다예요? | — | → [torvan2](#node-torvan2) | 구현 완료 — 엔진 실행 | `58` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `65` |

### node torvan2

`data/dialogues/gd_osk.json:73` · 화자 오스크의 손녀 · **대화 끝**

> 토르방: 「지팡이를 떨어뜨렸다. 줍지 말라고 했는데 줍더군.」 여자가 지팡이를 내려다봅니다. 손잡이에 문틈에 긁힌 자국이 있습니다. 「…이거예요. 그 자국.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [why](#node-why) | greet「왜요?」 | 변화 없음 |
| [torvan2](#node-torvan2) | torvan「그게 다예요?」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

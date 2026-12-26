# camp_iren_act3 — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 5(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 4/4 방문 |
| 원본 | `data/dialogues/camp_iren_act3.json` |
| 기획 메모(원본 note_ko) | 3막 캠프(이렌). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 30 | `act3_started` | `data/dialogues/camp_iren_act3.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_iren_act3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이렌이 불빛에 손을 비춰 보고 있습니다.…"]
  n1["hand<br/>이렌은 당신이 보지 못하게 손을 소매 속…"]
  n2["stars<br/>이렌은 고개를 끄덕이면서도 비치는 손끝을…"]
  n3(["leave<br/>「잘 주무세요. …내일 봬요.」"])
  class n3 fin
  n0 -->|"1. 손이 다 비쳐요."| n1
  n0 -->|"2. 별 얘기 해 주세요. 내일 밤에,…"| n2
  n0 -->|"3. 잘 자요."| n3
  n1 -->|"1. (그 손을 잡는다)"| n0
  n2 -->|"1. 그 사과는 안 받아요."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_iren_act3.json:20` · 화자 이렌 콜

> 이렌이 불빛에 손을 비춰 보고 있습니다. 빛은 손끝에 가려지지 않고 그대로 지나가 이렌의 뺨에 닿습니다. 「[smile]아. 앉으세요. 오늘은 따뜻하네요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손이 다 비쳐요. | — | → [hand](#node-hand) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `27` |
| 2 | 별 얘기 해 주세요. 내일 밤에, 진짜 별을 보면서요. | — | → [stars](#node-stars) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `34` |
| 3 | 잘 자요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `41` |

### node hand

`data/dialogues/camp_iren_act3.json:50` · 화자 이렌 콜

> 이렌은 당신이 보지 못하게 손을 소매 속에 넣습니다. 「[sad]내일이면 반대쪽 손도 이럴 거예요. 해가 지든, 안 지든. 멈춰 있어도 닳는대요. 원장님은 그 말씀을 안 해 주셨어요. …바쁘셨나 봐요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그 손을 잡는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `57` |

### node stars

`data/dialogues/camp_iren_act3.json:66` · 화자 이렌 콜

> 이렌은 고개를 끄덕이면서도 비치는 손끝을 소매 속에 숨깁니다. 「[sad]그럴게요. 약속해요. 지킬 수 있을지는, 내일 정해져요. 제가 정하든, 다른 분이 정하든. 못 지키면… [slow]미리 미안해요.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 사과는 안 받아요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `73` |

### node leave

`data/dialogues/camp_iren_act3.json:82` · 화자 이렌 콜 · **대화 끝**

> 「잘 주무세요. …내일 봬요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「잘 자요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

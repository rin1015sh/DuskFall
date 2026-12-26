# camp_orso_act3 — 오르소 케인

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 케인 / Orso Kane |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 7(조건 2, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 4/5 방문 |
| 원본 | `data/dialogues/camp_orso_act3.json` |
| 기획 메모(원본 note_ko) | 3막 캠프 대화(오르소). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 30 | `act3_started` | `data/dialogues/camp_orso_act3.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_orso_act3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>오르소가 류트를 퉁기고 있습니다. 그런데…"]
  n1["sang<br/>「성가대 저녁 노래. 엄마가 부르라고, …"]
  n2["ring<br/>「주머니에.」 오르소는 주머니에 손을 얹…"]
  n3["daily<br/>「술집 차릴 거야! 간판은 크게, 외상은…"]
  n4(["leave<br/>「잘 자.」"])
  class n4 fin
  n0 -->|"🔒1. 엄마 앞에서 부른 거, 무슨 노래…"| n1
  n0 -->|"🔒2. 그 반지, 갖고 있어?"| n2
  n0 -->|"3. 끝나면 뭐 할 거야?"| n3
  n0 -->|"4. 쉬어."| n4
  n1 -->|"1. …"| n0
  n2 -->|"1. …"| n0
  n3 -->|"1. …"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_orso_act3.json:20` · 화자 오르소 케인

> 오르소가 류트를 퉁기고 있습니다. 그런데 곡이 아니라, 반음 낮은 그 줄 하나만 자꾸 되풀이합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 엄마 앞에서 부른 거, 무슨 노래였어? | `orso_sang_for_mother` | → [sang](#node-sang) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `27` |
| 2 | 그 반지, 갖고 있어? | `orso_took_ring` | → [ring](#node-ring) | 구현 완료 — 엔진 실행 | `37` |
| 3 | 끝나면 뭐 할 거야? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `47` |
| 4 | 쉬어. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `54` |

### node sang

`data/dialogues/camp_orso_act3.json:63` · 화자 오르소 케인

> 「[smile]성가대 저녁 노래. 엄마가 부르라고, 부르라고 하던 거. 신청곡을 15년 늦게 받았네. 해 지고 엄마가 깨면 그다음은 술집 노래야. 한 곡씩 주고받아야 공평하지.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `70` |

### node ring

`data/dialogues/camp_orso_act3.json:79` · 화자 오르소 케인

> 「주머니에.」 오르소는 주머니에 손을 얹기만 하고 꺼내 보이지는 않습니다. 「[sad][slow]무거워.[/slow] 수백 개를 팔았는데, 이렇게 무거운 건 없었어.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `86` |

### node daily

`data/dialogues/camp_orso_act3.json:95` · 화자 오르소 케인

> 「[grin]술집 차릴 거야! 간판은 크게, 외상은 없이, 이 줄은 반음 낮은 그대로. 손님이 고치라고 하면 원래 그런 노래라고 우기고.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `102` |

### node leave

`data/dialogues/camp_orso_act3.json:111` · 화자 오르소 케인 · **대화 끝**

> 「잘 자.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「쉬어.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

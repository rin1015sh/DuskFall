# rine_camp — 리네

| 항목 | 내용 |
|---|---|
| 화자 | 리네 / Rine |
| 인물 | [리네](../03_NPC_Database/rine.md) |
| 상태 | **구현 완료** |
| 맵 | [캠프](../02_World_and_Maps/camp.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 4(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/5 방문 |
| 원본 | `data/dialogues/rine_camp.json` |
| 기획 메모(원본 note_ko) | [C-토르방-2] 깨어난 리네(캠프 — 우르사 곁). rine_knows_father에 따라 부르는 말이 다르다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine.md)에게 말 걸기(칸 7,6) | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | `data/maps/camp.json:121` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `rine_knows_father` | [greet_knows](#node-greet_knows) | `data/dialogues/rine_camp.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/rine_camp.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" rine_knows_father "| n1
  n0["greet<br/>리네가 우르사 뒤에 숨어서 얼굴만 쏙 내…"]
  n1["greet_knows<br/>리네가 다리 셋인 나무 말을 불 옆에 세…"]
  n2(["soon<br/>「…응.」 리네가 토르방 쪽을 봅니다. …"])
  class n2 fin
  n3(["waited<br/>「알아. 아빠가 나 볼 때마다 숨 참아.…"])
  class n3 fin
  n4(["food<br/>「스튜 먹었어. 두 그릇. 짠데 맛있어.…"])
  class n4 fin
  n0 -->|"1. 곧 올 거야. 아주 가까이 있어."| n2
  n0 -->|"2. 밥은 먹었어?"| n4
  n1 -->|"1. 아빠가 너 많이 기다렸어."| n3
  n1 -->|"2. 밥은 먹었어?"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/rine_camp.json:21` · 화자 리네

> 리네가 우르사 뒤에 숨어서 얼굴만 쏙 내밉니다. 「저 아저씨 또 나무 깎아. 아빠 친구래. 아빠는 언제 와?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 곧 올 거야. 아주 가까이 있어. | — | → [soon](#node-soon) | 구현 완료 — 엔진 실행 | `28` |
| 2 | 밥은 먹었어? | — | → [food](#node-food) | 구현 완료 — 엔진 실행 | `35` |

### node greet_knows

`data/dialogues/rine_camp.json:44` · 화자 리네

> 리네가 다리 셋인 나무 말을 불 옆에 세웁니다. 말은 자꾸 넘어지는데, 리네는 그때마다 다시 세웁니다. 「[wary]아빠가 다리 하나 더 깎아 준대. 아빠 손이 [b]엄청[/b] 커졌어. 수염도 났어. 이상해.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아빠가 너 많이 기다렸어. | — | → [waited](#node-waited) | 구현 완료 — 줄거리 시뮬레이션(black, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `51` |
| 2 | 밥은 먹었어? | — | → [food](#node-food) | 구현 완료 — 엔진 실행 | `58` |

### node soon

`data/dialogues/rine_camp.json:67` · 화자 리네 · **대화 끝**

> 「[sad]…응.[/sad]」 리네가 토르방 쪽을 봅니다. 「저 아저씨도 그렇게 말했어. 그 말 할 때 울려고 했어.」

### node waited

`data/dialogues/rine_camp.json:75` · 화자 리네 · **대화 끝**

> 「알아. 아빠가 나 볼 때마다 숨 참아. 나 이제 안 멈추는데.」

### node food

`data/dialogues/rine_camp.json:83` · 화자 리네 · **대화 끝**

> 「[smile]스튜 먹었어. 두 그릇. 짠데 맛있어. 할머니가 더 준댔어.[/smile]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [soon](#node-soon) | greet「곧 올 거야. 아주 가까이 있어.」 | 변화 없음 |
| [waited](#node-waited) | greet_knows「아빠가 너 많이 기다렸어.」 | 변화 없음 |
| [food](#node-food) | greet_knows「밥은 먹었어?」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

# dream_garden_3 — 정원의 노인

| 항목 | 내용 |
|---|---|
| 화자 | 정원의 노인 / Old Man in the Garden |
| 인물 | [베스페론](../03_NPC_Database/vesperon.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 9(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 6/7 방문 |
| 원본 | `data/dialogues/dream_garden_3.json` |
| 기획 메모(원본 note_ko) | [2-08] 2막 두 번째 긴 휴식의 꿈. 노인이 정원의 실제 위치를 알려 줌(호박 정원 해금) + 낙인 2단계(저녁 걸음). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 40 | `act2_started` 그리고 꺼짐(`dream3_seen`) 그리고 (`house_truth_seen` 또는 `knows_seven_anchors` 또는 `has_dawn_shard` 또는 `met_rowena` 또는 `vesperon_met`) | `data/dialogues/dream_garden_3.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/dream_garden_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>또 그 정원입니다. 이번에는 노인이 일어…<br/>⚑dream3_seen"]
  n1["what<br/>「내가 있지. 그리고 네가 묻고 싶어 하…"]
  n2["flower<br/>노인이 자기 빈손을 내려다봅니다. 「떨어…"]
  n3["gift<br/>「두 번째 선물이란다. 그림자에서 그림자…"]
  n4(["accept<br/>당신이 마음먹은 쪽으로 발밑의 그림자가 …<br/>⚑mark_spread_2"])
  class n4 fin
  n5(["refuse<br/>「그래도 된단다. 문은 늘— 아, 이 말…<br/>⚑mark_refused_2"])
  class n5 fin
  n6["used<br/>노인이 빈손을 쥐었다가 폅니다. 「안단다…"]
  n0 -->|"1. 거기까지 걸어가면 뭐가 있는데요?"| n1
  n0 -->|"2. 들고 있던 꽃은 어쨌어요?"| n2
  n0 -->|"🔒3. (손등이 식지 않는다) 당신이 준…"| n6
  n0 -->|"4. (손등이 따끔거린다) 또 뭘 주려…"| n3
  n1 -->|"1. 다 말해 준다고는 안 하네요."| n0
  n2 -->|"1. (노인의 빈손에서 눈을 뗀다)"| n0
  n3 -->|"1. (손을 잡는다)"| n4
  n3 -->|"2. (손을 잡지 않는다) 내 발로 걸…"| n5
  n6 -->|"1. 고맙다고 할 생각 없었어요."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/dream_garden_3.json:21` · 화자 정원의 노인

> 또 그 정원입니다. 이번에는 노인이 일어서 있고, 꽃을 받치던 두 손은 비어 있습니다. 「꿈에서 만나는 건 이제 그만하자꾸나. 너도 벌써 저녁 안에 들어와 있으니 말이다. 동쪽 들판 끝, [gold]꽃잎이 떠 있는 곳[/gold]으로 오너라. 네 발로 걸어서.」

도착 효과: 깃발 켬: [`dream3_seen`](../10_World_State_and_Flags/flags_def.md#dream3_seen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 거기까지 걸어가면 뭐가 있는데요? | — | → [what](#node-what) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `21` |
| 2 | 들고 있던 꽃은 어쨌어요? | — | → [flower](#node-flower) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `21` |
| 3 | (손등이 식지 않는다) 당신이 준 거, 썼어요. | `brand_used` | → [used](#node-used) | 구현 완료 — 엔진 실행 | `21` |
| 4 | (손등이 따끔거린다) 또 뭘 주려는 거예요? | — | → [gift](#node-gift) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |

### node what

`data/dialogues/dream_garden_3.json:22` · 화자 정원의 노인

> 「[smile]내가 있지. 그리고 네가 묻고 싶어 하는 것들의 답도 있단다. 전부는 아니고. 늙은이는 늘 조금 남겨 두어야 다음에 또 찾아와 주지 않겠느냐.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다 말해 준다고는 안 하네요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `29` |

### node flower

`data/dialogues/dream_garden_3.json:38` · 화자 정원의 노인

> 노인이 자기 빈손을 내려다봅니다. 「[sad]떨어졌단다. 네가 내 손을 뿌리친 날이었는지 다른 날이었는지, 이제는 잘 모르겠구나. 상관없다. [slow]꽃은 또 있으니까.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (노인의 빈손에서 눈을 뗀다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `45` |

### node gift

`data/dialogues/dream_garden_3.json:54` · 화자 정원의 노인

> 「두 번째 선물이란다. 그림자에서 그림자로 걷는 법인데, 저녁 안에서는 그림자가 다 길게 누워 있으니 제법 쓸모가 있을 게다.」 노인이 당신에게 손을 내밉니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손을 잡는다) | — | → [accept](#node-accept) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `61` |
| 2 | (손을 잡지 않는다) 내 발로 걸을게요. | — | → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `68` |

### node accept

`data/dialogues/dream_garden_3.json:77` · 화자 정원의 노인 · **대화 끝**

> 당신이 마음먹은 쪽으로 발밑의 그림자가 한 뼘 늘어납니다. 「처음 걸음마를 뗀 아이처럼 잘하는구나. 기다리고 있으마.」

도착 효과: 깃발 켬: [`mark_spread_2`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_2)

### node refuse

`data/dialogues/dream_garden_3.json:91` · 화자 정원의 노인 · **대화 끝**

> 「[smile]그래도 된단다. 문은 늘— 아, 이 말은 전에도 했던가. 기다리고 있으마.[/smile]」 노인은 멋쩍게 웃으면서 손을 거둡니다.

도착 효과: 깃발 켬: [`mark_refused_2`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_2)

### node used

`data/dialogues/dream_garden_3.json:105` · 화자 정원의 노인

> 노인이 빈손을 쥐었다가 폅니다. 「안단다. 나도 거기 있었으니까. 네가 쓰러지려던 그 순간에 멈춘 것은 너였지만, [slow]붙들고 있던 것은 나였거든.[/slow] 고맙다는 말은 하지 말거라. 그러다 버릇이 된단다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고맙다고 할 생각 없었어요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `105` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [accept](#node-accept) | greet「(손등이 따끔거린다) 또 뭘 주려는 거예요?」 → gift「(손을 잡는다)」 | 깃발 켬: [`mark_spread_2`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_2) |
| [refuse](#node-refuse) | greet「(손등이 따끔거린다) 또 뭘 주려는 거예요?」 → gift「(손을 잡지 않는다) 내 발로 걸을게요.」 | 깃발 켬: [`mark_refused_2`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_2) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dream3_seen`](../10_World_State_and_Flags/flags_def.md#dream3_seen) | [호박 평원](../02_World_and_Maps/amber_fields.md) 맵 이동 → 호박 정원 — 맵 이동 칸 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md) 맵 변화 `dream3_seen` — 맵 변화: mark<br>[호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `story0` — 바닥 이야기 장면이 나타남<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 summon |
| [`mark_spread_2`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_2) | 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 — 선택지 조건<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 spread2<br>낙인의 힘 `evening_walk` — 낙인의 힘 획득 |
| [`mark_refused_2`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_2) | 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 refused2 |

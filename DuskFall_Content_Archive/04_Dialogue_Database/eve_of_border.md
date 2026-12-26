# eve_of_border — 경계 앞 마지막 밤

| 항목 | 내용 |
|---|---|
| 화자 | 경계 앞 마지막 밤 / Last Night Before the Border |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 3, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 4/5 방문 |
| 원본 | `data/dialogues/eve_of_border.json` |
| 기획 메모(원본 note_ko) | [1-19] 경계 앞 마지막 긴 휴식. 루트별 읽을거리로 진실 6(15년 전의 일곱)을 알림 + 두 번째 꿈. 엔진: 긴 휴식 대화 필요. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 50 | (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) 그리고 꺼짐(`act1_seven_truth`) | `data/dialogues/eve_of_border.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/eve_of_border.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>모닥불이 낮게 타고 있습니다. 경계에서 …"]
  n1["letter<br/>사이라의 편지: 「낙인자들에게. / 단장…<br/>⚑act1_seven_truth"]
  n2["hymn<br/>찬송집: 「'축복받은 일곱의 노래.' /…<br/>⚑act1_seven_truth"]
  n3["decree<br/>천문원 공문: 「에셀모어 천문원 공문 —…<br/>⚑act1_seven_truth"]
  n4(["dream<br/>당신은 다시 그 정원에 와 있습니다. 꽃…<br/>⚑act1_seven_truth<br/>⚑dream2_seen"])
  class n4 fin
  n0 -->|"🔒1. (사이라의 전령이 두고 간 편지를…"| n1
  n0 -->|"🔒2. (이렌이 건넨 낡은 찬송집을 편다…"| n2
  n0 -->|"🔒3. (오드릭의 서고에서 가져온 공문 …"| n3
  n0 -->|"4. (그냥 눈을 감는다)"| n4
  n1 -->|"1. (눈을 감는다)"| n4
  n2 -->|"1. (눈을 감는다)"| n4
  n3 -->|"1. (눈을 감는다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/eve_of_border.json:20` · 화자 경계 앞 마지막 밤

> 모닥불이 낮게 타고 있습니다. 경계에서 새어 나온 빛에 텐트 천이 온통 호박색입니다. 당신은 잠들기 전에, 낮에 받아 둔 것을 꺼냅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사이라의 전령이 두고 간 편지를 편다) | `ashcloak_truce` | → [letter](#node-letter) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `27` |
| 2 | (이렌이 건넨 낡은 찬송집을 편다) | `act1_refugees_given` | → [hymn](#node-hymn) | 구현 완료 — 줄거리 시뮬레이션(dead) · 엔진 실행 | `37` |
| 3 | (오드릭의 서고에서 가져온 공문 꾸러미를 푼다) | `act1_odric_blackmailed` | → [decree](#node-decree) | 구현 완료 — 엔진 실행 | `47` |
| 4 | (그냥 눈을 감는다) | — | → [dream](#node-dream) | 구현 완료 — 줄거리 시뮬레이션(fight, min, min_fight, side, side_fight, x_erase) · 엔진 실행 | `57` |

### node letter

`data/dialogues/eve_of_border.json:66` · 화자 경계 앞 마지막 밤

> 사이라의 편지: 「[letter]낙인자들에게. / 단장님께 보고했다. 전하라고 하신다. / 15년 전 그날 아침, 천문원이 왕명으로 [gold]일곱[/gold]을 탑에 올렸다. 일곱 모두 손등에 [gold]반쪽 해[/gold]가 있었다. 해는 그날 저녁에 멈췄다. / 그 일곱이 무엇이었는지 우리는 모른다. 너희도 모르더라. 그게 더 무섭다. / 경계 안에서 우리를 찾아라. 표식이 번지면 오지 마라. — 사이라 벨 / [del]그래도[/del][/letter]」 맨 밑에는 썼다가 줄을 그어 지운 말이 하나 있습니다. 당신은 겨우 알아봅니다. '그래도'.

도착 효과: 깃발 켬: [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (눈을 감는다) | — | → [dream](#node-dream) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `79` |

### node hymn

`data/dialogues/eve_of_border.json:88` · 화자 경계 앞 마지막 밤

> 찬송집: 「[letter][wave]'축복받은 일곱의 노래.' / 해가 가장 고울 때 왕께서 일곱을 부르셨네. 그 손등에 저녁을 얹으시고, 일곱은 해를 붙들었네, 우리가 아프지 않도록. 다시 부르실 날을 기다리라, 반쪽 해를 지닌 자여.[/wave][/letter]」 책장을 덮으려는데 표지 안쪽에 이렌의 글씨가 보입니다. '당신도 기다리는 사람이군요.'

도착 효과: 깃발 켬: [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (눈을 감는다) | — | → [dream](#node-dream) | 구현 완료 — 줄거리 시뮬레이션(dead) · 엔진 실행 | `101` |

### node decree

`data/dialogues/eve_of_border.json:110` · 화자 경계 앞 마지막 밤

> 천문원 공문: 「[letter]에셀모어 천문원 공문 — 변경 영주 각위. / 왕명으로 선택된 [gold]일곱[/gold]의 신상을 알린다. 이들의 손등에는 반원의 표식이 있다. 이들을 본 자는 지체 없이 수도로 보내라.[/letter]」 서명란 옆에는 오드릭의 아버지가 휘갈겨 쓴 메모가 있습니다. 오드릭의 아버지: 「[letter]이 공문이 온 지 사흘 뒤 해가 멈췄다. 낙인 있는 자는 영지에 들이지 마라.[/letter]」

도착 효과: 깃발 켬: [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (눈을 감는다) | — | → [dream](#node-dream) | 구현 완료 — 엔진 실행 | `123` |

### node dream

`data/dialogues/eve_of_border.json:132` · 화자 경계 앞 마지막 밤 · **대화 끝**

> 당신은 다시 그 정원에 와 있습니다. 꽃잎은 여전히 떨어지지 않고 허공에 떠 있습니다. 노인이 다가와 당신 옆에 앉습니다. 노인: 「[smile][wave]넘어오겠느냐?[/wave] 그래, 다들 결국에는 넘어오더구나. 너 같은 아이들이 전에도 일곱 있었는데, 얼마나 착했는지 나를 위해 해를 붙들어 주었단다. 걱정 마라, 이번에는 누구도 [slow]혼자 서 있지 않아도 된단다.[/slow][/smile]」

도착 효과: 깃발 켬: [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) / 깃발 켬: [`dream2_seen`](../10_World_State_and_Flags/flags_def.md#dream2_seen)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dream](#node-dream) | greet「(그냥 눈을 감는다)」 | 깃발 켬: [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth)<br>깃발 켬: [`dream2_seen`](../10_World_State_and_Flags/flags_def.md#dream2_seen) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 seven<br>퀘스트 [경계를 넘어](../05_Quest_Database/mq_crossing.md) — 퀘스트 단계 seven |
| [`dream2_seen`](../10_World_State_and_Flags/flags_def.md#dream2_seen) | 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 seven |

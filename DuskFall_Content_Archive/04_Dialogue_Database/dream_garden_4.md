# dream_garden_4 — 정원의 노인

| 항목 | 내용 |
|---|---|
| 화자 | 정원의 노인 / Old Man in the Garden |
| 인물 | [베스페론](../03_NPC_Database/vesperon.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 7(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 4/6 방문 |
| 원본 | `data/dialogues/dream_garden_4.json` |
| 기획 메모(원본 note_ko) | [3-02] 3막 첫 긴 휴식의 마지막 꿈. 낙인 3단계(마지막 선물 — E3 조건) 또는 세 번째 거부(놓아 주기 조건). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 80 | `act3_started` 그리고 꺼짐(`dream4_seen`) | `data/dialogues/dream_garden_4.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/dream_garden_4.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>공중에 떠 있던 꽃잎이 이제 모두 떨어져…"]
  n1["petals<br/>「그래, 다 떨어졌지. 그런데 잘 보렴,…"]
  n2["gift<br/>「해를 쥐는 법이란다. 이걸 받으면 네 …<br/>⚑dream4_seen"]
  n3(["accept<br/>손등의 반원이 차올라 온전한 원이 됩니다…<br/>⚑mark_spread_3"])
  class n3 fin
  n4(["refuse<br/>노인은 내민 손을 거두지 못한 채 당신의…<br/>⚑mark_refused_3"])
  class n4 fin
  n5["tint<br/>노인이 당신 손을 자기 손 옆에 나란히 …"]
  n0 -->|"1. 이번엔 무슨 선물인데요?"| n2
  n0 -->|"2. 꽃잎이 다 떨어졌네요. 못 막았군…"| n1
  n0 -->|"🔒3. (눈을 감아도 손등이 환하다. 그…"| n5
  n1 -->|"1. 조금요. 마르지도 않잖아요."| n2
  n2 -->|"1. (손을 잡는다)"| n3
  n2 -->|"2. (손을 잡지 않는다) 그런 건 쥐…"| n4
  n5 -->|"1. (내 손을 빼낸다. 이쪽이 내 손…"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/dream_garden_4.json:20` · 화자 정원의 노인

> 공중에 떠 있던 꽃잎이 이제 모두 떨어져 바닥에 쌓여 있습니다. 노인은 그 위에 앉아 있습니다. 금관을 벗어 무릎에 올려놓았습니다. 「왔구나. [slow]이게 마지막 꿈이란다.[/slow] 다음에는 탑 꼭대기에서 보게 될 테지. 그 전에 마지막 선물을 하나 주고 싶어서 불렀다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이번엔 무슨 선물인데요? | — | → [gift](#node-gift) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `20` |
| 2 | 꽃잎이 다 떨어졌네요. 못 막았군요. | — | → [petals](#node-petals) | 구현 완료 — 엔진 실행 | `20` |
| 3 | (눈을 감아도 손등이 환하다. 그 손을 내보인다) | `brand_tinted` | → [tint](#node-tint) | 구현 완료 — 엔진 실행 | `20` |

### node petals

`data/dialogues/dream_garden_4.json:21` · 화자 정원의 노인

> 「그래, 다 떨어졌지. 그런데 잘 보렴, 하나도 끝나지는 않았단다. 떨어진 채로 이렇게 다 여기 있지 않느냐.」 노인이 꽃잎 한 장을 집어 당신에게 들어 보입니다. 「[smile][wave]끝이 없는 세상[/wave]이라는 건 이런 거란다. 무서우냐?[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조금요. 마르지도 않잖아요. | — | → [gift](#node-gift) | 구현 완료 — 엔진 실행 | `28` |

### node gift

`data/dialogues/dream_garden_4.json:37` · 화자 정원의 노인

> 「해를 쥐는 법이란다. 이걸 받으면 네 손의 심지가 해를 통째로 견딜 테니, 마지막 종이 울릴 때 나 대신 네가 해를 잡을 수 있겠지. 받지 않아도 괜찮다. 그러면 내가 잡을 것이고, 내가 못 잡으면 누구도 못 잡을 테니까.」

도착 효과: 깃발 켬: [`dream4_seen`](../10_World_State_and_Flags/flags_def.md#dream4_seen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손을 잡는다) | — | → [accept](#node-accept) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_walk) · 엔진 실행 | `50` |
| 2 | (손을 잡지 않는다) 그런 건 쥐고 싶지 않아요. | — | → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `57` |

### node accept

`data/dialogues/dream_garden_4.json:66` · 화자 정원의 노인 · **대화 끝**

> 손등의 반원이 차올라 온전한 원이 됩니다. [gold]해[/gold] 하나가 통째로 당신 손에 들어 있는데, 이상하게도 뜨겁지 않습니다. 「[smile]…고맙구나. 네 손이라면 이 늙은이도 마음을 놓을 수 있겠다. 끝을 남길지 없앨지는 그때 가서 네가 정하렴.[/smile]」

도착 효과: 깃발 켬: [`mark_spread_3`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_3)

### node refuse

`data/dialogues/dream_garden_4.json:80` · 화자 정원의 노인 · **대화 끝**

> 노인은 내민 손을 거두지 못한 채 당신의 손을 바라봅니다. 「[sad]세 번째로 내민 손인데, 뿌리치는구나.[/sad]」 웃고는 있는데, 얼굴의 주름이 그제야 모두 보입니다. 「[sad]그러면 내 손이 네게 닿을 일은 없겠지. [slow]네 손은 끝내 내 것이 아니었던 게야.[/slow][/sad]」

도착 효과: 깃발 켬: [`mark_refused_3`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_3)

### node tint

`data/dialogues/dream_garden_4.json:94` · 화자 정원의 노인

> 노인이 당신 손을 자기 손 옆에 나란히 놓습니다. 두 손의 색이 똑같습니다. 「[smile]보기 좋구나. 이것 보렴. 이렇게 두니 [slow]어느 쪽이 누구 손인지[/slow] 나도 잘 모르겠구나.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (내 손을 빼낸다. 이쪽이 내 손이다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `94` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [accept](#node-accept) | greet「이번엔 무슨 선물인데요?」 → gift「(손을 잡는다)」 | 깃발 켬: [`mark_spread_3`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_3) |
| [refuse](#node-refuse) | greet「이번엔 무슨 선물인데요?」 → gift「(손을 잡지 않는다) 그런 건 쥐고 싶지 않아요…」 | 깃발 켬: [`mark_refused_3`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_3) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dream4_seen`](../10_World_State_and_Flags/flags_def.md#dream4_seen) | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 last |
| [`mark_spread_3`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_3) | 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [vesperon_last/claim](../04_Dialogue_Database/vesperon_last.md#node-claim) — 조건부 대사<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 spread3 (완료)<br>에필로그 `tis/tis_2` — 에필로그 장면<br>낙인의 힘 `amber_gaze` — 낙인의 힘 획득 |
| [`mark_refused_3`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_3) | 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 refused3 (완료) |

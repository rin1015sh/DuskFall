# spare_anchor — 베스페론의 목소리

| 항목 | 내용 |
|---|---|
| 화자 | 베스페론의 목소리 / Vesperon's Voice |
| 인물 | [베스페론](../03_NPC_Database/vesperon.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 3(조건 2, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 4/4 방문 |
| 원본 | `data/dialogues/spare_anchor.json` |
| 기획 메모(원본 note_ko) | [3-08] 해시계탑 5층 '닻의 방' — 넷째~일곱째 닻이 무너지는 중. 베스페론의 목소리: 예비 닻 하나면 시간을 번다(B3-2). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [해시계탑](../02_World_and_Maps/gnomon.md) 구역 「닻의 방」(`anchor_chamber`) | 꺼짐(`anchors_given`) 그리고 꺼짐(`anchors_left`) | `data/dialogues/spare_anchor.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/spare_anchor.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>둥근 방에 네 사람이 빛줄기에 묶여 있습…"]
  n1(["iren<br/>이렌이 앞으로 나섭니다. 숨이 멎었다가,…<br/>⚑iren_made_anchor<br/>⚑anchors_given<br/>－동료"])
  class n1 fin
  n2(["isern<br/>이세른이 빛줄기가 닿는 바닥을 눈으로 재…<br/>⚑isern_made_anchor<br/>⚑anchors_given<br/>－동료"])
  class n2 fin
  n3(["none<br/>천장의 목소리가 웃습니다. 「그래, 뛰렴…<br/>⚑anchors_left"])
  class n3 fin
  n0 -->|"🔒1.  이렌  이렌. 저 빛 속에 서 …"| n1
  n0 -->|"🔒2.  이세른  이세른. 저 자리를 맡…"| n2
  n0 -->|"3. 하나도 안 줘. 다들 뛰어!"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/spare_anchor.json:21` · 화자 베스페론의 목소리

> 둥근 방에 네 사람이 빛줄기에 묶여 있습니다. 그중 둘은 벌써 반쯤 투명해졌습니다. 바로 위에서 [gold]종이 울리더니,[/gold] 천장에서 목소리가 내려옵니다. 「[wave]들었느냐.[/wave] 너무 빨리 우는구나. 너희가 꼭대기에 닿기 전에 저 둘이 끊어지고, 마지막 종도 울리고 말겠지. …예비 닻이 있단다. 오래된 낙인을 지닌 아이 하나만 서 주면, 한 시간을 벌 수 있지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [이렌] 이렌. 저 빛 속에 서 줘요. | [동행: iren] | → [iren](#node-iren) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `28` |
| 2 | [이세른] 이세른. 저 자리를 맡아 줘요. | [동행: isern] | → [isern](#node-isern) | 구현 완료 — 줄거리 시뮬레이션(x_rite, x_walk) · 엔진 실행 | `40` |
| 3 | 하나도 안 줘. 다들 뛰어! | — | → [none](#node-none) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, min, min_fight, seat, side, side_fight, solo, talk, x_erase) · 엔진 실행 | `52` |

### node iren

`data/dialogues/spare_anchor.json:62` · 화자 베스페론의 목소리 · **대화 끝**

> 이렌이 앞으로 나섭니다. 숨이 멎었다가, 다시 이어집니다. 이렌: 「…죽지 않고, 영원히 멈추는 거죠. 제가 원하던 거였어요.」 그러고는 빛에 가만히 손을 대 봅니다. 이렌: 「[smile]따뜻하네요. 이렇게 될 줄은 몰랐는데. 가요. 올라가요. 별은… [fade]다음에.[/fade][/smile]」

도착 효과: 깃발 켬: [`iren_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#iren_made_anchor) / 깃발 켬: [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) / 파티 이탈: 이렌 콜(그 자리에 남음)

### node isern

`data/dialogues/spare_anchor.json:85` · 화자 베스페론의 목소리 · **대화 끝**

> 이세른이 빛줄기가 닿는 바닥을 눈으로 재어 봅니다. 이세른: 「[proud]일곱째 점은 내가 계산한 자리야. 그러니 거기 설 사람을 고르라면, 정확히는, 나 말고 답이 없지.[/proud]」 그러고는 당신을 돌아봅니다. 이세른: 「계산은 맞아. 이번에도. [drop]가.[/drop]」

조건부 대사 — 꺼짐(`isern_memory_restored`)일 때 위 글 대신:

> 이세른이 빛줄기가 닿는 바닥을 눈으로 재어 봅니다. 이세른: 「일곱째 점은, 벽의 글씨가 맞다면, 제가 계산한 자리예요. 그러니 거기 설 사람을 고르라면 정확히는 저 말고 답이 없는 셈이죠.」 그러고는 당신을 돌아봅니다. 이세른: 「계산은 맞아요. 기억은 안 나지만요. [drop]가요.[/drop]」

도착 효과: 깃발 켬: [`isern_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#isern_made_anchor) / 깃발 켬: [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) / 파티 이탈: 이세른 몰라스(그 자리에 남음)

### node none

`data/dialogues/spare_anchor.json:108` · 화자 베스페론의 목소리 · **대화 끝**

> 천장의 목소리가 웃습니다. 「그래, 뛰렴. 그럼 나는 너희를 기다리지 않고 [wave]먼저 잡기 시작하마.[/wave]」 위층에서 무언가 무겁게 가라앉는 소리가 납니다. 해가 한 뼘 더 내려앉았습니다.

도착 효과: 깃발 켬: [`anchors_left`](../10_World_State_and_Flags/flags_abc.md#anchors_left)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [iren](#node-iren) | greet「 이렌  이렌. 저 빛 속에 서 줘요.」 | 깃발 켬: [`iren_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#iren_made_anchor)<br>깃발 켬: [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given)<br>파티 이탈: 이렌 콜(그 자리에 남음) |
| [isern](#node-isern) | greet「 이세른  이세른. 저 자리를 맡아 줘요.」 | 깃발 켬: [`isern_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#isern_made_anchor)<br>깃발 켬: [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given)<br>파티 이탈: 이세른 몰라스(그 자리에 남음) |
| [none](#node-none) | greet「하나도 안 줘. 다들 뛰어!」 | 깃발 켬: [`anchors_left`](../10_World_State_and_Flags/flags_abc.md#anchors_left) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#iren_made_anchor) | 퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 anchor<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 end_iren_made_anchor (완료)<br>에필로그 `iren/iren_1` — 에필로그 장면<br>에필로그 `iren/iren_2` — 에필로그 장면<br>에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함) |
| [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) | [해시계탑](../02_World_and_Maps/gnomon.md) 장면 인물 `spare_beam` — 굳은 사람·장면 인물 등장 조건<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 spare |
| [`isern_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#isern_made_anchor) | 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 anchor<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 end_isern_made_anchor (완료)<br>에필로그 `isern/isern_1` — 에필로그 장면<br>에필로그 `isern/isern_2` — 에필로그 장면<br>에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |
| [`anchors_left`](../10_World_State_and_Flags/flags_abc.md#anchors_left) | 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 6 — 선택지 조건<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 no_spare |

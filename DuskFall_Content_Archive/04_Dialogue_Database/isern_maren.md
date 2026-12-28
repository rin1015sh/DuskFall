# isern_maren — 마렌

| 항목 | 내용 |
|---|---|
| 화자 | 마렌 / Maren |
| 인물 | [마렌](../03_NPC_Database/maren.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 10(조건 6, 판정 1) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 7/8 방문 |
| 원본 | `data/dialogues/isern_maren.json` |
| 기획 메모(원본 note_ko) | [C-이세른-3] 해시계탑 중층 '계산의 방'. 마렌과 베스페론의 목소리. 뒤집기(isern_reversed_calc)·후계(isern_took_heir)·도망(isern_fled_with_maren). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md)의 [마렌](../03_NPC_Database/maren.md)에게 말 걸기(칸 183,15) | 꺼짐(`maren_freed`) | `data/maps/gnomon.json:861` |
| 구역 진입: [해시계탑](../02_World_and_Maps/gnomon.md) 구역 「계산의 방」(`calc_chamber`) · 필요한 인물 `maren` | 꺼짐(`isern_reversed_calc`) 그리고 꺼짐(`isern_took_heir`) 그리고 꺼짐(`isern_fled_with_maren`) | `data/dialogues/isern_maren.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `isern_took_heir` | [after_heir](#node-after_heir) | `data/dialogues/isern_maren.json:22` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/isern_maren.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" isern_took_heir "| n7
  n0["greet<br/>벽 전체가 15년 전에 이세른이 쓴 계산…<br/>⚑maren_met"]
  n1["isern<br/>이세른: 「고마워, 마렌. 그리고 미안해…"]
  n2["fail_calc<br/>벽에 식을 고쳐 쓰던 이세른의 분필이 멈…"]
  n3(["reversed<br/>이세른이 15년 전의 식 위에 새 줄을 …<br/>⚑isern_reversed_calc<br/>⚑isern_holds_angle<br/>⚑maren_freed<br/>－동료"])
  class n3 fin
  n4(["heir<br/>천장의 목소리가 부드러워집니다. 베스페론…<br/>⚑isern_took_heir"])
  class n4 fin
  n5(["fled<br/>이세른이 마렌의 손을 잡습니다. 이세른:…<br/>⚑isern_fled_with_maren<br/>⚑maren_freed<br/>－동료"])
  class n5 fin
  n6(["alone<br/>마렌이 당신 어깨 너머로 빈 문간을 봅니…"])
  class n6 fin
  n7(["after_heir<br/>마렌은 류트를 내려놓은 채 벽의 계산식만…"])
  class n7 fin
  n0 -->|"🔒1. (이세른이 마렌 앞에 선다)"| n1
  n0 -->|"🔒2. (먼저 와 있던 이세른에게 다가간…"| n1
  n0 -->|"🔒3. 이세른은 여기 없어요."| n6
  n1 -->|"🔒1. 계산을 뒤집어요, 이세른."| n3
  n1 -->|"🔒2. 성공: 기억이 없어도 식은 눈앞에 있잖아…  비전학 지능 DC 22 "| n3
  n1 -.->|"🔒2. 실패: 기억이 없어도 식은 눈앞에 있잖아…"| n2
  n1 -->|"3. 왕의 제안을 받아들여요."| n4
  n1 -->|"🔒4. 왕과는 얘기가 끝났어요. 당신 자…"| n4
  n1 -->|"5. 계산은 두고, 마렌을 데리고 가요…"| n5
  n2 -->|"1. 마렌을 데리고 가요."| n5
  n2 -->|"2. 그럼 왕의 제안을 받아들여요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/isern_maren.json:31` · 화자 마렌

> 벽 전체가 15년 전에 이세른이 쓴 계산식으로 뒤덮여 있습니다. 그 한가운데 앉은 남자가 류트를 안은 채 발소리 나는 쪽을 봅니다. 「[grin]이세른. 늦었네. 너 고맙다는 말 할 줄 알게 됐다며? 해 봐.[/grin]」 그때 천장에서 다정한 목소리가 내려옵니다. 베스페론: 「[smile][wave]내 가장 좋은 학생아,[/wave] 이번에는 끝까지 계산해 보지 않겠느냐. 해가 질 각도를 아는 사람은 세상에 너뿐이란다.[/smile]」

도착 효과: 깃발 켬: [`maren_met`](../10_World_State_and_Flags/flags_klmn.md#maren_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (이세른이 마렌 앞에 선다) | [동행: isern] | → [isern](#node-isern) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `44` |
| 2 | (먼저 와 있던 이세른에게 다가간다) | `isern_left` | → [isern](#node-isern) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `54` |
| 3 | 이세른은 여기 없어요. | 모두 꺼짐([동행: isern] 또는 `isern_left`) | → [alone](#node-alone) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, min, min_fight, side, side_fight, solo) · 엔진 실행 | `64` |

### node isern

`data/dialogues/isern_maren.json:76` · 화자 마렌

> 이세른: 「[smile][slow]고마워, 마렌. 그리고 미안해.[/slow] 15년 치야.[/smile]」 마렌이 류트 줄 하나를 튕깁니다. 「[grin]순서가 틀렸어. 미안이 먼저지. 고쳐 줄까?[/grin]」 그 말에 이세른이 소리 내어 웃습니다. 고쳐 주는 말이 반가워서 웃는 사람은 드물 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 계산을 뒤집어요, 이세른. | `isern_memory_restored` | → [reversed](#node-reversed) | 구현 완료 — 줄거리 시뮬레이션(x_rite)* · 엔진 실행 | `83` |
| 2 | 기억이 없어도 식은 눈앞에 있잖아요. 뒤집어 봐요. | `isern_letter_burned`<br>🎲 비전학(지능) DC 22 | 성공 → [reversed](#node-reversed)<br>실패 → [fail_calc](#node-fail_calc) | 구현 완료 — 줄거리 시뮬레이션(x_rite)* · 엔진 실행 | `94` |
| 3 | 왕의 제안을 받아들여요. | — | → [heir](#node-heir) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_walk)* · 엔진 실행 | `111` |
| 4 | 왕과는 얘기가 끝났어요. 당신 자리는 그쪽이에요. | `bargain_for_isern` | → [heir](#node-heir) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_walk)* · 엔진 실행 | `120` |
| 5 | 계산은 두고, 마렌을 데리고 가요. | — | → [fled](#node-fled) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `132` |

### node fail_calc

`data/dialogues/isern_maren.json:143` · 화자 마렌

> 벽에 식을 고쳐 쓰던 이세른의 분필이 멈춥니다. 이세른: 「식은 읽을 수 있는데, 왜 이렇게 썼는지를 모르겠어요. [fade]모르는 걸 고칠 수는—[/fade]」 이세른이 말을 잇지 못하자, 마렌이 분필 쥔 그 손을 잡아 줍니다. 「[smile]괜찮아. 너 원래 다 맞히는 사람 아니었어.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 마렌을 데리고 가요. | — | → [fled](#node-fled) | 구현 완료 — 엔진 실행 | `150` |
| 2 | 그럼 왕의 제안을 받아들여요. | — | → [heir](#node-heir) | 구현 완료 — 엔진 실행 | `159` |

### node reversed

`data/dialogues/isern_maren.json:170` · 화자 마렌 · **대화 끝**

> 이세른이 15년 전의 식 위에 새 줄을 긋습니다. 그러자 일곱째 점이 탑 꼭대기를 비켜 갑니다. 이세른이 당신을 돌아봅니다. 이세른: 「[stern]해가 다 질 때까지 누가 여기 일곱째 자리에서 각도를 붙들어야 해. 나는 위로 못 가. 해가 저녁 하나를 받듯 천천히 지면 걸어 내려갈 수 있어. 한꺼번에 지면 무게를 쥔 채 끝나고. [b]꼭대기에서 당신이 정해.[/b][/stern]」 마렌: 「또 혼자 정하네.」 이세른: 「[smile]이번엔 아니야. [slow]…틀렸으면 고쳐 줘.[/slow][/smile]」

조건부 대사 — 꺼짐(`isern_memory_restored`)일 때 위 글 대신:

> 이세른이 제 것인 줄도 몰랐던 식 위에 새 줄을 긋습니다. 그러자 일곱째 점이 탑 꼭대기를 비켜 갑니다. 이세른: 「[stern]해가 다 질 때까지 누가 여기서 각도를 붙들어야 해요. 저는 위로 못 가요. 해가 천천히 지면 걸어 내려갈 수 있고, 한꺼번에 지면 무게를 쥔 채 끝나요. [b]꼭대기에서 당신이 정해 줘요.[/b][/stern]」 마렌: 「또 혼자 정하네.」 이세른: 「[smile]이번엔 아니야. [slow]…틀렸으면 고쳐 줘.[/slow][/smile]」

도착 효과: 깃발 켬: [`isern_reversed_calc`](../10_World_State_and_Flags/flags_ghij.md#isern_reversed_calc) / 깃발 켬: [`isern_holds_angle`](../10_World_State_and_Flags/flags_ghij.md#isern_holds_angle) / 깃발 켬: [`maren_freed`](../10_World_State_and_Flags/flags_klmn.md#maren_freed) / 경험치 +1000(맵별 배율 적용) / 파티 이탈: 이세른 몰라스(그 자리에 남음)

### node heir

`data/dialogues/isern_maren.json:201` · 화자 마렌 · **대화 끝**

> 천장의 목소리가 부드러워집니다. 베스페론: 「[smile][wave]잘 왔다, 아이야.[/wave] 네 자리는 그동안 한 번도 치우지 않았단다.[/smile]」 이세른이 분필을 내려놓습니다. 이세른: 「[tired]15년 전에도 이랬지. 나는 늘 계산이 맞는 쪽에 섰어.[/tired]」 그 말을 들은 마렌은 아무 말 없이 류트를 내려놓습니다.

조건부 대사 — 꺼짐(`isern_memory_restored`)일 때 위 글 대신:

> 천장의 목소리가 부드러워집니다. 베스페론: 「[smile][wave]잘 왔다, 아이야.[/wave] 네 자리는 그동안 한 번도 치우지 않았단다.[/smile]」 이세른이 쓰지 못한 분필을 내려놓습니다. 이세른: 「[tired]고치지 못한다면, 맞는 계산 쪽에 서는 수밖에 없겠네요. [slow]…15년 전에도 이랬을까요.[/slow][/tired]」 마렌은 대답 없이 류트를 내려놓습니다.

도착 효과: 깃발 켬: [`isern_took_heir`](../10_World_State_and_Flags/flags_ghij.md#isern_took_heir)

### node fled

`data/dialogues/isern_maren.json:216` · 화자 마렌 · **대화 끝**

> 이세른이 마렌의 손을 잡습니다. 이세른: 「[smile]가자. 남쪽 바다로. 별이 잘 보인대.[/smile]」 계단 앞에서 이세른이 당신을 돌아봅니다. 이세른: 「미안해. [fade]또 도망이야.[/fade]」 두 사람의 발소리가 계단 아래로 멀어집니다.

도착 효과: 깃발 켬: [`isern_fled_with_maren`](../10_World_State_and_Flags/flags_ghij.md#isern_fled_with_maren) / 깃발 켬: [`maren_freed`](../10_World_State_and_Flags/flags_klmn.md#maren_freed) / 파티 이탈: 이세른 몰라스

### node alone

`data/dialogues/isern_maren.json:238` · 화자 마렌 · **대화 끝**

> 마렌이 당신 어깨 너머로 빈 문간을 봅니다. 「[fade]…올 줄 알았는데.[/fade]」 마렌은 류트를 등에 메고 일어납니다. 「[smile]괜찮아요. 늦는 건 늘 그 사람이었거든요. 먼저 내려가 있을게요. 노래는 하나 남겨 두고요.[/smile]」

### node after_heir

`data/dialogues/isern_maren.json:246` · 화자 마렌 · **대화 끝**

> 마렌은 류트를 내려놓은 채 벽의 계산식만 보고 있습니다. 당신이 다가가도 돌아보지 않습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [reversed](#node-reversed) | greet「(이세른이 마렌 앞에 선다)」 → isern「계산을 뒤집어요, 이세른.」 | 깃발 켬: [`isern_reversed_calc`](../10_World_State_and_Flags/flags_ghij.md#isern_reversed_calc)<br>깃발 켬: [`isern_holds_angle`](../10_World_State_and_Flags/flags_ghij.md#isern_holds_angle)<br>깃발 켬: [`maren_freed`](../10_World_State_and_Flags/flags_klmn.md#maren_freed)<br>경험치 +1000(맵별 배율 적용)<br>파티 이탈: 이세른 몰라스(그 자리에 남음) |
| [heir](#node-heir) | greet「(이세른이 마렌 앞에 선다)」 → isern「왕의 제안을 받아들여요.」 | 깃발 켬: [`isern_took_heir`](../10_World_State_and_Flags/flags_ghij.md#isern_took_heir) |
| [fled](#node-fled) | greet「(이세른이 마렌 앞에 선다)」 → isern「계산은 두고, 마렌을 데리고 가요.」 | 깃발 켬: [`isern_fled_with_maren`](../10_World_State_and_Flags/flags_ghij.md#isern_fled_with_maren)<br>깃발 켬: [`maren_freed`](../10_World_State_and_Flags/flags_klmn.md#maren_freed)<br>파티 이탈: 이세른 몰라스 |
| [alone](#node-alone) | greet「이세른은 여기 없어요.」 | 변화 없음 |
| [after_heir](#node-after_heir) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`maren_met`](../10_World_State_and_Flags/flags_klmn.md#maren_met) | 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 maren_met |
| [`isern_reversed_calc`](../10_World_State_and_Flags/flags_ghij.md#isern_reversed_calc) | 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 6 — 선택지 조건<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 reversed (완료) |
| [`isern_holds_angle`](../10_World_State_and_Flags/flags_ghij.md#isern_holds_angle) | 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 holds<br>에필로그 `isern/isern_3` — 에필로그 장면<br>에필로그 `isern/isern_4` — 에필로그 장면<br>에필로그 `isern/isern_5` — 에필로그 장면<br>에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |
| [`maren_freed`](../10_World_State_and_Flags/flags_klmn.md#maren_freed) | [해시계탑](../02_World_and_Maps/gnomon.md)의 [마렌](../03_NPC_Database/maren.md)(`maren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 maren_freed |
| [`isern_took_heir`](../10_World_State_and_Flags/flags_ghij.md#isern_took_heir) | 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 heir (완료)<br>에필로그 `isern/isern_6` — 에필로그 장면<br>에필로그 `isern/isern_7` — 에필로그 장면<br>에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |
| [`isern_fled_with_maren`](../10_World_State_and_Flags/flags_ghij.md#isern_fled_with_maren) | 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 fled (완료)<br>에필로그 `isern/isern_8` — 에필로그 장면<br>에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |

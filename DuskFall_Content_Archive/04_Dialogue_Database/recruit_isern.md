# recruit_isern — 이세른 몰라스

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 몰라스 / Isern Molas |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md), [무너진 초소](../02_World_and_Maps/fallen_watch.md) |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 13(조건 2, 판정 2) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 13/13 실행, 줄거리 시뮬레이션이 노드 6/10 방문 |
| 원본 | `data/dialogues/recruit_isern.json` |
| 기획 메모(원본 note_ko) | [1-05] 감시탑 비문 앞의 이세른. '처음 보는 글자'라면서 막힘없이 읽음(숨은 과거의 첫 떡밥). 역사 판정·낙인 공유·설득으로 영입. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)에게 말 걸기(칸 58,28) | 꺼짐(`isern_recruited`) 그리고 꺼짐(`dead_isern`) | `data/maps/ember_road.json:89` |
| [무너진 초소](../02_World_and_Maps/fallen_watch.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)에게 말 걸기(칸 8,10) | 조건 없음(항상) | `data/maps/fallen_watch.json:300` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_isern.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「그림자 좀 치워 줄래요? 글자가 안 보…"]
  n1["reading<br/>「옛 변경 초소의 비문인데, 지워진 왕국…"]
  n2(["impressed<br/>이세른이 셋째 줄을 다시 들여다보더니, …<br/>⚑isern_corrected<br/>⚑isern_recruited<br/>＋동료"])
  class n2 fin
  n3["corrected_back<br/>「틀렸어요. 아, 기분 나빠하지는 마요.…"]
  n4(["rune<br/>쉬지 않고 움직이던 이세른의 펜이 멈춥니…<br/>⚑isern_recruited<br/>＋동료"])
  class n4 fin
  n5["doubt<br/>「…짐작이 좋은 편이에요.」 대답은 태연…"]
  n6["offer<br/>「위험하다는 게 고블린 이야기라면, 그 …"]
  n7(["join<br/>「…동굴 벽. 그렇죠, 그게 있었죠.」 …<br/>⚑isern_recruited<br/>＋동료"])
  class n7 fin
  n8(["later<br/>「생각해 볼게요. 거절은 아니고, 읽던 …"])
  class n8 fin
  n9(["leave<br/>이세른은 대답하지 않습니다. 펜이 벌써 …"])
  class n9 fin
  n0 -->|"1. 뭘 그렇게 읽고 있어요?"| n1
  n0 -->|"2. 성공: 그 셋째 줄, 경고문이 아니라 순…  역사 지능 DC 14 "| n2
  n0 -.->|"2. 실패: 그 셋째 줄, 경고문이 아니라 순…"| n3
  n0 -->|"🔒3. 비문 끝의 문양, 제 손에 있는 …"| n4
  n0 -->|"🔒4. 처음 보는 글자를 참 잘 읽으시네…"| n5
  n0 -->|"5. 같이 갈래요? 혼자 있기엔 위험한…"| n6
  n0 -->|"6. 그림자째로 비켜 드릴게요."| n9
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n1 -->|"2. 그 짐작, 우리랑 같이 다니면서 …"| n6
  n3 -->|"1. 그럼 같이 가면서 두 번째 단계 …"| n6
  n3 -->|"2. 비석하고 말씀 나누세요. 우린 갈…"| n9
  n5 -->|"1. (다른 걸 묻는다)"| n0
  n6 -->|"1. 성공: 동굴 벽에 더 오래된 글이 있다던…  설득 매력 DC 12 "| n7
  n6 -.->|"1. 실패: 동굴 벽에 더 오래된 글이 있다던…"| n8
  n6 -->|"2. 고블린이 글을 배우면 다시 올게요…"| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_isern.json:13` · 화자 이세른 몰라스

> 「그림자 좀 치워 줄래요? 글자가 안 보여서요. …고마워요. 아니, 정확히는 아직 고맙지 않네요. 아직도 거기 서 있으니까요.」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`isern_knows_script`](../10_World_State_and_Flags/flags_ghij.md#isern_knows_script), 덧붙는 글:

> 이세른은 처음 보는 글자라고 했습니다. 그런데 읽는 것을 보니, 손가락이 늘 다음 글자에 먼저 가서 기다립니다.

자동 판정(숨은 굴림) 비전학 DC 13 성공 → 태그 [`inscription_dusk_rune`](../10_World_State_and_Flags/flags_ghij.md#inscription_dusk_rune), 덧붙는 글:

> 비문 끝에 누가 나중에 덧새긴 문양이 있습니다. 반원 아래로 줄이 몇 개 뻗은 모양인데, 당신 손등의 [gold]낙인[/gold]과 닮았습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭘 그렇게 읽고 있어요? | — | → [reading](#node-reading) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `42` |
| 2 | 그 셋째 줄, 경고문이 아니라 순찰 기록이에요. | 🎲 역사(지능) DC 14 | 성공 → [impressed](#node-impressed)<br>실패 → [corrected_back](#node-corrected_back) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `49` |
| 3 | 비문 끝의 문양, 제 손에 있는 거랑 같아요. | `inscription_dusk_rune` | → [rune](#node-rune) | 구현 완료 — 엔진 실행 | `62` |
| 4 | 처음 보는 글자를 참 잘 읽으시네요. | `isern_knows_script` | → [doubt](#node-doubt) | 구현 완료 — 엔진 실행 | `72` |
| 5 | 같이 갈래요? 혼자 있기엔 위험한 데예요. | — | → [offer](#node-offer) | 구현 완료 — 엔진 실행 | `82` |
| 6 | 그림자째로 비켜 드릴게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `89` |

### node reading

`data/dialogues/recruit_isern.json:98` · 화자 이세른 몰라스

> 「옛 변경 초소의 비문인데, 지워진 왕국의 글자인 데다 저도 처음 보는 서체라 어디까지나 짐작이에요. 대략, '해 기우는 쪽을 지켜라. 저녁이 오면 문을 닫고, 종이 울리면 열어라.' 마지막 줄은 누가 일부러 긁어냈는데, 그 솜씨가 글씨보다 낫네요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `105` |
| 2 | 그 짐작, 우리랑 같이 다니면서 해 볼래요? | — | → [offer](#node-offer) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `112` |

### node impressed

`data/dialogues/recruit_isern.json:121` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 셋째 줄을 다시 들여다보더니, 제가 써 둔 것 위에 펜으로 줄을 하나 긋습니다. 「…셋째 줄. 순찰 기록이 맞아요. 제가 틀렸고요. 어떻게 알았는지는… 아니, 됐어요. 동행해도 될까요? 제 말을 고쳐 줄 사람이 곁에 있으면, 적어도 같은 데서 두 번 틀리지는 않을 것 같아서요.」

도착 효과: 깃발 켬: [`isern_corrected`](../10_World_State_and_Flags/flags_ghij.md#isern_corrected) / 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) / 동료 영입: 이세른 몰라스

### node corrected_back

`data/dialogues/recruit_isern.json:142` · 화자 이세른 몰라스

> 「[proud]틀렸어요. 아, 기분 나빠하지는 마요. 틀리는 것은 배움의 첫 단계이고, 보통은 거기서 그만두지만 않으면 돼요. 두 번째 단계는 제 말을 듣는 것이고요.[/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 같이 가면서 두 번째 단계 좀 가르쳐 줄래요? | — | → [offer](#node-offer) | 구현 완료 — 엔진 실행 | `149` |
| 2 | 비석하고 말씀 나누세요. 우린 갈게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `156` |

### node rune

`data/dialogues/recruit_isern.json:165` · 화자 이세른 몰라스 · **대화 끝**

> 쉬지 않고 움직이던 이세른의 펜이 멈춥니다. 소매를 걷어 보이는데, 거기에도 잿빛 반원이 있습니다. 「…같은 문양이네요. 저도 있어요. 어젯밤에 생겼으니 우연이라고 부르기에는 확률이 너무 낮고요. 학자로서 제안하자면, 같이 다니는 편이 낫겠어요. 표본은 많을수록 좋으니까요.」

도착 효과: 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) / 동료 영입: 이세른 몰라스

### node doubt

`data/dialogues/recruit_isern.json:182` · 화자 이세른 몰라스

> 「[wary]…짐작이 좋은 편이에요.[/wary]」 대답은 태연한데 펜을 쥔 손에는 힘이 들어가 있습니다. 「[wary]변경을 오래 떠돌다 보면 낯선 글자도 낯이 익는 법이고, 그건 특별히 이상한 일이 아니에요. 전혀요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `189` |

### node offer

`data/dialogues/recruit_isern.json:198` · 화자 이세른 몰라스

> 「위험하다는 게 고블린 이야기라면, 그 친구들은 글을 읽지 않으니 서로 관심을 둘 일이 없어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 동굴 벽에 더 오래된 글이 있다던데요. 거긴 혼자 못 들어가잖아요. | 🎲 설득(매력) DC 12 | 성공 → [join](#node-join)<br>실패 → [later](#node-later) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `205` |
| 2 | 고블린이 글을 배우면 다시 올게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `218` |

### node join

`data/dialogues/recruit_isern.json:227` · 화자 이세른 몰라스 · **대화 끝**

> 「[surprise]…동굴 벽. 그렇죠, 그게 있었죠.[/surprise]」 대답이 끝나기도 전에 이세른은 벌써 책을 챙기고 있습니다. 「좋아요, 잠깐만 동행할게요. 잠깐이라는 건, 정확히는, 그 벽을 다 읽을 때까지예요.」

도착 효과: 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) / 동료 영입: 이세른 몰라스

### node later

`data/dialogues/recruit_isern.json:244` · 화자 이세른 몰라스 · **대화 끝**

> 「생각해 볼게요. 거절은 아니고, 읽던 줄을 끝내지 않고 일어나 본 적이 없어서 그래요. 저는 여기 있을 거예요.」

### node leave

`data/dialogues/recruit_isern.json:252` · 화자 이세른 몰라스 · **대화 끝**

> 이세른은 대답하지 않습니다. 펜이 벌써 다음 줄로 넘어간 것을 보니, 당신이 있다는 것도 잊은 모양입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [impressed](#node-impressed) | greet「그 셋째 줄, 경고문이 아니라 순찰 기록이에요.」(성공) | 깃발 켬: [`isern_corrected`](../10_World_State_and_Flags/flags_ghij.md#isern_corrected)<br>깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited)<br>동료 영입: 이세른 몰라스 |
| [rune](#node-rune) | greet「비문 끝의 문양, 제 손에 있는 거랑 같아요.」 | 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited)<br>동료 영입: 이세른 몰라스 |
| [join](#node-join) | greet「같이 갈래요? 혼자 있기엔 위험한 데예요.」 → offer「동굴 벽에 더 오래된 글이 있다던데요. 거긴 혼…」(성공) | 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited)<br>동료 영입: 이세른 몰라스 |
| [later](#node-later) | greet「같이 갈래요? 혼자 있기엔 위험한 데예요.」 → offer「동굴 벽에 더 오래된 글이 있다던데요. 거긴 혼…」(실패) | 변화 없음 |
| [leave](#node-leave) | greet「그림자째로 비켜 드릴게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`isern_knows_script`](../10_World_State_and_Flags/flags_ghij.md#isern_knows_script) | 퀘스트 [감시탑의 비문](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 scholar |
| [`inscription_dusk_rune`](../10_World_State_and_Flags/flags_ghij.md#inscription_dusk_rune) | 퀘스트 [감시탑의 비문](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 rune |
| [`isern_corrected`](../10_World_State_and_Flags/flags_ghij.md#isern_corrected) | 대화 [camp_isern_act1/greet](../04_Dialogue_Database/camp_isern_act1.md#node-greet) 선택지 3 — 선택지 조건 |
| [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) | [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [감시탑의 비문](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 joined<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 시작<br>에필로그 `isern` — 에필로그 묶음 isern |

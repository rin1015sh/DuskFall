# tc_revolt — 하다

| 항목 | 내용 |
|---|---|
| 화자 | 하다 / Hada |
| 인물 | [하다](../03_NPC_Database/tithe_cells__hada.md), [오빈](../03_NPC_Database/tithe_cells__obin.md), [젠트](../03_NPC_Database/tithe_cells__jent.md) |
| 상태 | **부분 구현** |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 23(조건 11, 판정 5) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 23/23 실행, 줄거리 시뮬레이션이 노드 6/12 방문 |
| 원본 | `data/dialogues/tc_revolt.json` |
| 기획 메모(원본 note_ko) | 기름 창고 어귀 — 의자 다리를 든 죄수 셋. 함께 싸우기로 하면 맵 allies로 전투에 낀다(깃발 tc_revolt). 쓰러져도 죽지 않는다(downs). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [하다](../03_NPC_Database/tithe_cells__hada.md)에게 말 걸기(칸 53,23) | 조건 없음(항상) | `data/maps/tithe_cells.json:109` |
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [오빈](../03_NPC_Database/tithe_cells__obin.md)에게 말 걸기(칸 53,25) | 조건 없음(항상) | `data/maps/tithe_cells.json:121` |
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [젠트](../03_NPC_Database/tithe_cells__jent.md)에게 말 걸기(칸 55,25) | 조건 없음(항상) | `data/maps/tithe_cells.json:133` |
| 구역 진입: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 구역 「기름 창고」(`oil_store`) · 필요한 인물 `hada` | 꺼짐(`tc_oil_won`) | `data/dialogues/tc_revolt.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tc_rebels_free` | [bye](#node-bye) | `data/dialogues/tc_revolt.json:6` |
| 2 | `tc_oil_won` | [won](#node-won) | `data/dialogues/tc_revolt.json:6` |
| 3 | `tc_revolt_met` | [again](#node-again) | `data/dialogues/tc_revolt.json:6` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tc_revolt.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" tc_rebels_free "| n11
  S -->|" tc_oil_won "| n7
  S -->|" tc_revolt_met "| n1
  n0["greet<br/>짐짝 뒤에 세 사람이 웅크리고 있습니다.…<br/>⚑tc_revolt_met"]
  n1["again<br/>「마음 정했어? 다리 저려 죽겠어.」"]
  n2["oil<br/>하다가 짐짝 틈으로 바닥을 내다봅니다. …<br/>⚑tc_plan_oil"]
  n3["jent_ok<br/>젠트가 숨을 크게 들이쉽니다. 의자 다리…<br/>⚑tc_jent<br/>⚑tc_jent_ok"]
  n4["jent_no<br/>젠트가 고개를 젓습니다. 젠트: 「뒤에 …<br/>⚑tc_jent"]
  n5(["together<br/>하다가 의자 다리에 침을 뱉고 고쳐 쥡니…<br/>⚑tc_revolt"])
  class n5 fin
  n6(["alone<br/>하다가 당신을 빤히 봅니다. 「…혼자 멋…<br/>⚑tc_revolt_alone"])
  class n6 fin
  n7["won<br/>하다가 의자 다리를 바닥에 던집니다. 손…<br/>⚑tc_rebels_free"]
  n8(["names<br/>하다의 얼굴이 굳습니다. 「열넷이 먼저 …<br/>⚑tc_rebels_ledger"])
  class n8 fin
  n9(["west<br/>하다가 무너진 통로 쪽을 봅니다. 천장에…<br/>⚑tc_rebels_west"])
  class n9 fin
  n10(["part<br/>「그래. 뭉쳐 다니면 한꺼번에 잡히지.」…"])
  class n10 fin
  n11(["bye<br/>「먼저 가. 우리도 곧 나갈 거야.」 하…"])
  class n11 fin
  n0 -->|"1. 좋아요. 셋을 세면 같이 들어가요…"| n5
  n0 -->|"🔒2. 통이 새고 있어요. 등잔부터 깨면…"| n2
  n0 -->|"🔒3. 성공: (젠트의 어깨를 잡는다) 뒤에만 …  설득 매력 DC 10 "| n3
  n0 -.->|"🔒3. 실패: (젠트의 어깨를 잡는다) 뒤에만 …"| n4
  n0 -->|"4. 여러분은 여기 있어요. 우리끼리 …"| n6
  n1 -->|"1. 좋아요. 셋을 세면 같이 들어가요…"| n5
  n1 -->|"🔒2. 통이 새고 있어요. 등잔부터 깨면…"| n2
  n1 -->|"🔒3. 성공: (젠트의 어깨를 잡는다) 뒤에만 …  설득 매력 DC 10 "| n3
  n1 -.->|"🔒3. 실패: (젠트의 어깨를 잡는다) 뒤에만 …"| n4
  n1 -->|"4. 여러분은 여기 있어요. 우리끼리 …"| n6
  n2 -->|"1. 좋아요. 셋을 세면 같이 들어가요…"| n5
  n2 -.->|"🔒2. 통이 새고 있어요. 등잔부터 깨면…"| n2
  n2 -->|"🔒3. 성공: (젠트의 어깨를 잡는다) 뒤에만 …  설득 매력 DC 10 "| n3
  n2 -.->|"🔒3. 실패: (젠트의 어깨를 잡는다) 뒤에만 …"| n4
  n2 -->|"4. 여러분은 여기 있어요. 우리끼리 …"| n6
  n3 -->|"1. 좋아요. 셋을 세면 같이 들어가요…"| n5
  n3 -->|"🔒2. 통이 새고 있어요. 등잔부터 깨면…"| n2
  n3 -.->|"🔒3. 성공: (젠트의 어깨를 잡는다) 뒤에만 …  설득 매력 DC 10 "| n3
  n3 -.->|"🔒3. 실패: (젠트의 어깨를 잡는다) 뒤에만 …"| n4
  n3 -->|"4. 여러분은 여기 있어요. 우리끼리 …"| n6
  n4 -->|"1. 좋아요. 셋을 세면 같이 들어가요…"| n5
  n4 -->|"🔒2. 통이 새고 있어요. 등잔부터 깨면…"| n2
  n4 -.->|"🔒3. 성공: (젠트의 어깨를 잡는다) 뒤에만 …  설득 매력 DC 10 "| n3
  n4 -.->|"🔒3. 실패: (젠트의 어깨를 잡는다) 뒤에만 …"| n4
  n4 -->|"4. 여러분은 여기 있어요. 우리끼리 …"| n6
  n7 -->|"🔒1. 장부는 저 위 방에 있어요. 이름…"| n8
  n7 -->|"2. 계단은 서쪽이에요. 같이 가요."| n9
  n7 -->|"3. 각자 알아서 가죠. 오래 머물 곳…"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tc_revolt.json:11` · 화자 하다

> 짐짝 뒤에 세 사람이 웅크리고 있습니다. 광부처럼 어깨가 벌어진 여자가 의자 다리를 당신 목에 겨누었다가 내립니다. 「[whisper]…머리 숙여. 저 안에 셋이야. 다락에 하나, 쇠뇌.[/whisper]」 노인이 옆에서 손가락을 꼽습니다. 오빈: 「[whisper]우리는 셋이었는데, 이제 셋보다 많구먼.[/whisper]」

조건부 대사 — `tc_tis_joined`일 때 위 글 대신:

> 짐짝 뒤에 세 사람이 웅크리고 있습니다. 광부처럼 어깨가 벌어진 여자가 의자 다리를 당신 목에 겨누었다가 내립니다. 「[whisper]…머리 숙여. 저 안에 넷이야. 다락에 하나, 쇠뇌.[/whisper]」 노인이 옆에서 손가락을 꼽습니다. 오빈: 「[whisper]우리는 셋이었는데, 이제 다섯이구먼. 하나 남네.[/whisper]」

도착 효과: 깃발 켬: [`tc_revolt_met`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 좋아요. 셋을 세면 같이 들어가요. | — | → [together](#node-together) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `11` |
| 2 | 통이 새고 있어요. 등잔부터 깨면 어때요? | 꺼짐(`tc_plan_oil`) | → [oil](#node-oil) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 3 | (젠트의 어깨를 잡는다) 뒤에만 붙어 있어. 그걸로 충분해. | 꺼짐(`tc_jent`)<br>🎲 설득(매력) DC 10 | 성공 → [jent_ok](#node-jent_ok)<br>실패 → [jent_no](#node-jent_no) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 여러분은 여기 있어요. 우리끼리 할게요. | — | → [alone](#node-alone) | 구현 완료 — 엔진 실행 | `11` |

### node again

`data/dialogues/tc_revolt.json:12` · 화자 하다

> 「[whisper]마음 정했어? 다리 저려 죽겠어.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 좋아요. 셋을 세면 같이 들어가요. | — | → [together](#node-together) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 통이 새고 있어요. 등잔부터 깨면 어때요? | 꺼짐(`tc_plan_oil`) | → [oil](#node-oil) | 구현 완료 — 엔진 실행 | `12` |
| 3 | (젠트의 어깨를 잡는다) 뒤에만 붙어 있어. 그걸로 충분해. | 꺼짐(`tc_jent`)<br>🎲 설득(매력) DC 10 | 성공 → [jent_ok](#node-jent_ok)<br>실패 → [jent_no](#node-jent_no) | 구현 완료 — 엔진 실행 | `12` |
| 4 | 여러분은 여기 있어요. 우리끼리 할게요. | — | → [alone](#node-alone) | 구현 완료 — 엔진 실행 | `12` |

### node oil

`data/dialogues/tc_revolt.json:13` · 화자 하다

> 하다가 짐짝 틈으로 바닥을 내다봅니다. 「[whisper]…저 멍청이들, 기름통 옆에 등잔을 놨네. 갱도에서 저랬으면 내가 먼저 때려죽였어.[/whisper] 좋아. 불은 네가 질러. 우리는 그쪽으로 안 갈게.」

도착 효과: 깃발 켬: [`tc_plan_oil`](../10_World_State_and_Flags/flags_stuv.md#tc_plan_oil)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 좋아요. 셋을 세면 같이 들어가요. | — | → [together](#node-together) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 통이 새고 있어요. 등잔부터 깨면 어때요? | 꺼짐(`tc_plan_oil`) | → [oil](#node-oil) | 사용되지 않음 — 엔진 실행 | `13` |
| 3 | (젠트의 어깨를 잡는다) 뒤에만 붙어 있어. 그걸로 충분해. | 꺼짐(`tc_jent`)<br>🎲 설득(매력) DC 10 | 성공 → [jent_ok](#node-jent_ok)<br>실패 → [jent_no](#node-jent_no) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 여러분은 여기 있어요. 우리끼리 할게요. | — | → [alone](#node-alone) | 구현 완료 — 엔진 실행 | `13` |

### node jent_ok

`data/dialogues/tc_revolt.json:14` · 화자 하다

> 젠트가 숨을 크게 들이쉽니다. 의자 다리를 쥔 손이 조금 덜 떨립니다. 젠트: 「[whisper]뒤에요. 네. 뒤는 잘해요.[/whisper]」

도착 효과: 깃발 켬: [`tc_jent`](../10_World_State_and_Flags/flags_stuv.md#tc_jent) / 깃발 켬: [`tc_jent_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_jent_ok)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 좋아요. 셋을 세면 같이 들어가요. | — | → [together](#node-together) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 통이 새고 있어요. 등잔부터 깨면 어때요? | 꺼짐(`tc_plan_oil`) | → [oil](#node-oil) | 구현 완료 — 엔진 실행 | `14` |
| 3 | (젠트의 어깨를 잡는다) 뒤에만 붙어 있어. 그걸로 충분해. | 꺼짐(`tc_jent`)<br>🎲 설득(매력) DC 10 | 성공 → [jent_ok](#node-jent_ok)<br>실패 → [jent_no](#node-jent_no) | 사용되지 않음 — 엔진 실행 | `14` |
| 4 | 여러분은 여기 있어요. 우리끼리 할게요. | — | → [alone](#node-alone) | 구현 완료 — 엔진 실행 | `14` |

### node jent_no

`data/dialogues/tc_revolt.json:15` · 화자 하다

> 젠트가 고개를 젓습니다. 젠트: 「[tremble]뒤에 있어도 무서워요. 그래도 갈 거예요. 여기 혼자 있는 게 더 무서워요.[/tremble]」

도착 효과: 깃발 켬: [`tc_jent`](../10_World_State_and_Flags/flags_stuv.md#tc_jent)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 좋아요. 셋을 세면 같이 들어가요. | — | → [together](#node-together) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 통이 새고 있어요. 등잔부터 깨면 어때요? | 꺼짐(`tc_plan_oil`) | → [oil](#node-oil) | 구현 완료 — 엔진 실행 | `15` |
| 3 | (젠트의 어깨를 잡는다) 뒤에만 붙어 있어. 그걸로 충분해. | 꺼짐(`tc_jent`)<br>🎲 설득(매력) DC 10 | 성공 → [jent_ok](#node-jent_ok)<br>실패 → [jent_no](#node-jent_no) | 사용되지 않음 — 엔진 실행 | `15` |
| 4 | 여러분은 여기 있어요. 우리끼리 할게요. | — | → [alone](#node-alone) | 구현 완료 — 엔진 실행 | `15` |

### node together

`data/dialogues/tc_revolt.json:16` · 화자 하다 · **대화 끝**

> 하다가 의자 다리에 침을 뱉고 고쳐 쥡니다. 「[drop]하나. 둘.[/drop] …너 먼저 나가. 네가 시작하면 우리가 따라붙을게.」

도착 효과: 깃발 켬: [`tc_revolt`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt)

### node alone

`data/dialogues/tc_revolt.json:17` · 화자 하다 · **대화 끝**

> 하다가 당신을 빤히 봅니다. 「…혼자 멋진 척하네. 좋아. 마음 바뀌면 다시 와. [stern]우리는 여기서 의자 다리나 갈고 있을게.[/stern]」

도착 효과: 깃발 켬: [`tc_revolt_alone`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt_alone)

### node won

`data/dialogues/tc_revolt.json:18` · 화자 하다

> 하다가 의자 다리를 바닥에 던집니다. 손바닥이 까져 있습니다. 「[slow]…이겼네.[/slow] 이길 줄 몰랐어. 그래서 이긴 다음에 뭘 할지 안 정했네.」 오빈이 수금꾼의 허리띠에서 하모니카를 찾아 제 주머니에 넣습니다. 오빈: 「내 것일세. 석 달 만이구먼.」

도착 효과: 깃발 켬: [`tc_rebels_free`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_free)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 장부는 저 위 방에 있어요. 이름이 다 적혀 있을 거예요. | `tc_ledger` | → [names](#node-names) | 구현 완료 — 엔진 실행 | `18` |
| 2 | 계단은 서쪽이에요. 같이 가요. | — | → [west](#node-west) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `18` |
| 3 | 각자 알아서 가죠. 오래 머물 곳은 아니에요. | — | → [part](#node-part) | 구현 완료 — 엔진 실행 | `18` |

### node names

`data/dialogues/tc_revolt.json:19` · 화자 하다 · **대화 끝**

> 하다의 얼굴이 굳습니다. 「열넷이 먼저 갔어. 그 이름도 있겠네.」 당신이 고개를 끄덕이자 하다가 젠트의 뒷덜미를 잡아 일으킵니다. 「우리는 그거 챙겨서 나간다. [b]누가 물어보면 대 줄 이름이 있어야지.[/b] 먼저 가. 언젠가 갚는다.」

도착 효과: 깃발 켬: [`tc_rebels_ledger`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_ledger) / 경험치 +15(맵별 배율 적용)

### node west

`data/dialogues/tc_revolt.json:20` · 화자 하다 · **대화 끝**

> 하다가 무너진 통로 쪽을 봅니다. 천장에서 흙이 쏟아지고 있습니다. 「너희 먼저. 우리는 오딜을 데리고 따라갈게. 그 아줌마, 안 부르면 거기서 이불 개다가 죽을 사람이야.」

도착 효과: 깃발 켬: [`tc_rebels_west`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_west)

### node part

`data/dialogues/tc_revolt.json:21` · 화자 하다 · **대화 끝**

> 「그래. 뭉쳐 다니면 한꺼번에 잡히지.」 하다가 손을 내밉니다. 손바닥의 피가 당신 손에 묻습니다. 「[slow]열일곱 번째라며. 이름은?[/slow] …잊지 않을게.」

### node bye

`data/dialogues/tc_revolt.json:22` · 화자 하다 · **대화 끝**

> 「먼저 가. 우리도 곧 나갈 거야.」 하다가 턱으로 서쪽 문을 가리킵니다. 「오빈이 그거 불면서 나가재. [grin]미친 노인네.[/grin]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [together](#node-together) | again「좋아요. 셋을 세면 같이 들어가요.」 | 깃발 켬: [`tc_revolt`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt) |
| [alone](#node-alone) | again「여러분은 여기 있어요. 우리끼리 할게요.」 | 깃발 켬: [`tc_revolt_alone`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt_alone) |
| [names](#node-names) | won「장부는 저 위 방에 있어요. 이름이 다 적혀 있…」 | 깃발 켬: [`tc_rebels_ledger`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_ledger)<br>경험치 +15(맵별 배율 적용) |
| [west](#node-west) | won「계단은 서쪽이에요. 같이 가요.」 | 깃발 켬: [`tc_rebels_west`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_west) |
| [part](#node-part) | won「각자 알아서 가죠. 오래 머물 곳은 아니에요.」 | 변화 없음 |
| [bye](#node-bye) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tc_revolt_met`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt_met) | 퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 revolt |
| [`tc_plan_oil`](../10_World_State_and_Flags/flags_stuv.md#tc_plan_oil) | 이 대화 안에서만 쓰임 |
| [`tc_jent`](../10_World_State_and_Flags/flags_stuv.md#tc_jent) | 이 대화 안에서만 쓰임 |
| [`tc_jent_ok`](../10_World_State_and_Flags/flags_stuv.md#tc_jent_ok) | ⚠ 쓰는 곳 없음 |
| [`tc_revolt`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt) | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 아군 참전 `oil_store` — 아군 참전 조건 |
| [`tc_revolt_alone`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt_alone) | ⚠ 쓰는 곳 없음 |
| [`tc_rebels_free`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_free) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [하다](../03_NPC_Database/vartan_march__hada.md)(`hada`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오빈](../03_NPC_Database/vartan_march__obin.md)(`obin`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [젠트](../03_NPC_Database/vartan_march__jent.md)(`jent`) — 인물·적 등장 조건<br>퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 free |
| [`tc_rebels_ledger`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_ledger) | 대화 [hada_march](../04_Dialogue_Database/hada_march.md) — 시작 노드 갈림(ledger) |
| [`tc_rebels_west`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_west) | ⚠ 쓰는 곳 없음 |

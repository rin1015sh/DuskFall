# gs_wida — 측량사 위다

| 항목 | 내용 |
|---|---|
| 화자 | 측량사 위다 / Wida the Surveyor |
| 인물 | [측량사 위다](../03_NPC_Database/gs_wida.md) |
| 상태 | **구현 완료** |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 태도 | indifferent |
| 규모 | 노드 16 · 선택지 21(조건 7, 판정 0) · 끝 8 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 8/16 방문 |
| 원본 | `data/dialogues/gs_wida.json` |
| 기획 메모(원본 note_ko) | 거인의 돌계단 — 계단이 해에 닿기까지 사천백 년이 걸린다는 것을 알지만 말하지 못하는 측량사. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [측량사 위다](../03_NPC_Database/gs_wida.md)에게 말 걸기(칸 33,71) | 꺼짐(`dead_gs_wida`) | `data/maps/giant_stair.json:28` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `dead_gs_borun` | [dead](#node-dead) | `data/dialogues/gs_wida.json:5` |
| 2 | `gs_met` 그리고 `dead_gs_vesna` | [alone](#node-alone) | `data/dialogues/gs_wida.json:5` |
| 3 | `gs_met` | [met](#node-met) | `data/dialogues/gs_wida.json:5` |
| 4 | `gs_stopped` | [stopped](#node-stopped) | `data/dialogues/gs_wida.json:5` |
| 5 | `gs_wida_met` | [again](#node-again) | `data/dialogues/gs_wida.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gs_wida.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" dead_gs_borun "| n14
  S -->|" gs_met  그리고  dead_gs_vesna "| n12
  S -->|" gs_met "| n11
  S -->|" gs_stopped "| n13
  S -->|" gs_wida_met "| n8
  n0["greet<br/>한 사람이 눈금 막대를 계단에 대고 있습…<br/>⚑gs_wida_met"]
  n1["who<br/>「보룬이요. 바위 거인. 해까지 쌓겠대요…"]
  n2["job<br/>「길드가 보냈어요. '저게 뭐냐, 세금을…"]
  n3["sums<br/>「사천백 년. 하루도 안 쉬고, 하나도 …<br/>⚑gs_sums_told"]
  n4["tell<br/>「알아요. 내일 말할 거예요.」 위다가 …"]
  n5["kind<br/>「거짓말은 아니에요. 어제보다는 가깝잖아…"]
  n6["rope<br/>「동쪽 벼랑에 제가 못을 박아 뒀어요. …<br/>⚑gs_rope_asked"]
  n7(["vote<br/>「저를 먹을지 말지요. 둘이 찬성해야 한…"])
  class n7 fin
  n8["again<br/>「삼백마흔둘.」 위다가 막대를 내려놓습니…"]
  n9(["got<br/>「염소 침이 묻었네요. 한 서른 자는 먹…<br/>＋wyvern_toxin<br/>⚑gs_wida_paid"])
  class n9 fin
  n10(["pushed<br/>위다는 오래 위를 봅니다. 「…그럼 안 …"])
  class n10 fin
  n11(["met<br/>「답을 부쳤어요. '저게 뭐냐'에는 '의…"])
  class n11 fin
  n12(["alone<br/>「올라갔어요, 결국. 그 사람이.」 위다…"])
  class n12 fin
  n13(["stopped<br/>「삼백마흔둘. 이제 진짜로 삼백마흔둘이에…"])
  class n13 fin
  n14(["dead<br/>「얼마나 남았냐고 묻는 사람이 없어요.」…"])
  class n14 fin
  n15(["leave<br/>위다는 다시 눈금 막대를 댑니다. 「삼백…"])
  class n15 fin
  n0 -->|"1. 누가 이걸 쌓고 있어요?"| n1
  n0 -->|"2. 당신은 여기서 뭘 하죠?"| n2
  n0 -->|"3. (지나간다)"| n15
  n1 -->|"1. 정말 해에 닿을 수 있어요?"| n3
  n1 -->|"🔒2. 꼭대기로 가는 다른 길은 없어요?"| n6
  n2 -->|"1. 왜요?"| n3
  n2 -->|"2. 누가 이걸 쌓고 있어요?"| n1
  n3 -->|"1. 말해 줘야 하지 않을까요?"| n4
  n3 -->|"2. 좋은 거짓말이네요."| n5
  n3 -->|"🔒3. 꼭대기로 가는 다른 길은 없어요?"| n6
  n4 -->|"🔒1. 꼭대기로 가는 다른 길은 없어요?"| n6
  n4 -->|"2. 가 볼게요."| n15
  n5 -->|"🔒1. 꼭대기로 가는 다른 길은 없어요?"| n6
  n5 -->|"2. 가 볼게요."| n15
  n6 -->|"1. 찾아올게요."| n15
  n6 -->|"2. 뭘 두고 싸우던가요?"| n7
  n8 -->|"🔒1. 줄을 되찾았어요."| n9
  n8 -->|"🔒2. 맨 위에서 누가 밀어 떨어뜨리고 …"| n10
  n8 -->|"🔒3. 꼭대기로 가는 다른 길은 없어요?"| n6
  n8 -->|"4. 해까지 얼마나 남았죠?"| n3
  n8 -->|"5. 아직요."| n15
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gs_wida.json:10` · 화자 측량사 위다

> 한 사람이 눈금 막대를 계단에 대고 있습니다. 「삼백마흔둘. 어제도 삼백마흔둘. [tired]그제도 삼백마흔둘.[/tired]」 측량사가 당신을 봅니다. 「올라가시게요? 끝까지는 못 가요. 끝이 매일 떨어지거든요.」

도착 효과: 깃발 켬: [`gs_wida_met`](../10_World_State_and_Flags/flags_ghij.md#gs_wida_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누가 이걸 쌓고 있어요? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 당신은 여기서 뭘 하죠? | — | → [job](#node-job) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node who

`data/dialogues/gs_wida.json:11` · 화자 측량사 위다

> 「보룬이요. 바위 거인. 해까지 쌓겠대요.」 위다가 손을 이마에 대고 위를 봅니다. 「[slow]진심이에요.[/slow] 저도 처음엔 웃었어요. 하루 웃고, 그다음 날부터는 못 웃겠더라고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 정말 해에 닿을 수 있어요? | — | → [sums](#node-sums) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 꼭대기로 가는 다른 길은 없어요? | 꺼짐(`gs_rope`) | → [rope](#node-rope) | 구현 완료 — 엔진 실행 | `11` |

### node job

`data/dialogues/gs_wida.json:12` · 화자 측량사 위다

> 「길드가 보냈어요. '저게 뭐냐, 세금을 매길 수 있냐.' 그게 삼 년 전이에요. 답은 첫 주에 썼는데… [whisper]아직 안 부쳤어요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜요? | — | → [sums](#node-sums) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 누가 이걸 쌓고 있어요? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `12` |

### node sums

`data/dialogues/gs_wida.json:13` · 화자 측량사 위다

> 「[drop]사천백 년.[/drop] 하루도 안 쉬고, 하나도 안 무너지면요.」 위다가 종이를 접습니다. 「그 사람은 저한테 매일 물어요. '얼마나 남았소.' 저는 매일 그래요. '어제보다 가까워요.'」

도착 효과: 깃발 켬: [`gs_sums_told`](../10_World_State_and_Flags/flags_ghij.md#gs_sums_told)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 말해 줘야 하지 않을까요? | — | → [tell](#node-tell) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 좋은 거짓말이네요. | — | → [kind](#node-kind) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 꼭대기로 가는 다른 길은 없어요? | 꺼짐(`gs_rope`) | → [rope](#node-rope) | 구현 완료 — 엔진 실행 | `13` |

### node tell

`data/dialogues/gs_wida.json:14` · 화자 측량사 위다

> 「알아요. 내일 말할 거예요.」 위다가 막대를 다시 댑니다. 「[tired]삼 년째 내일이에요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 꼭대기로 가는 다른 길은 없어요? | 꺼짐(`gs_rope`) | → [rope](#node-rope) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |
| 2 | 가 볼게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |

### node kind

`data/dialogues/gs_wida.json:15` · 화자 측량사 위다

> 「거짓말은 아니에요. [slow]어제보다는 가깝잖아요.[/slow] 한 뼘이라도.」 위다가 잠깐 웃습니다. 「그런 날도 있어요. 안 무너지는 날이요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 꼭대기로 가는 다른 길은 없어요? | 꺼짐(`gs_rope`) | → [rope](#node-rope) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 가 볼게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node rope

`data/dialogues/gs_wida.json:16` · 화자 측량사 위다

> 「동쪽 벼랑에 제가 못을 박아 뒀어요. 줄만 걸면 돼요.」 위다가 빈 얼레를 들어 보입니다. 「근데 둘째 단에 사는 애가 줄을 물고 갔어요. 머리가 셋이거든요. [grin]셋이 싸우는 동안 도망쳤죠.[/grin]」

도착 효과: 깃발 켬: [`gs_rope_asked`](../10_World_State_and_Flags/flags_ghij.md#gs_rope_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾아올게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |
| 2 | 뭘 두고 싸우던가요? | — | → [vote](#node-vote) | 구현 완료 — 엔진 실행 | `16` |

### node vote

`data/dialogues/gs_wida.json:17` · 화자 측량사 위다 · **대화 끝**

> 「저를 먹을지 말지요. 둘이 찬성해야 한대요. 사자는 찬성, 염소는 반대. 용은 [whisper]'얼마 있냐'고 물었어요.[/whisper]」

### node again

`data/dialogues/gs_wida.json:18` · 화자 측량사 위다

> 「삼백마흔둘.」 위다가 막대를 내려놓습니다. 「뭐 달라진 거 있어요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 줄을 되찾았어요. | `gs_rope` 그리고 (`gs_nest_ok` 또는 `dead_gs_three`) 그리고 꺼짐(`gs_wida_paid`) | → [got](#node-got) | 구현 완료 — 엔진 실행 | `18` |
| 2 | 맨 위에서 누가 밀어 떨어뜨리고 있어요. | `gs_vesna_met` | → [pushed](#node-pushed) | 구현 완료 — 엔진 실행 | `18` |
| 3 | 꼭대기로 가는 다른 길은 없어요? | 꺼짐(`gs_rope`) 그리고 꺼짐(`gs_rope_asked`) | → [rope](#node-rope) | 구현 완료 — 엔진 실행 | `18` |
| 4 | 해까지 얼마나 남았죠? | — | → [sums](#node-sums) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `18` |
| 5 | 아직요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `18` |

### node got

`data/dialogues/gs_wida.json:19` · 화자 측량사 위다 · **대화 끝**

> 「염소 침이 묻었네요. [grin]한 서른 자는 먹었고요.[/grin]」 위다가 줄을 손으로 재어 보더니 당신에게 작은 병을 건넵니다. 「둘째 단 밑에서 주웠어요. 저보다는 쓸 데가 있겠죠.」

도착 효과: 아이템 얻음: [와이번 독소](../07_Item_and_Equipment_Database/item_gear.md#wyvern_toxin) ×1 / 깃발 켬: [`gs_wida_paid`](../10_World_State_and_Flags/flags_ghij.md#gs_wida_paid) / 경험치 +100(맵별 배율 적용)

### node pushed

`data/dialogues/gs_wida.json:20` · 화자 측량사 위다 · **대화 끝**

> 위다는 오래 위를 봅니다. 「…그럼 안 무너진 날은, [slow]그분이 봐준 날이네요.[/slow]」 측량사가 셈을 적은 종이를 한 장 뒤집어, 빈 쪽에 무언가를 적습니다. 숫자가 아닙니다.

### node met

`data/dialogues/gs_wida.json:21` · 화자 측량사 위다 · **대화 끝**

> 「답을 부쳤어요. '저게 뭐냐'에는 '[slow]의자[/slow]'라고 썼고요.」 위다가 눈금 막대를 접습니다. 「'세금을 매길 수 있냐'에는 '둘이 앉아 있으니 나중에 물어보시라'고요.」

### node alone

`data/dialogues/gs_wida.json:22` · 화자 측량사 위다 · **대화 끝**

> 「올라갔어요, 결국. 그 사람이.」 위다가 종이를 한 장씩 접습니다. 「오늘은 안 묻더라고요. [drop]얼마나 남았는지.[/drop]」

### node stopped

`data/dialogues/gs_wida.json:23` · 화자 측량사 위다 · **대화 끝**

> 「삼백마흔둘. 이제 진짜로 삼백마흔둘이에요.」 위다가 막대에 못으로 금을 긋습니다. 「[slow]끝이 있는 숫자는 오랜만이네요.[/slow]」

### node dead

`data/dialogues/gs_wida.json:24` · 화자 측량사 위다 · **대화 끝**

> 「얼마나 남았냐고 묻는 사람이 없어요.」 위다는 막대를 들고 서 있습니다. 재지는 않습니다. 「[drop]사천백 년이요. 그 말을 해 줄걸.[/drop]」

### node leave

`data/dialogues/gs_wida.json:25` · 화자 측량사 위다 · **대화 끝**

> 위다는 다시 눈금 막대를 댑니다. 「삼백마흔…둘.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [vote](#node-vote) | again「꼭대기로 가는 다른 길은 없어요?」 → rope「뭘 두고 싸우던가요?」 | 변화 없음 |
| [got](#node-got) | again「줄을 되찾았어요.」 | 아이템 얻음: [와이번 독소](../07_Item_and_Equipment_Database/item_gear.md#wyvern_toxin) ×1<br>깃발 켬: [`gs_wida_paid`](../10_World_State_and_Flags/flags_ghij.md#gs_wida_paid)<br>경험치 +100(맵별 배율 적용) |
| [pushed](#node-pushed) | again「맨 위에서 누가 밀어 떨어뜨리고 있어요.」 | 변화 없음 |
| [met](#node-met) | 바로 | 변화 없음 |
| [alone](#node-alone) | 바로 | 변화 없음 |
| [stopped](#node-stopped) | 바로 | 변화 없음 |
| [dead](#node-dead) | 바로 | 변화 없음 |
| [leave](#node-leave) | again「아직요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gs_wida_met`](../10_World_State_and_Flags/flags_ghij.md#gs_wida_met) | 퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 시작 |
| [`gs_sums_told`](../10_World_State_and_Flags/flags_ghij.md#gs_sums_told) | 대화 [gs_borun/again](../04_Dialogue_Database/gs_borun.md#node-again) 선택지 5 — 선택지 조건 |
| [`gs_rope_asked`](../10_World_State_and_Flags/flags_ghij.md#gs_rope_asked) | 퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 시작<br>퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 단계 rope |
| [`gs_wida_paid`](../10_World_State_and_Flags/flags_ghij.md#gs_wida_paid) | 이 대화 안에서만 쓰임 |

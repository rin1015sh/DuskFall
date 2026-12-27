# lamplighter_bill — 점등인

| 항목 | 내용 |
|---|---|
| 화자 | 점등인 / The Lamplighter |
| 인물 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 10(조건 5, 판정 2) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/lamplighter_bill.json` |
| 기획 메모(원본 note_ko) | [C-레오닉-2] 꺼진 가로등 길 끝 — 점등인(환영)이 계약의 값을 청구. 깨기·재협상·값 치르기(악). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 30 | [동행: leonic] 그리고 `act2_started` 그리고 꺼짐(`leonic_pact_broken`) 그리고 꺼짐(`leonic_pact_renegotiated`) 그리고 꺼짐(`leonic_paid_with_ally`) | `data/dialogues/lamplighter_bill.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lamplighter_bill.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>줄지어 선 꺼진 가로등 끝에서, 등 하나…"]
  n1["whose<br/>「표식을 지니신 분이면 어느 분이든 상관…"]
  n2(["gone<br/>등불이 꺼지고, 어둠 속에 목소리만 남습…"])
  class n2 fin
  n3["leonic<br/>레오닉: 「…제 눈으로 고르셨다고요. 다…"]
  n4["insist<br/>「말씀이 유창하실수록 눈이 등을 피하시는…"]
  n5(["broken<br/>레오닉이 모자를 벗고 자기 그림자를 밟습…<br/>⚑leonic_pact_broken"])
  class n5 fin
  n6(["reneg<br/>레오닉이 허리를 곧게 폅니다. 레오닉: …<br/>⚑leonic_pact_renegotiated"])
  class n6 fin
  n7(["paid<br/>레오닉이 모자를 깊이 눌러쓰고 일행을 둘…<br/>⚑leonic_paid_with_ally"])
  class n7 fin
  n0 -->|"🔒1.  레오닉  (레오닉이 앞으로 나선…"| n3
  n0 -->|"2. 반쪽 해를 지닌 눈이라면, 누구 …"| n1
  n1 -->|"🔒1.  레오닉  (레오닉이 앞으로 나선…"| n3
  n1 -->|"2. 오늘은 아무 눈도 못 줘요. (등…"| n2
  n3 -->|"1. 계약을 깨요, 레오닉. 뒷일은 같…"| n5
  n3 -->|"2. 성공: 눈이라고만 했지, 누구 눈인지는 …  기만 매력 DC 17 "| n6
  n3 -.->|"2. 실패: 눈이라고만 했지, 누구 눈인지는 …"| n4
  n3 -->|"🔒3. 성공: 모자 벗은 얼굴로 말해요, 레오닉…  기만 매력 DC 15 "| n6
  n3 -.->|"🔒3. 실패: 모자 벗은 얼굴로 말해요, 레오닉…"| n4
  n3 -->|"🔒4. 값을 치러요, 레오닉. 누구 눈을…"| n7
  n4 -->|"1. 그럼 거래는 없어요. 레오닉, 계…"| n5
  n4 -->|"🔒2. 안 통하네요. 레오닉, 그냥 치러…"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lamplighter_bill.json:23` · 화자 점등인

> 줄지어 선 꺼진 가로등 끝에서, 등 하나가 레오닉 쪽을 비춥니다. 「[proud]열한 해 동안 네 눈으로 저녁 밖을 보았다, 내 눈. 덕분에 고를 수 있었지. 어느 마을이 다음인지.[/proud]」 그러고 나서 점등인은 나머지 일행에게 고개를 숙입니다. 「값을 받으러 왔습니다. 반쪽 해를 지닌 눈 하나. 영원히.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [레오닉] (레오닉이 앞으로 나선다. 막지 않는다) | [동행: leonic] | → [leonic](#node-leonic) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `30` |
| 2 | 반쪽 해를 지닌 눈이라면, 누구 눈 말이에요? | — | → [whose](#node-whose) | 구현 완료 — 엔진 실행 | `41` |

### node whose

`data/dialogues/lamplighter_bill.json:50` · 화자 점등인

> 「표식을 지니신 분이면 어느 분이든 상관없습니다. 고르는 것은 저 아이 몫이고요.」 등불이 레오닉 쪽으로 기웁니다. 「그렇지, 내 눈.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [레오닉] (레오닉이 앞으로 나선다. 막지 않는다) | [동행: leonic] | → [leonic](#node-leonic) | 구현 완료 — 엔진 실행 | `57` |
| 2 | 오늘은 아무 눈도 못 줘요. (등불이 꺼질 때까지 노려본다) | — | → [gone](#node-gone) | 구현 완료 — 엔진 실행 | `67` |

### node gone

`data/dialogues/lamplighter_bill.json:78` · 화자 점등인 · **대화 끝**

> 등불이 꺼지고, 어둠 속에 목소리만 남습니다. 「한 번 푹 주무시고 오십시오. 다시 켜 두겠습니다.」

### node leonic

`data/dialogues/lamplighter_bill.json:86` · 화자 점등인

> 레오닉: 「[sad]…제 눈으로 고르셨다고요. 다음 마을을. 그러면 아버지 장부의 일흔 명은, 제가, [tremble]제가 인사를 드리고 지나온 분들이었습니까.[/tremble][/sad]」 레오닉은 고개를 들지 못하는데, 레오닉의 그림자가 먼저 고개를 듭니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 계약을 깨요, 레오닉. 뒷일은 같이 감당해요. | — | → [broken](#node-broken) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `93` |
| 2 | 눈이라고만 했지, 누구 눈인지는 안 정했죠. 다른 걸 내밀어 봐요, 레오닉. | 🎲 기만(매력) DC 17 | 성공 → [reneg](#node-reneg)<br>실패 → [insist](#node-insist) | 구현 완료 — 엔진 실행 | `102` |
| 3 | 모자 벗은 얼굴로 말해요, 레오닉. 다른 값을 부르겠다고. | `leonic_hat_off`<br>🎲 기만(매력) DC 15 | 성공 → [reneg](#node-reneg)<br>실패 → [insist](#node-insist)<br>실패 대답: 레오닉은 모자를 벗고 다른 값을 부르려 합니다. 하지만 등불이 얼굴을 비추자 눈을 내리깔고 맙니다. 「[stern]모자를 벗으니 열두 살 때 얼굴 그대로구나, 내 눈. 그때도 값을 깎지는 못했지. 눈 하나, 영원히. 그 밖의 것은 받지 않는다.[/stern]」 | 구현 완료 — 엔진 실행 | `116` |
| 4 | 값을 치러요, 레오닉. 누구 눈을 줄지는 당신이 고르고요. | `leonic_dark` | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `133` |

### node insist

`data/dialogues/lamplighter_bill.json:147` · 화자 점등인

> 「말씀이 유창하실수록 눈이 등을 피하시는군요. 눈 하나, 영원히. 그 밖의 것은 받지 않습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 거래는 없어요. 레오닉, 계약을 깨요. | — | → [broken](#node-broken) | 구현 완료 — 엔진 실행 | `154` |
| 2 | 안 통하네요. 레오닉, 그냥 치러요. 누구든 하나 골라서. | `leonic_dark` | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `163` |

### node broken

`data/dialogues/lamplighter_bill.json:177` · 화자 점등인 · **대화 끝**

> 레오닉이 모자를 벗고 자기 그림자를 밟습니다. 천이 찢어지는 것 같은 소리가 납니다. 레오닉: 「[stern][drop]계약은 끝났습니다.[/drop] 예의상 드리는 말씀이 아닙니다.[/stern]」 등불이 흔들립니다. 「[stern]그럼 네 아버지 땅도 끝났다, 내 눈.[/stern]」 멀리 경계 쪽에서 빛의 벽이 한 걸음 내딛는 것이 보입니다.

도착 효과: 깃발 켬: [`leonic_pact_broken`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_broken) / 경험치 +200(맵별 배율 적용)

### node reneg

`data/dialogues/lamplighter_bill.json:195` · 화자 점등인 · **대화 끝**

> 레오닉이 허리를 곧게 폅니다. 레오닉: 「[stern]그림자 하나의 눈을 드리겠습니다. 반쪽 해를 지닌 자의 그림자, [b]제 것입니다.[/b][/stern]」 점등인이 소리 없이 웃습니다. 「[smile]영리해졌구나. 받으마.[/smile]」 그러자 그림자가 땅에 납작하게 붙습니다. 레오닉이 걸음을 옮겨도 그림자의 모양은 바뀌지 않습니다.

도착 효과: 깃발 켬: [`leonic_pact_renegotiated`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_renegotiated)

### node paid

`data/dialogues/lamplighter_bill.json:209` · 화자 점등인 · **대화 끝**

> 레오닉이 모자를 깊이 눌러쓰고 일행을 둘러봅니다. 입술이 조금씩 움직입니다. 아무래도 사람을 세고 있는 것 같습니다. 레오닉: 「[sad][slow]…하나와 이천.[/slow][/sad]」 레오닉의 손이 한 사람을 가리킵니다. 손은 떨리지 않습니다. 등불이 그쪽으로 기웁니다.

도착 효과: 깃발 켬: [`leonic_paid_with_ally`](../10_World_State_and_Flags/flags_klmn.md#leonic_paid_with_ally) / 낙인 거래: `lend_ally`

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [gone](#node-gone) | greet「반쪽 해를 지닌 눈이라면, 누구 눈 말이에요?」 → whose「오늘은 아무 눈도 못 줘요. (등불이 꺼질 때까…」 | 변화 없음 |
| [broken](#node-broken) | greet「 레오닉  (레오닉이 앞으로 나선다. 막지 않는…」 → leonic「계약을 깨요, 레오닉. 뒷일은 같이 감당해요.」 | 깃발 켬: [`leonic_pact_broken`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_broken)<br>경험치 +200(맵별 배율 적용) |
| [reneg](#node-reneg) | greet「 레오닉  (레오닉이 앞으로 나선다. 막지 않는…」 → leonic「눈이라고만 했지, 누구 눈인지는 안 정했죠. 다…」(성공) | 깃발 켬: [`leonic_pact_renegotiated`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_renegotiated) |
| [paid](#node-paid) | greet「 레오닉  (레오닉이 앞으로 나선다. 막지 않는…」 → leonic「값을 치러요, 레오닉. 누구 눈을 줄지는 당신이…」 | 깃발 켬: [`leonic_paid_with_ally`](../10_World_State_and_Flags/flags_klmn.md#leonic_paid_with_ally)<br>낙인 거래: `lend_ally` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`leonic_pact_broken`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_broken) | 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건<br>대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사<br>대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사<br>대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 7 — 선택지 조건<br>대화 [lamplighter_bells/leonic](../04_Dialogue_Database/lamplighter_bells.md#node-leonic) — 조건부 대사<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 broken |
| [`leonic_pact_renegotiated`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_renegotiated) | 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건<br>대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사<br>대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 renegotiated |
| [`leonic_paid_with_ally`](../10_World_State_and_Flags/flags_klmn.md#leonic_paid_with_ally) | 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건<br>대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) — 조건부 대사<br>대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [camp_leonic_act2/greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [camp_leonic_act3/hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) — 조건부 대사<br>대화 [lamplighter_bells/deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) 선택지 3 — 선택지 조건<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 paid |

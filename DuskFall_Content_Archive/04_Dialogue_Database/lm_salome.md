# lm_salome — 조합장 살로메 바인

| 항목 | 내용 |
|---|---|
| 화자 | 조합장 살로메 바인 / Guildmaster Salome Vayne |
| 인물 | [조합장 살로메 바인](../03_NPC_Database/salome.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 18 · 선택지 39(조건 10, 판정 2) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 39/39 실행, 줄거리 시뮬레이션이 노드 0/18 방문 |
| 원본 | `data/dialogues/lm_salome.json` |
| 기획 메모(원본 note_ko) | 모래시계 조합장. 굳은 이를 깎아 산 이를 걷게 한다 — 셈은 맞다고 믿는다. 악의가 아니라 산수로 드러난다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)에게 말 걸기(칸 67,30) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | `data/maps/lent_market.json:229` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_share` | [partner](#node-partner) | `data/dialogues/lm_salome.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_salome.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_share "| n14
  n0["greet<br/>살로메 바인이 저울 접시에 모래를 딱 한…"]
  n1["guild<br/>「느려지는 사람에게 시간을 팝니다. 안 …"]
  n2["debt<br/>살로메는 손가락으로 저울 테두리를 천천히…"]
  n3["half<br/>「…백오십. 내가 깎아 준 건 다섯 해 …<br/>⚑lm_half_price"]
  n4["nohalf<br/>「이유는 다들 그럴듯합니다. 하지만 깎아…"]
  n5["paid<br/>살로메는 저울 바늘이 완전히 멎기를 기다…"]
  n6["loophole<br/>살로메가 계약서를 두 번 읽습니다. 두 …"]
  n7["sold<br/>살로메의 손이 저울에서 떨어집니다. 「빚…"]
  n8["inform<br/>살로메가 종이에 이름을 받아 적습니다. …"]
  n9["giveback<br/>살로메는 반지를 내려다보기만 하고 손을 …"]
  n10["truth<br/>살로메는 부정하지 않습니다. 「굳은 사람…"]
  n11["asked<br/>내내 흔들리던 저울 바늘이 멎습니다. 「…"]
  n12["share<br/>인장을 받아 드니 차갑고, 보기보다 무겁…"]
  n13["warned<br/>「장종은 장마당에 있습니다. 치면 다들 …"]
  n14["partner<br/>살로메가 장부를 당신 쪽으로 돌려놓습니다…"]
  n15(["bye<br/>살로메는 저울 접시에서 모래 한 알을 덜…"])
  class n15 fin
  n16["tl_seal<br/>살로메가 저울대 밑을 엄지로 쓸어 봅니다…<br/>⚑tl_seal_said"]
  n17["tl_patron<br/>저울 바늘이 한 눈금 흔들리자, 살로메가…<br/>⚑tl_patron_said"]
  n0 -->|"🔒1. 다리야의 빚 얘기를 하러 왔어요."| n2
  n0 -->|"🔒2. 모래가 어디서 나는지 알아요."| n10
  n0 -->|"🔒3. 누가 금고를 노리고 있어요. 거간…"| n8
  n0 -->|"🔒4. (첫 시간 반지를 내려놓는다)"| n9
  n0 -->|"5. 여기는 정확히 뭘 하는 데예요?"| n1
  n0 -->|"6. 다시 올게요."| n15
  n0 -->|"🔒7. 숨으로 셈하시는 분은 처음이 아니…"| n17
  n1 -->|"1. 등 밑에서 마저 얘기하죠. 다른 …"| n0
  n1 -->|"2. 가 볼게요."| n15
  n2 -->|"1. (금화 300을 낸다)"| n5
  n2 -->|"🔒2. 계약서에는 '그 하루가 저물 때'…"| n6
  n2 -->|"3. 성공: 삼백은 아무도 못 갚아요. 못 받…  설득 매력 DC 15 "| n3
  n2 -.->|"3. 실패: 삼백은 아무도 못 갚아요. 못 받…"| n4
  n2 -->|"4. 동생은 여인숙 안쪽 방에 있어요.…"| n7
  n2 -->|"5. 생각해 볼게요."| n15
  n2 -->|"🔒6. 성공: 그 저울, 검인이 열다섯 해째 없…  조사 지능 DC 13 "| n16
  n2 -.->|"🔒6. 실패: 그 저울, 검인이 열다섯 해째 없…"| n4
  n2 -->|"🔒7. 받을 수 있는 만큼만 받아요. 절…"| n3
  n3 -->|"1. (금화 150을 낸다)"| n5
  n3 -->|"2. 돈을 마련해 올게요."| n15
  n4 -->|"1. (금화 300을 낸다)"| n5
  n4 -->|"2. 다른 길을 찾아볼게요."| n15
  n9 -->|"2. (반지를 다시 집는다) 사람이라면…"| n15
  n10 -->|"1. (인장을 받는다)"| n12
  n10 -->|"2. 예순하나한테는 물어봤어요?"| n11
  n10 -->|"3. 그 셈, 장마당에서 다 같이 해 …"| n13
  n11 -->|"1. (인장을 받는다)"| n12
  n11 -->|"2. 나머지 예순 명 얘기는 장마당에서…"| n13
  n14 -->|"🔒1. 다리야의 빚, 지워 주세요. 제 …"| n5
  n14 -->|"🔒2. (첫 시간 반지를 내려놓는다)"| n9
  n16 -->|"1. 읽었으니까, 반이요."| n3
  n17 -->|"1. 빌려준 쪽이죠. 저도 비싸게 배웠…"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_salome.json:11` · 화자 조합장 살로메 바인

> 살로메 바인이 저울 접시에 모래를 딱 한 알 얹습니다. 그 한 알에도 바늘이 움직입니다. 「한 알이 숨 한 번입니다. 당신은 지금 [b]내 숨[/b]을 쓰고 있어요. 용건은요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다리야의 빚 얘기를 하러 왔어요. | `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) | → [debt](#node-debt) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 모래가 어디서 나는지 알아요. | (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_share`) | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 누가 금고를 노리고 있어요. 거간꾼 트릭이요. | `lm_heist_known` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_kept`) 그리고 꺼짐(`lm_heist_sold`) 그리고 꺼짐(`lm_first_hour`) | → [inform](#node-inform) | 구현 완료 — 엔진 실행 | `14` |
| 4 | (첫 시간 반지를 내려놓는다) | `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`) | → [giveback](#node-giveback) | 구현 완료 — 엔진 실행 | `15` |
| 5 | 여기는 정확히 뭘 하는 데예요? | — | → [guild](#node-guild) | 구현 완료 — 엔진 실행 | `16` |
| 6 | 다시 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `17` |
| 7 | 숨으로 셈하시는 분은 처음이 아니에요. 제 쪽은 이자를 꿈으로 받거든요. | [직업: warlock] 그리고 꺼짐(`tl_patron_said`) | → [tl_patron](#node-tl_patron) | 구현 완료 — 엔진 실행 | `18` |

### node guild

`data/dialogues/lm_salome.json:20` · 화자 조합장 살로메 바인

> 「느려지는 사람에게 시간을 팝니다. 안 사면 느려지다 굳지요. 열다섯 해 동안 이 담장 안에서 굳은 사람은 열셋입니다. 담장 밖에서는 세지도 못했고요. 나쁜 장사라고 생각하면, 등이 없는 쪽으로 걸어 보세요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 등 밑에서 마저 얘기하죠. 다른 걸로요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `21` |
| 2 | 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `22` |

### node debt

`data/dialogues/lm_salome.json:24` · 화자 조합장 살로메 바인

> 살로메는 손가락으로 저울 테두리를 천천히 돌리며 셈을 읊습니다. 「하루를 빌렸고, 하루에 하루씩 붙었습니다. 삼천 하루. 돈으로는 삼백으로 쳐 드리지요. 아니면 동생 쪽을 저희가 맡습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화 300을 낸다) | 금화 300 필요 | → [paid](#node-paid)<br>금화 -300 | 구현 완료 — 엔진 실행 | `25` |
| 2 | 계약서에는 '그 하루가 저물 때'라고 적혀 있던데요. | `lm_loophole` | → [loophole](#node-loophole) | 구현 완료 — 엔진 실행 | `26` |
| 3 | 삼백은 아무도 못 갚아요. 못 받을 삼백보다 받을 백오십이 낫죠. | 🎲 설득(매력) DC 15 | 성공 → [half](#node-half)<br>실패 → [nohalf](#node-nohalf) | 구현 완료 — 엔진 실행 | `27` |
| 4 | 동생은 여인숙 안쪽 방에 있어요. 못 걸으니까, 데려가기 쉬울 거예요. | — | → [sold](#node-sold) | 구현 완료 — 엔진 실행 | `28` |
| 5 | 생각해 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `29` |
| 6 | 그 저울, 검인이 열다섯 해째 없네요. 검인 없는 저울로 단 빚은 반이 원칙이에요. | ([직업: rogue] 또는 [배경: guild_crafter] 또는 [배경: criminal]) 그리고 꺼짐(`tl_seal_said`)<br>🎲 조사(지능) DC 13 | 성공 → [tl_seal](#node-tl_seal)<br>실패 → [nohalf](#node-nohalf)<br>실패 대답: 살로메는 저울을 한 번 내려다볼 뿐, 표정이 바뀌지 않습니다. 「[stern]검인을 찍어 줄 검사관이 열다섯 해째 안 왔습니다. 그건 내 잘못이 아니지요. 반으로 친다는 규정이 있다면, 몇째 줄인지 대 보세요. …못 대시는군요. 삼백입니다.[/stern]」 | 구현 완료 — 엔진 실행 | `30` |
| 7 | 받을 수 있는 만큼만 받아요. 절반. | `suggested` | → [half](#node-half) | 구현 완료 — 엔진 실행 | `31` |

### node half

`data/dialogues/lm_salome.json:33` · 화자 조합장 살로메 바인

> 「…백오십. 내가 깎아 준 건 다섯 해 만입니다. 소문내지 마세요.」

도착 효과: 깃발 켬: [`lm_half_price`](../10_World_State_and_Flags/flags_klmn.md#lm_half_price)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화 150을 낸다) | 금화 150 필요 | → [paid](#node-paid)<br>금화 -150 | 구현 완료 — 엔진 실행 | `34` |
| 2 | 돈을 마련해 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `35` |

### node nohalf

`data/dialogues/lm_salome.json:37` · 화자 조합장 살로메 바인

> 「[stern]이유는 다들 그럴듯합니다. 하지만 깎아 주면 다음 사람도 깎아 달라고 하지요. 그다음 사람은 그냥 달라고 하고요. 삼백입니다.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화 300을 낸다) | 금화 300 필요 | → [paid](#node-paid)<br>금화 -300 | 구현 완료 — 엔진 실행 | `38` |
| 2 | 다른 길을 찾아볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `39` |

### node paid

`data/dialogues/lm_salome.json:41` · 화자 조합장 살로메 바인

> 살로메는 저울 바늘이 완전히 멎기를 기다렸다가 장부의 한 줄을 지웁니다. 「정산했습니다. 하나 충고하지요. 그 사람은 또 빌리러 옵니다. 다들 그래요.」 그러면서도 작은 모래등 하나를 당신 앞으로 밀어 놓습니다. 「이건 덤입니다. 동생 몫.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (등을 받아 다리야에게 보낸다) | — | 깃발 켬: [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) / 깃발 켬: [`lm_dariya_paid`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_paid) / 대화 끝 | 구현 완료 — 엔진 실행 | `42` |

### node loophole

`data/dialogues/lm_salome.json:44` · 화자 조합장 살로메 바인

> 살로메가 계약서를 두 번 읽습니다. 두 번째는 눈에 띄게 천천히 읽습니다. 「[wary][slow]…저물지 않았으니 갚을 날이 온 적이 없다.[/slow] 이자도 없다.[/wary]」 저울 바늘이 떨리는데, 자세히 보니 떨리는 것은 저울을 짚은 살로메의 손입니다. 「누구에게 보여 줬습니까? 아무에게도요? 다리야의 빚은 없던 일로 하지요. 조용히 하는 값으로.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받아들인다) | — | 깃발 켬: [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) / 깃발 켬: [`lm_dariya_loophole`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_loophole) / 경험치 +40(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `45` |
| 2 | 조용히 있겠다고는 안 했어요. | — | 깃발 켬: [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) / 깃발 켬: [`lm_dariya_loophole`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_loophole) / 깃발 켬: [`lm_salome_warned`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_warned) / 경험치 +40(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

### node sold

`data/dialogues/lm_salome.json:48` · 화자 조합장 살로메 바인

> 살로메의 손이 저울에서 떨어집니다. 「[stern]빚 주인도 아닌 사람이 그런 말을 하는군요.[/stern]」 금화 백오십이 책상 위로 밀려옵니다. 창밖을 보니 미늘창을 든 경비 둘이 벌써 여인숙 쪽으로 가고 있습니다. 잠시 뒤 누군가 이름을 부르는 소리가 들립니다. 그 소리는 끊기지 않고 길게, 점점 더 길게 늘어집니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화를 챙긴다) | — | 깃발 켬: [`lm_dariya_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_lost) / 금화 +150 / 대화 끝 | 구현 완료 — 엔진 실행 | `49` |

### node inform

`data/dialogues/lm_salome.json:51` · 화자 조합장 살로메 바인

> 살로메가 종이에 이름을 받아 적습니다. 「[b]트릭.[/b] 조합을 도운 사람에게는 문을 열어 둡니다. 위층도 아래층도 보고 가세요. 만지지는 말고.」 그러고는 금화 이백과 통행패를 당신 앞에 꺼내 놓습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) | — | 깃발 켬: [`lm_heist_sold`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_sold) / 깃발 켬: [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) / 깃발 켬: [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) / 금화 +200 / 대화 끝 | 구현 완료 — 엔진 실행 | `52` |

### node giveback

`data/dialogues/lm_salome.json:54` · 화자 조합장 살로메 바인

> 살로메는 반지를 내려다보기만 하고 손을 대지 않습니다. 「이건 물건이 아니라 [b]사람[/b]입니다. 이 장터에 처음 걸어 들어온 이의 한 시간. 내가 직접 받았지요. 무섭지 않다고 하더군요.」 그러고는 반지 옆에 통행패와 금화 이백오십을 놓습니다. 「돌려준 사람은 당신이 처음입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) | — | 아이템 잃음: [첫 시간](../07_Item_and_Equipment_Database/magic_accessories.md#first_hour) ×1 / 깃발 켬: [`lm_heist_sold`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_sold) / 깃발 켬: [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) / 깃발 켬: [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) / 금화 +250 / 경험치 +40(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `55` |
| 2 | (반지를 다시 집는다) 사람이라면, 값을 받을 순 없죠. | — | → [bye](#node-bye)<br>대답(도착 글 대신): 살로메는 반지를 다시 집어 드는 당신을 말리지 않습니다. 「[tired]…맞는 말입니다. 값을 매긴 건 나였지요.[/tired]」 그러고는 내놓았던 통행패와 금화를 도로 거두어들입니다. | 구현 완료 — 엔진 실행 | `56` |

### node truth

`data/dialogues/lm_salome.json:58` · 화자 조합장 살로메 바인

> 살로메는 부정하지 않습니다. 「[stern]굳은 사람은 아픈 줄 모릅니다. 산 사람은 알지요. [b]예순하나[/b]를 깎아서 [b]이백 명[/b]이 걷습니다. 셈을 다시 해 보시겠어요? 나는 매일 밤 하는데, 매번 같은 답이 나와요.[/stern]」 그러더니 서랍에서 인장 하나를 꺼내 당신 앞에 놓습니다. 「지분 이 할. 셈을 같이 할 사람이 필요했어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (인장을 받는다) | — | → [share](#node-share) | 구현 완료 — 엔진 실행 | `59` |
| 2 | 예순하나한테는 물어봤어요? | — | → [asked](#node-asked) | 구현 완료 — 엔진 실행 | `60` |
| 3 | 그 셈, 장마당에서 다 같이 해 보죠. | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `61` |

### node asked

`data/dialogues/lm_salome.json:63` · 화자 조합장 살로메 바인

> 내내 흔들리던 저울 바늘이 멎습니다. 「[sad][slow]…한 사람에게는요.[/slow][/sad]」 살로메는 더 말하지 않습니다. 당신은 책상 위 저울 접시에서 닳은 약혼반지 하나를 봅니다. 아무래도 추로 쓰고 있는 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (인장을 받는다) | — | → [share](#node-share) | 구현 완료 — 엔진 실행 | `64` |
| 2 | 나머지 예순 명 얘기는 장마당에서 할게요. | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `65` |

### node share

`data/dialogues/lm_salome.json:67` · 화자 조합장 살로메 바인

> 인장을 받아 드니 차갑고, 보기보다 무겁습니다. 첫 몫이라며 금화 삼백도 함께 건네줍니다. 「좋습니다. 이제 [b]당신 셈[/b]이기도 해요. 체질장은 보지 않는 게 좋아요. 나도 안 갑니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (인장을 목에 건다) | — | 깃발 켬: [`lm_share`](../10_World_State_and_Flags/flags_klmn.md#lm_share) / 깃발 켬: [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) / 아이템 얻음: [모래시계 조합 인장](../07_Item_and_Equipment_Database/magic_accessories.md#guild_seal) ×1 / 금화 +300 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `68` |

### node warned

`data/dialogues/lm_salome.json:70` · 화자 조합장 살로메 바인

> 「장종은 장마당에 있습니다. 치면 다들 모이지요. 모인 사람들이 등 밑에 서 있다는 것만 기억하세요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돌아선다) | — | 깃발 켬: [`lm_salome_warned`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_warned) / 대화 끝 | 구현 완료 — 엔진 실행 | `71` |

### node partner

`data/dialogues/lm_salome.json:73` · 화자 조합장 살로메 바인

> 살로메가 장부를 당신 쪽으로 돌려놓습니다. 「이번 달 셈입니다. 확인하시겠어요?」 훑어보니 숫자는 맞습니다. 이 사람의 숫자는 언제나 맞습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다리야의 빚, 지워 주세요. 제 지분에서요. | `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) | → [paid](#node-paid)<br>대답(도착 글 대신): 살로메는 당신의 지분이 적힌 쪽을 펴서 숫자를 고치고, 다리야의 이름에 줄을 긋습니다. 「당신 몫에서 뺐습니다. 하나 충고하지요. 그 사람은 또 빌리러 옵니다. 다들 그래요.」 그러면서도 작은 모래등 하나를 당신 앞으로 밀어 놓습니다. 「이건 덤입니다. 동생 몫.」 | 구현 완료 — 엔진 실행 | `74` |
| 2 | (첫 시간 반지를 내려놓는다) | `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`) | → [giveback](#node-giveback) | 구현 완료 — 엔진 실행 | `75` |
| 3 | (장부를 덮는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `76` |

### node bye

`data/dialogues/lm_salome.json:78` · 화자 조합장 살로메 바인 · **대화 끝**

> 살로메는 저울 접시에서 모래 한 알을 덜어 냅니다. 당신이 쓴 숨은 거기까지라는 뜻인 것 같습니다.

### node tl_seal

`data/dialogues/lm_salome.json:79` · 화자 조합장 살로메 바인

> 살로메가 저울대 밑을 엄지로 쓸어 봅니다. 검인이 있어야 할 자리인데, 매끈하기만 합니다. 「[surprise]…조합 규약 아홉째 줄. 그걸 읽은 사람이 아직 있군요.[/surprise]」

도착 효과: 깃발 켬: [`tl_seal_said`](../10_World_State_and_Flags/flags_stuv.md#tl_seal_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 읽었으니까, 반이요. | — | → [half](#node-half) | 구현 완료 — 엔진 실행 | `80` |

### node tl_patron

`data/dialogues/lm_salome.json:82` · 화자 조합장 살로메 바인

> 저울 바늘이 한 눈금 흔들리자, 살로메가 손끝으로 눌러 세웁니다. 「[wary]그쪽 조건이 낫군요. 계약을 아는 분이면 이것도 아시겠지요. 끝나는 날이 안 적힌 계약은 누구에게 좋은지.[/wary]」

도착 효과: 깃발 켬: [`tl_patron_said`](../10_World_State_and_Flags/flags_stuv.md#tl_patron_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 빌려준 쪽이죠. 저도 비싸게 배웠어요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `83` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | greet「다시 올게요.」 | 변화 없음 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 토르방 하르크 | `lm_share` | 셈은 맞겠지. 관문 닫던 날도 맞았다. | `data/dialogues/lm_salome.json:9` |
| 티스 마르로우 | 꺼짐(`lm_share`) | 저 눈 알아. 앞날까지 다 팔아 치운 사람 눈. 거울에서 몇 번 봤거든. | `data/dialogues/lm_salome.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_half_price`](../10_World_State_and_Flags/flags_klmn.md#lm_half_price) | ⚠ 쓰는 곳 없음 |
| [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(thanks)<br>대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(still)<br>대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(later)<br>대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 대화 뒤 한마디 조건(tis)(꺼져 있어야 함)<br>대화 [lm_dariya/again](../04_Dialogue_Database/lm_dariya.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_slow` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건 |
| [`lm_dariya_paid`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_paid) | 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 paid (완료)<br>사건 장부 `d_lm_dariya_paid` — 사건 장부 |
| [`lm_dariya_loophole`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_loophole) | 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 loophole (완료) |
| [`lm_salome_warned`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_warned) | ⚠ 쓰는 곳 없음 |
| [`lm_dariya_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_lost) | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_orven](../04_Dialogue_Database/lm_orven.md) — 시작 노드 갈림(lost)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_slow` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `dariya_taken` — 굳은 사람·장면 인물 등장 조건<br>퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 lost (완료)<br>사건 장부 `d_lm_dariya_lost` — 사건 장부 |
| [`lm_heist_sold`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_sold) | 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(ring)(꺼져 있어야 함)<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 sold (완료)<br>사건 장부 `d_lm_heist_sold` — 사건 장부 |
| [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) | [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 gone (완료) |
| [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) | 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 9 — 선택지 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건 |
| [`lm_share`](../10_World_State_and_Flags/flags_klmn.md#lm_share) | 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(signed)<br>대화 [lm_bern/again](../04_Dialogue_Database/lm_bern.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(share)<br>대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(share)<br>대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(share)<br>대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(share)<br>대화 [lm_guard](../04_Dialogue_Database/lm_guard.md) — 시작 노드 갈림(p)<br>대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(seal)<br>대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 대화 뒤 한마디 조건(iren)(꺼져 있어야 함)<br>대화 [lm_stall](../04_Dialogue_Database/lm_stall.md) — 시작 노드 갈림(p)<br>[하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `sift_furnace` — 장치 사용 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 share (완료) |
| [`tl_seal_said`](../10_World_State_and_Flags/flags_stuv.md#tl_seal_said) | 이 대화 안에서만 쓰임 |
| [`tl_patron_said`](../10_World_State_and_Flags/flags_stuv.md#tl_patron_said) | 이 대화 안에서만 쓰임 |

# sq_denna — 간장독 할머니

| 항목 | 내용 |
|---|---|
| 화자 | 간장독 할머니 / The Grandmother with No Crock |
| 인물 | [간장독 할머니](../03_NPC_Database/amber_fields__denna_mill.md), [간장독 할머니](../03_NPC_Database/vartan_march__denna.md) |
| 상태 | **부분 구현** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 23 · 선택지 27(조건 8, 판정 1) · 끝 12 |
| 실행 확인 | 엔진에서 선택지 27/27 실행, 줄거리 시뮬레이션이 노드 8/23 방문 |
| 원본 | `data/dialogues/sq_denna.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '할머니의 간장독' — 바르탄 피난민 캠프. 독(soy_crock)은 45kg에 뛰거나 떨어지면 깨진다(fragile.gd). 깨지면 한 국자(soy_dregs)가 남는다. 솔직히 말하기·이어 붙이기·바꿔치기. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [간장독 할머니](../03_NPC_Database/amber_fields__denna_mill.md)에게 말 걸기(칸 27,112) | `act1_refugees_saved` 그리고 `cr_done` | `data/maps/amber_fields.json:793` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [간장독 할머니](../03_NPC_Database/vartan_march__denna.md)에게 말 걸기(칸 48,106) | 조건 없음(항상) | `data/maps/vartan_march.json:533` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cr_done` 그리고 `cr_lie` 그리고 꺼짐(`cr_late`) | [after_lie](#node-after_lie) | `data/dialogues/sq_denna.json:5` |
| 2 | `cr_done` | [after](#node-after) | `data/dialogues/sq_denna.json:5` |
| 3 | `cr_asked` | [wait](#node-wait) | `data/dialogues/sq_denna.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_denna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cr_done  그리고  cr_lie  그리고 꺼짐( cr_late )"| n18
  S -->|" cr_done "| n17
  S -->|" cr_asked "| n7
  n0["greet<br/>천막 앞에 앉은 할머니가 빈 땅을 손바닥…"]
  n1["cart<br/>「실었지. 수레가 먼저 죽었어.」 할머니…"]
  n2["rude<br/>할머니가 당신을 위아래로 봅니다. 「너는…"]
  n3["what<br/>「예순 해 된 간장이야. 줄면 붓고, 줄…"]
  n4["far<br/>「가라고 안 했어.」 할머니가 다시 땅을…"]
  n5["ask<br/>「남서쪽 큰길 옆이야. 부서진 수레 곁에…<br/>⚑cr_asked"]
  n6(["leave_ok<br/>할머니가 고개를 끄덕이고, 빈 땅의 먼지…"])
  class n6 fin
  n7["wait<br/>「왔니.」 할머니가 당신의 손부터 봅니다…"]
  n8(["notyet<br/>「알아. 빈손이잖니.」 재촉하는 말투는 …"])
  class n8 fin
  n9(["whole<br/>독이 자리에 꼭 맞습니다. 할머니가 뚜껑…<br/>⚑cr_done<br/>⚑cr_whole<br/>－soy_crock<br/>＋soy_bottle<br/>＋heavy_supply_pack"])
  class n9 fin
  n10["honest<br/>할머니가 국자를 받아 들고 냄새를 맡습니…"]
  n11(["seek<br/>「서두를 것 없어. 간장은 원래 안 서둘…<br/>⚑cr_seek"])
  class n11 fin
  n12(["seed<br/>새 독의 바닥에 검은 한 국자가 고입니다…<br/>⚑cr_done<br/>⚑cr_seed<br/>－soy_dregs<br/>－plain_crock<br/>＋heavy_supply_pack"])
  class n12 fin
  n13(["mended<br/>할머니의 손가락이 이어 붙인 금을 따라갑…<br/>⚑cr_done<br/>⚑cr_seed<br/>－soy_dregs<br/>＋heavy_supply_pack"])
  class n13 fin
  n14(["swap_ok<br/>할머니가 새끼손가락을 넣었다가 입에 댑니…<br/>⚑cr_done<br/>⚑cr_lie<br/>－plain_crock<br/>＋supply_pack"])
  class n14 fin
  n15["swap_no<br/>할머니가 뚜껑도 열지 않고 독을 손등으로…"]
  n16(["flee<br/>등 뒤에서 그가 말합니다. 「독은 고맙다…<br/>⚑cr_done<br/>⚑cr_lie<br/>－plain_crock"])
  class n16 fin
  n17["after<br/>독 위에 돌 하나가 얌전히 얹혀 있습니다…"]
  n18["after_lie<br/>할머니가 당신을 보고 웃습니다. 독의 뚜…"]
  n19(["late<br/>「알아.」 할머니가 옆자리를 두드립니다.…<br/>⚑cr_late"])
  class n19 fin
  n20(["boy<br/>할머니가 젖은 아이를 한 번 보고, 더 …<br/>⚑wl_saved<br/>⚑wl_done"])
  class n20 fin
  n21(["leave_fed<br/>「그럼 됐다.」"])
  class n21 fin
  n22(["leave<br/>할머니는 다시 빈 땅을 고릅니다. 돌멩이…"])
  class n22 fin
  n0 -->|"1. 간장독이요?"| n3
  n0 -->|"2. 수레에 실어 오지 그러셨어요."| n1
  n0 -->|"3. 이 난리에 간장이 문제예요?"| n2
  n0 -->|"4. (그냥 지나간다)"| n22
  n1 -->|"1. 그게 그렇게 귀한 거예요?"| n3
  n1 -->|"2. (그냥 지나간다)"| n22
  n2 -->|"1. (옆에 앉는다)"| n3
  n2 -->|"2. (그냥 지나간다)"| n22
  n3 -->|"1. 제가 가져올게요."| n5
  n3 -->|"2. 독 하나 때문에 그 길을 가라고요…"| n4
  n3 -->|"3. (고개만 숙이고 물러난다)"| n22
  n4 -->|"1. …다녀올게요."| n5
  n4 -->|"2. (물러난다)"| n22
  n5 -->|"1. 살살 걸을게요."| n6
  n7 -->|"🔒1. (독을 자리에 내려놓는다)"| n9
  n7 -->|"🔒2. 깨졌어요. 제 잘못이에요. 이만큼…"| n10
  n7 -->|"🔒3. (깨진 독을 이어 붙여 내놓는다)…"| n13
  n7 -->|"🔒4. 성공: 여기요. 그 독이에요. (다른 독…  기만 매력 DC 13 "| n14
  n7 -.->|"🔒4. 실패: 여기요. 그 독이에요. (다른 독…"| n15
  n7 -->|"5. 아직이에요."| n8
  n10 -->|"🔒1. 이 독이면 될까요?"| n12
  n10 -->|"2. (캠프에서 빈 독을 찾아본다)"| n11
  n15 -->|"🔒1. 깨졌어요. 이만큼 남았어요."| n10
  n15 -->|"2. (독을 두고 도망치듯 나온다)"| n16
  n17 -->|"1. 먹고 다녀요."| n21
  n17 -->|"🔒2. 이 아이를 좀 맡아 주시겠어요?"| n20
  n18 -->|"🔒1. …사실은 깨졌어요. 처음 그 독은…"| n19
  n18 -->|"2. (인사만 하고 간다)"| n21
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_denna.json:10` · 화자 간장독 할머니

> 천막 앞에 앉은 할머니가 빈 땅을 손바닥으로 고르고 있습니다. 딱 독 하나 놓을 만한 자리입니다. 「여기야. [stern]여기라고 해도 없잖아.[/stern] 길에 두고 왔어. 내 간장독을.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 간장독이요? | — | → [what](#node-what) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 수레에 실어 오지 그러셨어요. | — | → [cart](#node-cart) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 이 난리에 간장이 문제예요? | — | → [rude](#node-rude) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (그냥 지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node cart

`data/dialogues/sq_denna.json:11` · 화자 간장독 할머니

> 「실었지. 수레가 먼저 죽었어.」 할머니가 손을 툭툭 텁니다. 「바퀴가 빠지니까 사람들이 다들 자루부터 집더라. [slow]독을 집은 사람은 없었고.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그게 그렇게 귀한 거예요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `11` |
| 2 | (그냥 지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node rude

`data/dialogues/sq_denna.json:12` · 화자 간장독 할머니

> 할머니가 당신을 위아래로 봅니다. 「[stern]너는 뭘 먹고 컸니.[/stern]」 그러더니 옆자리를 두드립니다. 「앉아. 앉아서 들어. 서서 들으면 다 별일 아닌 것 같아.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (옆에 앉는다) | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (그냥 지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node what

`data/dialogues/sq_denna.json:13` · 화자 간장독 할머니

> 「예순 해 된 간장이야. 줄면 붓고, 줄면 붓고. 그러니까 맨 밑에는 우리 시어머니가 담근 게 아직 있어.」 손바닥이 빈 땅에 멈춥니다. 「딸애 주려던 거야. [sad]작년에 명부에 이름이 올랐지.[/sad] 그래도 독은 있어야 할 것 아니니.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 제가 가져올게요. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 독 하나 때문에 그 길을 가라고요? | — | → [far](#node-far) | 구현 완료 — 엔진 실행 | `13` |
| 3 | (고개만 숙이고 물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node far

`data/dialogues/sq_denna.json:14` · 화자 간장독 할머니

> 「가라고 안 했어.」 할머니가 다시 땅을 고릅니다. 「그냥 자리를 봐 두는 거야. [smile]자리가 있으면 뭐가 와도 오거든.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …다녀올게요. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `14` |
| 2 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node ask

`data/dialogues/sq_denna.json:15` · 화자 간장독 할머니

> 「남서쪽 큰길 옆이야. 부서진 수레 곁에 있어. 젊은 사람 하나 무게는 되고, [b]뛰면 깨져.[/b] 떨어뜨려도 깨지고.」 할머니가 손가락을 하나 듭니다. 「걸어. 살살. [grin]우리 영감이 나한테 장가올 때처럼.[/grin]」

도착 효과: 깃발 켬: [`cr_asked`](../10_World_State_and_Flags/flags_abc.md#cr_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 살살 걸을게요. | — | → [leave_ok](#node-leave_ok) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `15` |

### node leave_ok

`data/dialogues/sq_denna.json:16` · 화자 간장독 할머니 · **대화 끝**

> 할머니가 고개를 끄덕이고, 빈 땅의 먼지를 한 번 더 닦아 냅니다. 「아, 그리고. [b]서쪽 우물[/b]에서 누가 밤마다 노래를 불러. 지나는 길이면 한번 들여다봐.」

### node wait

`data/dialogues/sq_denna.json:17` · 화자 간장독 할머니

> 「왔니.」 할머니가 당신의 손부터 봅니다. 자리는 아직 비어 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (독을 자리에 내려놓는다) | [소지품: soy_crock] | → [whole](#node-whole) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 2 | 깨졌어요. 제 잘못이에요. 이만큼 남았어요. | [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock]) | → [honest](#node-honest) | 확인 필요 — 엔진 실행 | `17` |
| 3 | (깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요. | [주문 보유: mending] 그리고 [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock]) | → [mended](#node-mended) | 확인 필요 — 엔진 실행 | `17` |
| 4 | 여기요. 그 독이에요. (다른 독을 내민다) | [소지품: plain_crock] 그리고 꺼짐([소지품: soy_crock])<br>🎲 기만(매력) DC 13 | 성공 → [swap_ok](#node-swap_ok)<br>실패 → [swap_no](#node-swap_no) | 구현 완료 — 엔진 실행 | `17` |
| 5 | 아직이에요. | — | → [notyet](#node-notyet) | 구현 완료 — 엔진 실행 | `17` |

### node notyet

`data/dialogues/sq_denna.json:18` · 화자 간장독 할머니 · **대화 끝**

> 「알아. 빈손이잖니.」 재촉하는 말투는 아닙니다. 「수레 옆이야. 남서쪽 큰길. [b]뛰지 말고.[/b]」

### node whole

`data/dialogues/sq_denna.json:19` · 화자 간장독 할머니 · **대화 끝**

> 독이 자리에 꼭 맞습니다. 할머니가 뚜껑을 열고 새끼손가락을 넣었다가 입에 댑니다. 한참 아무 말도 하지 않습니다. 「[sad]…그대로네.[/sad]」 그러고는 작은 병에 간장을 한 국자 따라 당신에게 쥐여 줍니다. 「[smile]줄면 부어. 줄면 붓고.[/smile]」

도착 효과: 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) / 깃발 켬: [`cr_whole`](../10_World_State_and_Flags/flags_abc.md#cr_whole) / 아이템 잃음: [예순 해 된 간장독](../07_Item_and_Equipment_Database/item_misc.md#soy_crock) ×1 / 아이템 얻음: [예순 해 된 간장 한 병](../07_Item_and_Equipment_Database/item_food.md#soy_bottle) ×1 / 아이템 얻음: [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) ×1 / 경험치 +150(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} / 공동체 평판 +2: 순례자들 — 할머니의 간장독을 날라 줬다

### node honest

`data/dialogues/sq_denna.json:20` · 화자 간장독 할머니

> 할머니가 국자를 받아 들고 냄새를 맡습니다. 「예순 해가 한 국자가 됐네.」 야단을 맞을 줄 알았는데, 그가 빈 땅을 가리킵니다. 「아무 독이나 하나 갖다 놔. 한 국자면 돼. [slow]시어머니도 한 국자로 시작했어.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이 독이면 될까요? | [소지품: plain_crock] | → [seed](#node-seed) | 확인 필요 — 엔진 실행 | `20` |
| 2 | (캠프에서 빈 독을 찾아본다) | — | → [seek](#node-seek) | 확인 필요 — 엔진 실행 | `20` |

### node seek

`data/dialogues/sq_denna.json:21` · 화자 간장독 할머니 · **대화 끝**

> 「서두를 것 없어. 간장은 원래 안 서둘러.」

도착 효과: 깃발 켬: [`cr_seek`](../10_World_State_and_Flags/flags_abc.md#cr_seek)

### node seed

`data/dialogues/sq_denna.json:22` · 화자 간장독 할머니 · **대화 끝**

> 새 독의 바닥에 검은 한 국자가 고입니다. 할머니가 그 위로 소금물을 붓습니다. 「예순 해 뒤에 맛보러 와.」 농담인 줄 알았는데 웃지 않습니다. 「[smile]안 오기만 해 봐.[/smile]」

도착 효과: 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) / 깃발 켬: [`cr_seed`](../10_World_State_and_Flags/flags_abc.md#cr_seed) / 아이템 잃음: [간장 한 국자](../07_Item_and_Equipment_Database/item_misc.md#soy_dregs) ×1 / 아이템 잃음: [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) ×1 / 아이템 얻음: [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) ×1 / 경험치 +150(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} / {"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"} / 공동체 평판 +2: 순례자들 — 깨뜨린 독을 숨기지 않았다

### node mended

`data/dialogues/sq_denna.json:23` · 화자 간장독 할머니 · **대화 끝**

> 할머니의 손가락이 이어 붙인 금을 따라갑니다. 「금이 어디로 갔는지 알겠네. 이쪽으로 떨어졌구나.」 한 국자 남은 간장을 도로 부으며 그가 말합니다. 「[smile]깨졌다고 안 했으면 물어볼 뻔했어.[/smile]」

도착 효과: 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) / 깃발 켬: [`cr_seed`](../10_World_State_and_Flags/flags_abc.md#cr_seed) / 아이템 잃음: [간장 한 국자](../07_Item_and_Equipment_Database/item_misc.md#soy_dregs) ×1 / 아이템 얻음: [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) ×1 / 경험치 +150(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"} / 공동체 평판 +2: 순례자들 — 깨뜨린 독을 고쳐다 줬다

### node swap_ok

`data/dialogues/sq_denna.json:24` · 화자 간장독 할머니 · **대화 끝**

> 할머니가 새끼손가락을 넣었다가 입에 댑니다. 「…그래. [slow]이 맛이지.[/slow] 수고했다.」 당신이 돌아선 뒤에도 그는 오래 독을 들여다봅니다. 예순 해 동안 날마다 맛본 사람입니다. 모를 리가 없습니다.

도착 효과: 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) / 깃발 켬: [`cr_lie`](../10_World_State_and_Flags/flags_abc.md#cr_lie) / 아이템 잃음: [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) ×1 / 아이템 얻음: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1 / 경험치 +60(맵별 배율 적용)

### node swap_no

`data/dialogues/sq_denna.json:25` · 화자 간장독 할머니

> 할머니가 뚜껑도 열지 않고 독을 손등으로 두드립니다. 「빈 소리가 나네.」 화난 얼굴이 아닙니다. 그래서 더 곤란합니다. 「깨졌지? 깨졌으면 깨졌다고 해. [stern]나이 든 사람 앞에서 연기하지 말고.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 깨졌어요. 이만큼 남았어요. | [소지품: soy_dregs] | → [honest](#node-honest) | 확인 필요 — 엔진 실행 | `25` |
| 2 | (독을 두고 도망치듯 나온다) | — | → [flee](#node-flee) | 구현 완료 — 엔진 실행 | `25` |

### node flee

`data/dialogues/sq_denna.json:26` · 화자 간장독 할머니 · **대화 끝**

> 등 뒤에서 그가 말합니다. 「독은 고맙다.」 그 말이 제일 무겁습니다.

도착 효과: 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) / 깃발 켬: [`cr_lie`](../10_World_State_and_Flags/flags_abc.md#cr_lie) / 아이템 잃음: [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) ×1

### node after

`data/dialogues/sq_denna.json:27` · 화자 간장독 할머니

> 독 위에 돌 하나가 얌전히 얹혀 있습니다. 「뚜껑 날아갈까 봐.」 할머니가 당신을 보고 턱짓을 합니다. 「[smile]밥은 먹고 다니니?[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 먹고 다녀요. | — | → [leave_fed](#node-leave_fed) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `27` |
| 2 | 이 아이를 좀 맡아 주시겠어요? | `wl_out` 그리고 꺼짐(`wl_saved`) | → [boy](#node-boy) | 구현 완료 — 엔진 실행 | `27` |

### node after_lie

`data/dialogues/sq_denna.json:28` · 화자 간장독 할머니

> 할머니가 당신을 보고 웃습니다. 독의 뚜껑은 닫혀 있고, 그 위에 먼지가 앉았습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …사실은 깨졌어요. 처음 그 독은. | 꺼짐(`cr_late`) | → [late](#node-late) | 구현 완료 — 엔진 실행 | `28` |
| 2 | (인사만 하고 간다) | — | → [leave_fed](#node-leave_fed) | 구현 완료 — 엔진 실행 | `28` |

### node late

`data/dialogues/sq_denna.json:29` · 화자 간장독 할머니 · **대화 끝**

> 「알아.」 할머니가 옆자리를 두드립니다. 「[smile]언제 말하나 했지.[/smile]」

도착 효과: 깃발 켬: [`cr_late`](../10_World_State_and_Flags/flags_abc.md#cr_late) / 경험치 +60(맵별 배율 적용)

### node boy

`data/dialogues/sq_denna.json:30` · 화자 간장독 할머니 · **대화 끝**

> 할머니가 젖은 아이를 한 번 보고, 더 묻지 않고 담요를 폅니다. 「우리 손주야. 어제 왔어. [stern]누가 물으면 그렇게 말해.[/stern]」 아이의 어깨가 내려갑니다. 「앉아라. 국 식는다.」

도착 효과: 깃발 켬: [`wl_saved`](../10_World_State_and_Flags/flags_wxyz.md#wl_saved) / 깃발 켬: [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) / 경험치 +200(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} / {"type": "favor", "who": "tis", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 2}"} / 공동체 평판 +3: 순례자들 — 명부에 오른 아이를 숨겨 줬다

### node leave_fed

`data/dialogues/sq_denna.json:31` · 화자 간장독 할머니 · **대화 끝**

> 「그럼 됐다.」

### node leave

`data/dialogues/sq_denna.json:32` · 화자 간장독 할머니 · **대화 끝**

> 할머니는 다시 빈 땅을 고릅니다. 돌멩이 하나를 골라내 옆으로 던집니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave_ok](#node-leave_ok) | greet「간장독이요?」 → what「제가 가져올게요.」 → ask「살살 걸을게요.」 | 변화 없음 |
| [notyet](#node-notyet) | wait「아직이에요.」 | 변화 없음 |
| [whole](#node-whole) | wait「(독을 자리에 내려놓는다)」 | 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done)<br>깃발 켬: [`cr_whole`](../10_World_State_and_Flags/flags_abc.md#cr_whole)<br>아이템 잃음: [예순 해 된 간장독](../07_Item_and_Equipment_Database/item_misc.md#soy_crock) ×1<br>아이템 얻음: [예순 해 된 간장 한 병](../07_Item_and_Equipment_Database/item_food.md#soy_bottle) ×1<br>아이템 얻음: [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) ×1<br>경험치 +150(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}<br>공동체 평판 +2: 순례자들 — 할머니의 간장독을 날라 줬다 |
| [seek](#node-seek) | wait「깨졌어요. 제 잘못이에요. 이만큼 남았어요.」 → honest「(캠프에서 빈 독을 찾아본다)」 | 깃발 켬: [`cr_seek`](../10_World_State_and_Flags/flags_abc.md#cr_seek) |
| [seed](#node-seed) | wait「깨졌어요. 제 잘못이에요. 이만큼 남았어요.」 → honest「이 독이면 될까요?」 | 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done)<br>깃발 켬: [`cr_seed`](../10_World_State_and_Flags/flags_abc.md#cr_seed)<br>아이템 잃음: [간장 한 국자](../07_Item_and_Equipment_Database/item_misc.md#soy_dregs) ×1<br>아이템 잃음: [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) ×1<br>아이템 얻음: [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) ×1<br>경험치 +150(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}<br>{"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"}<br>공동체 평판 +2: 순례자들 — 깨뜨린 독을 숨기지 않았다 |
| [mended](#node-mended) | wait「(깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었…」 | 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done)<br>깃발 켬: [`cr_seed`](../10_World_State_and_Flags/flags_abc.md#cr_seed)<br>아이템 잃음: [간장 한 국자](../07_Item_and_Equipment_Database/item_misc.md#soy_dregs) ×1<br>아이템 얻음: [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) ×1<br>경험치 +150(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"}<br>공동체 평판 +2: 순례자들 — 깨뜨린 독을 고쳐다 줬다 |
| [swap_ok](#node-swap_ok) | wait「여기요. 그 독이에요. (다른 독을 내민다)」(성공) | 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done)<br>깃발 켬: [`cr_lie`](../10_World_State_and_Flags/flags_abc.md#cr_lie)<br>아이템 잃음: [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) ×1<br>아이템 얻음: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>경험치 +60(맵별 배율 적용) |
| [flee](#node-flee) | wait「여기요. 그 독이에요. (다른 독을 내민다)」(실패) → swap_no「(독을 두고 도망치듯 나온다)」 | 깃발 켬: [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done)<br>깃발 켬: [`cr_lie`](../10_World_State_and_Flags/flags_abc.md#cr_lie)<br>아이템 잃음: [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) ×1 |
| [late](#node-late) | after_lie「…사실은 깨졌어요. 처음 그 독은.」 | 깃발 켬: [`cr_late`](../10_World_State_and_Flags/flags_abc.md#cr_late)<br>경험치 +60(맵별 배율 적용) |
| [boy](#node-boy) | after「이 아이를 좀 맡아 주시겠어요?」 | 깃발 켬: [`wl_saved`](../10_World_State_and_Flags/flags_wxyz.md#wl_saved)<br>깃발 켬: [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done)<br>경험치 +200(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}<br>{"type": "favor", "who": "tis", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 2}"}<br>공동체 평판 +3: 순례자들 — 명부에 오른 아이를 숨겨 줬다 |
| [leave_fed](#node-leave_fed) | after_lie「(인사만 하고 간다)」 | 변화 없음 |
| [leave](#node-leave) | greet「(그냥 지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cr_asked`](../10_World_State_and_Flags/flags_abc.md#cr_asked) | 퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) — 퀘스트 시작<br>퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) — 퀘스트 단계 ask |
| [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) | 대화 [sq_well/down](../04_Dialogue_Database/sq_well.md#node-down) 선택지 1 — 선택지 조건<br>대화 [sq_well/down](../04_Dialogue_Database/sq_well.md#node-down) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_well/fedgreet](../04_Dialogue_Database/sq_well.md#node-fedgreet) 선택지 1 — 선택지 조건<br>대화 [sq_well/fedgreet](../04_Dialogue_Database/sq_well.md#node-fedgreet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [간장독 할머니](../03_NPC_Database/amber_fields__denna_mill.md)(`denna_mill`) — 인물·적 등장 조건<br>퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) — 퀘스트 단계 done (완료) |
| [`cr_whole`](../10_World_State_and_Flags/flags_abc.md#cr_whole) | ⚠ 쓰는 곳 없음 |
| [`cr_seek`](../10_World_State_and_Flags/flags_abc.md#cr_seek) | 퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) — 퀘스트 단계 seek |
| [`cr_seed`](../10_World_State_and_Flags/flags_abc.md#cr_seed) | ⚠ 쓰는 곳 없음 |
| [`cr_lie`](../10_World_State_and_Flags/flags_abc.md#cr_lie) | 대화 [sq_well/down](../04_Dialogue_Database/sq_well.md#node-down) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_well/down](../04_Dialogue_Database/sq_well.md#node-down) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_well/fedgreet](../04_Dialogue_Database/sq_well.md#node-fedgreet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_well/fedgreet](../04_Dialogue_Database/sq_well.md#node-fedgreet) 선택지 2 — 선택지 조건(꺼져 있어야 함) |
| [`cr_late`](../10_World_State_and_Flags/flags_abc.md#cr_late) | 이 대화 안에서만 쓰임 |
| [`wl_saved`](../10_World_State_and_Flags/flags_wxyz.md#wl_saved) | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md)(`lis_mill`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완](../03_NPC_Database/amber_fields__rowan_mill.md)(`rowan_mill`) — 인물·적 등장 조건 |
| [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) | 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>대화 [sq_well](../04_Dialogue_Database/sq_well.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 단계 done (완료) |

# nh_hesta — 헤스타 하른

| 항목 | 내용 |
|---|---|
| 화자 | 헤스타 하른 / Hesta Harn |
| 인물 | [헤스타 하른](../03_NPC_Database/hesta_harn.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | friendly |
| 규모 | 노드 14 · 선택지 18(조건 2, 판정 1) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 18/18 실행, 줄거리 시뮬레이션이 노드 5/14 방문 |
| 원본 | `data/dialogues/nh_hesta.json` |
| 기획 메모(원본 note_ko) | 순례 수사의 의뢰인. 욜이 돌아오거나, 타 버린 사실을 말하거나 속인다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)에게 말 걸기(칸 45,66) | 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`) | `data/maps/noonhold.json:26` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nh_hesta_reunited` | [after](#node-after) | `data/dialogues/nh_hesta.json:8` |
| 2 | `nh_hesta_truth` | [after_truth](#node-after_truth) | `data/dialogues/nh_hesta.json:8` |
| 3 | `nh_yol_free` | [home](#node-home) | `data/dialogues/nh_hesta.json:8` |
| 4 | `nh_yol_burned` | [ash](#node-ash) | `data/dialogues/nh_hesta.json:8` |
| 5 | `nh_hesta_met` | [again](#node-again) | `data/dialogues/nh_hesta.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_hesta.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nh_hesta_reunited "| n10
  S -->|" nh_hesta_truth "| n11
  S -->|" nh_yol_free "| n5
  S -->|" nh_yol_burned "| n6
  S -->|" nh_hesta_met "| n3
  n0["greet<br/>젊은 여자가 샌들을 깁고 있습니다. 한 …"]
  n1["down<br/>헤스타의 바늘이 멎습니다. 「노나 할머니…"]
  n2["mark<br/>헤스타가 당신의 손을 덥석 잡고 엄지로 …"]
  n3["again<br/>끈 없는 샌들은 아직 그대로 놓여 있습니…"]
  n4["alive<br/>헤스타가 벌떡 일어섰다가 도로 주저앉습니…"]
  n5["home<br/>욜과 헤스타가 한 뼘쯤 사이를 두고 나란…"]
  n6["ash<br/>헤스타는 당신의 얼굴부터 살핍니다. 아직…"]
  n7["truth<br/>헤스타는 대답하지 않고, 끈 없는 샌들에…"]
  n8["seen<br/>헤스타가 샌들을 내려놓습니다. 당신 얼굴…"]
  n9["lie<br/>「동쪽. …동쪽.」 헤스타가 그 말을 몇…"]
  n10["after<br/>헤스타가 고개를 들고 계단 쪽을 봅니다.…"]
  n11["after_truth<br/>계단 끝에 샌들 한 켤레가 놓여 있습니다…"]
  n12(["bye<br/>헤스타는 다시 바늘을 들어 가죽을 꿰매기…<br/>⚑nh_hesta_met"])
  class n12 fin
  n13["tl_strap<br/>헤스타가 그대로 꿰어 당겨 보니, 정말로…<br/>⚑tl_strap_said"]
  n0 -->|"1. 내려온 사람은 있어요?"| n1
  n0 -->|"2. (손등을 보인다) 이 표식이요?"| n2
  n0 -->|"3. 찾아볼게요."| n12
  n0 -->|"🔒4. 끈이 모자라면 두 가닥을 엇갈려 …"| n13
  n1 -->|"1. 안 되죠. 가서 볼게요."| n12
  n2 -->|"1. 욜 하른이라고 했죠. 찾아볼게요."| n12
  n3 -->|"🔒1. 참회방에 있어요. 살아 있고요."| n4
  n3 -->|"2. 아직 찾는 중이에요."| n12
  n4 -->|"1. 끌고라도 내려올게요."| n12
  n6 -->|"1. 정오에 들어갔어요. 거기서 돌아온…"| n7
  n6 -->|"2. 성공: 네. 다 나아서 동쪽으로 갔어요.  기만 매력 DC 13 "| n9
  n6 -.->|"2. 실패: 네. 다 나아서 동쪽으로 갔어요."| n8
  n8 -->|"1. …정오에 들어갔어요. 돌아온 사람…"| n7
  n13 -->|"1. 욜 말고, 내려온 사람은 있어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_hesta.json:11` · 화자 헤스타 하른

> 젊은 여자가 샌들을 깁고 있습니다. 한 켤레는 다 됐고, 다른 한 켤레에는 아직 끈이 없습니다. 「올라가요? 그럼 사람 하나만 찾아 줘요. [b]욜 하른.[/b] 엿새 전에 올라갔어요. 손등에 그 해가 있는데, 정오에 태우면 없어진대서. [shake]태우면요.[/shake] 그걸 또 믿고.」 바늘이 가죽을 푹 뚫습니다. 아무래도 가죽에 화풀이를 하는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내려온 사람은 있어요? | — | → [down](#node-down) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | (손등을 보인다) 이 표식이요? | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 찾아볼게요. | — | → [bye](#node-bye)<br>깃발 켬: [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) | 구현 완료 — 엔진 실행 | `14` |
| 4 | 끈이 모자라면 두 가닥을 엇갈려 꿰 봐요. 하나로도 버텨요. | ([배경: guild_crafter] 또는 [배경: village_champion] 또는 [종족: gnome]) 그리고 꺼짐(`tl_strap_said`) | → [tl_strap](#node-tl_strap) | 구현 완료 — 엔진 실행 | `15` |

### node down

`data/dialogues/nh_hesta.json:17` · 화자 헤스타 하른

> 헤스타의 바늘이 멎습니다. 「노나 할머니는 다들 산 너머로 내려간대요. 나은 사람은 좋은 데로 간다고. 좋은 데 가는데 신발은 왜 두고 가요? [shake]말이 돼요, 그게?[/shake]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 되죠. 가서 볼게요. | — | → [bye](#node-bye)<br>깃발 켬: [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `18` |

### node mark

`data/dialogues/nh_hesta.json:20` · 화자 헤스타 하른

> 헤스타가 당신의 손을 덥석 잡고 엄지로 표식을 문질러 봅니다. 물론 지워지지 않습니다. 「[sad]욜은 밤마다 이걸 씻었어요. 피가 나도록요. 나는 있어도 된다고, 입이 닳게 말했어요. 자기가 안 된대요. [shake]누구 맘대로.[/shake][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 욜 하른이라고 했죠. 찾아볼게요. | — | → [bye](#node-bye)<br>깃발 켬: [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) | 구현 완료 — 엔진 실행 | `21` |

### node again

`data/dialogues/nh_hesta.json:23` · 화자 헤스타 하른

> 끈 없는 샌들은 아직 그대로 놓여 있습니다. 헤스타가 당신을 올려다봅니다. 「[wary]…[tremble]있어요?[/tremble][/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 참회방에 있어요. 살아 있고요. | `nh_yol_met` 그리고 꺼짐(`nh_yol_free`) | → [alive](#node-alive) | 구현 완료 — 엔진 실행 | `24` |
| 2 | 아직 찾는 중이에요. | — | → [bye](#node-bye)<br>대답(도착 글 대신): 헤스타는 고개만 끄덕이고 다시 바늘을 듭니다. 「…빨리요.」 | 구현 완료 — 엔진 실행 | `25` |

### node alive

`data/dialogues/nh_hesta.json:27` · 화자 헤스타 하른

> 헤스타가 벌떡 일어섰다가 도로 주저앉습니다. 「[sad]됐어요. [tremble]살았으면 됐어.[/tremble] …나는 못 올라가요. 내가 가면 데리러 온 줄 알고 더 안 내려와요. 그런 인간이에요. 그러니까 그쪽이 가요. 내가 화났다고 해요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 끌고라도 내려올게요. | — | → [bye](#node-bye)<br>대답(도착 글 대신): 「끌 때 머리는 부딪쳐도 돼요. 발은 말고요. 신발을 신겨야 하니까.」 헤스타가 끈 없는 샌들을 무릎에 올리고 다시 바늘을 듭니다. | 구현 완료 — 엔진 실행 | `28` |

### node home

`data/dialogues/nh_hesta.json:30` · 화자 헤스타 하른

> 욜과 헤스타가 한 뼘쯤 사이를 두고 나란히 앉아 있습니다. 헤스타가 욜의 손을 끌어다 제 무릎에 올리는데, 하필 표식이 있는 쪽입니다. 「[smile]이거 가져가요. 이이 주려고 지었는데, 발이 퉁퉁 부어서 안 들어가요. 맨발로 좀 걸어 보라죠.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (샌들을 받는다) | — | 깃발 켬: [`nh_hesta_reunited`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_reunited) / 아이템 얻음: [천 계단 샌들](../07_Item_and_Equipment_Database/magic_accessories.md#thousand_step_sandals) ×1 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `31` |

### node ash

`data/dialogues/nh_hesta.json:33` · 화자 헤스타 하른

> 헤스타는 당신의 얼굴부터 살핍니다. 아직 아무것도 묻지 않았는데, 손에 든 샌들을 먼저 내려놓습니다. 「…[tremble]산 너머로 갔어요?[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 정오에 들어갔어요. 거기서 돌아온 사람은… 없어요. | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 네. 다 나아서 동쪽으로 갔어요. | 🎲 기만(매력) DC 13 | 성공 → [lie](#node-lie)<br>실패 → [seen](#node-seen) | 구현 완료 — 엔진 실행 | `35` |

### node truth

`data/dialogues/nh_hesta.json:37` · 화자 헤스타 하른

> 헤스타는 대답하지 않고, 끈 없는 샌들에 끈을 꿰기 시작합니다. 너무 세게 당기는 바람에 한 가닥이 끊어지고, 그러면 또 처음부터 다시 뀁니다. 다 꿴 샌들은 앞코를 아래로 돌려 계단 끝에 놓아둡니다. 「[sad]…[tremble]내려오는 길은 알아야 할 거 아니에요.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (곁에 앉아 있는다) | — | 깃발 켬: [`nh_hesta_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_truth) / 경험치 +45(맵별 배율 적용) / 아이템 얻음: [재 유리구슬](../07_Item_and_Equipment_Database/item_gear.md#ash_glass_beads) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `38` |

### node seen

`data/dialogues/nh_hesta.json:40` · 화자 헤스타 하른

> 헤스타가 샌들을 내려놓습니다. 당신 얼굴에서 벌써 다 읽은 모양입니다. 「[stern]그 얼굴로 동쪽이래. 봐주지 마요. 다들 나만 보면 봐줘요. [slow]진짜를 말해요.[/slow] 들을 테니까.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …정오에 들어갔어요. 돌아온 사람은 없어요. | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `41` |

### node lie

`data/dialogues/nh_hesta.json:43` · 화자 헤스타 하른

> 「[sad]동쪽. …동쪽.[/sad]」 헤스타가 그 말을 몇 번 입에 굴려 보더니 웃습니다. 「[smile]말도 없이. 만나면 가만 안 둬.[/smile]」 헤스타는 그날로 짐을 싸서 샌들 두 켤레를 들고 동쪽 길로 떠납니다. 처마 사람들은 아무 말 없이 빵 굽는 연기만 쳐다봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (보낸다) | — | 깃발 켬: [`nh_hesta_lie`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_lie) / 경험치 +30(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `44` |

### node after

`data/dialogues/nh_hesta.json:46` · 화자 헤스타 하른

> 헤스타가 고개를 들고 계단 쪽을 봅니다. 「계단이 조용하네요. 이제 신발 치워도 되겠어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 치워요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `47` |

### node after_truth

`data/dialogues/nh_hesta.json:49` · 화자 헤스타 하른

> 계단 끝에 샌들 한 켤레가 놓여 있습니다. 날마다 헤스타가 털어 주는지, 먼지 하나 앉지 않았습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `50` |

### node bye

`data/dialogues/nh_hesta.json:52` · 화자 헤스타 하른 · **대화 끝**

> 헤스타는 다시 바늘을 들어 가죽을 꿰매기 시작합니다.

도착 효과: 깃발 켬: [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met)

### node tl_strap

`data/dialogues/nh_hesta.json:53` · 화자 헤스타 하른

> 헤스타가 그대로 꿰어 당겨 보니, 정말로 버팁니다. 「[smile]…욜도 꼭 이렇게 했어요. 어디서 배웠냐니까 혼자 알아냈대요. 어쩐지. 잘난 척은.[/smile]」 투덜거리면서도 끈을 당기는 손은 아까보다 느려졌습니다.

도착 효과: 깃발 켬: [`tl_strap_said`](../10_World_State_and_Flags/flags_stuv.md#tl_strap_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 욜 말고, 내려온 사람은 있어요? | — | → [down](#node-down) | 구현 완료 — 엔진 실행 | `54` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | again「아직 찾는 중이에요.」 | 깃발 켬: [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 사이라 벨 | `nh_hesta_met` | 밤마다 씻었다고. …나도 그랬는데. 안 지워져, 그거. | `data/dialogues/nh_hesta.json:9` |
| 티스 마르로우 | `nh_hesta_lie` | 지금까지 팔린 거짓말 중에 제일 비싸네. 저 사람, 평생 동쪽으로 걸을걸. | `data/dialogues/nh_hesta.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) | 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 1 — 선택지 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_hesta_met` — 맵 변화: mark<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 yol |
| [`nh_hesta_reunited`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_reunited) | 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 reunited (완료) |
| [`nh_hesta_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_truth) | 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 told_truth (완료)<br>사건 장부 `d_nh_hesta_truth` — 사건 장부 |
| [`nh_hesta_lie`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_lie) | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 lied (완료)<br>사건 장부 `d_nh_hesta_lie` — 사건 장부 |
| [`tl_strap_said`](../10_World_State_and_Flags/flags_stuv.md#tl_strap_said) | 이 대화 안에서만 쓰임 |

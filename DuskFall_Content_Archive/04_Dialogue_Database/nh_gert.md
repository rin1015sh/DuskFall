# nh_gert — 사냥꾼 게르트

| 항목 | 내용 |
|---|---|
| 화자 | 사냥꾼 게르트 / Gert the Hunter |
| 인물 | [사냥꾼 게르트](../03_NPC_Database/nh_gert.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 14(조건 2, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 6/9 방문 |
| 원본 | `data/dialogues/nh_gert.json` |
| 기획 메모(원본 note_ko) | 와이번을 십 년 이웃으로 둔 사냥꾼. 미끼 방법을 알려 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)에게 말 걸기(칸 50,69) | 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`) | `data/maps/noonhold.json:39` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)에게 말 걸기(칸 50,69) | `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`) | `data/maps/noonhold.json:52` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nh_gert_paid` | [calm](#node-calm) | `data/dialogues/nh_gert.json:8` |
| 2 | `nh_wyvern_slain` | [slain](#node-slain) | `data/dialogues/nh_gert.json:8` |
| 3 | `nh_wyvern_left` | [left](#node-left) | `data/dialogues/nh_gert.json:8` |
| 4 | `nh_gert_met` | [again](#node-again) | `data/dialogues/nh_gert.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_gert.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nh_gert_paid "| n6
  S -->|" nh_wyvern_slain "| n4
  S -->|" nh_wyvern_left "| n5
  S -->|" nh_gert_met "| n7
  n0["greet<br/>한쪽 팔을 묶은 사냥꾼이 이로 활줄을 물…"]
  n1["before<br/>「십 년을 이웃으로 살았지. 그쪽은 위에…"]
  n2["egg<br/>게르트가 당기던 활줄을 놓습니다. 「샌들…"]
  n3["how<br/>「미끼지. 벼랑길 끝 말뚝에 염소를 매고…"]
  n4["slain<br/>게르트는 비늘을 한 장씩 뒤집어 보다가,…"]
  n5["left<br/>게르트가 빈 화살통을 당신 앞에 내려놓습…"]
  n6["calm<br/>게르트가 염소에게 풀을 먹이며 이름을 부…"]
  n7["again<br/>「아직 저 위에 있어. 저놈도 나도 잠을…"]
  n8(["bye<br/>「죽지 마. 묻어 줄 팔이 하나밖에 없어…<br/>⚑nh_gert_met"])
  class n8 fin
  n0 -->|"1. 원래는 어땠는데요?"| n1
  n0 -->|"2. 어떻게 잡아요?"| n3
  n0 -->|"3. 조심할게요."| n8
  n1 -->|"🔒1. 둥지에 알이 없어요. 샌들 자국이…"| n2
  n1 -->|"2. 그래도 막아야죠. 어떻게 잡아요?"| n3
  n2 -->|"1. 알은 우리가 찾아서 돌려줄게요."| n8
  n2 -->|"2. 사정은 알겠어요. 그래도 잡아야 …"| n3
  n3 -->|"1. 염소 좀 빌릴게요."| n8
  n7 -->|"🔒1. 둥지에 가 봤어요. 알이 없고, …"| n2
  n7 -->|"2. 미끼 얘기, 한 번만 더 해 주세…"| n3
  n7 -->|"3. 다녀올게요."| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_gert.json:11` · 화자 사냥꾼 게르트

> 한쪽 팔을 묶은 사냥꾼이 이로 활줄을 물어 당기고 있습니다. 「벼랑길로 갈 거면 유언부터 해 둬. 파란 와이번이야. 열흘째 염소고 사람이고 안 가려. 빌어먹을, 원래 그런 놈이 아니었는데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 원래는 어땠는데요? | — | → [before](#node-before) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 어떻게 잡아요? | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 조심할게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node before

`data/dialogues/nh_gert.json:12` · 화자 사냥꾼 게르트

> 「십 년을 이웃으로 살았지. 그쪽은 위에서, 나는 아래서. 눈이 마주치면 서로 돌아갔어. 열흘 전부터 계단을 뒤져. 먹지도 않고 뒤져. 뭘 찾는 거야, 저건.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둥지에 알이 없어요. 샌들 자국이 있었고요. | `nh_egg_stolen` | → [egg](#node-egg) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 그래도 막아야죠. 어떻게 잡아요? | — | → [how](#node-how) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node egg

`data/dialogues/nh_gert.json:13` · 화자 사냥꾼 게르트

> 게르트가 당기던 활줄을 놓습니다. 「[angry]샌들이면 수사들이지. 뭐 하러… 아. 정오에 알이 깨면 저녁을 모르는 짐승이 된다, 뭐 그런 개소리겠지.[/angry]」 그러다 묶은 제 팔을 내려다봅니다. 「[sad]내가 쏜 게 배였어. 새끼 찾는 놈 배를. …[shake]젠장.[/shake][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 알은 우리가 찾아서 돌려줄게요. | — | → [bye](#node-bye)<br>깃발 켬: [`nh_egg_known`](../10_World_State_and_Flags/flags_klmn.md#nh_egg_known) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 사정은 알겠어요. 그래도 잡아야 해요. | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `13` |

### node how

`data/dialogues/nh_gert.json:14` · 화자 사냥꾼 게르트

> 「미끼지. 벼랑길 끝 말뚝에 염소를 매고 피를 뿌려. 위에 바위 둘을 괴어 놨어. 쐐기를 쏘면 굴러. 그 자리로 부르면 반은 이긴 거야. 둥지로 올라가면 날갯짓에 날아가. 나처럼.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 염소 좀 빌릴게요. | — | → [bye](#node-bye)<br>깃발 켬: [`nh_bait_known`](../10_World_State_and_Flags/flags_klmn.md#nh_bait_known) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |

### node slain

`data/dialogues/nh_gert.json:15` · 화자 사냥꾼 게르트

> 게르트는 비늘을 한 장씩 뒤집어 보다가, 배 쪽 비늘 하나에서 손을 멈춥니다. 거기에는 화살 자국이 나 있습니다. 「좋은 비늘이야. 십 년을 봤는데 [slow]이렇게 가까이서는 처음이네.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (망토를 받는다) | — | 깃발 켬: [`nh_gert_paid`](../10_World_State_and_Flags/flags_klmn.md#nh_gert_paid) / 아이템 얻음: [푸른 비늘 망토](../07_Item_and_Equipment_Database/magic_accessories.md#blue_scale_cloak) ×1 / 경험치 +45(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node left

`data/dialogues/nh_gert.json:16` · 화자 사냥꾼 게르트

> 게르트가 빈 화살통을 당신 앞에 내려놓습니다. 「서쪽 능선 너머로 갔어. 발에 뭘 쥐고. 눈이 마주쳤는데, 서로 돌아갔지. 옛날처럼. 이건 이제 됐어. 가져가.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (짐을 받는다) | — | 깃발 켬: [`nh_gert_paid`](../10_World_State_and_Flags/flags_klmn.md#nh_gert_paid) / 아이템 얻음: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2 / 아이템 얻음: [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) ×1 / 금화 +40 / 경험치 +45(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node calm

`data/dialogues/nh_gert.json:17` · 화자 사냥꾼 게르트

> 게르트가 염소에게 풀을 먹이며 이름을 부릅니다. 미끼로 쓰려던 그 염소에게, 이제는 이름이 생겼습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `17` |

### node again

`data/dialogues/nh_gert.json:18` · 화자 사냥꾼 게르트

> 「아직 저 위에 있어. 저놈도 나도 잠을 안 자.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둥지에 가 봤어요. 알이 없고, 샌들 자국이 있던데요. | `nh_egg_stolen` 그리고 꺼짐(`nh_egg_known`) | → [egg](#node-egg) | 구현 완료 — 엔진 실행 | `18` |
| 2 | 미끼 얘기, 한 번만 더 해 주세요. | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `18` |
| 3 | 다녀올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `18` |

### node bye

`data/dialogues/nh_gert.json:19` · 화자 사냥꾼 게르트 · **대화 끝**

> 「죽지 마. 묻어 줄 팔이 하나밖에 없어.」 말을 마치기가 무섭게 게르트는 다시 활줄을 입에 뭅니다.

도착 효과: 깃발 켬: [`nh_gert_met`](../10_World_State_and_Flags/flags_klmn.md#nh_gert_met)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | again「다녀올게요.」 | 깃발 켬: [`nh_gert_met`](../10_World_State_and_Flags/flags_klmn.md#nh_gert_met) |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 오르소 케인 | `nh_wyvern_left` | 미안하면 미안하다고 하면 되는데, 저 사람은 활을 내려놓네. | `data/dialogues/nh_gert.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_egg_known`](../10_World_State_and_Flags/flags_klmn.md#nh_egg_known) | 대화 [nh_wyvern/greet](../04_Dialogue_Database/nh_wyvern.md#node-greet) 선택지 2 — 선택지 조건 |
| [`nh_bait_known`](../10_World_State_and_Flags/flags_klmn.md#nh_bait_known) | [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_bait_known` — 맵 변화: mark<br>퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작<br>퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 bait |
| [`nh_gert_paid`](../10_World_State_and_Flags/flags_klmn.md#nh_gert_paid) | 이 대화 안에서만 쓰임 |
| [`nh_gert_met`](../10_World_State_and_Flags/flags_klmn.md#nh_gert_met) | 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작 |

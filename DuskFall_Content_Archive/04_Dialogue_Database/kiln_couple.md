# kiln_couple — 숯쟁이 부부

| 항목 | 내용 |
|---|---|
| 화자 | 숯쟁이 부부 / The Charcoal Burners |
| 인물 | [숯쟁이 도반](../03_NPC_Database/ember_road__kiln_man.md), [숯쟁이 메라](../03_NPC_Database/ember_road__kiln_wife.md) |
| 상태 | **구현 완료** |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 14(조건 1, 판정 1) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 9/10 방문 |
| 원본 | `data/dialogues/kiln_couple.json` |
| 기획 메모(원본 note_ko) | 언덕길 숯쟁이 부부(기획서 7-1) — 재망토 다섯에게 물을 준 사람들. ember_warned(매복을 안다) · kiln_message(안부 → 매복 대화 선택지) · kiln_told_on(재망토에게 팔림) |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md)의 [숯쟁이 도반](../03_NPC_Database/ember_road__kiln_man.md)에게 말 걸기(칸 24,64) | 조건 없음(항상) | `data/maps/ember_road.json:602` |
| [언덕길](../02_World_and_Maps/ember_road.md)의 [숯쟁이 메라](../03_NPC_Database/ember_road__kiln_wife.md)에게 말 걸기(칸 22,65) | 조건 없음(항상) | `data/maps/ember_road.json:613` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ashcloak_truce` 그리고 `kiln_message` 그리고 꺼짐(`kiln_porridge`) | [after_truce](#node-after_truce) | `data/dialogues/kiln_couple.json:13` |
| 2 | `ashcloak_slain` | [after_slain](#node-after_slain) | `data/dialogues/kiln_couple.json:21` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/kiln_couple.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ashcloak_truce  그리고  kiln_message  그리고 …"| n7
  S -->|" ashcloak_slain "| n9
  n0["greet<br/>숯가마에서 연기가 가늘게 오르고, 그 앞…"]
  n1["hand<br/>남자가 껄껄 웃습니다. 웃는 입에 이가 …"]
  n2["bowls<br/>여자는 이미 깨끗한 사발을 앞치마로 닦고…<br/>⚑ember_warned"]
  n3["ahead<br/>두 사람이 서로 눈치를 봅니다. 남자는 …"]
  n4["why<br/>「걔들 활 드는 애가 물을 두 번 마시더…<br/>⚑kiln_message"]
  n5["rocks<br/>바위 이야기가 나오자 남자는 갑자기 전문…"]
  n6(["leave<br/>떠나는 당신 뒤에서 여자가 사발 헹구는 …"])
  class n6 fin
  n7["after_truce<br/>사발이 여덟 개로 늘었습니다. 여자가 그…"]
  n8(["eaten<br/>「짜죠? 걔가 울면서 먹어서 그래요.」<br/>⚑kiln_porridge<br/>＋gruel"])
  class n8 fin
  n9(["after_slain<br/>나와 있는 사발은 두 개뿐입니다. 나머지…"])
  class n9 fin
  n0 -->|"1. 손등을 보고도 주네요."| n1
  n0 -->|"2. 이 앞길은 어때요? 조심할 거라도…"| n3
  n0 -->|"3. 성공: 사발이 일곱 개예요. 두 분인데.  통찰 지혜 DC 12 "| n2
  n0 -.->|"3. 실패: 사발이 일곱 개예요. 두 분인데."| n1
  n0 -->|"4. (물을 마시고 일어난다)"| n6
  n1 -->|"1. …그럼 염치없이 한 잔만 더요."| n0
  n2 -->|"1. 우리한테 왜 알려 줘요? 그 애들…"| n4
  n2 -->|"2. 그 바위, 얼마나 단단해요?"| n5
  n3 -->|"1. 바위 위에 누가 있군요."| n2
  n3 -->|"2. 바위 조심. 알겠어요."| n0
  n4 -->|"1. 그 바위, 얼마나 단단해요?"| n5
  n4 -->|"2. 전할게요."| n6
  n5 -->|"🔒1. 그런 걸 왜 우리한테 알려 줘요?"| n4
  n5 -->|"2. 못 들은 걸로 할게요."| n6
  n7 -->|"1. (먹는다)"| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/kiln_couple.json:29` · 화자 숯쟁이 부부

> 숯가마에서 연기가 가늘게 오르고, 그 앞에 손끝이 까만 부부가 있습니다. 여자가 물 사발을 내밀다가 당신 손등을 보고 멈칫합니다. 그래도 사발은 거두지 않습니다. 「길이 멀죠. 앉아요. 재 묻어요, 거긴.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손등을 보고도 주네요. | — | → [hand](#node-hand) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `36` |
| 2 | 이 앞길은 어때요? 조심할 거라도 있어요? | — | → [ahead](#node-ahead) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `44` |
| 3 | 사발이 일곱 개예요. 두 분인데. | 🎲 통찰(지혜) DC 12 | 성공 → [bowls](#node-bowls)<br>실패 → [hand](#node-hand)<br>실패 대답: 여자가 사발을 얼른 포개어 등 뒤로 치웁니다. 남자는 못 들은 척 당신 손등만 보고 껄껄 웃습니다. 「[grin]사발이야 많으면 좋지. 그 손이 마음에 걸리오? 우리 손은 뭐 하얗소? 물은 색을 안 가려요.[/grin]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `51` |
| 4 | (물을 마시고 일어난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `64` |

### node hand

`data/dialogues/kiln_couple.json:73` · 화자 숯쟁이 부부

> 남자가 껄껄 웃습니다. 웃는 입에 이가 하나 비어 있습니다. 「[grin]우리 손은 뭐 하얗소? 물은 색을 안 가려요. 목이 마른가 안 마른가만 보지.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …그럼 염치없이 한 잔만 더요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `80` |

### node bowls

`data/dialogues/kiln_couple.json:90` · 화자 숯쟁이 부부

> 여자는 이미 깨끗한 사발을 앞치마로 닦고 또 닦습니다. 「[wary]…다섯이 자고 갔어요. 재 묻은 망토에. 예의 바른 애들이에요. 설거지도 하고.[/wary]」 그러고는 남편을 봅니다. 남편은 말리지 않습니다. 「[b]바위 위에 있어요. 양쪽에.[/b] 당신 같은 손을 기다려요.」

도착 효과: 깃발 켬: [`ember_warned`](../10_World_State_and_Flags/flags_def.md#ember_warned) / 경험치 +50(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우리한테 왜 알려 줘요? 그 애들도 손님인데. | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `107` |
| 2 | 그 바위, 얼마나 단단해요? | — | → [rocks](#node-rocks) | 구현 완료 — 엔진 실행 | `114` |

### node ahead

`data/dialogues/kiln_couple.json:123` · 화자 숯쟁이 부부

> 두 사람이 서로 눈치를 봅니다. 남자는 괜히 부지깽이로 재를 뒤적입니다. 「[wary]바위요. 바위가 많아요. 요즘은 바위를 잘 보고 다녀야 해요. 위쪽을.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 바위 위에 누가 있군요. | — | → [bowls](#node-bowls) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `130` |
| 2 | 바위 조심. 알겠어요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `137` |

### node why

`data/dialogues/kiln_couple.json:146` · 화자 숯쟁이 부부

> 「걔들 활 드는 애가 물을 두 번 마시더라고요. 한 번은 목말라서. [slow]한 번은 가기 싫어서.[/slow]」 여자가 다 닦은 사발을 엎어 놓습니다. 「안부 전해 줘요. 메라가 그랬다고. 죽 남았다고.」

도착 효과: 깃발 켬: [`kiln_message`](../10_World_State_and_Flags/flags_klmn.md#kiln_message)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 바위, 얼마나 단단해요? | — | → [rocks](#node-rocks) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `159` |
| 2 | 전할게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `166` |

### node rocks

`data/dialogues/kiln_couple.json:176` · 화자 숯쟁이 부부

> 바위 이야기가 나오자 남자는 갑자기 전문가 같은 얼굴이 됩니다. 「[proud]길 서쪽 것 말이오, [b]쐐기 하나[/b]로 버텨요. 내가 받쳐 놨으니 알지. 동쪽 것도. 우리 마차 지나갈 때 구를까 봐. …빼면 굴러요. [whisper]그 말은 내가 안 한 걸로 합시다.[/whisper][/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그런 걸 왜 우리한테 알려 줘요? | 꺼짐(`kiln_message`) | → [why](#node-why) | 구현 완료 — 엔진 실행 | `183` |
| 2 | 못 들은 걸로 할게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `193` |

### node leave

`data/dialogues/kiln_couple.json:203` · 화자 숯쟁이 부부 · **대화 끝**

> 떠나는 당신 뒤에서 여자가 사발 헹구는 소리가 들립니다. 두 사람이 사는 집인데, 일곱 개를 다 헹굽니다.

### node after_truce

`data/dialogues/kiln_couple.json:211` · 화자 숯쟁이 부부

> 사발이 여덟 개로 늘었습니다. 여자가 그중 하나를 채워 당신에게 줍니다. 「다 먹고 갔어요, 죽. 활 든 애가 세 그릇. 그 말 전한 사람도 먹으라고, 한 그릇 남겨 뒀어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (먹는다) | — | → [eaten](#node-eaten) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `218` |

### node eaten

`data/dialogues/kiln_couple.json:228` · 화자 숯쟁이 부부 · **대화 끝**

> 「[smile]짜죠? 걔가 울면서 먹어서 그래요.[/smile]」

도착 효과: 깃발 켬: [`kiln_porridge`](../10_World_State_and_Flags/flags_klmn.md#kiln_porridge) / 아이템 얻음: [묽은 죽](../07_Item_and_Equipment_Database/item_food.md#gruel) ×1

### node after_slain

`data/dialogues/kiln_couple.json:247` · 화자 숯쟁이 부부 · **대화 끝**

> 나와 있는 사발은 두 개뿐입니다. 나머지 다섯은 씻어서 엎어 놓았습니다. 여자가 당신 신발에 묻은 피를 보고 고개를 돌립니다. 그래도 물은 따라 줍니다. 「[sad]…마시고 가요.[/sad]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「(물을 마시고 일어난다)」 | 변화 없음 |
| [eaten](#node-eaten) | after_truce「(먹는다)」 | 깃발 켬: [`kiln_porridge`](../10_World_State_and_Flags/flags_klmn.md#kiln_porridge)<br>아이템 얻음: [묽은 죽](../07_Item_and_Equipment_Database/item_food.md#gruel) ×1 |
| [after_slain](#node-after_slain) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ember_warned`](../10_World_State_and_Flags/flags_def.md#ember_warned) | ⚠ 쓰는 곳 없음 |
| [`kiln_message`](../10_World_State_and_Flags/flags_klmn.md#kiln_message) | 대화 [ashcloak_ambush/greet](../04_Dialogue_Database/ashcloak_ambush.md#node-greet) 선택지 1 — 선택지 조건 |
| [`kiln_porridge`](../10_World_State_and_Flags/flags_klmn.md#kiln_porridge) | 이 대화 안에서만 쓰임 |

# calledan_inn_orel — 오렐 수사

| 항목 | 내용 |
|---|---|
| 화자 | 오렐 수사 / Brother Orel |
| 인물 | [오렐 수사](../03_NPC_Database/orel.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 13 · 선택지 18(조건 5, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 18/18 실행, 줄거리 시뮬레이션이 노드 4/13 방문 |
| 원본 | `data/dialogues/calledan_inn_orel.json` |
| 기획 메모(원본 note_ko) | [3-S02] 칼레단 여관 거점 — 오렐 수사(악 루트). 상점 shop_calledan, 들판 소식. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)에게 말 걸기(칸 13,112) | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`) | `data/maps/calledan.json:11` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_inn_orel.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「어서 오십시오. 저녁의 집은 누구도 서…"]
  n1(["shop<br/>「천천히 고르십시오. 저녁의 집은 누구도…<br/>상점"])
  class n1 fin
  n2(["revived<br/>「돌아오셨군요. 저녁이 함께하시기를. ……"])
  class n2 fin
  n3["still<br/>차를 따르던 오렐의 손이 멎습니다. 「고…"]
  n4["vartan<br/>「영주님께서는 영지 분들을 모시고 경계 …"]
  n5["gob<br/>「농가에서 버섯을 보내 주셨습니다. 정성…"]
  n6(["bye<br/>「저녁은 기다립니다. 저녁이 함께하시기를…"])
  class n6 fin
  n7["tl_ash<br/>오렐의 빗자루가 멎습니다. 「…벌레가 들…<br/>⚑tl_ash_said<br/>⚑orel_watching"]
  n8["letters<br/>오렐이 빗자루를 벽에 세우려고 합니다. …<br/>⚑orel_faced"]
  n9["turned<br/>오렐의 펜이 첫 글자에서 멈추고, 다시 …<br/>⚑orel_turned"]
  n10["meant<br/>「네. …지금도요. 그런데 요즘은 잠에서…<br/>⚑orel_turned<br/>＋supply_pack"]
  n11["quiet<br/>「…모르겠어요. 저는 진심으로 한 일이 …"]
  n12(["out<br/>오렐이 앞치마를 풀어 접습니다. 나가면서…<br/>⚑orel_sent_away"])
  class n12 fin
  n0 -->|"1. 물건 좀 볼게요."| n1
  n0 -->|"🔒2. (편지를 꺼내 놓는다) '친절한 …"| n8
  n0 -->|"🔒3. 고요골 소식은 들은 거 없어요?"| n3
  n0 -->|"🔒4. 바르탄 영지는요?"| n4
  n0 -->|"🔒5. 농가 고블린들은 잘 있어요?"| n5
  n0 -->|"6. (금화 200닢) 쓰러진 동료를 …"| n2
  n0 -->|"7. 가 볼게요."| n6
  n0 -->|"🔒8. 문지방에 재를 뿌려 뒀네요. 누가…"| n7
  n3 -->|"1. 잔이 넘쳐요, 오렐."| n0
  n4 -->|"1. 안 외운 말로 해도 돼요."| n0
  n5 -->|"1. 잘 먹었다고 하면 돼요."| n0
  n7 -->|"1. 내일 밤도 없을 거예요, 벌레는."| n0
  n8 -->|"1. 그럼 한 통만 더 써 줘요. '아…"| n9
  n8 -->|"2. 성공: 우리가 쉬기를 바랐죠. 진심으로.  통찰 지혜 DC 12 "| n10
  n8 -.->|"2. 실패: 우리가 쉬기를 바랐죠. 진심으로."| n11
  n8 -->|"3. 나가. 이 여관에서, 지금."| n12
  n9 -->|"1. 고마워요, 오렐."| n0
  n10 -->|"1. 이상하지 않아요."| n0
  n11 -->|"1. (더 묻지 않는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_inn_orel.json:9` · 화자 오렐 수사

> 「어서 오십시오. 저녁의 집은 누구도 서두르게 하지 않습니다. 침상은 데워 두었습니다.」 외워 둔 인사가 텅 빈 여관에 울립니다. 오렐도 그 소리를 들었는지 목소리를 낮춥니다. 「…왕의 손님들이 묵으실 거래서요. 여기선 침상이 식지를 않더라고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 물건 좀 볼게요. | — | → [shop](#node-shop) | 구현 완료 — 줄거리 시뮬레이션(black, dead, leave) · 엔진 실행 | `9` |
| 2 | (편지를 꺼내 놓는다) '친절한 분들입니다.' | `orel_letters_read` 그리고 꺼짐(`orel_faced`) | → [letters](#node-letters) | 구현 완료 — 엔진 실행 | `9` |
| 3 | 고요골 소식은 들은 거 없어요? | `tis_mother_exposed` | → [still](#node-still) | 구현 완료 — 엔진 실행 | `9` |
| 4 | 바르탄 영지는요? | `leonic_pact_broken` | → [vartan](#node-vartan) | 구현 완료 — 엔진 실행 | `9` |
| 5 | 농가 고블린들은 잘 있어요? | `goblins_resettled` | → [gob](#node-gob) | 구현 완료 — 줄거리 시뮬레이션(black, leave) · 엔진 실행 | `9` |
| 6 | (금화 200닢) 쓰러진 동료를 깨워 주세요. | 금화 200 필요 | → [revived](#node-revived)<br>쓰러진 동료를 되살림(캠프지기) | 구현 완료 — 엔진 실행 | `9` |
| 7 | 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `9` |
| 8 | 문지방에 재를 뿌려 뒀네요. 누가 밤에 나가는지 보려고. | ([직업: rogue] 또는 [배경: criminal] 또는 [숙련: perception]) 그리고 꺼짐(`tl_ash_said`) | → [tl_ash](#node-tl_ash) | 구현 완료 — 줄거리 시뮬레이션(black, dead, leave) · 엔진 실행 | `9` |

### node shop

`data/dialogues/calledan_inn_orel.json:10` · 화자 오렐 수사 · **대화 끝**

> 「천천히 고르십시오. 저녁의 집은 누구도 서두르게 하지 않습니다.」

도착 효과: 상점 열기: 느린 해 여관 물건

### node revived

`data/dialogues/calledan_inn_orel.json:11` · 화자 오렐 수사 · **대화 끝**

> 「[smile]돌아오셨군요. 저녁이 함께하시기를. …꼭대기에서도 이렇게 다시 뵈면 좋겠어요.[/smile]」

### node still

`data/dialogues/calledan_inn_orel.json:12` · 화자 오렐 수사

> 차를 따르던 오렐의 손이 멎습니다. 「[wary]고요골은 불탔습니다. 재망토의 소행입니다. 저녁의 집은 불을 내지 않습니다. [whisper]…그렇게 말씀드리라고 들었어요.[/whisper] 나오신 분이 몇 안 된다는 것도요.[/wary]」 그는 다시 차를 따르기 시작합니다. 하지만 잔은 아까부터 가득 차 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잔이 넘쳐요, 오렐. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node vartan

`data/dialogues/calledan_inn_orel.json:15` · 화자 오렐 수사

> 「영주님께서는 영지 분들을 모시고 경계 안으로 드셨습니다. 왕께 올릴 것이 있으시답니다.」 베개를 두드리던 손이 점점 느려집니다. 「[sad]…영지는 반쯤 저녁에 잠겼대요. 무엇을 올리시는지는, 외울 문장을 못 받았어요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 외운 말로 해도 돼요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `16` |

### node gob

`data/dialogues/calledan_inn_orel.json:18` · 화자 오렐 수사

> 「농가에서 버섯을 보내 주셨습니다. 정성에 감사드립니다.」 오렐이 바구니 밑에서 쪽지를 꺼내 읽어 줍니다. 「'할매가 그랬다, 먹고 이겨라.' …고블린 분들 인사에는 답하는 문구가 없어요. 뭐라고 하면 좋을까요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잘 먹었다고 하면 돼요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black, leave) · 엔진 실행 | `19` |

### node bye

`data/dialogues/calledan_inn_orel.json:21` · 화자 오렐 수사 · **대화 끝**

> 「저녁은 기다립니다. 저녁이 함께하시기를.」

### node tl_ash

`data/dialogues/calledan_inn_orel.json:22` · 화자 오렐 수사

> 오렐의 빗자루가 멎습니다. 「[wary]…벌레가 들어서요.[/wary]」 재를 쓸어 낼 것처럼 문지방으로 가더니, 막상 쓸지는 않습니다. 「[smile]원장님께는 벌레가 없다고 말씀드리겠습니다. [whisper]오늘 밤은요.[/whisper][/smile]」

도착 효과: 깃발 켬: [`tl_ash_said`](../10_World_State_and_Flags/flags_stuv.md#tl_ash_said) / 깃발 켬: [`orel_watching`](../10_World_State_and_Flags/flags_opqr.md#orel_watching)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내일 밤도 없을 거예요, 벌레는. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black, dead, leave) · 엔진 실행 | `23` |

### node letters

`data/dialogues/calledan_inn_orel.json:25` · 화자 오렐 수사

> 오렐이 빗자루를 벽에 세우려고 합니다. 빗자루는 두 번이나 넘어지고 세 번째에야 겨우 섭니다. 「[sad]…거짓말은 한 줄도 안 썼습니다. 그게 더 나쁘다는 건 요즘 알았어요. 원장님이 물으셔서 대답했어요. 저는, 묻는 말에 대답하는 사람이라서요.[/sad]」

도착 효과: 깃발 켬: [`orel_faced`](../10_World_State_and_Flags/flags_opqr.md#orel_faced)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 한 통만 더 써 줘요. '아무 데도 안 갔습니다.' | — | → [turned](#node-turned) | 구현 완료 — 엔진 실행 | `25` |
| 2 | 우리가 쉬기를 바랐죠. 진심으로. | 🎲 통찰(지혜) DC 12 | 성공 → [meant](#node-meant)<br>실패 → [quiet](#node-quiet) | 구현 완료 — 엔진 실행 | `25` |
| 3 | 나가. 이 여관에서, 지금. | — | → [out](#node-out) | 구현 완료 — 엔진 실행 | `25` |

### node turned

`data/dialogues/calledan_inn_orel.json:26` · 화자 오렐 수사

> 오렐의 펜이 첫 글자에서 멈추고, 다시 찍은 잉크도 쓰기 전에 말라 버립니다. 「[sad]…거짓말은 써 본 적이 없어서요. 글씨가 예쁘게 안 나오네요.[/sad]」 그래도 그는 끝까지 쓰고 봉투를 봉합니다. 「원장님은 아실 거예요. 그래도 보낼게요.」

도착 효과: 깃발 켬: [`orel_turned`](../10_World_State_and_Flags/flags_opqr.md#orel_turned) / 경험치 +100(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워요, 오렐. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `26` |

### node meant

`data/dialogues/calledan_inn_orel.json:27` · 화자 오렐 수사

> 「[sad]네. …지금도요. 그런데 요즘은 잠에서 깨는 소리가 들렸으면 좋겠어요. 코 고는 소리도요. 이상하죠.[/sad]」 빈 침상들을 바라보던 오렐이 당신에게 열쇠 하나를 내밉니다. 「창고예요. 필요한 만큼 가져가세요. [whisper]이건 편지에 안 써요.[/whisper]」

도착 효과: 깃발 켬: [`orel_turned`](../10_World_State_and_Flags/flags_opqr.md#orel_turned) / 아이템 얻음: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×2 / 경험치 +100(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이상하지 않아요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `27` |

### node quiet

`data/dialogues/calledan_inn_orel.json:28` · 화자 오렐 수사

> 「[sad]…모르겠어요. 저는 진심으로 한 일이 제일 많이 틀려서요. 문구는 틀린 적이 없는데.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (더 묻지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `28` |

### node out

`data/dialogues/calledan_inn_orel.json:29` · 화자 오렐 수사 · **대화 끝**

> 오렐이 앞치마를 풀어 접습니다. 나가면서 문지방에 뿌려 둔 재를 밟는 바람에, 거기 자기 발자국이 남습니다. 오렐은 그 발자국을 가만히 내려다봅니다. 「…침상은 데워 두었습니다. 저녁은 기다립니다. [fade]저녁이…[/fade]」 외운 문구가 거기서 끊깁니다.

도착 효과: 깃발 켬: [`orel_sent_away`](../10_World_State_and_Flags/flags_opqr.md#orel_sent_away)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [shop](#node-shop) | greet「물건 좀 볼게요.」 | 상점 열기: 느린 해 여관 물건 |
| [revived](#node-revived) | greet「(금화 200닢) 쓰러진 동료를 깨워 주세요.」 | 변화 없음 |
| [bye](#node-bye) | greet「가 볼게요.」 | 변화 없음 |
| [out](#node-out) | greet「(편지를 꺼내 놓는다) '친절한 분들입니다.'」 → letters「나가. 이 여관에서, 지금.」 | 깃발 켬: [`orel_sent_away`](../10_World_State_and_Flags/flags_opqr.md#orel_sent_away) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tl_ash_said`](../10_World_State_and_Flags/flags_stuv.md#tl_ash_said) | 이 대화 안에서만 쓰임 |
| [`orel_watching`](../10_World_State_and_Flags/flags_opqr.md#orel_watching) | ⚠ 쓰는 곳 없음 |
| [`orel_faced`](../10_World_State_and_Flags/flags_opqr.md#orel_faced) | 이 대화 안에서만 쓰임 |
| [`orel_turned`](../10_World_State_and_Flags/flags_opqr.md#orel_turned) | 에필로그 `byroads/orel_beds` — 에필로그 장면 |
| [`orel_sent_away`](../10_World_State_and_Flags/flags_opqr.md#orel_sent_away) | 동료끼리의 말 `banter_orel_ash` — 동료끼리의 말 |

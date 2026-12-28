# db_oda — 촌장 오다 벨름

| 항목 | 내용 |
|---|---|
| 화자 | 촌장 오다 벨름 / Oda Belm, the Elder |
| 인물 | [촌장 오다 벨름](../03_NPC_Database/oda_belm.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | indifferent |
| 규모 | 노드 13 · 선택지 28(조건 6, 판정 2) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 28/28 실행, 줄거리 시뮬레이션이 노드 6/13 방문 |
| 원본 | `data/dialogues/db_oda.json` |
| 기획 메모(원본 note_ko) | 종골 촌장. 수문을 닫은 사람 — 셋 중 하나(자백·폭로·덮음). 표정이 아니라 손으로 드러난다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)에게 말 걸기(칸 31,19) | 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`) | `data/maps/drowned_bells.json:49` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `db_hagen_done` | [quiet](#node-quiet) | `data/dialogues/db_oda.json:8` |
| 2 | `db_met_oda` | [again](#node-again) | `data/dialogues/db_oda.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/db_oda.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" db_hagen_done "| n10
  S -->|" db_met_oda "| n1
  n0["greet<br/>「손님이군요. 종소리 때문이겠죠. 십오 …"]
  n1["again<br/>오다가 물을 바라보고 서 있습니다. 당신…"]
  n2["ask<br/>「둑마루에 감개가 있는데 손잡이가 없어요…"]
  n3["thief<br/>오다가 두 손을 소매에 넣습니다. 「바엘…"]
  n4["hands<br/>말하는 동안 오다의 오른손이 허공을 쥡니…"]
  n5["truth<br/>읽을 것은 한 줄뿐인데, 오다의 눈이 종…"]
  n6["confess<br/>오다가 벽의 공고문을 떼어, 뒤집어 놓고…"]
  n7["refuse<br/>오다가 고개를 젓습니다. 「내 입으로요.…"]
  n8["expose<br/>사람들이 물가에 모입니다. 장부 한 줄을…"]
  n9["cover<br/>「…고맙다고는 안 할게요.」 오다가 신발…"]
  n10["quiet<br/>종이 멎은 뒤로 오다는 둑에 올라가지 않…"]
  n11(["bye<br/>오다는 다시 물 쪽으로 돌아섭니다. 소리…<br/>⚑db_met_oda"])
  class n11 fin
  n12["tl_hero<br/>당신의 말에 오다의 손이 멎습니다. 「……<br/>⚑tl_hero_said"]
  n0 -->|"1. 그럼 종부터 멈춰야겠네요."| n2
  n0 -->|"2. 그 도둑, 누구였는데요?"| n3
  n0 -->|"3. 성공: (오다의 손을 본다)  통찰 지혜 DC 13 "| n4
  n0 -.->|"3. 실패: (오다의 손을 본다)"| n3
  n0 -->|"🔒4. (적힌 글을 내민다) 이 글씨, …"| n5
  n0 -->|"5. 나중에 다시 올게요."| n11
  n0 -->|"🔒6. 저도 마을에서 고맙다는 말깨나 들…"| n12
  n1 -->|"1. 도둑 얘기, 다시 해 주세요. 이…"| n3
  n1 -->|"🔒2. 이것 좀 보세요. 아는 글씨죠?"| n5
  n1 -->|"🔒3. 수문은 어떻게 열어요?"| n2
  n1 -->|"4. 다녀올게요."| n11
  n2 -->|"1. 손잡이부터 찾아올게요."| n11
  n3 -->|"1. 그럼 라스코 둔의 아버지네요."| n2
  n3 -->|"2. 알겠어요. 가 볼게요."| n11
  n4 -->|"1. 그 손, 뭘 돌리던 손이에요?"| n3
  n5 -->|"1. 성공: 마을 사람들한테 직접 말하세요. …  설득 매력 DC 13 "| n6
  n5 -.->|"1. 실패: 마을 사람들한테 직접 말하세요. …"| n7
  n5 -->|"2. 당신이 정할 일이 아니에요. 내가…"| n8
  n5 -->|"3. 덮어 두죠. 마을이 겨우 서 있잖…"| n9
  n5 -->|"4. …생각할 시간이 필요해요. 다시 …"| n11
  n5 -->|"🔒5. 여기서는 거짓말이 안 나와요. 그…"| n6
  n7 -->|"1. 그럼 내가 할게요. 지금 바로."| n8
  n7 -->|"2. …알겠어요. 저도 못 본 걸로 하…"| n9
  n7 -->|"3. (지금은 물러난다)"| n11
  n10 -->|"🔒1. 조용해졌으니 물을게요. 이 글씨,…"| n5
  n12 -->|"1. (다시 움직이기 시작한 손을 본다…"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/db_oda.json:11` · 화자 촌장 오다 벨름

> 「손님이군요. 종소리 때문이겠죠. 십오 년 전 도둑이 수문을 망가뜨려 아랫마을이 잠겼습니다. 쉰둘을 잃었습니다.」 그런데 이 말, 벽에 붙은 공고문과 토씨까지 똑같습니다. 「[tired]…[whisper]요즘은 그 사람들이 걸어 나와요.[/whisper][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 종부터 멈춰야겠네요. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 그 도둑, 누구였는데요? | — | → [thief](#node-thief) | 구현 완료 — 엔진 실행 | `13` |
| 3 | (오다의 손을 본다) | 🎲 통찰(지혜) DC 13 | 성공 → [hands](#node-hands)<br>실패 → [thief](#node-thief)<br>실패 대답: 당신의 눈길을 느꼈는지, 오다가 두 손을 소매 속에 넣어 버립니다. 이제 손은 보이지 않습니다. 「도둑이 궁금하신가 보죠. 바엘 둔. 물가에서 고철을 줍던 사내였습니다. 마을에서 내쫓았습니다. 겨울을 못 넘겼다고 들었습니다.」 막히는 데 하나 없이 술술 나옵니다. | 구현 완료 — 엔진 실행 | `14` |
| 4 | (적힌 글을 내민다) 이 글씨, 누구 건지 아시죠? | (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`) | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `15` |
| 5 | 나중에 다시 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `16` |
| 6 | 저도 마을에서 고맙다는 말깨나 들어 봤어요. 듣기 싫은 것도 있었고요. | ([배경: village_champion] 또는 [배경: haunted] 또는 [직업: bard]) 그리고 꺼짐(`tl_hero_said`) | → [tl_hero](#node-tl_hero) | 구현 완료 — 엔진 실행 | `17` |

### node again

`data/dialogues/db_oda.json:19` · 화자 촌장 오다 벨름

> 오다가 물을 바라보고 서 있습니다. 당신이 온 것을 알면서도 돌아보지 않습니다. 「[tired]아직 울려요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 도둑 얘기, 다시 해 주세요. 이름부터요. | — | → [thief](#node-thief) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 이것 좀 보세요. 아는 글씨죠? | (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`) | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `21` |
| 3 | 수문은 어떻게 열어요? | 꺼짐(`db_lower_dry`) | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `22` |
| 4 | 다녀올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `23` |

### node ask

`data/dialogues/db_oda.json:25` · 화자 촌장 오다 벨름

> 「둑마루에 감개가 있는데 [b]손잡이[/b]가 없어요. 인양꾼들이 훔쳐 갔죠. 남쪽 물가의 라스코 둔. 물을 빼면 아랫마을이 나오고, 종은 그 밑 구덩이에 있어요. 하겐이 부은 종이에요.」 그 이름을 말하고 나서 오다는 잠깐 말을 잇지 못합니다. 「하겐을 보거든… [fade]아니, 됐어요.[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손잡이부터 찾아올게요. | — | → [bye](#node-bye)<br>깃발 켬: [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) / 깃발 켬: [`db_salvage_known`](../10_World_State_and_Flags/flags_def.md#db_salvage_known) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `26` |

### node thief

`data/dialogues/db_oda.json:28` · 화자 촌장 오다 벨름

> 오다가 두 손을 소매에 넣습니다. 「바엘 둔. 물가에서 고철을 줍던 사내였습니다. 마을에서 내쫓았습니다. 겨울을 못 넘겼다고 들었습니다.」 말에 막히는 데가 없습니다. 숨 쉬는 자리까지 정해져 있는 걸 보면, 분명 여러 번 외운 말일 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 라스코 둔의 아버지네요. | — | → [ask](#node-ask)<br>깃발 켬: [`db_salvage_known`](../10_World_State_and_Flags/flags_def.md#db_salvage_known) | 구현 완료 — 엔진 실행 | `29` |
| 2 | 알겠어요. 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `30` |

### node hands

`data/dialogues/db_oda.json:32` · 화자 촌장 오다 벨름

> 말하는 동안 오다의 오른손이 [b]허공[/b]을 쥡니다. 반 바퀴 돌리고, 놓았다가, 다시 쥡니다. 가만히 보니 수문 이야기가 나올 때마다 그럽니다. 오다는 물만 보고 있어서, 제 손이 그러는 줄도 모르는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 손, 뭘 돌리던 손이에요? | — | → [thief](#node-thief)<br>깃발 켬: [`db_oda_suspect`](../10_World_State_and_Flags/flags_def.md#db_oda_suspect)<br>대답(도착 글 대신): 허공을 돌리던 손이 뚝 멈춥니다. 오다는 그제야 제 손을 내려다보고는, 얼른 소매 속에 넣습니다. 「[wary]…버릇이에요. 도둑 얘기를 마저 해야죠. 바엘 둔. 물가에서 고철을 줍던 사내였습니다. 마을에서 내쫓았습니다. 겨울을 못 넘겼다고 들었습니다.[/wary]」 당신이 물은 것은 손인데, 돌아온 것은 외운 말입니다. | 구현 완료 — 엔진 실행 | `33` |

### node truth

`data/dialogues/db_oda.json:35` · 화자 촌장 오다 벨름

> 읽을 것은 한 줄뿐인데, 오다의 눈이 종이를 떠나지 않습니다. 종이를 쥔 손이 떨립니다. 「[sad]…종소리가 둑까지 왔어요. 계단에 선 아이들이 느려졌고요. 하겐이 못 멈추면 다음은 여기 백서른 명이었어요. 물이 닿으면 멎을 줄 알았어요. [slow]멎더군요.[/slow] [tremble]쉰둘이 아직 아래 있는데.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 마을 사람들한테 직접 말하세요. 당신 입으로요. | 🎲 설득(매력) DC 13 | 성공 → [confess](#node-confess)<br>실패 → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `36` |
| 2 | 당신이 정할 일이 아니에요. 내가 말할게요. 오늘, 다 모아 놓고. | — | → [expose](#node-expose) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `37` |
| 3 | 덮어 두죠. 마을이 겨우 서 있잖아요. | — | → [cover](#node-cover) | 구현 완료 — 엔진 실행 | `38` |
| 4 | …생각할 시간이 필요해요. 다시 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `39` |
| 5 | 여기서는 거짓말이 안 나와요. 그러니까 이 자리에서, 다들 듣는 데서 말해요. | `truth` | → [confess](#node-confess) | 구현 완료 — 엔진 실행 | `40` |

### node confess

`data/dialogues/db_oda.json:42` · 화자 촌장 오다 벨름

> 오다가 벽의 공고문을 떼어, 뒤집어 놓고 씁니다. '바엘 둔은 아무것도 훔치지 않았다.' '수문은 내가 닫았다.' 등 뒤에서 누군가의 울음이 터집니다. 마을 사람: 「네 손을 잡고 울었어! [shout]시발, 해마다 그 손을 잡고![/shout]」 돌 하나가 벽을 치고, 다음 돌은 오다의 이마를 칩니다. 오다는 피를 닦지 않습니다. 누가 주저앉아 악을 쓰는데, 이번에는 수가 아니라 [b]이름[/b]을 부릅니다. 또 다른 누가 등불을 들고 와서, 오다가 쓴 글씨를 비춰 줍니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하겐한테도 전할게요. | — | 깃발 켬: [`db_oda_done`](../10_World_State_and_Flags/flags_def.md#db_oda_done) / 깃발 켬: [`db_oda_confessed`](../10_World_State_and_Flags/flags_def.md#db_oda_confessed) / 경험치 +60(맵별 배율 적용) / 아이템 얻음: [둑지기 장화](../07_Item_and_Equipment_Database/magic_accessories.md#dam_keepers_boots) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `43` |

### node refuse

`data/dialogues/db_oda.json:45` · 화자 촌장 오다 벨름

> 오다가 고개를 젓습니다. 「내 입으로요. 그럼 저 백서른 명은 십오 년 동안 뭘 믿고 산 게 돼요? …말할 거면 당신들이 해요. [tremble]나는 저 얼굴들을 보고는 못 해요.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 내가 할게요. 지금 바로. | — | → [expose](#node-expose) | 구현 완료 — 엔진 실행 | `45` |
| 2 | …알겠어요. 저도 못 본 걸로 하죠. | — | → [cover](#node-cover) | 구현 완료 — 엔진 실행 | `45` |
| 3 | (지금은 물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `45` |

### node expose

`data/dialogues/db_oda.json:46` · 화자 촌장 오다 벨름

> 사람들이 물가에 모입니다. 장부 한 줄을 다 읽는 데는 숨 한 번이면 충분합니다. 신발 한 짝이 날아옵니다. 마을 사람: 「네가 닫았어? 네가? [shout]대답을 해, 이 개자식아![/shout]」 오다는 변명하지 않습니다. 집에 들어가 등불을 끄고, 작은 보퉁이 하나만 들고 나옵니다. 사람들이 갈라져 길을 내주지만, 울음소리는 큰길까지 오다를 따라갑니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (떠나는 뒷모습을 본다) | — | 깃발 켬: [`db_oda_done`](../10_World_State_and_Flags/flags_def.md#db_oda_done) / 깃발 켬: [`db_oda_exposed`](../10_World_State_and_Flags/flags_def.md#db_oda_exposed) / 깃발 켬: [`db_oda_left`](../10_World_State_and_Flags/flags_def.md#db_oda_left) / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `47` |

### node cover

`data/dialogues/db_oda.json:49` · 화자 촌장 오다 벨름

> 「…고맙다고는 안 할게요.」 오다가 신발장에서 장화 한 켤레와 돈주머니를 꺼내 당신 앞에 놓습니다. 「[sad]둑지기가 신던 거예요. …[slow]내가 신던 거요.[/slow][/sad]」 그날 밤에도 마을 사람들은 여느 때처럼 쉰둘을 셉니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) | — | 깃발 켬: [`db_oda_done`](../10_World_State_and_Flags/flags_def.md#db_oda_done) / 깃발 켬: [`db_oda_covered`](../10_World_State_and_Flags/flags_def.md#db_oda_covered) / 아이템 얻음: [둑지기 장화](../07_Item_and_Equipment_Database/magic_accessories.md#dam_keepers_boots) ×1 / 금화 +90 / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `50` |

### node quiet

`data/dialogues/db_oda.json:52` · 화자 촌장 오다 벨름

> 종이 멎은 뒤로 오다는 둑에 올라가지 않습니다. 「[tired]조용하네요. 종이 울 때는 [slow]그 소리만 들으면 됐는데.[/slow][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조용해졌으니 물을게요. 이 글씨, 아시죠? | (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`) | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `53` |
| 2 | (말없이 곁에 서 있는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `54` |

### node bye

`data/dialogues/db_oda.json:56` · 화자 촌장 오다 벨름 · **대화 끝**

> 오다는 다시 물 쪽으로 돌아섭니다. 소리는 나지 않지만 입술이 움직입니다. 수를 세고 있는 것 같습니다.

도착 효과: 깃발 켬: [`db_met_oda`](../10_World_State_and_Flags/flags_def.md#db_met_oda)

### node tl_hero

`data/dialogues/db_oda.json:57` · 화자 촌장 오다 벨름

> 당신의 말에 오다의 손이 멎습니다. 「[sad]…네. 해마다 그날이면 문 앞에 빵을 두고 가요. 덕분에 살았다고. [tremble]한 번도 못 먹었어요.[/tremble] 새들이 먹었지.[/sad]」

도착 효과: 깃발 켬: [`tl_hero_said`](../10_World_State_and_Flags/flags_stuv.md#tl_hero_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다시 움직이기 시작한 손을 본다) | — | → [hands](#node-hands) | 구현 완료 — 엔진 실행 | `58` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | again「다녀올게요.」 | 깃발 켬: [`db_met_oda`](../10_World_State_and_Flags/flags_def.md#db_met_oda) |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 레오닉 바르탄 | `db_oda_done` | 마을을 살리려고 마을을 묻으셨군요. …저희 집 서고에도, 모두가 있는 줄 알면서 펴 보지 않는 장부가 한 권쯤 있을 겁니다. | `data/dialogues/db_oda.json:9` |
| 티스 마르로우 | `db_oda_covered` | 거짓말치고는 착한 거짓말이네. 그래서 아무도 환불하러 안 와. | `data/dialogues/db_oda.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) | 대화 [db_pim/greet2](../04_Dialogue_Database/db_pim.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_bell_heard` — 맵 변화: mark<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 heard |
| [`db_salvage_known`](../10_World_State_and_Flags/flags_def.md#db_salvage_known) | [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_salvage_known` — 맵 변화: mark<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작 |
| [`db_oda_suspect`](../10_World_State_and_Flags/flags_def.md#db_oda_suspect) | 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작<br>퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 hands |
| [`db_oda_done`](../10_World_State_and_Flags/flags_def.md#db_oda_done) | 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작 |
| [`db_oda_confessed`](../10_World_State_and_Flags/flags_def.md#db_oda_confessed) | 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 confessed (완료)<br>사건 장부 `d_db_oda_confessed` — 사건 장부 |
| [`db_oda_exposed`](../10_World_State_and_Flags/flags_def.md#db_oda_exposed) | 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(c)<br>퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 exposed (완료)<br>사건 장부 `d_db_oda_exposed` — 사건 장부 |
| [`db_oda_left`](../10_World_State_and_Flags/flags_def.md#db_oda_left) | [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`db_oda_covered`](../10_World_State_and_Flags/flags_def.md#db_oda_covered) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) — 인물·적 등장 조건<br>퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 covered (완료)<br>사건 장부 `d_db_oda_covered` — 사건 장부 |
| [`db_met_oda`](../10_World_State_and_Flags/flags_def.md#db_met_oda) | 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작 |
| [`tl_hero_said`](../10_World_State_and_Flags/flags_stuv.md#tl_hero_said) | 이 대화 안에서만 쓰임 |

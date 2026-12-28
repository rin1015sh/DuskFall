# lm_bern — 체질꾼 베른

| 항목 | 내용 |
|---|---|
| 화자 | 체질꾼 베른 / Bern the Sifter |
| 인물 | [체질꾼 베른](../03_NPC_Database/bern_sifter.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 15(조건 4, 판정 3) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 2/10 방문 |
| 원본 | `data/dialogues/lm_bern.json` |
| 기획 메모(원본 note_ko) | 9 모래의 출처. 깎은 사람. 문을 열어 주고(lm_sift_known), 설득하면 장종 때 증인이 된다. 장터가 풀려나면 장갑. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [체질꾼 베른](../03_NPC_Database/bern_sifter.md)에게 말 걸기(칸 67,59) | 꺼짐(`dead_bern_sifter`) | `data/maps/lent_market.json:316` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_gloves_given` | [done](#node-done) | `data/dialogues/lm_bern.json:8` |
| 2 | `lm_market_freed` | [gloves](#node-gloves) | `data/dialogues/lm_bern.json:8` |
| 3 | `lm_share` | [signed](#node-signed) | `data/dialogues/lm_bern.json:8` |
| 4 | `lm_bern_told` | [again](#node-again) | `data/dialogues/lm_bern.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_bern.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_gloves_given "| n8
  S -->|" lm_market_freed "| n7
  S -->|" lm_share "| n6
  S -->|" lm_bern_told "| n5
  n0["greet<br/>베른이 야적장 상자에 앉아 있습니다. 장…"]
  n1["shut<br/>베른이 두 손을 얼른 겨드랑이에 넣어 감…"]
  n2["told<br/>베른은 대답을 미루다가, 제 장갑을 내려…<br/>⚑lm_bern_told<br/>⚑lm_sift_known"]
  n3["witness<br/>베른이 장갑 낀 손을 내려다봅니다. 「벗…"]
  n4["afraid<br/>「사람들이 제 손을 보면… 아니. 못 합…"]
  n5["again<br/>베른은 말하면서도 야적장 쪽으로는 눈을 …"]
  n6["signed<br/>베른이 당신 목에 걸린 인장을 알아봅니다…"]
  n7["gloves<br/>베른이 오늘은 맨손입니다. 손금마다 호박…"]
  n8["done<br/>베른은 밀밭에서 막 돌아왔습니다. 소매에…"]
  n9(["bye<br/>베른은 두 손이 서로 닿지 않게 벌린 채…"])
  class n9 fin
  n0 -->|"🔒1. (손톱을 보인다) 이런 걸 옮기시…"| n2
  n0 -->|"🔒2. 체질장에 다녀왔어요. 상을 봤고요…"| n2
  n0 -->|"3. 성공: 손을 왜 그렇게 두세요?  통찰 지혜 DC 14 "| n2
  n0 -.->|"3. 실패: 손을 왜 그렇게 두세요?"| n1
  n0 -->|"4. 방해했네요."| n9
  n1 -->|"1. (물러난다)"| n9
  n2 -->|"1. 성공: 장마당에서 직접 말해 줘요.  설득 매력 DC 13 "| n3
  n2 -.->|"1. 실패: 장마당에서 직접 말해 줘요."| n4
  n2 -->|"2. 알았어요. 저희가 내려가 볼게요."| n9
  n2 -->|"🔒3. 베른, 혼자 말하라는 게 아니에요…"| n3
  n4 -->|"1. 문은 열어 줬잖아요. 됐어요."| n9
  n5 -->|"🔒1. 성공: 장마당에서 말해 줘요. 아직 안 …  설득 매력 DC 13 "| n3
  n5 -.->|"🔒1. 실패: 장마당에서 말해 줘요. 아직 안 …"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_bern.json:11` · 화자 체질꾼 베른

> 베른이 야적장 상자에 앉아 있습니다. 장갑 낀 두 손을 무릎에 올려놓았는데, 서로 닿지 않게 하려는 듯 멀찍이 벌려 두었습니다. 「[wary]창고 일꾼입니다. 별것 안 옮겨요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손톱을 보인다) 이런 걸 옮기시죠. | `lm_nail` | → [told](#node-told) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 체질장에 다녀왔어요. 상을 봤고요. | `lm_sift_seen` | → [told](#node-told)<br>대답(도착 글 대신): 상을 봤다는 말에 베른의 어깨가 내려앉습니다. 「[sad]…보셨군요. 지난달에는 아는 손이 올라왔어요. 우리 동네 우편 마차 몰던 이. 손등에 덴 자국이 있어서 알았습니다. 상에 올라온 걸 보고도 줄을 들었어요. [slow]왼손부터 하는 게 규칙이라, 오른손은 아직 있습니다.[/slow][/sad]」 베른이 허리춤에서 열쇠를 꺼냅니다. 「[sad]문은 열어 두겠습니다. 누구든 데려가서 보여 주세요. 저는 못 내려가요.[/sad]」 | 구현 완료 — 엔진 실행 | `11` |
| 3 | 손을 왜 그렇게 두세요? | 🎲 통찰(지혜) DC 14 | 성공 → [told](#node-told)<br>실패 → [shut](#node-shut) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 방해했네요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node shut

`data/dialogues/lm_bern.json:12` · 화자 체질꾼 베른

> 베른이 두 손을 얼른 겨드랑이에 넣어 감춥니다. 거친 손을 부끄러워하는 것치고는 너무 서두르는 것 같습니다. 「[wary]거칠어서요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `12` |

### node told

`data/dialogues/lm_bern.json:13` · 화자 체질꾼 베른

> 베른은 대답을 미루다가, 제 장갑을 내려다보며 입을 엽니다. 「[sad]…지난달에 아는 손이 올라왔어요. 우리 동네 우편 마차 몰던 이. 손등에 덴 자국이 있어서 알았습니다. 상에 올라온 걸 보고도 줄을 들었어요. [slow]왼손부터 하는 게 규칙이라, 오른손은 아직 있습니다.[/slow][/sad]」 베른이 허리춤에서 열쇠를 꺼냅니다. 「[sad]문은 열어 두겠습니다. 가서 보세요. 저는 못 내려가요.[/sad]」

도착 효과: 깃발 켬: [`lm_bern_told`](../10_World_State_and_Flags/flags_klmn.md#lm_bern_told) / 깃발 켬: [`lm_sift_known`](../10_World_State_and_Flags/flags_klmn.md#lm_sift_known)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 장마당에서 직접 말해 줘요. | 🎲 설득(매력) DC 13 | 성공 → [witness](#node-witness)<br>실패 → [afraid](#node-afraid) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 알았어요. 저희가 내려가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 베른, 혼자 말하라는 게 아니에요. 내가 옆에 서 있을게요. | `charmed` | → [witness](#node-witness) | 구현 완료 — 엔진 실행 | `13` |

### node witness

`data/dialogues/lm_bern.json:14` · 화자 체질꾼 베른

> 베른이 장갑 낀 손을 내려다봅니다. 「[sad]벗어야겠지요. 보여 주려면.[/sad]」 장갑 손가락 끝을 하나씩 당겨 보더니, 마음을 정했는지 고개를 끄덕입니다. 「[stern]종을 치세요. [drop]가겠습니다.[/drop][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워요. | — | 깃발 켬: [`lm_bern_witness`](../10_World_State_and_Flags/flags_klmn.md#lm_bern_witness) / 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node afraid

`data/dialogues/lm_bern.json:15` · 화자 체질꾼 베른

> 「사람들이 제 손을 보면… [tremble]아니. 못 합니다.[/tremble] 문은 열어 뒀어요. 그건 할 수 있었습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 문은 열어 줬잖아요. 됐어요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `15` |

### node again

`data/dialogues/lm_bern.json:16` · 화자 체질꾼 베른

> 베른은 말하면서도 야적장 쪽으로는 눈을 돌리지 않습니다. 「[sad]문은 열려 있습니다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 장마당에서 말해 줘요. 아직 안 늦었어요. | 꺼짐(`lm_bern_witness`) 그리고 꺼짐(`lm_share`)<br>🎲 설득(매력) DC 13 | 성공 → [witness](#node-witness)<br>실패 → [afraid](#node-afraid)<br>실패 대답: 베른은 장마당 쪽을 한 번 보고는 두 손을 등 뒤로 감춥니다. 「늦지 않은 건 압니다. 그런데 거기 그 사람들 식구가 있어요. [tremble]그 얼굴을 보고는 말 못 합니다.[/tremble] 문은 열어 뒀어요. 저는 거기까지입니다.」 | 구현 완료 — 엔진 실행 | `16` |
| 2 | (혼자 있게 둔다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node signed

`data/dialogues/lm_bern.json:17` · 화자 체질꾼 베른

> 베른이 당신 목에 걸린 인장을 알아봅니다. 「[tired]…그렇군요.[/tired]」 더 묻지 않고 장갑을 도로 낍니다. 「[tired]내일도 내려가야겠네요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `17` |

### node gloves

`data/dialogues/lm_bern.json:18` · 화자 체질꾼 베른

> 베른이 오늘은 맨손입니다. 손금마다 호박빛 가루가 박혀 있는데, 씻는다고 빠질 것 같지 않습니다. 벗어 둔 장갑은 깨끗이 빨아 놓았습니다. 「이제 필요 없습니다. 저는 밀밭에 가 있으려고요. 세워 놓은 사람들 어깨에 먼지가 앉아서. 털어 줄 사람은 있어야지요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (장갑을 받는다) | — | 깃발 켬: [`lm_gloves_given`](../10_World_State_and_Flags/flags_klmn.md#lm_gloves_given) / 아이템 얻음: [체질꾼의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#sifters_gloves) ×1 / 경험치 +40(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `18` |

### node done

`data/dialogues/lm_bern.json:19` · 화자 체질꾼 베른

> 베른은 밀밭에서 막 돌아왔습니다. 소매에 먼지가 잔뜩 묻어 있습니다. 「다 털었습니다. 내일이면 또 앉겠지요. 그럼 내일 또 갑니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (베른의 소매를 털어 준다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `19` |

### node bye

`data/dialogues/lm_bern.json:20` · 화자 체질꾼 베른 · **대화 끝**

> 베른은 두 손이 서로 닿지 않게 벌린 채 그대로 앉아 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | greet「방해했네요.」 | 변화 없음 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 브루나 오스케 | `lm_gloves_given` | 저도 손을 씻고 또 씻던 때가 있어요. 안 지워져요. 다른 데 쓰는 수밖에 없어요. | `data/dialogues/lm_bern.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_bern_told`](../10_World_State_and_Flags/flags_klmn.md#lm_bern_told) | 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 선택지 3 — 선택지 조건<br>대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 — 선택지 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 bern |
| [`lm_sift_known`](../10_World_State_and_Flags/flags_klmn.md#lm_sift_known) | [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_sift_known` — 맵 변화: mark, unlock |
| [`lm_bern_witness`](../10_World_State_and_Flags/flags_klmn.md#lm_bern_witness) | 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1 — 선택지 조건<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 witness |
| [`lm_gloves_given`](../10_World_State_and_Flags/flags_klmn.md#lm_gloves_given) | 이 대화 안에서만 쓰임 |

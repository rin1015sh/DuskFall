# house_doubter — 의심하는 수련자 유트

| 항목 | 내용 |
|---|---|
| 화자 | 의심하는 수련자 유트 / Yut, a Doubting Novice |
| 인물 | [의심하는 수련자 유트](../03_NPC_Database/house_of_evening__novice_1.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | friendly |
| 규모 | 노드 9 · 선택지 7(조건 0, 판정 2) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 5/9 방문 |
| 원본 | `data/dialogues/house_doubter.json` |
| 기획 메모(원본 note_ko) | 저녁의 집 예배당 동쪽의 어린 수련자(기획서 7-1) — house_wardens_away(회랑 경비 둘이 자리를 비운다) · house_saw_rows |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [의심하는 수련자 유트](../03_NPC_Database/house_of_evening__novice_1.md)에게 말 걸기(칸 91,70) | 조건 없음(항상) | `data/maps/house_of_evening.json:603` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `house_kept_freed` | [freed](#node-freed) | `data/dialogues/house_doubter.json:13` |
| 2 | `house_wardens_away` | [after](#node-after) | `data/dialogues/house_doubter.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/house_doubter.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" house_kept_freed "| n8
  S -->|" house_wardens_away "| n7
  n0["greet<br/>어린 수련자가 등불 심지를 다듬고 있는데…"]
  n1["lamp<br/>유트가 비어 있는 종 고리를 올려다봅니다…"]
  n2["wrong<br/>유트는 회랑 쪽에 누가 없는지 살피고 목…<br/>⚑house_saw_rows"]
  n3(["helps<br/>유트가 가위를 내려놓습니다. 떨리던 손이…<br/>⚑house_wardens_away"])
  class n3 fin
  n4(["scared<br/>유트는 고개를 젓고 다시 심지를 집는데,…"])
  class n4 fin
  n5(["mistaken<br/>「…네. 등불이 어두웠으니까요.」 당신이…"])
  class n5 fin
  n6(["leave<br/>「저녁은… 기다립니다.」 이번에는 맞게 …"])
  class n6 fin
  n7(["after<br/>예배당에서 기도 소리가 끝도 없이 이어집…"])
  class n7 fin
  n8(["freed<br/>종이 걸려 있어야 할 자리에 양동이가 매…"])
  class n8 fin
  n0 -->|"1. 손을 떠네요. 무슨 일 있었어요?"| n2
  n0 -->|"2. 종이 있을 자리에 왜 등불이 있어…"| n1
  n0 -->|"3. (지나간다)"| n6
  n1 -->|"1. 나도 좋아해요."| n0
  n2 -->|"1. 성공: 봤다고 말한 사람은 당신 하나예요…  설득 매력 DC 13 "| n3
  n2 -.->|"1. 실패: 봤다고 말한 사람은 당신 하나예요…"| n4
  n2 -->|"2. 성공: 쉬게 한다는 말과 보내 준다는 말…  종교 지능 DC 12 "| n3
  n2 -.->|"2. 실패: 쉬게 한다는 말과 보내 준다는 말…"| n4
  n2 -->|"3. 등불 아래라 잘못 봤겠죠. 일이나…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/house_doubter.json:27` · 화자 의심하는 수련자 유트

> 어린 수련자가 등불 심지를 다듬고 있는데 가위가 자꾸 헛나갑니다. 「[surprise]저녁은 기다려요. …기다려요, 가 아니라 기다립니다, 인가. 죄송해요. 온 지 석 달이에요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손을 떠네요. 무슨 일 있었어요? | — | → [wrong](#node-wrong) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `34` |
| 2 | 종이 있을 자리에 왜 등불이 있어요? | — | → [lamp](#node-lamp) | 구현 완료 — 엔진 실행 | `41` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `48` |

### node lamp

`data/dialogues/house_doubter.json:57` · 화자 의심하는 수련자 유트

> 유트가 비어 있는 종 고리를 올려다봅니다. 「[sad]종은 끝날 때 치는 거라서요. 여긴 끝나는 게 없대요. …저는 종소리가 좋았는데.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나도 좋아해요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `64` |

### node wrong

`data/dialogues/house_doubter.json:74` · 화자 의심하는 수련자 유트

> 유트는 회랑 쪽에 누가 없는지 살피고 목소리를 죽입니다. 「[whisper]지난주에 아래층에 내려갔어요. 앞줄 분들 옷을 갈아입히라고.[/whisper] 소매에 팔을 넣는데… 팔이 소매보다 얇았어요. [tremble]팔 건너로 제 손이 보였어요.[/tremble]」 그러면서 그때 그 손을 펴 보입니다.

도착 효과: 깃발 켬: [`house_saw_rows`](../10_World_State_and_Flags/flags_ghij.md#house_saw_rows)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 봤다고 말한 사람은 당신 하나예요. 하나면 충분해요. | 🎲 설득(매력) DC 13 | 성공 → [helps](#node-helps)<br>실패 → [scared](#node-scared)<br>실패 대답: 유트가 놀라서 한 걸음 물러섭니다. 「하나요? 저 하나뿐이에요? …그럼 제가 잘못 본 거예요. 다른 분들은 몇 해를 계셨는데. 저는 석 달이고요. [tremble]다들 익숙해진대요.[/tremble]」 유트는 다시 심지를 집는데, 집자마자 또 놓칩니다. | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `87` |
| 2 | 쉬게 한다는 말과 보내 준다는 말은 달라요. 여긴 하나만 하네요. | 🎲 종교(지능) DC 12 | 성공 → [helps](#node-helps)<br>실패 → [scared](#node-scared)<br>실패 대답: 유트는 그 말을 입속으로 따라 해 보다가, 회랑 쪽을 보고 얼른 입을 다뭅니다. 「[fear]여기선 같은 말이라고 배웠어요. 다르면… 제가 갈아입혀 드린 분들은 뭐예요? 아니에요. 제가 석 달밖에 안 돼서 그래요. 다들 익숙해진대요.[/fear]」 유트는 다시 심지를 집는데, 집자마자 또 놓칩니다. | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `101` |
| 3 | 등불 아래라 잘못 봤겠죠. 일이나 해요. | — | → [mistaken](#node-mistaken) | 구현 완료 — 엔진 실행 | `115` |

### node helps

`data/dialogues/house_doubter.json:125` · 화자 의심하는 수련자 유트 · **대화 끝**

> 유트가 가위를 내려놓습니다. 떨리던 손이 이제는 떨리지 않습니다. 「[stern]…회랑 순찰, 제가 저녁 기도 시간이라고 할게요. 두 분 다 예배당에 앉으면 안 일어나실 거예요. 원래 기도가 길거든요.[/stern]」 그러고는 가려다가 당신을 돌아봅니다. 「[smile]저, 종 치는 사람이 되고 싶었어요.[/smile]」

도착 효과: 깃발 켬: [`house_wardens_away`](../10_World_State_and_Flags/flags_ghij.md#house_wardens_away) / 경험치 +150(맵별 배율 적용)

### node scared

`data/dialogues/house_doubter.json:143` · 화자 의심하는 수련자 유트 · **대화 끝**

> 유트는 고개를 젓고 다시 심지를 집는데, 집자마자 또 놓칩니다. 「[sad]그런 말씀 하시면… 아니에요. 제가 석 달밖에 안 돼서 그래요. 다들 익숙해진대요.[/sad]」

### node mistaken

`data/dialogues/house_doubter.json:151` · 화자 의심하는 수련자 유트 · **대화 끝**

> 「…네. 등불이 어두웠으니까요.」 당신이 돌아설 때까지도 유트는 제 손을 들여다보고 있습니다. 앞을 보고, 뒤집어서 뒤를 봅니다.

### node leave

`data/dialogues/house_doubter.json:159` · 화자 의심하는 수련자 유트 · **대화 끝**

> 「[sad]저녁은… 기다립니다.[/sad]」 이번에는 맞게 말했는데도 유트는 입술을 깨뭅니다.

### node after

`data/dialogues/house_doubter.json:167` · 화자 의심하는 수련자 유트 · **대화 끝**

> 예배당에서 기도 소리가 끝도 없이 이어집니다. 유트가 당신에게 조용히 하라고 입술에 손가락을 댑니다. 「[whisper]지금 셋째 장이에요. 아홉 장까지 있어요.[/whisper]」

### node freed

`data/dialogues/house_doubter.json:175` · 화자 의심하는 수련자 유트 · **대화 끝**

> 종이 걸려 있어야 할 자리에 양동이가 매달려 있습니다. 유트가 숟가락으로 한 번 치는데, 솔직히 소리는 형편없습니다. 「[grin]끝났다는 소리예요. 이제 있어야 할 것 같아서.[/grin]」 유트는 웃느라 숟가락까지 떨어뜨립니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [helps](#node-helps) | greet「손을 떠네요. 무슨 일 있었어요?」 → wrong「봤다고 말한 사람은 당신 하나예요. 하나면 충분…」(성공) | 깃발 켬: [`house_wardens_away`](../10_World_State_and_Flags/flags_ghij.md#house_wardens_away)<br>경험치 +150(맵별 배율 적용) |
| [scared](#node-scared) | greet「손을 떠네요. 무슨 일 있었어요?」 → wrong「봤다고 말한 사람은 당신 하나예요. 하나면 충분…」(실패) | 변화 없음 |
| [mistaken](#node-mistaken) | greet「손을 떠네요. 무슨 일 있었어요?」 → wrong「등불 아래라 잘못 봤겠죠. 일이나 해요.」 | 변화 없음 |
| [leave](#node-leave) | greet「(지나간다)」 | 변화 없음 |
| [after](#node-after) | 바로 | 변화 없음 |
| [freed](#node-freed) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`house_saw_rows`](../10_World_State_and_Flags/flags_ghij.md#house_saw_rows) | 대화 [house_waiting/greet](../04_Dialogue_Database/house_waiting.md#node-greet) 선택지 3 — 선택지 조건 |
| [`house_wardens_away`](../10_World_State_and_Flags/flags_ghij.md#house_wardens_away) | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_0.md)(`cloister_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_1.md)(`cloister_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_0.md)(`praying_warden_0`) — 인물·적 등장 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_1.md)(`praying_warden_1`) — 인물·적 등장 조건 |

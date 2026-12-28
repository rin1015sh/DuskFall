# fenel_vault — 수금 수사 페넬

| 항목 | 내용 |
|---|---|
| 화자 | 수금 수사 페넬 / Fenel the Collector |
| 인물 | [수금 수사 페넬](../03_NPC_Database/fenel.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 14(조건 2, 판정 3) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 0/10 방문 |
| 원본 | `data/dialogues/fenel_vault.json` |
| 기획 메모(원본 note_ko) | 빛 없는 옥 증거 보관실의 페넬(기획서 6-6 두 번째) — 압수 장부에서 자기 이름을 찾는다. fenel_shared(정보 교환) · fenel_beaten(앞지르기) · fenel_left |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)에게 말 걸기(칸 199,5) | 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) | `data/maps/lightless_gaol.json:406` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/fenel_vault.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>선반 앞에 누가 앉아서 무릎에 장부를 펴…"]
  n1["what<br/>「안 맞는 줄이요. 수도로 가신 분이 삼…"]
  n2["self<br/>줄을 훑던 손가락이 뚝 멎고, 페넬이 그…"]
  n3(["share<br/>당신이 이름을 하나씩 부르자 페넬이 전부…<br/>⚑fenel_shared<br/>⚑fenel_vault_done"])
  class n3 fin
  n4(["found<br/>페넬이 당신 손가락이 짚은 자리를 들여다…<br/>⚑fenel_shared<br/>⚑fenel_found_line<br/>⚑fenel_vault_done"])
  class n4 fin
  n5["miss<br/>페넬이 번진 자리를 압지로 꾹 누릅니다.…"]
  n6["race<br/>페넬이 장부를 품에 꼭 안고 일어섭니다.…"]
  n7(["beaten<br/>페넬이 장부를 선반에 내려놓더니, 그 와…<br/>⚑fenel_beaten<br/>⚑fenel_vault_done"])
  class n7 fin
  n8(["slip<br/>막아섰다고 생각한 순간, 페넬이 당신 겨…<br/>⚑fenel_left<br/>⚑fenel_vault_done"])
  class n8 fin
  n9(["leave<br/>등 뒤에서 장부 넘기는 소리가 고르게 이…"])
  class n9 fin
  n0 -->|"1. 여기서 뭘 찾아요?"| n1
  n0 -->|"🔒2. 장터 금고에서 쪽지를 봤어요. 뒷…"| n2
  n0 -->|"3. 그 장부 내려놔요. 우리가 먼저 …"| n6
  n0 -->|"4. (건드리지 않고 볼일을 본다)"| n9
  n1 -->|"1. 그 하나가 누군데요?"| n2
  n1 -->|"2. 계속해요. 방해 안 할게요."| n0
  n2 -->|"1. 같이 찾아요. 우리가 본 이름을 …"| n3
  n2 -->|"2. 성공: (어깨 너머로 읽는다) 남는 하나…  조사 지능 DC 13 "| n4
  n2 -.->|"2. 실패: (어깨 너머로 읽는다) 남는 하나…"| n5
  n2 -->|"3. 그건 그쪽 사정이고요."| n0
  n5 -->|"1. 그럼 다시 읽어 볼게요."| n0
  n6 -->|"1. 성공: (문을 먼저 막는다)  운동 근력 DC 13 "| n7
  n6 -.->|"1. 실패: (문을 먼저 막는다)"| n8
  n6 -->|"2. 성공: 간수가 올라와요. 장부를 안고 있…  기만 매력 DC 14 "| n7
  n6 -.->|"2. 실패: 간수가 올라와요. 장부를 안고 있…"| n8
  n6 -->|"3. 됐어요. 앉아요."| n0
  n6 -->|"🔒4. 그 장부, 무겁죠. 잠깐 내려놔요…"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/fenel_vault.json:13` · 화자 수금 수사 페넬

> 선반 앞에 누가 앉아서 무릎에 장부를 펴 놓고 손가락으로 한 줄씩 훑고 있습니다. 당신이 들어왔는데도 그 손가락은 멈추지 않습니다. 「자물쇠 아홉 중 일곱은 제가 열었어요. 나머지 둘을 열어 주셔서 감사해요. 수고비는 달아 둘게요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기서 뭘 찾아요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 장터 금고에서 쪽지를 봤어요. 뒷면까지요. | `fenel_seeks_self` | → [self](#node-self) | 구현 완료 — 엔진 실행 | `27` |
| 3 | 그 장부 내려놔요. 우리가 먼저 필요해요. | — | → [race](#node-race) | 구현 완료 — 엔진 실행 | `37` |
| 4 | (건드리지 않고 볼일을 본다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `45` |

### node what

`data/dialogues/fenel_vault.json:54` · 화자 수금 수사 페넬

> 「안 맞는 줄이요. 수도로 가신 분이 [b]삼백열둘[/b], 받았다는 분이 [b]삼백열셋[/b]. 한 분이 남아요. 저는 남는 분을 없애는 사람이고요. …장부에서요.」 마지막 말은 장을 한 장 넘기고 나서 나왔습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 하나가 누군데요? | — | → [self](#node-self) | 구현 완료 — 엔진 실행 | `61` |
| 2 | 계속해요. 방해 안 할게요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「네. 그러시면 저야 좋죠.」 페넬은 고개도 들지 않고 다음 줄로 손가락을 내립니다. 종이 스치는 소리만 사각사각 이어집니다. | 구현 완료 — 엔진 실행 | `68` |

### node self

`data/dialogues/fenel_vault.json:78` · 화자 수금 수사 페넬

> 줄을 훑던 손가락이 뚝 멎고, 페넬이 그제야 고개를 듭니다. 「[sad]…저는 저녁의 집 문 앞에 놓여 있었대요. 이름표도 없이. 이름은 원장님이 지어 주셨고요. 그러니까 어느 장부엔가 저를 들여온 줄이 있어야 해요. 없으면 저는, [slow]셈 밖이에요.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 찾아요. 우리가 본 이름을 다 불러 줄게요. | — | → [share](#node-share) | 구현 완료 — 엔진 실행 | `85` |
| 2 | (어깨 너머로 읽는다) 남는 하나 옆에 글씨가 달라요. 나중에 끼워 넣은 줄이에요. | 🎲 조사(지능) DC 13 | 성공 → [found](#node-found)<br>실패 → [miss](#node-miss) | 구현 완료 — 엔진 실행 | `93` |
| 3 | 그건 그쪽 사정이고요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「그렇죠. 제 사정이에요.」 페넬은 화난 기색도 없이 다시 장부로 고개를 숙입니다. 다만 손가락이 방금 읽던 줄을 찾지 못해 처음부터 다시 내려갑니다. 「볼일 보세요.」 | 구현 완료 — 엔진 실행 | `107` |

### node share

`data/dialogues/fenel_vault.json:117` · 화자 수금 수사 페넬 · **대화 끝**

> 당신이 이름을 하나씩 부르자 페넬이 전부 받아 적습니다. 한 번도 되묻지 않습니다. 「[stern]…교환이니까 저도 하나 드릴게요. 판결문은 [b]셋째 선반[/b]이에요. 간수장이 '태움'이라고 적어 놓고 태우지 않았어요. 거짓 기재예요. 사람을 때리는 것보다 나쁘죠.[/stern]」

도착 효과: 깃발 켬: [`fenel_shared`](../10_World_State_and_Flags/flags_def.md#fenel_shared) / 깃발 켬: [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done) / 경험치 +150(맵별 배율 적용)

### node found

`data/dialogues/fenel_vault.json:139` · 화자 수금 수사 페넬 · **대화 끝**

> 페넬이 당신 손가락이 짚은 자리를 들여다봅니다. 「[surprise]…원장님 글씨네요. 십구 년 전. '아이 하나. [slow]셈에 넣지 말 것.[/slow]'[/surprise]」 페넬은 장부를 덮었다가 다시 펴 보고, 또 덮습니다. 「칼레단으로 가야겠어요. 원본은 거기 있으니까.」

도착 효과: 깃발 켬: [`fenel_shared`](../10_World_State_and_Flags/flags_def.md#fenel_shared) / 깃발 켬: [`fenel_found_line`](../10_World_State_and_Flags/flags_def.md#fenel_found_line) / 깃발 켬: [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done) / 경험치 +250(맵별 배율 적용)

### node miss

`data/dialogues/fenel_vault.json:165` · 화자 수금 수사 페넬

> 페넬이 번진 자리를 압지로 꾹 누릅니다. 「그건 제가 방금 묻힌 잉크예요. …그래도 읽으려고는 하셨네요. 보통은 두께만 보고 가시는데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 다시 읽어 볼게요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「그러세요. 잉크가 마르면요.」 페넬은 당신도 볼 수 있게 장부를 조금 기울여 줍니다. 손가락은 벌써 다음 줄을 짚고 있습니다. | 구현 완료 — 엔진 실행 | `172` |

### node race

`data/dialogues/fenel_vault.json:181` · 화자 수금 수사 페넬

> 페넬이 장부를 품에 꼭 안고 일어섭니다. 「[wary]싫은데요.[/wary]」 그러면서 문까지 깔린 바닥 돌을 눈으로 하나씩 짚어 갑니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (문을 먼저 막는다) | 🎲 운동(근력) DC 13 | 성공 → [beaten](#node-beaten)<br>실패 → [slip](#node-slip) | 구현 완료 — 엔진 실행 | `188` |
| 2 | 간수가 올라와요. 장부를 안고 있으면 볼만하겠네요. | 🎲 기만(매력) DC 14 | 성공 → [beaten](#node-beaten)<br>실패 → [slip](#node-slip)<br>실패 대답: 「[proud]간수들은 스무 밤째 같은 길로만 걸어요. 이 시각에 이 계단은 비어 있고요. 적어 뒀거든요.[/proud]」 말이 끝났을 때 페넬은 벌써 당신 옆을 지나 문밖에 있습니다. 장부도 함께 사라졌고, 계단에서 목소리만 올라옵니다. 「[grin]거짓 기재는 수고비에서 뺄게요![/grin]」 | 구현 완료 — 엔진 실행 | `202` |
| 3 | 됐어요. 앉아요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「네.」 페넬은 정말로 도로 앉습니다. 안고 있던 장부를 무릎에 펴고 읽던 줄을 금방 찾아냅니다. 그래도 문 쪽으로 난 길은 비워 두고 앉았습니다. 「수고비는 그대로 달아 둘게요.」 | 구현 완료 — 엔진 실행 | `216` |
| 4 | 그 장부, 무겁죠. 잠깐 내려놔요. | `suggested` | → [beaten](#node-beaten) | 구현 완료 — 엔진 실행 | `224` |

### node beaten

`data/dialogues/fenel_vault.json:227` · 화자 수금 수사 페넬 · **대화 끝**

> 페넬이 장부를 선반에 내려놓더니, 그 와중에도 모서리를 반듯하게 맞춥니다. 「[tired]…일 대 영으로 적어 둘게요. 다음 장에서 봬요.[/tired]」

도착 효과: 깃발 켬: [`fenel_beaten`](../10_World_State_and_Flags/flags_def.md#fenel_beaten) / 깃발 켬: [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done) / 경험치 +150(맵별 배율 적용)

### node slip

`data/dialogues/fenel_vault.json:249` · 화자 수금 수사 페넬 · **대화 끝**

> 막아섰다고 생각한 순간, 페넬이 당신 겨드랑이 밑으로 쏙 빠져나갑니다. 장부도 함께 사라졌고, 계단에서 목소리만 올라옵니다. 「[grin]수고비는 두 배로 달아 뒀어요![/grin]」

도착 효과: 깃발 켬: [`fenel_left`](../10_World_State_and_Flags/flags_def.md#fenel_left) / 깃발 켬: [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done)

### node leave

`data/dialogues/fenel_vault.json:267` · 화자 수금 수사 페넬 · **대화 끝**

> 등 뒤에서 장부 넘기는 소리가 고르게 이어집니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [share](#node-share) | greet「장터 금고에서 쪽지를 봤어요. 뒷면까지요.」 → self「같이 찾아요. 우리가 본 이름을 다 불러 줄게요…」 | 깃발 켬: [`fenel_shared`](../10_World_State_and_Flags/flags_def.md#fenel_shared)<br>깃발 켬: [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done)<br>경험치 +150(맵별 배율 적용) |
| [found](#node-found) | greet「장터 금고에서 쪽지를 봤어요. 뒷면까지요.」 → self「(어깨 너머로 읽는다) 남는 하나 옆에 글씨가 …」(성공) | 깃발 켬: [`fenel_shared`](../10_World_State_and_Flags/flags_def.md#fenel_shared)<br>깃발 켬: [`fenel_found_line`](../10_World_State_and_Flags/flags_def.md#fenel_found_line)<br>깃발 켬: [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done)<br>경험치 +250(맵별 배율 적용) |
| [beaten](#node-beaten) | greet「그 장부 내려놔요. 우리가 먼저 필요해요.」 → race「(문을 먼저 막는다)」(성공) | 깃발 켬: [`fenel_beaten`](../10_World_State_and_Flags/flags_def.md#fenel_beaten)<br>깃발 켬: [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done)<br>경험치 +150(맵별 배율 적용) |
| [slip](#node-slip) | greet「그 장부 내려놔요. 우리가 먼저 필요해요.」 → race「(문을 먼저 막는다)」(실패) | 깃발 켬: [`fenel_left`](../10_World_State_and_Flags/flags_def.md#fenel_left)<br>깃발 켬: [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done) |
| [leave](#node-leave) | greet「(건드리지 않고 볼일을 본다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`fenel_shared`](../10_World_State_and_Flags/flags_def.md#fenel_shared) | 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건 |
| [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`fenel_found_line`](../10_World_State_and_Flags/flags_def.md#fenel_found_line) | ⚠ 쓰는 곳 없음 |
| [`fenel_beaten`](../10_World_State_and_Flags/flags_def.md#fenel_beaten) | 대화 [fenel_last/king](../04_Dialogue_Database/fenel_last.md#node-king) 선택지 2 — 선택지 조건 |
| [`fenel_left`](../10_World_State_and_Flags/flags_def.md#fenel_left) | ⚠ 쓰는 곳 없음 |

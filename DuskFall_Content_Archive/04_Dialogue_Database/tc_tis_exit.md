# tc_tis_exit — 티스

| 항목 | 내용 |
|---|---|
| 화자 | 티스 / Tis |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 9(조건 0, 판정 3) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/tc_tis_exit.json` |
| 기획 메모(원본 note_ko) | 계단 앞 — 티스가 떠난다. 금화를 들고(들키지 않으면). 갇힌 부녀를 도왔는지에 따라 첫마디가 다르다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 구역 「way_out」(`way_out`) · 필요한 인물 `tis` | [동행: tis] | `data/dialogues/tc_tis_exit.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tc_freed_corin` | [saved](#node-saved) | `data/dialogues/tc_tis_exit.json:6` |
| 2 | `tc_left_corin` | [left](#node-left) | `data/dialogues/tc_tis_exit.json:6` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tc_tis_exit.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" tc_freed_corin "| n1
  S -->|" tc_left_corin "| n2
  n0["greet<br/>계단 위에서 찬 바람이 내려옵니다. 티스…"]
  n1["saved<br/>계단 위에서 찬 바람이 내려옵니다. 티스…"]
  n2["left<br/>계단 위에서 찬 바람이 내려옵니다. 티스…"]
  n3(["stay<br/>티스의 웃음이 반 박자 늦습니다. 「싫어…<br/>⚑tc_tis_asked<br/>⚑tc_tis_gold<br/>금화-15<br/>－동료"])
  class n3 fin
  n4(["thanks<br/>「고맙긴. 나도 덕 좀 봤는데.」 티스가…<br/>⚑tc_tis_gold<br/>금화-15<br/>－동료"])
  class n4 fin
  n5(["caught<br/>당신이 손목을 잡자 티스가 얼어붙습니다.…<br/>⚑tc_tis_caught<br/>－동료"])
  class n5 fin
  n0 -->|"1. 고마웠어. 덕분에 나왔다."| n4
  n0 -->|"2. 갈 데 없으면 같이 가지 그래?"| n3
  n0 -->|"3. 성공: (허리춤으로 다가오는 손을 본다)  감지 지혜 DC 13 "| n5
  n0 -.->|"3. 실패: (허리춤으로 다가오는 손을 본다)"| n4
  n1 -->|"1. 고마웠어. 덕분에 나왔다."| n4
  n1 -->|"2. 갈 데 없으면 같이 가지 그래?"| n3
  n1 -->|"3. 성공: (허리춤으로 다가오는 손을 본다)  감지 지혜 DC 13 "| n5
  n1 -.->|"3. 실패: (허리춤으로 다가오는 손을 본다)"| n4
  n2 -->|"1. 고마웠어. 덕분에 나왔다."| n4
  n2 -->|"2. 갈 데 없으면 같이 가지 그래?"| n3
  n2 -->|"3. 성공: (허리춤으로 다가오는 손을 본다)  감지 지혜 DC 13 "| n5
  n2 -.->|"3. 실패: (허리춤으로 다가오는 손을 본다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tc_tis_exit.json:11` · 화자 티스

> 계단 위에서 찬 바람이 내려옵니다. 티스가 먼저 올라가 밖을 살피더니 돌아봅니다. 「[grin]아무도 없어. 자, 약속대로 여기서부터 남남.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마웠어. 덕분에 나왔다. | — | → [thanks](#node-thanks) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 갈 데 없으면 같이 가지 그래? | — | → [stay](#node-stay) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 3 | (허리춤으로 다가오는 손을 본다) | 🎲 감지(지혜) DC 13 | 성공 → [caught](#node-caught)<br>실패 → [thanks](#node-thanks) | 구현 완료 — 엔진 실행 | `11` |

### node saved

`data/dialogues/tc_tis_exit.json:12` · 화자 티스

> 계단 위에서 찬 바람이 내려옵니다. 티스가 먼저 올라가 밖을 살피더니, 돌아보지 않고 말합니다. 「아까 그 들보. 안 들어도 됐잖아. 나였으면… [slow]아니, 됐어.[/slow] 약속대로 여기서부터 남남.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마웠어. 덕분에 나왔다. | — | → [thanks](#node-thanks) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 갈 데 없으면 같이 가지 그래? | — | → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `12` |
| 3 | (허리춤으로 다가오는 손을 본다) | 🎲 감지(지혜) DC 13 | 성공 → [caught](#node-caught)<br>실패 → [thanks](#node-thanks) | 구현 완료 — 엔진 실행 | `12` |

### node left

`data/dialogues/tc_tis_exit.json:13` · 화자 티스

> 계단 위에서 찬 바람이 내려옵니다. 티스가 먼저 올라가 밖을 살핍니다. 「그 사람들, 두고 왔네. 뭐라 하는 거 아니야. 나도 그랬을 거니까.」 농담이 뒤따라 나오지 않습니다. 「[wary]약속대로 여기서부터 남남.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마웠어. 덕분에 나왔다. | — | → [thanks](#node-thanks) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 갈 데 없으면 같이 가지 그래? | — | → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `13` |
| 3 | (허리춤으로 다가오는 손을 본다) | 🎲 감지(지혜) DC 13 | 성공 → [caught](#node-caught)<br>실패 → [thanks](#node-thanks) | 구현 완료 — 엔진 실행 | `13` |

### node stay

`data/dialogues/tc_tis_exit.json:14` · 화자 티스 · **대화 끝**

> 티스의 웃음이 반 박자 늦습니다. 「싫어. 나랑 다니면 다들 뭘 잃어버려. 그리고 난 빚지는 거 질색이야. [whisper]지우는 것도.[/whisper]」 그러고는 당신 어깨를 툭 치고 계단을 뛰어 올라갑니다. 발소리가 멎고 한참 뒤에야, 당신은 허리춤이 가벼워진 것을 알아차립니다.

도착 효과: 깃발 켬: [`tc_tis_asked`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_asked) / 깃발 켬: [`tc_tis_gold`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_gold) / 금화 -15 / 파티 이탈: 티스 마르로우

### node thanks

`data/dialogues/tc_tis_exit.json:15` · 화자 티스 · **대화 끝**

> 「[grin]고맙긴. 나도 덕 좀 봤는데.[/grin]」 티스가 당신 어깨를 툭 치고 계단을 뛰어 올라갑니다. 발소리가 멎고 한참 뒤에야, 당신은 그 '덕'이 무슨 뜻인지 알아차립니다. 허리춤이 가볍습니다.

도착 효과: 깃발 켬: [`tc_tis_gold`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_gold) / 금화 -15 / 파티 이탈: 티스 마르로우

### node caught

`data/dialogues/tc_tis_exit.json:16` · 화자 티스 · **대화 끝**

> 당신이 손목을 잡자 티스가 얼어붙습니다. 손가락 사이에 당신 금화가 끼워져 있습니다. 「[surprise]…눈도 좋네.[/surprise]」 티스가 금화를 하나씩 도로 내려놓습니다. 「[whisper]보통은 여기서 때리던데.[/whisper] …안 때려? 이상한 사람이네.」 그러고는 계단 위로 사라집니다.

도착 효과: 깃발 켬: [`tc_tis_caught`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_caught) / 파티 이탈: 티스 마르로우

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [stay](#node-stay) | saved「갈 데 없으면 같이 가지 그래?」 | 깃발 켬: [`tc_tis_asked`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_asked)<br>깃발 켬: [`tc_tis_gold`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_gold)<br>금화 -15<br>파티 이탈: 티스 마르로우 |
| [thanks](#node-thanks) | saved「고마웠어. 덕분에 나왔다.」 | 깃발 켬: [`tc_tis_gold`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_gold)<br>금화 -15<br>파티 이탈: 티스 마르로우 |
| [caught](#node-caught) | saved「(허리춤으로 다가오는 손을 본다)」(성공) | 깃발 켬: [`tc_tis_caught`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_caught)<br>파티 이탈: 티스 마르로우 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tc_tis_asked`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_asked) | ⚠ 쓰는 곳 없음 |
| [`tc_tis_gold`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_gold) | 대화 [recruit_tis/tc_again](../04_Dialogue_Database/recruit_tis.md#node-tc_again) 선택지 1 — 선택지 조건<br>대화 [tis_road/greet](../04_Dialogue_Database/tis_road.md#node-greet) 선택지 2 — 선택지 조건 |
| [`tc_tis_caught`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_caught) | ⚠ 쓰는 곳 없음 |

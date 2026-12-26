# lg_taul — 형리 타울

| 항목 | 내용 |
|---|---|
| 화자 | 형리 타울 / Taul the Headsman |
| 인물 | [형리 타울](../03_NPC_Database/lg_taul.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 23(조건 3, 판정 2) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 23/23 실행, 줄거리 시뮬레이션이 노드 3/10 방문 |
| 원본 | `data/dialogues/lg_taul.json` |
| 기획 메모(원본 note_ko) | sq_last_sentence. 맹세(판결문의 '모든 형을 멈춘다' 또는 설득 17) → 배수로에서 함께 싸움 / 그냥 엶 → 배수로에서 뒤를 침 / 끝내 줌 / 남겨 둠(철사 = 아홉째 자물쇠). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)에게 말 걸기(칸 197,22) | 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`) | `data/maps/lightless_gaol.json:208` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_taul_left` | [again](#node-again) | `data/dialogues/lg_taul.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_taul.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_taul_left "| n9
  n0["greet<br/>밀어 보니 문은 잠겨 있지도 않았습니다.…"]
  n1["who<br/>「왕의 형리. 마지막 형리. 서른한 명을…"]
  n2["why<br/>「명은 아직 살아 있다. 왕이 안 거뒀어…"]
  n3["want<br/>타울이 개켜 둔 두건을 당신 쪽으로 밉니…"]
  n4["wild_warn<br/>「말은 좋군. 도끼는 귀가 없다.」 말하…"]
  n5["oath<br/>타울이 그 말을 입속으로 따라 해 봅니다…"]
  n6["wild<br/>타울은 앉은 채로 숨을 몇 번 고르더니,…"]
  n7["ended<br/>타울은 조금도 떨지 않습니다. 오히려 당…"]
  n8["left<br/>「그래. 그게 제일 힘든 거다.」 타울이…"]
  n9["again<br/>타울은 아까 그 자리에 그 자세 그대로 …"]
  n0 -->|"1. 안 잠겨 있던데요. 왜 안 나가요…"| n2
  n0 -->|"2. 누구세요?"| n1
  n1 -->|"1. 새벽이 안 왔으면 집행도 없는 거…"| n2
  n2 -->|"🔒1. 판결문에 적혀 있어요. '이에 모…"| n5
  n2 -->|"2. 성공: 명을 거둘 사람이 없으면, 당신이…  설득 매력 DC 17 "| n5
  n2 -.->|"2. 실패: 명을 거둘 사람이 없으면, 당신이…"| n4
  n2 -->|"3. 나와요. 하던 일을 마치러 오면,…"| n6
  n2 -->|"4. 그럼 뭘 원하는데요?"| n3
  n2 -->|"5. 그럼 여기 있어요. 문은 닫아 줄…"| n8
  n3 -->|"1. (두건을 씌운다. 끝내 준다)"| n7
  n3 -->|"🔒2. 그 판결은 멈췄어요. 여기 적혀 …"| n5
  n3 -->|"3. 성공: 죽는 것도 왕 명령대로 하게요? …  설득 매력 DC 17 "| n5
  n3 -.->|"3. 실패: 죽는 것도 왕 명령대로 하게요? …"| n4
  n3 -->|"4. 저는 못 해요. 여기 있어요."| n8
  n4 -->|"1. (열어 둔다)"| n6
  n4 -->|"2. (닫는다)"| n8
  n4 -->|"3. (두건을 씌운다. 끝내 준다)"| n7
  n9 -->|"🔒1. 판사가 썼어요. '이에 모든 형을…"| n5
  n9 -->|"2. (두건을 씌운다. 끝내 준다)"| n7
  n9 -->|"3. 나와요. 오면 오는 대로 막을게요…"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_taul.json:11` · 화자 형리 타울

> 밀어 보니 문은 잠겨 있지도 않았습니다. 안에는 덩치 큰 사람이 무릎을 꿇고 앉아 있고, 그 앞에 두건이 반듯하게 개켜져 있습니다. 「[stern]글을 못 읽나. 열지 말라고 새겼는데.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 잠겨 있던데요. 왜 안 나가요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 누구세요? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `11` |

### node who

`data/dialogues/lg_taul.json:12` · 화자 형리 타울

> 「왕의 형리. 마지막 형리. [b]서른한 명[/b]을 쳤다. 서른두 번째가 판사였지. 도끼를 들었다가 내려놓았다. 그래서 나도 판결을 받았다. 새벽에 사형. 그런데 [slow]새벽이 안 오더군.[/slow]」 남의 일처럼 말하면서 어깨를 으쓱합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 새벽이 안 왔으면 집행도 없는 거잖아요. 나가도 되겠네요. | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `12` |

### node why

`data/dialogues/lg_taul.json:13` · 화자 형리 타울

> 「[stern]명은 아직 살아 있다. 왕이 안 거뒀어. 이 문을 나가면 나는 [red]하던 일을 마치러[/red] 간다. 몸이 그렇게 돼 있다. 그래서 안 나간다.[/stern]」 옆에 놓인 도끼는 날에 먼지 하나 없습니다. 분명 지금도 날마다 닦고 있을 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 판결문에 적혀 있어요. '이에 모든 형을 멈춘다.' | (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`) | → [oath](#node-oath) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 명을 거둘 사람이 없으면, 당신이 거둬요. | 🎲 설득(매력) DC 17 | 성공 → [oath](#node-oath)<br>실패 → [wild_warn](#node-wild_warn)<br>실패 대답: 「나는 거두는 사람이 아니다. 받는 사람이지. 서른한 번 받았고, 한 번도 내가 정하지 않았다.」 말하는 사이에 한 손이 저절로 도낏자루를 찾아갑니다. 타울이 다른 손으로 얼른 그 손목을 붙잡습니다. 「[stern][b]봤지.[/b] 문을 닫고 가라. 아니면 열어 두든지. 그건 네가 정해라.[/stern]」 | 구현 완료 — 엔진 실행 | `13` |
| 3 | 나와요. 하던 일을 마치러 오면, 그때 우리가 막을게요. | — | → [wild](#node-wild) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 4 | 그럼 뭘 원하는데요? | — | → [want](#node-want) | 구현 완료 — 엔진 실행 | `13` |
| 5 | 그럼 여기 있어요. 문은 닫아 줄게요. | — | → [left](#node-left) | 구현 완료 — 엔진 실행 | `13` |

### node want

`data/dialogues/lg_taul.json:14` · 화자 형리 타울

> 타울이 개켜 둔 두건을 당신 쪽으로 밉니다. 「판결대로. 깨끗하게. [slow]새벽은 더 못 기다린다.[/slow] 서른한 명한테 내가 해 준 만큼만.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (두건을 씌운다. 끝내 준다) | — | → [ended](#node-ended) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 그 판결은 멈췄어요. 여기 적혀 있어요. '이에 모든 형을 멈춘다.' | (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`) | → [oath](#node-oath) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 죽는 것도 왕 명령대로 하게요? 그 명, 당신 손으로 거둬요. | 🎲 설득(매력) DC 17 | 성공 → [oath](#node-oath)<br>실패 → [wild_warn](#node-wild_warn)<br>실패 대답: 「[stern]그럼 누구 말대로 죽나. 내 말로 죽으면, 서른한 명은 왜 왕의 말로 죽었나.[/stern]」 말하는 사이에 한 손이 저절로 도낏자루를 찾아갑니다. 타울이 다른 손으로 얼른 그 손목을 붙잡습니다. 「[tired]못 거둔다. [b]이 손이 안 듣는다.[/b] 문을 닫고 가라. 아니면 열어 두든지. 그건 네가 정해라.[/tired]」 | 구현 완료 — 엔진 실행 | `14` |
| 4 | 저는 못 해요. 여기 있어요. | — | → [left](#node-left) | 구현 완료 — 엔진 실행 | `14` |

### node wild_warn

`data/dialogues/lg_taul.json:15` · 화자 형리 타울

> 「[stern]말은 좋군. [slow]도끼는 귀가 없다.[/slow][/stern]」 말하는 사이에 한 손이 저절로 도낏자루를 찾아갑니다. 타울이 다른 손으로 얼른 그 손목을 붙잡습니다. 「문을 닫고 가라. 아니면 열어 두든지. 그건 네가 정해라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (열어 둔다) | — | → [wild](#node-wild) | 구현 완료 — 엔진 실행 | `15` |
| 2 | (닫는다) | — | → [left](#node-left) | 구현 완료 — 엔진 실행 | `15` |
| 3 | (두건을 씌운다. 끝내 준다) | — | → [ended](#node-ended) | 구현 완료 — 엔진 실행 | `15` |

### node oath

`data/dialogues/lg_taul.json:16` · 화자 형리 타울

> 타울이 그 말을 입속으로 따라 해 봅니다. 「[slow]모든 형을. 멈춘다.[/slow]」 형리에게 그 문장을 읽어 준 사람은 여태 없었던 모양입니다. 타울이 일어서자 천장이 갑자기 낮아 보입니다. 「[stern]…배수로라고 했지. 문 하나쯤은 막아 주마. [b]서른한 명 몫으로.[/b][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 거기서 봐요. | — | 깃발 켬: [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) / 깃발 켬: [`lg_taul_oath`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_oath) / 깃발 켬: [`lg_taul_wire`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wire) / 경험치 +180(맵별 배율 적용) / 아이템 얻음: [사형수의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#condemned_hood) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node wild

`data/dialogues/lg_taul.json:17` · 화자 형리 타울

> 타울은 앉은 채로 숨을 몇 번 고르더니, 도끼를 짚고 일어섭니다. 「[drop]나는 말했다.[/drop]」 무거운 발소리가 당신 곁을 지나 [b]배수로 쪽[/b] 어둠으로 멀어집니다. 바닥을 보니 개켜 둔 두건도 없습니다. 가지고 간 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (빈 방을 본다) | — | 깃발 켬: [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) / 깃발 켬: [`lg_taul_wild`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wild) / 깃발 켬: [`lg_taul_wire`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wire) / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |

### node ended

`data/dialogues/lg_taul.json:18` · 화자 형리 타울

> 타울은 조금도 떨지 않습니다. 오히려 당신 손이 떨리자, 도끼를 바로 쥐도록 한 번 고쳐 잡아 줍니다. 일은 금방 끝나고, 방은 아까보다 넓어 보입니다. 벽을 더듬어 보니 이름 서른한 개가 새겨져 있습니다. 비워 두었을 서른두 번째 자리에는 방금 판 듯한 글자가 있습니다. [slow]'타울.'[/slow]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (두건을 챙긴다) | — | 깃발 켬: [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) / 깃발 켬: [`lg_taul_ended`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_ended) / 깃발 켬: [`lg_taul_wire`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wire) / 경험치 +120(맵별 배율 적용) / 아이템 얻음: [사형수의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#condemned_hood) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `18` |

### node left

`data/dialogues/lg_taul.json:19` · 화자 형리 타울

> 「그래. 그게 제일 힘든 거다.」 타울이 창살에서 뽑아낸 철사를 당신에게 내밉니다. 끝이 [b]아홉째 자물쇠[/b]에 맞게 굽어 있습니다. 「심심해서 만들었다. 가져가라. 문은 닫고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (문을 닫는다) | — | 깃발 켬: [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) / 깃발 켬: [`lg_taul_left`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_left) / 깃발 켬: [`lg_taul_wire`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wire) / 경험치 +90(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `19` |

### node again

`data/dialogues/lg_taul.json:20` · 화자 형리 타울

> 타울은 아까 그 자리에 그 자세 그대로 무릎을 꿇고 있습니다. 「마음이 바뀌었나.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 판사가 썼어요. '이에 모든 형을 멈춘다.' | (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`) | → [oath](#node-oath) | 구현 완료 — 엔진 실행 | `20` |
| 2 | (두건을 씌운다. 끝내 준다) | — | → [ended](#node-ended) | 구현 완료 — 엔진 실행 | `20` |
| 3 | 나와요. 오면 오는 대로 막을게요. | — | → [wild](#node-wild) | 구현 완료 — 엔진 실행 | `20` |
| 4 | (문을 닫는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `20` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 오르소 케인 | 조건 없음(항상) | 서른한 명 이름을 다 외우고 있더라. 나도 굳은 손님들 이름, 받아 적어 둘걸. 몇이나 되더라, 내가 아는 건. | `data/dialogues/lg_taul.json:9` |
| 이세른 몰라스 | 조건 없음(항상) | 몸에 밴 명령이라는 말을 핑계라고 부르기는 쉽지만, 저도 그 문장 하나로 밤을 새운 적이 있어서 그렇게는 못 하겠네요. | `data/dialogues/lg_taul.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) | 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 시작<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 door |
| [`lg_taul_oath`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_oath) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) — 인물·적 등장 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 아군 참전 `storm_drain` — 아군 참전 조건<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 oath<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료) |
| [`lg_taul_wire`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wire) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_9` — 장치 사용 조건 |
| [`lg_taul_wild`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wild) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 wild<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_wild (완료)<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료) |
| [`lg_taul_ended`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_ended) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_done (완료) |
| [`lg_taul_left`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_left) | 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료) |

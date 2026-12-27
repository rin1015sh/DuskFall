# lm_rally_talk — 장종

| 항목 | 내용 |
|---|---|
| 화자 | 장종 / The Market Bell |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 7 · 선택지 12(조건 5, 판정 4) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 3/7 방문 |
| 원본 | `data/dialogues/lm_rally_talk.json` |
| 기획 메모(원본 note_ko) | 장종(lm_rally)을 치면 열린다. 증인·장부·계약서를 모았으면 싸우지 않고 끝난다. 군중을 얻으면 빚꾼 셋이 함께 싸운다(lm_crowd_won). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [하루장터](../02_World_and_Maps/lent_market.md) · 우선순위 30 | `lm_rally` 그리고 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) | `data/dialogues/lm_rally_talk.json:8` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [start](#node-start) | `data/dialogues/lm_rally_talk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["start<br/>종이 두 번 울리자 장이 멎습니다. 사람…"]
  n1["witness<br/>베른이 사람들 앞에서 장갑을 벗습니다. …"]
  n2["crowd<br/>욕과 고함이 회관 벽에 부딪혀 돌아오고,…<br/>⚑lm_crowd_won"]
  n3["doubt<br/>사람들이 서로의 얼굴만 쳐다봅니다. 누군…"]
  n4(["back_off<br/>당신은 종에서 손을 떼고 물러섭니다. 사…<br/>⚑lm_rally_lost"])
  class n4 fin
  n5["peace<br/>경비 하나가 미늘창을 돌바닥에 내려놓습니…"]
  n6(["fight<br/>살로메가 지팡이로 돌바닥을 한 번 치자,…<br/>⚑lm_uprising"])
  class n6 fin
  n0 -->|"🔒1. (베른이 앞으로 나온다)"| n1
  n0 -->|"🔒2. 성공: 체질장에 상이 열두 개 있어요. …  설득 매력 DC 12 "| n2
  n0 -.->|"🔒2. 실패: 체질장에 상이 열두 개 있어요. …"| n3
  n0 -->|"🔒3. 성공: (손톱을 들어 보인다) 이게 모래…  설득 매력 DC 14 "| n2
  n0 -.->|"🔒3. 실패: (손톱을 들어 보인다) 이게 모래…"| n3
  n0 -->|"4. 성공: 여러분이 산 시간은 굳은 사람을 …  설득 매력 DC 15 "| n2
  n0 -.->|"4. 실패: 여러분이 산 시간은 굳은 사람을 …"| n3
  n1 -->|"1. (살로메를 본다)"| n2
  n2 -->|"🔒1. 계약서를 읽을게요. '그 하루가 …"| n5
  n2 -->|"🔒2. 빚 장부는 여기 있어요. 조합이 …"| n5
  n2 -->|"3. 성공: 거기, 창 든 놈들. 너희 품삯은…  위협 매력 DC 16 "| n5
  n2 -.->|"3. 실패: 거기, 창 든 놈들. 너희 품삯은…"| n6
  n2 -->|"4. (무기를 뽑는다)"| n6
  n3 -->|"1. (무기를 뽑는다)"| n6
  n3 -->|"2. (종에서 손을 떼고 물러난다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node start

`data/dialogues/lm_rally_talk.json:10` · 화자 장종

> 종이 두 번 울리자 장이 멎습니다. 사람들이 저마다 있던 등 밑에서 나와 당신 가까운 등 밑으로 모여듭니다. 이윽고 저울 회관 문이 열리고 살로메 바인이 나옵니다. 종소리를 듣고도 서두르는 기색이 없습니다. 살로메 바인: 「장종은 불이 났을 때 칩니다. 어디에 불이 났지요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (베른이 앞으로 나온다) | `lm_bern_witness` 그리고 꺼짐(`dead_bern_sifter`) | → [witness](#node-witness) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 체질장에 상이 열두 개 있어요. 셋은 비어 있고요. 다음은 누구 자리일까요? | `lm_sift_seen`<br>🎲 설득(매력) DC 12 | 성공 → [crowd](#node-crowd)<br>실패 → [doubt](#node-doubt)<br>실패 대답: 빈 상이 셋이라는 말에 몇 사람이 술렁입니다. 하지만 직접 본 사람이 없으니 다들 회관 쪽 눈치만 살핍니다. 누군가: 「[wary]상이 있으면 뭐. 그래서 등을 끄자고? 지금 당장?[/wary]」 한 사람은 제 아이를 등불 쪽으로 바짝 끌어당깁니다. 살로메 바인: 「빈 상을 보고 종을 치셨군요. 불은 없으니, 종 친 값은 받아야겠습니다.」 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `10` |
| 3 | (손톱을 들어 보인다) 이게 모래에서 나왔어요. 사람 손톱이에요. | `lm_nail`<br>🎲 설득(매력) DC 14 | 성공 → [crowd](#node-crowd)<br>실패 → [doubt](#node-doubt)<br>실패 대답: 당신이 손톱을 높이 들어 보이지만, 너무 작아서 뒤쪽에서는 보이지 않습니다. 앞줄 사람들도 얼른 눈을 돌려 버립니다. 누군가: 「[wary]손톱이야 아무 데서나 빠지지. 그래서, 등을 끄자고?[/wary]」 한 사람은 제 아이를 등불 쪽으로 바짝 끌어당깁니다. 살로메 바인: 「[stern]손톱 하나로는 불이 안 납니다. 종 친 값은 받아야겠습니다.[/stern]」 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `10` |
| 4 | 여러분이 산 시간은 굳은 사람을 깎은 거예요. | 🎲 설득(매력) DC 15 | 성공 → [crowd](#node-crowd)<br>실패 → [doubt](#node-doubt)<br>실패 대답: 사람들이 저도 모르게 허리춤의 모래 주머니를 움켜쥡니다. 믿지 않는다기보다 믿고 싶지 않은 것 같습니다. 누군가: 「[angry]증거 있어? 없으면 그런 소리 하지 마. 우린 그걸로 [b]걷는다고.[/b][/angry]」 한 사람은 제 아이를 등불 쪽으로 바짝 끌어당깁니다. 살로메 바인: 「[stern]들으셨지요. 불은 없군요. 종 친 값은 받아야겠습니다.[/stern]」 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `10` |

### node witness

`data/dialogues/lm_rally_talk.json:11` · 화자 장종

> 베른이 사람들 앞에서 장갑을 벗습니다. 손금마다 호박빛 가루가 박혀 있습니다. 베른: 「[sad]내가 깎았습니다. 열네 해 동안. 하루 품삯이 세 시간이었어요.[/sad]」 베른은 깎은 사람들의 이름을 하나씩 댑니다. 추수꾼, 순례자, 우편 마차 몰던 이까지 나왔을 때는 다들 듣고만 있었는데, 네 번째 이름에서 누군가 주저앉습니다. 누군가: 「[sad]우리 형이야. [tremble]내가, 시발, 내가 우리 형을 사 먹었어?[/tremble][/sad]」 그 한마디에 온 장터가 터져 버립니다. 군중: 「[shout]살로메![/shout] 느그 어미도 갈아서 저울에 달지 그랬냐, 이 개새끼야!」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (살로메를 본다) | — | → [crowd](#node-crowd) | 구현 완료 — 엔진 실행 | `11` |

### node crowd

`data/dialogues/lm_rally_talk.json:12` · 화자 장종

> 욕과 고함이 회관 벽에 부딪혀 돌아오고, 누가 던진 돌에 창이 깨집니다. 다들 목이 쉬고 나서야 조용해집니다. 그때 노인 하나가 품에서 모래 주머니를 꺼내 땅에 내려놓습니다. 그다음 사람도, 또 그다음 사람도 따라 내려놓습니다. 살로메는 뺨에 침이 묻은 채로, 욕도 그 줄도 끝까지 받아 냅니다. 살로메 바인: 「[stern]내려놓는 건 쉽지요. 내일 아침에 다리가 안 움직일 때도 그 표정이면 좋겠군요.[/stern]」

도착 효과: 깃발 켬: [`lm_crowd_won`](../10_World_State_and_Flags/flags_klmn.md#lm_crowd_won)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 계약서를 읽을게요. '그 하루가 저물 때' 갚는다. 저문 날이 없으니, 갚을 날도 온 적이 없어요. | `lm_loophole` | → [peace](#node-peace) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `12` |
| 2 | 빚 장부는 여기 있어요. 조합이 받을 건 이제 하나도 없고요. | `lm_ledger` | → [peace](#node-peace) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `12` |
| 3 | 거기, 창 든 놈들. 너희 품삯은 누구였는데? | 🎲 위협(매력) DC 16 | 성공 → [peace](#node-peace)<br>실패 → [fight](#node-fight)<br>실패 대답: 경비 몇이 제 허리춤의 모래 주머니를 내려다봅니다. 하지만 창을 내려놓는 사람은 없습니다. 경비: 「[wary]…누구였든, 그거 없으면 우리도 굳어.[/wary]」 살로메가 지팡이로 돌바닥을 치자 회관에서 경비들이 더 나옵니다. 살로메 바인: 「[stern]오늘 영업은 끝났습니다. 장부 지켜. [drop]저것들은 치우고.[/drop][/stern]」 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `12` |
| 4 | (무기를 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `12` |

### node doubt

`data/dialogues/lm_rally_talk.json:13` · 화자 장종

> 사람들이 서로의 얼굴만 쳐다봅니다. 누군가: 「[wary]그래서, 등을 끄자고? 지금 당장?[/wary]」 한 사람은 제 아이를 등불 쪽으로 바짝 끌어당깁니다. 그 모습을 본 살로메가 고개를 끄덕입니다. 살로메 바인: 「불은 없군요. 종 친 값은 받아야겠습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (무기를 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `13` |
| 2 | (종에서 손을 떼고 물러난다) | — | → [back_off](#node-back_off) | 구현 완료 — 엔진 실행 | `13` |

### node back_off

`data/dialogues/lm_rally_talk.json:14` · 화자 장종 · **대화 끝**

> 당신은 종에서 손을 떼고 물러섭니다. 사람들이 하나둘 제 등 밑으로 흩어지고, 흥정하는 소리가 다시 들려옵니다. 살로메는 종줄을 기둥에 감아 단단히 매듭짓습니다. 살로메 바인: 「[proud]잘 생각하셨습니다. 종은 묶어 두겠습니다. 두 번 치실 일은 없을 테니까요.[/proud]」 이제 이 종으로 사람을 모으기는 글렀습니다. 모래 자체를 어떻게 하든가, 살로메와 셈을 하든가 해야 합니다.

도착 효과: 깃발 켬: [`lm_rally_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_rally_lost) / 대화 끝

### node peace

`data/dialogues/lm_rally_talk.json:15` · 화자 장종

> 경비 하나가 미늘창을 돌바닥에 내려놓습니다. 하나가 내려놓으니 나머지는 금방입니다. 살로메는 저울추를 하나씩 떼어 주머니에 넣습니다. 살로메 바인: 「[tired]이 모래로 이백 명이 열다섯 해를 걸었어요. 깎인 사람은 예순하나. 셈은 내가 맞습니다. [slow]…맞는데, 하기 싫은 셈이었지요.[/slow][/tired]」 그러고는 등이 없는 길로 걸어 나갑니다. 걸음이 조금씩 느려지는데도 살로메는 돌아보지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (보낸다) | — | 깃발 켬: [`lm_salome_left`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_left) / 깃발 켬: [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) / 경험치 +120(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node fight

`data/dialogues/lm_rally_talk.json:16` · 화자 장종 · **대화 끝**

> 살로메가 지팡이로 돌바닥을 한 번 치자, 회관 문에서 미늘창을 든 경비들이 쏟아져 나옵니다. 살로메 바인: 「[stern]오늘 영업은 끝났습니다. 장부 지켜. [drop]저것들은 치우고.[/drop][/stern]」

도착 효과: 깃발 켬: [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) / 대화 끝

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [back_off](#node-back_off) | start「체질장에 상이 열두 개 있어요. 셋은 비어 있고…」(실패) → doubt「(종에서 손을 떼고 물러난다)」 | 깃발 켬: [`lm_rally_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_rally_lost)<br>대화 끝 |
| [fight](#node-fight) | start「체질장에 상이 열두 개 있어요. 셋은 비어 있고…」(성공) → crowd「거기, 창 든 놈들. 너희 품삯은 누구였는데?」(실패) | 깃발 켬: [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising)<br>대화 끝 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_crowd_won`](../10_World_State_and_Flags/flags_klmn.md#lm_crowd_won) | [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_0`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_1`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)(`riser_2`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 아군 참전 `plaza` — 아군 참전 조건<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 crowd |
| [`lm_rally_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_rally_lost) | ⚠ 쓰는 곳 없음 |
| [`lm_salome_left`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_left) | 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 시작 노드 갈림(quiet) |
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | 대화 [lm_after](../04_Dialogue_Database/lm_after.md) — 이어지는 장면 조건<br>대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) — 시작 노드 갈림(gloves)<br>대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(void)<br>대화 [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) — 시작 노드 갈림(freed)<br>대화 [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) — 시작 노드 갈림(freed)<br>대화 [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) — 시작 노드 갈림(freed)<br>대화 [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) — 시작 노드 갈림(freed)<br>대화 [lm_orven/later](../04_Dialogue_Database/lm_orven.md#node-later) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_pim](../04_Dialogue_Database/lm_pim.md) — 시작 노드 갈림(freed)<br>대화 [lm_riser](../04_Dialogue_Database/lm_riser.md) — 시작 노드 갈림(b)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_duncan](../04_Dialogue_Database/sq_duncan.md) — 시작 노드 갈림(freed)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md)(`folk_0`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md)(`folk_1`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [짐꾼](../03_NPC_Database/lent_market__folk_2.md)(`folk_2`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md)(`folk_3`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)(`stall_guild`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md)(`stall_folk`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md)(`hall_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)(`hall_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`rise_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_sift`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`sift_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`sift_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sifted_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_0` — 굳은 사람·장면 인물 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_1` — 굳은 사람·장면 인물 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_2` — 굳은 사람·장면 인물 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_3` — 굳은 사람·장면 인물 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_4` — 굳은 사람·장면 인물 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `returned_5` — 굳은 사람·장면 인물 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `market_bell` — 장치 사용 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `sift_furnace` — 장치 사용 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 gone (완료)<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 exposed (완료)<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 burned (완료)<br>에필로그 `byroads/lm_free` — 에필로그 장면<br>종 `bell_6` — 종소식 조건<br>종 `bell_6` — 종소식 조건(꺼져 있어야 함)<br>사건 장부 `d_lm_market_freed` — 사건 장부<br>마을 사람 말 `gossip_lent_market_12` — 마을 사람 말(꺼져 있어야 함)<br>마을 사람 말 `gossip_lent_market_13` — 마을 사람 말 |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)(`vasco`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md)(`folk_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md)(`folk_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [짐꾼](../03_NPC_Database/lent_market__folk_2.md)(`folk_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md)(`folk_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)(`stall_guild`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)(`gate_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 조합장 살로메 바인(`salome_plaza`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_0`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_1`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`rise_guard_2`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_3`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`rise_guard_4`) — 인물·적 등장 조건 |

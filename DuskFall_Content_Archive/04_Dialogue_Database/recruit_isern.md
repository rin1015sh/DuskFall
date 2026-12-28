# recruit_isern — 이세른 몰라스

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 몰라스 / Isern Molas |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 44(조건 22, 판정 2) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 44/44 실행, 줄거리 시뮬레이션이 노드 12/17 방문 |
| 원본 | `data/dialogues/recruit_isern.json` |
| 기획 메모(원본 note_ko) | [1-05] 국경 표석 앞의 이세른. '처음 보는 글자'라면서 막힘없이 읽음(숨은 과거의 첫 떡밥). 첫 대화로는 합류하지 않는다 — 떼어 간 석 줄(isern_line_shrine·farm·bridge)을 찾아다 주면 '다음 비문까지'. 지어내면 알아챈다(isern_lied). 마음이 상했으면 먼저 언덕길로(recruit_isern_wagon). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)에게 말 걸기(칸 75,90) | 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`) | `data/maps/ashbrook_vale.json:699` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `isern_met` | [talk](#node-talk) | `data/dialogues/recruit_isern.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_isern.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" isern_met "| n1
  n0["greet<br/>「그림자 좀 치워 줄래요? 글자가 안 보…<br/>⚑isern_met"]
  n1["talk<br/>이세른이 펜을 든 채 고개만 돌립니다. …"]
  n2["reading<br/>「옛 변경 순찰대의 표석인데, 지워진 왕…"]
  n3["impressed<br/>이세른이 셋째 줄을 다시 들여다보더니, …<br/>⚑isern_corrected"]
  n4["corrected_back<br/>「틀렸어요. 아, 기분 나빠하지는 마요.…"]
  n5["rune<br/>쉬지 않고 움직이던 이세른의 펜이 멈춥니…<br/>⚑isern_shared_mark"]
  n6["doubt<br/>「…짐작이 좋은 편이에요.」 대답은 태연…"]
  n7["offer<br/>「아니요.」 이세른이 뜻밖에도 바로 대답…<br/>⚑isern_asked"]
  n8["terms<br/>「읽을 게 더 있는 쪽으로 가겠어요. 그…"]
  n9["got_shrine<br/>이세른이 받아 적다가 콧소리를 냅니다. …<br/>⚑isern_got_shrine"]
  n10["got_farm<br/>「종이 울리면 열어라.」 이세른이 소리 …<br/>⚑isern_got_farm"]
  n11["got_bridge<br/>이세른의 펜이 '안쪽'에서 멈춥니다. 「…<br/>⚑isern_got_bridge"]
  n12["lied<br/>이세른은 끝까지 듣고, 받아 적지 않습니…<br/>⚑isern_lied"]
  n13["sorry<br/>「그게 두 번째 단계예요.」 이세른이 펜…"]
  n14(["whole<br/>이세른이 네 줄을 나란히 놓습니다. 「'…<br/>⚑isern_lines_done<br/>⚑isern_recruited<br/>＋동료"])
  class n14 fin
  n15(["whole_cold<br/>이세른이 네 줄을 나란히 놓고 읽습니다.…<br/>⚑isern_lines_done"])
  class n15 fin
  n16(["leave<br/>이세른은 대답하지 않습니다. 펜은 벌써 …"])
  class n16 fin
  n0 -->|"🔒1. 사당 문턱에 뒤집혀 깔려 있었어요…"| n9
  n0 -->|"🔒2. 농가 울타리를 괴고 있었어요. '…"| n10
  n0 -->|"🔒3. 다리 옆에서 빨랫돌로 쓰고 있던데…"| n11
  n0 -->|"🔒4. 세 줄이 다 모였어요. 이제 뭐라…"| n14
  n0 -->|"🔒5. 세 줄이 다 모였어요. 이제 뭐라…"| n15
  n0 -->|"🔒6. 나머지는 이렇게 적혀 있었어요. …"| n12
  n0 -->|"7. 뭘 그렇게 읽고 있어요?"| n2
  n0 -->|"🔒8. 성공: 그 셋째 줄, 경고문이 아니라 순…  역사 지능 DC 14 "| n3
  n0 -.->|"🔒8. 실패: 그 셋째 줄, 경고문이 아니라 순…"| n4
  n0 -->|"🔒9. 비문 끝의 문양, 제 손에 있는 …"| n5
  n0 -->|"🔒10. 처음 보는 글자를 참 잘 읽으시네…"| n6
  n0 -->|"🔒11. 같이 갈래요? 혼자 있기엔 위험한…"| n7
  n0 -->|"12. 그림자째로 비켜 드릴게요."| n16
  n0 -->|"🔒13. 셋째 줄은 '이경, 문 닫음. 이…"| n3
  n1 -->|"🔒1. 사당 문턱에 뒤집혀 깔려 있었어요…"| n9
  n1 -->|"🔒2. 농가 울타리를 괴고 있었어요. '…"| n10
  n1 -->|"🔒3. 다리 옆에서 빨랫돌로 쓰고 있던데…"| n11
  n1 -->|"🔒4. 세 줄이 다 모였어요. 이제 뭐라…"| n14
  n1 -->|"🔒5. 세 줄이 다 모였어요. 이제 뭐라…"| n15
  n1 -->|"🔒6. 나머지는 이렇게 적혀 있었어요. …"| n12
  n1 -->|"7. 뭘 그렇게 읽고 있어요?"| n2
  n1 -->|"🔒8. 성공: 그 셋째 줄, 경고문이 아니라 순…  역사 지능 DC 14 "| n3
  n1 -.->|"🔒8. 실패: 그 셋째 줄, 경고문이 아니라 순…"| n4
  n1 -->|"🔒9. 비문 끝의 문양, 제 손에 있는 …"| n5
  n1 -->|"🔒10. 처음 보는 글자를 참 잘 읽으시네…"| n6
  n1 -->|"🔒11. 같이 갈래요? 혼자 있기엔 위험한…"| n7
  n1 -->|"12. 그림자째로 비켜 드릴게요."| n16
  n1 -->|"🔒13. 셋째 줄은 '이경, 문 닫음. 이…"| n3
  n2 -->|"1. 그 석 줄, 어디로 갔을까요?"| n7
  n2 -->|"2. (다른 걸 묻는다)"| n1
  n3 -->|"1. 그럼 같이 가면서 더 틀려 볼래요…"| n7
  n3 -->|"2. (다른 걸 묻는다)"| n1
  n4 -->|"1. 그럼 같이 가면서 두 번째 단계 …"| n7
  n4 -->|"2. 비석하고 말씀 나누세요. 우린 갈…"| n16
  n5 -->|"1. 결론은 같이 찾으면 되죠."| n7
  n5 -->|"2. (다른 걸 묻는다)"| n1
  n6 -->|"1. (다른 걸 묻는다)"| n1
  n7 -->|"1. 찾으면 같이 가 주는 거예요?"| n8
  n7 -->|"2. 돌은 직접 찾으세요."| n16
  n8 -->|"1. (다른 걸 묻는다)"| n1
  n9 -->|"1. (다른 걸 묻는다)"| n1
  n10 -->|"1. (다른 걸 묻는다)"| n1
  n11 -->|"1. (다른 걸 묻는다)"| n1
  n12 -->|"1. …미안해요. 모르겠어요. 찾아볼게…"| n13
  n12 -->|"2. (자리를 뜬다)"| n16
  n13 -->|"1. (다른 걸 묻는다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_isern.json:10` · 화자 이세른 몰라스

> 「그림자 좀 치워 줄래요? 글자가 안 보여서요. …고마워요. 아니, 정확히는 아직 고맙지 않네요. 아직도 거기 서 있으니까요.」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`isern_knows_script`](../10_World_State_and_Flags/flags_ghij.md#isern_knows_script), 덧붙는 글:

> 이세른은 처음 보는 글자라고 했습니다. 그런데 읽는 것을 보니, 손가락이 늘 다음 글자에 먼저 가서 기다립니다.

자동 판정(숨은 굴림) 비전학 DC 13 성공 → 태그 [`inscription_dusk_rune`](../10_World_State_and_Flags/flags_ghij.md#inscription_dusk_rune), 덧붙는 글:

> 비문 끝에 누가 나중에 덧새긴 문양이 있습니다. 반원 아래로 줄이 몇 개 뻗은 모양인데, 당신 손등의 [gold]낙인[/gold]과 닮았습니다.

도착 효과: 깃발 켬: [`isern_met`](../10_World_State_and_Flags/flags_ghij.md#isern_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사당 문턱에 뒤집혀 깔려 있었어요. '저녁이 오면 문을 닫고.' | `isern_asked` 그리고 `isern_line_shrine` 그리고 꺼짐(`isern_got_shrine`) | → [got_shrine](#node-got_shrine) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 농가 울타리를 괴고 있었어요. '종이 울리면 열어라.' | `isern_asked` 그리고 `isern_line_farm` 그리고 꺼짐(`isern_got_farm`) | → [got_farm](#node-got_farm) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 다리 옆에서 빨랫돌로 쓰고 있던데요. '닫는 손은 안쪽에 남는다.' | `isern_asked` 그리고 `isern_line_bridge` 그리고 꺼짐(`isern_got_bridge`) | → [got_bridge](#node-got_bridge) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 세 줄이 다 모였어요. 이제 뭐라고 읽혀요? | `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 꺼짐([마음이 상함(호감 0 미만): isern]) | → [whole](#node-whole) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 세 줄이 다 모였어요. 이제 뭐라고 읽혀요? | `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 [마음이 상함(호감 0 미만): isern] | → [whole_cold](#node-whole_cold) | 구현 완료 — 엔진 실행 | `15` |
| 6 | 나머지는 이렇게 적혀 있었어요. (지어낸다) | `isern_asked` 그리고 꺼짐(`isern_lied`) 그리고 모두 꺼짐(`isern_got_shrine` 또는 `isern_got_farm`) 그리고 꺼짐(`isern_got_bridge`) | → [lied](#node-lied) | 구현 완료 — 엔진 실행 | `16` |
| 7 | 뭘 그렇게 읽고 있어요? | — | → [reading](#node-reading) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 8 | 그 셋째 줄, 경고문이 아니라 순찰 기록이에요. | 꺼짐(`isern_corrected`)<br>🎲 역사(지능) DC 14 | 성공 → [impressed](#node-impressed)<br>실패 → [corrected_back](#node-corrected_back) | 구현 완료 — 엔진 실행 | `18` |
| 9 | 비문 끝의 문양, 제 손에 있는 거랑 같아요. | `inscription_dusk_rune` 그리고 꺼짐(`isern_shared_mark`) | → [rune](#node-rune) | 구현 완료 — 엔진 실행 | `19` |
| 10 | 처음 보는 글자를 참 잘 읽으시네요. | `isern_knows_script` | → [doubt](#node-doubt) | 구현 완료 — 엔진 실행 | `20` |
| 11 | 같이 갈래요? 혼자 있기엔 위험한 데예요. | 꺼짐(`isern_asked`) | → [offer](#node-offer) | 구현 완료 — 엔진 실행 | `21` |
| 12 | 그림자째로 비켜 드릴게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `22` |
| 13 | 셋째 줄은 '이경, 문 닫음. 이상 없음.'이에요. 순찰 기록이네요. | (`ancient_text` 또는 `any_creature`) 그리고 꺼짐(`isern_corrected`) | → [impressed](#node-impressed) | 구현 완료 — 엔진 실행 | `23` |

### node talk

`data/dialogues/recruit_isern.json:25` · 화자 이세른 몰라스

> 이세른이 펜을 든 채 고개만 돌립니다. 「네. 듣고 있어요. 정확히는, 절반쯤요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사당 문턱에 뒤집혀 깔려 있었어요. '저녁이 오면 문을 닫고.' | `isern_asked` 그리고 `isern_line_shrine` 그리고 꺼짐(`isern_got_shrine`) | → [got_shrine](#node-got_shrine) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `26` |
| 2 | 농가 울타리를 괴고 있었어요. '종이 울리면 열어라.' | `isern_asked` 그리고 `isern_line_farm` 그리고 꺼짐(`isern_got_farm`) | → [got_farm](#node-got_farm) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `27` |
| 3 | 다리 옆에서 빨랫돌로 쓰고 있던데요. '닫는 손은 안쪽에 남는다.' | `isern_asked` 그리고 `isern_line_bridge` 그리고 꺼짐(`isern_got_bridge`) | → [got_bridge](#node-got_bridge) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `28` |
| 4 | 세 줄이 다 모였어요. 이제 뭐라고 읽혀요? | `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 꺼짐([마음이 상함(호감 0 미만): isern]) | → [whole](#node-whole) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `29` |
| 5 | 세 줄이 다 모였어요. 이제 뭐라고 읽혀요? | `isern_got_shrine` 그리고 `isern_got_farm` 그리고 `isern_got_bridge` 그리고 [마음이 상함(호감 0 미만): isern] | → [whole_cold](#node-whole_cold) | 구현 완료 — 엔진 실행 | `30` |
| 6 | 나머지는 이렇게 적혀 있었어요. (지어낸다) | `isern_asked` 그리고 꺼짐(`isern_lied`) 그리고 모두 꺼짐(`isern_got_shrine` 또는 `isern_got_farm`) 그리고 꺼짐(`isern_got_bridge`) | → [lied](#node-lied) | 구현 완료 — 엔진 실행 | `31` |
| 7 | 뭘 그렇게 읽고 있어요? | — | → [reading](#node-reading) | 구현 완료 — 줄거리 시뮬레이션(solo, x_rite, x_walk) · 엔진 실행 | `32` |
| 8 | 그 셋째 줄, 경고문이 아니라 순찰 기록이에요. | 꺼짐(`isern_corrected`)<br>🎲 역사(지능) DC 14 | 성공 → [impressed](#node-impressed)<br>실패 → [corrected_back](#node-corrected_back) | 구현 완료 — 엔진 실행 | `33` |
| 9 | 비문 끝의 문양, 제 손에 있는 거랑 같아요. | `inscription_dusk_rune` 그리고 꺼짐(`isern_shared_mark`) | → [rune](#node-rune) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `34` |
| 10 | 처음 보는 글자를 참 잘 읽으시네요. | `isern_knows_script` | → [doubt](#node-doubt) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `35` |
| 11 | 같이 갈래요? 혼자 있기엔 위험한 데예요. | 꺼짐(`isern_asked`) | → [offer](#node-offer) | 구현 완료 — 엔진 실행 | `36` |
| 12 | 그림자째로 비켜 드릴게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight, solo) · 엔진 실행 | `37` |
| 13 | 셋째 줄은 '이경, 문 닫음. 이상 없음.'이에요. 순찰 기록이네요. | (`ancient_text` 또는 `any_creature`) 그리고 꺼짐(`isern_corrected`) | → [impressed](#node-impressed) | 구현 완료 — 엔진 실행 | `38` |

### node reading

`data/dialogues/recruit_isern.json:40` · 화자 이세른 몰라스

> 「옛 변경 순찰대의 표석인데, 지워진 왕국의 글자인 데다 저도 처음 보는 서체라 어디까지나 짐작이에요. '해 기우는 쪽을 지켜라.' 거기까지는 남아 있어요. 그 아래 석 줄은 누가 [b]글자째 떼어 갔고요.[/b] 그 솜씨가 글씨보다 낫네요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 석 줄, 어디로 갔을까요? | — | → [offer](#node-offer) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `41` |
| 2 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `42` |

### node impressed

`data/dialogues/recruit_isern.json:44` · 화자 이세른 몰라스

> 이세른이 셋째 줄을 다시 들여다보더니, 제가 써 둔 것 위에 펜으로 줄을 하나 긋습니다. 「…순찰 기록이 맞아요. 제가 틀렸고요.」 그리고 다시 한 번, 이번에는 당신에게 들으라는 듯이 말합니다. 「제가 틀렸어요. 이 말을 하게 만든 사람은 올해 들어 당신이 처음이에요.」

도착 효과: 깃발 켬: [`isern_corrected`](../10_World_State_and_Flags/flags_ghij.md#isern_corrected) / 동료 관계(본 일의 표식): 정직(`honesty`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 같이 가면서 더 틀려 볼래요? | — | → [offer](#node-offer) | 구현 완료 — 엔진 실행 | `45` |
| 2 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `46` |

### node corrected_back

`data/dialogues/recruit_isern.json:48` · 화자 이세른 몰라스

> 「[proud]틀렸어요. 아, 기분 나빠하지는 마요. 틀리는 것은 배움의 첫 단계이고, 보통은 거기서 그만두지만 않으면 돼요. 두 번째 단계는 제 말을 듣는 것이고요.[/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 같이 가면서 두 번째 단계 좀 가르쳐 줄래요? | — | → [offer](#node-offer) | 구현 완료 — 엔진 실행 | `49` |
| 2 | 비석하고 말씀 나누세요. 우린 갈게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `50` |

### node rune

`data/dialogues/recruit_isern.json:52` · 화자 이세른 몰라스

> 쉬지 않고 움직이던 이세른의 펜이 멈춥니다. 소매를 걷어 보이는데, 거기에도 잿빛 반원이 있습니다. 「…저도 있어요. 며칠 전에 생겼고요. 표본이 둘이면 비교는 할 수 있어요. 결론은 못 내지만요.」 소매를 도로 내리는 손이 조금 빠릅니다.

도착 효과: 깃발 켬: [`isern_shared_mark`](../10_World_State_and_Flags/flags_ghij.md#isern_shared_mark)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 결론은 같이 찾으면 되죠. | — | → [offer](#node-offer) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `53` |
| 2 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `54` |

### node doubt

`data/dialogues/recruit_isern.json:56` · 화자 이세른 몰라스

> 「[wary]…짐작이 좋은 편이에요.[/wary]」 대답은 태연한데 펜을 쥔 손에는 힘이 들어가 있습니다. 「[wary]변경을 오래 떠돌다 보면 낯선 글자도 낯이 익는 법이고, 그건 특별히 이상한 일이 아니에요. 전혀요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `57` |

### node offer

`data/dialogues/recruit_isern.json:59` · 화자 이세른 몰라스

> 「아니요.」 이세른이 뜻밖에도 바로 대답합니다. 「읽던 줄을 끝내지 않고 일어나 본 적이 없어요. 그런데 이 돌은 끝이 없네요, 떼어 갔으니까. 반듯한 돌은 귀해요. 이 골짜기 어느 집 [b]문턱이나 담 밑, 물가[/b]에 박혀 있을 거예요.」 펜이 당신을 가리킵니다. 「저는 여기서 베끼고, 당신은 돌아다니시고. 공평하지 않아요?」

도착 효과: 깃발 켬: [`isern_asked`](../10_World_State_and_Flags/flags_ghij.md#isern_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾으면 같이 가 주는 거예요? | — | → [terms](#node-terms) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `60` |
| 2 | 돌은 직접 찾으세요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `61` |

### node terms

`data/dialogues/recruit_isern.json:63` · 화자 이세른 몰라스

> 「읽을 게 더 있는 쪽으로 가겠어요. 그게 당신 쪽이라면, 정확히는, 우연히 같은 방향인 거고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `64` |

### node got_shrine

`data/dialogues/recruit_isern.json:66` · 화자 이세른 몰라스

> 이세른이 받아 적다가 콧소리를 냅니다. 「사당 문턱에 '문을 닫고'를 깔았네요. 까는 사람은 못 읽었겠지만, 저라면 못 밟아요.」

도착 효과: 깃발 켬: [`isern_got_shrine`](../10_World_State_and_Flags/flags_ghij.md#isern_got_shrine)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `67` |

### node got_farm

`data/dialogues/recruit_isern.json:69` · 화자 이세른 몰라스

> 「종이 울리면 열어라.」 이세른이 소리 내어 읽고, 다시 한 번 읽습니다. 「닫았으면 여는 말도 있어야 맞지요. 문이란 건 그런 거니까. …그런데 무슨 종일까요.」

도착 효과: 깃발 켬: [`isern_got_farm`](../10_World_State_and_Flags/flags_ghij.md#isern_got_farm)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `70` |

### node got_bridge

`data/dialogues/recruit_isern.json:72` · 화자 이세른 몰라스

> 이세른의 펜이 '안쪽'에서 멈춥니다. 「'닫는 손은 안쪽에 남는다.' …[slow]안쪽.[/slow]」 그 낱말을 적는데 글씨가 다른 줄보다 작습니다. 본인은 모르는 것 같습니다.

도착 효과: 깃발 켬: [`isern_got_bridge`](../10_World_State_and_Flags/flags_ghij.md#isern_got_bridge)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `73` |

### node lied

`data/dialogues/recruit_isern.json:75` · 화자 이세른 몰라스

> 이세른은 끝까지 듣고, 받아 적지 않습니다. 「세 번째 낱말이 이 글자로는 쓸 수 없는 소리예요. 백 년쯤 뒤에 생긴 말이거든요.」 화를 내지도 않습니다. 그냥 펜을 당신에게서 돌려놓습니다. 「모르겠다고 했으면 더 좋았을 텐데요.」

도착 효과: 깃발 켬: [`isern_lied`](../10_World_State_and_Flags/flags_ghij.md#isern_lied) / 동료 관계(본 일의 표식): 기만(`deceit`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …미안해요. 모르겠어요. 찾아볼게요. | — | → [sorry](#node-sorry) | 구현 완료 — 엔진 실행 | `76` |
| 2 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `77` |

### node sorry

`data/dialogues/recruit_isern.json:79` · 화자 이세른 몰라스

> 「그게 두 번째 단계예요.」 이세른이 펜을 도로 듭니다.

도착 효과: 동료 관계(본 일의 표식): 정직(`honesty`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `80` |

### node whole

`data/dialogues/recruit_isern.json:82` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 네 줄을 나란히 놓습니다. 「'해 기우는 쪽을 지켜라. 저녁이 오면 문을 닫고, 종이 울리면 열어라. 닫는 손은 안쪽에 남는다.'」 한참 동안 책을 덮지 않습니다. 「순찰 수칙인 줄 알았는데, 이건 [b]교대 순번[/b]이에요. 누군가는 남기로 하고 간 거예요.」 그러더니 짐을 챙깁니다. 생각보다 빠릅니다. 「좋아요, 잠깐만 동행할게요. 잠깐이라는 건, 정확히는, 다음 비문까지예요.」

도착 효과: 깃발 켬: [`isern_lines_done`](../10_World_State_and_Flags/flags_ghij.md#isern_lines_done) / 깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) / 경험치 +50(맵별 배율 적용) / 동료 영입: 이세른 몰라스

### node whole_cold

`data/dialogues/recruit_isern.json:83` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 네 줄을 나란히 놓고 읽습니다. 「…고마워요. 이건 진심이에요.」 그러고는 책을 덮습니다. 「같이 가는 건 다른 이야기고요. 저는 틀린 말은 고칠 수 있는데, 거짓말은 어디서부터 고쳐야 하는지 모르겠어요. 언덕길에 불탄 마차가 있대요. 거기 기록이 있다고. [b]먼저 갈게요.[/b]」

도착 효과: 깃발 켬: [`isern_lines_done`](../10_World_State_and_Flags/flags_ghij.md#isern_lines_done) / 경험치 +50(맵별 배율 적용)

### node leave

`data/dialogues/recruit_isern.json:84` · 화자 이세른 몰라스 · **대화 끝**

> 이세른은 대답하지 않습니다. 펜은 벌써 다음 줄로 넘어갔습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [whole](#node-whole) | talk「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 | 깃발 켬: [`isern_lines_done`](../10_World_State_and_Flags/flags_ghij.md#isern_lines_done)<br>깃발 켬: [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited)<br>경험치 +50(맵별 배율 적용)<br>동료 영입: 이세른 몰라스 |
| [whole_cold](#node-whole_cold) | talk「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 | 깃발 켬: [`isern_lines_done`](../10_World_State_and_Flags/flags_ghij.md#isern_lines_done)<br>경험치 +50(맵별 배율 적용) |
| [leave](#node-leave) | talk「그림자째로 비켜 드릴게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`isern_met`](../10_World_State_and_Flags/flags_ghij.md#isern_met) | 대화 [recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md) — 시작 노드 갈림(stranger)(꺼져 있어야 함)<br>퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 시작 |
| [`isern_knows_script`](../10_World_State_and_Flags/flags_ghij.md#isern_knows_script) | 퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 scholar |
| [`inscription_dusk_rune`](../10_World_State_and_Flags/flags_ghij.md#inscription_dusk_rune) | 퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 rune |
| [`isern_corrected`](../10_World_State_and_Flags/flags_ghij.md#isern_corrected) | 대화 [camp_isern_act1/greet](../04_Dialogue_Database/camp_isern_act1.md#node-greet) 선택지 4 — 선택지 조건 |
| [`isern_shared_mark`](../10_World_State_and_Flags/flags_ghij.md#isern_shared_mark) | 이 대화 안에서만 쓰임 |
| [`isern_asked`](../10_World_State_and_Flags/flags_ghij.md#isern_asked) | 퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 asked |
| [`isern_got_shrine`](../10_World_State_and_Flags/flags_ghij.md#isern_got_shrine) | 이 대화 안에서만 쓰임 |
| [`isern_got_farm`](../10_World_State_and_Flags/flags_ghij.md#isern_got_farm) | 이 대화 안에서만 쓰임 |
| [`isern_got_bridge`](../10_World_State_and_Flags/flags_ghij.md#isern_got_bridge) | 이 대화 안에서만 쓰임 |
| [`isern_lied`](../10_World_State_and_Flags/flags_ghij.md#isern_lied) | 대화 [recruit_isern_wagon/calc](../04_Dialogue_Database/recruit_isern_wagon.md#node-calc) 선택지 2 — 선택지 조건<br>대화 [recruit_isern_wagon/calc](../04_Dialogue_Database/recruit_isern_wagon.md#node-calc) 선택지 3 — 선택지 조건(꺼져 있어야 함) |
| [`isern_lines_done`](../10_World_State_and_Flags/flags_ghij.md#isern_lines_done) | 퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 done (완료)<br>퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 wagon (완료)(꺼져 있어야 함) |
| [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) — 퀘스트 단계 wagon (완료)<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 시작<br>에필로그 `isern` — 에필로그 묶음 isern |

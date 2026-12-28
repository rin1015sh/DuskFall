# camp_torvan_act1 — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 14 · 선택지 19(조건 6, 판정 1) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 10/14 방문 |
| 원본 | `data/dialogues/camp_torvan_act1.json` |
| 기획 메모(원본 note_ko) | 1막 캠프 대화(토르방). 긴 휴식 때 토르방 클릭. 상황 플래그로 선택지가 열림. 악 루트 이탈 포함. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 10 | 꺼짐(`act2_started`) | `data/dialogues/camp_torvan_act1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_torvan_act1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>토르방이 숫돌에 칼을 갈고 있습니다. 당…"]
  n1["rine<br/>「…딸. 리네. 다섯 살이었다.」 숫돌 …<br/>⚑torvan_told_rine"]
  n2["coerced<br/>「화? 아니. 협박하는 놈들은 많이 봤다…"]
  n3["coerced2<br/>「나도.」 토르방은 그 한마디만 하고 다…"]
  n4["vesperon<br/>「이름은 안다. 얼굴은 못 봤고. 변경 …"]
  n5["saved<br/>「손목 묶인 사람들. 15년 전에 문 뒤…<br/>⚑torvan_trusts_party"]
  n6["daily<br/>「저녁밥. 우르사 스튜는 소금이 너무 많…"]
  n7["leaving<br/>짐은 벌써 다 꾸려져 있습니다. 「난 한…"]
  n8(["stays_bitter<br/>토르방이 꾸려 둔 짐을 내려다봅니다. 떠…<br/>⚑torvan_stays_bitter"])
  class n8 fin
  n9(["gone<br/>「딸은 내가 찾는다.」 토르방이 짐을 집…<br/>⚑torvan_left<br/>－동료"])
  class n9 fin
  n10(["leave<br/>「그래.」"])
  class n10 fin
  n11["close<br/>토르방이 주위를 둘러보고, 아무도 없는 …"]
  n12(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n12 fin
  n13(["close_end<br/>토르방은 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_torvan"])
  class n13 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n11
  n0 -->|"🔒2. 짐은 왜 싸요, 토르방?"| n7
  n0 -->|"🔒3. 그 나무 말, 누구 거예요?"| n1
  n0 -->|"🔒4. 무덤 앞에서 협박한 거, 아직도 …"| n2
  n0 -->|"🔒5. 베스페론이라는 이름, 알아요?"| n4
  n0 -->|"🔒6. 오늘 그 줄에 묶인 사람들. 괜찮…"| n5
  n0 -->|"7. 무슨 생각을 그렇게 해요? 칼 다…"| n6
  n0 -->|"8. 쉬어요."| n10
  n1 -->|"1. (나무 말을 돌려준다)"| n0
  n2 -->|"1. 이거요. 손등에 있는 거."| n3
  n2 -->|"2. 그건 당신이 알 거 없어요."| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n5 -->|"1. (다른 걸 묻는다)"| n0
  n6 -->|"1. (다른 걸 묻는다)"| n0
  n7 -->|"1. 성공: 경계 안에 당신 딸이 있어요. 혼…  설득 매력 DC 20 "| n8
  n7 -.->|"1. 실패: 경계 안에 당신 딸이 있어요. 혼…"| n9
  n7 -->|"2. 안 잡아요. 가요."| n9
  n11 -->|"1. (그대로 조금 더 있는다)"| n12
  n11 -->|"2. …할 말이 있어요. 우리, 그만해…"| n13
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_torvan_act1.json:10` · 화자 토르방 하르크

> 토르방이 숫돌에 칼을 갈고 있습니다. 당신이 온 것을 알면서도 고개는 들지 않습니다. 「뭐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: torvan] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 짐은 왜 싸요, 토르방? | `act1_refugees_given` | → [leaving](#node-leaving) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `10` |
| 3 | 그 나무 말, 누구 거예요? | `torvan_horse_returned` | → [rine](#node-rine) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | 무덤 앞에서 협박한 거, 아직도 화났어요? | `torvan_coerced` | → [coerced](#node-coerced) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 베스페론이라는 이름, 알아요? | `knows_vesperon_name` | → [vesperon](#node-vesperon) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 6 | 오늘 그 줄에 묶인 사람들. 괜찮아요, 당신은? | `act1_refugees_saved` | → [saved](#node-saved) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 7 | 무슨 생각을 그렇게 해요? 칼 다 닳겠네. | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 8 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node rine

`data/dialogues/camp_torvan_act1.json:11` · 화자 토르방 하르크

> 「[sad]…딸. 리네. [b]다섯 살[/b]이었다.[/sad]」 숫돌 소리가 멎습니다. 「[sad]다리 하나만 더 깎으면 됐는데. 생일에 주려고. 그날 관문 마을에서 나를 보러 오다가—[/sad]」 토르방은 말을 잇지 않고 천으로 칼날을 닦습니다. 이미 닦은 데를 자꾸 또 닦습니다. 「[tired]지금 스물이겠지. 아니. 아직 다섯이겠군. 저 안은 시간이 안 가니까.[/tired]」

도착 효과: 깃발 켬: [`torvan_told_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_told_rine)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (나무 말을 돌려준다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node coerced

`data/dialogues/camp_torvan_act1.json:12` · 화자 토르방 하르크

> 「화? 아니. 협박하는 놈들은 많이 봤다. 대개 겁먹은 놈들이지.」 토르방은 그제야 고개를 들고 당신을 똑바로 봅니다. 「넌 뭐가 무섭나?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이거요. 손등에 있는 거. | — | → [coerced2](#node-coerced2) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 그건 당신이 알 거 없어요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「그래. 알 거 없지.」 토르방은 더 캐묻지 않고 다시 칼을 갈기 시작합니다. 「또 뭐.」 | 구현 완료 — 엔진 실행 | `12` |

### node coerced2

`data/dialogues/camp_torvan_act1.json:13` · 화자 토르방 하르크

> 「나도.」 토르방은 그 한마디만 하고 다시 칼을 갑니다. 「그럼 됐다. 겁먹은 놈끼리는 같이 다닐 수 있지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node vesperon

`data/dialogues/camp_torvan_act1.json:14` · 화자 토르방 하르크

> 「이름은 안다. 얼굴은 못 봤고. 변경 경비병이 왕 볼 일이 있나. 관문 위 문장에 [gold]반쪽 해[/gold]가 있었다. 해 뜨는 왕국이라고들 했지.」 토르방이 숫돌에 침을 뱉고 칼을 대려다가, 자기 손등의 표식을 내려다봅니다. 「…[b]지는[/b] 해였군. 이제 보니.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node saved

`data/dialogues/camp_torvan_act1.json:15` · 화자 토르방 하르크

> 「손목 묶인 사람들. 15년 전에 문 뒤에서도 봤다. 그 얼굴들. 이번엔 줄이 끊어졌고.」 토르방이 칼을 내려놓고 잠깐 말을 고릅니다. 「고맙다. 살아서 내려간 다음에 하겠다던 말. 이걸로 하지.」

도착 효과: 깃발 켬: [`torvan_trusts_party`](../10_World_State_and_Flags/flags_stuv.md#torvan_trusts_party)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `15` |

### node daily

`data/dialogues/camp_torvan_act1.json:16` · 화자 토르방 하르크

> 「저녁밥. 우르사 스튜는 소금이 너무 많아.」 토르방은 불가에 누가 있는지부터 살피고 나서 목소리를 낮춥니다. 「[stern][whisper]말하진 마라.[/whisper][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `16` |

### node leaving

`data/dialogues/camp_torvan_act1.json:17` · 화자 토르방 하르크

> 짐은 벌써 다 꾸려져 있습니다. 「[stern]난 [b]한 번[/b] 문을 닫았다. 두 번은 안 한다.[/stern]」 토르방이 자리에서 일어섭니다. 「[stern]저 줄에 아이는 없었다. 다음엔 있을 거다. …잘 있어라.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 경계 안에 당신 딸이 있어요. 혼자 가서 어떻게 찾을 건데요? | 🎲 설득(매력) DC 20 | 성공 → [stays_bitter](#node-stays_bitter)<br>실패 → [gone](#node-gone)<br>실패 대답: 「[stern]혼자가 낫다. 너희랑 찾다간 또 누굴 줄에 묶어 보내겠지. 딸은 [b]내가[/b] 찾는다.[/stern]」 토르방이 짐을 집니다. 그러고는 피난민 천막들 사이를 지나 바르탄 캠프 쪽으로 걸어갑니다. 당신이 지켜보는 동안 한 번도 돌아보지 않습니다. | 구현 완료 — 줄거리 시뮬레이션(leave)* · 엔진 실행 | `17` |
| 2 | 안 잡아요. 가요. | — | → [gone](#node-gone) | 구현 완료 — 줄거리 시뮬레이션(leave)* · 엔진 실행 | `17` |

### node stays_bitter

`data/dialogues/camp_torvan_act1.json:18` · 화자 토르방 하르크 · **대화 끝**

> 토르방이 꾸려 둔 짐을 내려다봅니다. 떠나지는 않지만, 짐의 끈을 풀지도 않습니다. 「[stern]…딸 때문이다. 너희 때문이 아니라. 그걸 잊지 마.[/stern]」

도착 효과: 깃발 켬: [`torvan_stays_bitter`](../10_World_State_and_Flags/flags_stuv.md#torvan_stays_bitter)

### node gone

`data/dialogues/camp_torvan_act1.json:19` · 화자 토르방 하르크 · **대화 끝**

> 「[stern]딸은 내가 찾는다.[/stern]」 토르방이 짐을 집니다. 그러고는 피난민 천막들 사이를 지나 바르탄 캠프 쪽으로 걸어갑니다. 당신이 지켜보는 동안 한 번도 돌아보지 않습니다.

도착 효과: 깃발 켬: [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) / 파티 이탈: 토르방 하르크

### node leave

`data/dialogues/camp_torvan_act1.json:20` · 화자 토르방 하르크 · **대화 끝**

> 「그래.」

### node close

`data/dialogues/camp_torvan_act1.json:21` · 화자 토르방 하르크

> 토르방이 주위를 둘러보고, 아무도 없는 것을 두 번 확인합니다. 그러고 나서야 당신을 끌어안습니다. 갑옷이 배겨서 조금 아픕니다. 「[smile]…벗고 안을 걸 그랬군.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `21` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |

### node close_stay

`data/dialogues/camp_torvan_act1.json:22` · 화자 토르방 하르크 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_torvan_act1.json:23` · 화자 토르방 하르크 · **대화 끝**

> 토르방은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan) / {"type": "favor", "who": "torvan", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [stays_bitter](#node-stays_bitter) | greet「짐은 왜 싸요, 토르방?」 → leaving「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게…」(성공) | 깃발 켬: [`torvan_stays_bitter`](../10_World_State_and_Flags/flags_stuv.md#torvan_stays_bitter) |
| [gone](#node-gone) | greet「짐은 왜 싸요, 토르방?」 → leaving「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게…」(실패) | 깃발 켬: [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left)<br>파티 이탈: 토르방 하르크 |
| [leave](#node-leave) | greet「쉬어요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan)<br>{"type": "favor", "who": "torvan", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_told_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_told_rine) | 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 rine |
| [`torvan_trusts_party`](../10_World_State_and_Flags/flags_stuv.md#torvan_trusts_party) | 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 4 — 선택지 조건 |
| [`torvan_stays_bitter`](../10_World_State_and_Flags/flags_stuv.md#torvan_stays_bitter) | 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 6 — 선택지 조건 |
| [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) | [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 left<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 end_torvan_left (완료)<br>에필로그 `torvan/torvan_1` — 에필로그 장면<br>에필로그 `torvan/torvan_2` — 에필로그 장면<br>에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함) |
| [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan) | 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함) |

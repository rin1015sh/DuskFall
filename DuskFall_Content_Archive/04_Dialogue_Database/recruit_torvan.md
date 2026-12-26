# recruit_torvan — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | [무너진 초소](../02_World_and_Maps/fallen_watch.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 11 · 선택지 14(조건 3, 판정 3) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 6/11 방문 |
| 원본 | `data/dialogues/recruit_torvan.json` |
| 기획 메모(원본 note_ko) | [1-04] 감시탑 꼭대기(절벽 구역)의 토르방. 다친 다리를 숨기고 도움을 거절. 의학·설득으로 영입, 위협하면 영입되지만 torvan_coerced. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [무너진 초소](../02_World_and_Maps/fallen_watch.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)에게 말 걸기(칸 43,7) | 조건 없음(항상) | `data/maps/fallen_watch.json:299` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)에게 말 걸기(칸 86,105) | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`dead_torvan`) | `data/maps/vartan_march.json:321` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_torvan.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「멈춰. 거기서. …고블린 아니군. 됐다…"]
  n1["caravan<br/>「열넷이었다. 지금은 나 하나. 하늘이 …"]
  n2["mark<br/>「…있다. 왼손. 해 반쪽.」 토르방이 …"]
  n3["mark2<br/>「글쎄. 생긴 날 꿈을 꿨다. 문이 하나…"]
  n4["horse<br/>「…그거.」 말보다 손이 먼저 나옵니다.…<br/>⚑torvan_horse_returned"]
  n5(["accept_help<br/>「…그래. 어깨 좀 빌리자. 왼쪽으로 서…<br/>⚑torvan_recruited<br/>＋동료"])
  class n5 fin
  n6["stubborn<br/>「내려간다. 내 발로. 시간이 좀 걸릴 …"]
  n7(["stubborn_end<br/>「올라오면 하나씩 받으면 된다. 계단이 …"])
  class n7 fin
  n8(["forced<br/>「하. 말 한번 더럽게 하는군. 틀린 말…<br/>⚑torvan_recruited<br/>⚑torvan_coerced<br/>＋동료"])
  class n8 fin
  n9(["scoff<br/>「이 칼?」 토르방은 칼을 뽑지도 않고 …"])
  class n9 fin
  n10(["later<br/>「그래. 가. 계단 셋째 단 조심하고.」"])
  class n10 fin
  n0 -->|"1. 행렬은 어떻게 됐어요?"| n1
  n0 -->|"🔒2. 성공: 그 다리로는 못 내려가요. 천부터…  의학 지혜 DC 10 "| n5
  n0 -.->|"🔒2. 실패: 그 다리로는 못 내려가요. 천부터…"| n6
  n0 -->|"3. 같이 내려가요. 혼자서는 무리예요…"| n6
  n0 -->|"🔒4. 왜 제 손을 봐요? 당신도 있는 …"| n2
  n0 -->|"🔒5. 이거, 행렬 짐에서 나왔어요. (…"| n4
  n0 -->|"6. 성공: 여기서 죽을 거면 칼은 두고 죽어…  위협 매력 DC 12 "| n8
  n0 -.->|"6. 실패: 여기서 죽을 거면 칼은 두고 죽어…"| n9
  n0 -->|"7. 그럼 알아서 버텨요."| n10
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. 없애고 싶지 않아요?"| n3
  n2 -->|"2. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n6 -->|"1. 성공: 고블린이 그 시간을 줄 것 같아요…  설득 매력 DC 12 "| n5
  n6 -.->|"1. 실패: 고블린이 그 시간을 줄 것 같아요…"| n7
  n6 -->|"2. 그럼 아래 고블린부터 치우고 올게…"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_torvan.json:13` · 화자 토르방 하르크

> 「[wary][b]멈춰.[/b] 거기서. …고블린 아니군. 됐다. 가던 길 가.[/wary]」

자동 판정(숨은 굴림) 의학 DC 10 성공 → 태그 [`torvan_leg_hurt`](../10_World_State_and_Flags/flags_stuv.md#torvan_leg_hurt), 덧붙는 글:

> 왼쪽 다리에 감은 천이 [red]검붉게[/red] 젖어 있습니다. 벽에서 등을 떼지 않는 걸 보니 혼자 서 있기도 힘든 모양입니다.

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`torvan_sees_mark`](../10_World_State_and_Flags/flags_stuv.md#torvan_sees_mark), 덧붙는 글:

> 남자의 눈이 당신 손등의 [gold]낙인[/gold]에 꽂혔다가, 들킬까 봐 그러는지 얼른 비켜 갑니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 행렬은 어떻게 됐어요? | — | → [caravan](#node-caravan) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `42` |
| 2 | 그 다리로는 못 내려가요. 천부터 다시 감죠. | `torvan_leg_hurt`<br>🎲 의학(지혜) DC 10 | 성공 → [accept_help](#node-accept_help)<br>실패 → [stubborn](#node-stubborn)<br>실패 대답: 당신이 천에 손을 대자 토르방이 이를 악물고 그 손을 밀어냅니다. 「[stern]놔라. 그렇게 감으면 더 샌다. …내려간다. 내 발로. 시간이 좀 걸릴 뿐이다.[/stern]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `49` |
| 3 | 같이 내려가요. 혼자서는 무리예요. | — | → [stubborn](#node-stubborn) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `65` |
| 4 | 왜 제 손을 봐요? 당신도 있는 거죠, 이 표식. | `torvan_sees_mark` | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `72` |
| 5 | 이거, 행렬 짐에서 나왔어요. (나무 말 인형) | `found_wooden_horse` | → [horse](#node-horse) | 구현 완료 — 엔진 실행 | `82` |
| 6 | 여기서 죽을 거면 칼은 두고 죽어. 내가 쓰게. | 🎲 위협(매력) DC 12 | 성공 → [forced](#node-forced)<br>실패 → [scoff](#node-scoff) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `92` |
| 7 | 그럼 알아서 버텨요. | — | → [later](#node-later) | 구현 완료 — 엔진 실행 | `105` |

### node caravan

`data/dialogues/recruit_torvan.json:114` · 화자 토르방 하르크

> 「열넷이었다. 지금은 나 하나. 하늘이 꿀렁했고, 다들 손을 쥐고 쓰러졌다. 그다음이 고블린. 서 있던 건 나뿐이었다. 호위는 나였고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `121` |

### node mark

`data/dialogues/recruit_torvan.json:130` · 화자 토르방 하르크

> 「…있다. 왼손. [gold]해 반쪽.[/gold]」 토르방이 그 손을 쥐었다가 펴 보입니다. 「안 아파. 칼도 쥐어진다. 이상한 건 그거다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 없애고 싶지 않아요? | — | → [mark2](#node-mark2) | 구현 완료 — 엔진 실행 | `137` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `144` |

### node mark2

`data/dialogues/recruit_torvan.json:153` · 화자 토르방 하르크

> 「글쎄. 생긴 날 꿈을 꿨다. [slow]문이 하나 있는데…[/slow]」 토르방은 거기서 말을 끊고 다리에 감은 끈을 당겨 맵니다. 「됐다. 다리나 보자. 됐어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `160` |

### node horse

`data/dialogues/recruit_torvan.json:169` · 화자 토르방 하르크

> 「[surprise]…그거.[/surprise]」 말보다 손이 먼저 나옵니다. 「다리 하나 덜 깎았다. 뭐 하러 주워 왔어.」 토르방은 나무 말을 받아 주머니에 넣습니다. 그런데 넣은 손이 주머니에서 나오지 않습니다. 「…고맙다.」

도착 효과: 깃발 켬: [`torvan_horse_returned`](../10_World_State_and_Flags/flags_stuv.md#torvan_horse_returned)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `182` |

### node accept_help

`data/dialogues/recruit_torvan.json:191` · 화자 토르방 하르크 · **대화 끝**

> 「…그래. 어깨 좀 빌리자. 왼쪽으로 서. 고맙단 말은 살아서 내려간 다음에 하지.」

도착 효과: 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) / 동료 영입: 토르방 하르크

### node stubborn

`data/dialogues/recruit_torvan.json:208` · 화자 토르방 하르크

> 「[stern]내려간다. 내 발로. 시간이 좀 걸릴 뿐이다.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고블린이 그 시간을 줄 것 같아요? | 🎲 설득(매력) DC 12 | 성공 → [accept_help](#node-accept_help)<br>실패 → [stubborn_end](#node-stubborn_end) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `215` |
| 2 | 그럼 아래 고블린부터 치우고 올게요. | — | → [later](#node-later) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `228` |

### node stubborn_end

`data/dialogues/recruit_torvan.json:237` · 화자 토르방 하르크 · **대화 끝**

> 「올라오면 하나씩 받으면 된다. 계단이 좁다.」 토르방이 칼을 무릎에 얹어 놓습니다. 더 말해 봐야 소용없을 것 같습니다. 「가. …필요하면 부른다.」

### node forced

`data/dialogues/recruit_torvan.json:245` · 화자 토르방 하르크 · **대화 끝**

> 「[grin]하. 말 한번 더럽게 하는군. 틀린 말은 아니고.[/grin]」 토르방이 벽을 짚고 겨우 일어섭니다. 「가자. 너희가 앞에 서라. [b]내 뒤엔 서지 마.[/b]」

도착 효과: 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) / 깃발 켬: [`torvan_coerced`](../10_World_State_and_Flags/flags_stuv.md#torvan_coerced) / 동료 영입: 토르방 하르크

### node scoff

`data/dialogues/recruit_torvan.json:266` · 화자 토르방 하르크 · **대화 끝**

> 「이 칼?」 토르방은 칼을 뽑지도 않고 손만 얹어 둡니다. 「[angry]와서 가져가 봐. …못 하겠으면 꺼져.[/angry]」

### node later

`data/dialogues/recruit_torvan.json:274` · 화자 토르방 하르크 · **대화 끝**

> 「그래. 가. 계단 셋째 단 조심하고.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [accept_help](#node-accept_help) | greet「그 다리로는 못 내려가요. 천부터 다시 감죠.」(성공) | 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited)<br>동료 영입: 토르방 하르크 |
| [stubborn_end](#node-stubborn_end) | greet「그 다리로는 못 내려가요. 천부터 다시 감죠.」(실패) → stubborn「고블린이 그 시간을 줄 것 같아요?」(실패) | 변화 없음 |
| [forced](#node-forced) | greet「여기서 죽을 거면 칼은 두고 죽어. 내가 쓰게.」(성공) | 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited)<br>깃발 켬: [`torvan_coerced`](../10_World_State_and_Flags/flags_stuv.md#torvan_coerced)<br>동료 영입: 토르방 하르크 |
| [scoff](#node-scoff) | greet「여기서 죽을 거면 칼은 두고 죽어. 내가 쓰게.」(실패) | 변화 없음 |
| [later](#node-later) | greet「그럼 알아서 버텨요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_leg_hurt`](../10_World_State_and_Flags/flags_stuv.md#torvan_leg_hurt) | 이 대화 안에서만 쓰임 |
| [`torvan_sees_mark`](../10_World_State_and_Flags/flags_stuv.md#torvan_sees_mark) | 이 대화 안에서만 쓰임 |
| [`torvan_horse_returned`](../10_World_State_and_Flags/flags_stuv.md#torvan_horse_returned) | 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 2 — 선택지 조건 |
| [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)<br>컷신 `watch_torvan`([무너진 초소](../02_World_and_Maps/fallen_watch.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 시작<br>에필로그 `torvan` — 에필로그 묶음 torvan |
| [`torvan_coerced`](../10_World_State_and_Flags/flags_stuv.md#torvan_coerced) | 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 3 — 선택지 조건 |

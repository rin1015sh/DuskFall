# sw_yug — 시계지기 유그

| 항목 | 내용 |
|---|---|
| 화자 | 시계지기 유그 / Yug the Timekeeper |
| 인물 | [시계지기 유그](../03_NPC_Database/yug.md) |
| 상태 | **구현 완료** |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 태도 | friendly |
| 규모 | 노드 9 · 선택지 17(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 9/9 방문 |
| 원본 | `data/dialogues/sw_yug.json` |
| 기획 메모(원본 note_ko) | 벼랑 야영지. 추락으로 시간을 재는 노인. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md)의 [시계지기 유그](../03_NPC_Database/yug.md)에게 말 걸기(칸 35,39) | 꺼짐(`dead_yug`) | `data/maps/starwreck.json:24` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `sw_yug_thanked` | [later](#node-later) | `data/dialogues/sw_yug.json:8` |
| 2 | `sw_loop_broken` | [quiet](#node-quiet) | `data/dialogues/sw_yug.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sw_yug.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" sw_yug_thanked "| n8
  S -->|" sw_loop_broken "| n6
  n0["greet<br/>멀리서 쾅 하는 소리가 들립니다. 노인은…"]
  n1["time<br/>「해가 안 움직이는데 달리 뭘로 재나. …"]
  n2["stop<br/>유그는 당신을 보지 않고 솥만 젓습니다.…"]
  n3["ship<br/>「별에서 왔다더군. 해가 멈추기 다섯 해…"]
  n4["alive<br/>「몇은 걸어 나왔네. 북쪽 굴에서 한 달…"]
  n5["way<br/>「셋이야. 동쪽 돌계단이 제일 무난해. …"]
  n6["quiet<br/>유그가 지팡이를 든 채 서서 귀를 기울이…"]
  n7["bread<br/>유그가 솥에서 한 그릇을 떠서 당신에게 …"]
  n8["later<br/>유그가 느긋하게 솥을 젓고 있습니다. 이…"]
  n0 -->|"1. 저 소리로 시간을 재세요?"| n1
  n0 -->|"2. 저 배는 뭐예요?"| n3
  n0 -->|"3. 내려가는 길이 있어요?"| n5
  n1 -->|"1. 그럼 저걸 멈추면 곤란하시겠네요."| n2
  n1 -->|"2. 다른 것도 여쭤볼게요."| n0
  n2 -->|"1. 해 볼게요."| n5
  n3 -->|"1. 살아남은 사람은요?"| n4
  n3 -->|"2. 내려가는 길이 있어요?"| n5
  n4 -->|"1. 저희가 가 볼게요. 내려가는 길은…"| n5
  n5 -->|"2. 배 얘기를 더 해 주세요."| n3
  n6 -->|"1. 이제 시간은 어떻게 재요?"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sw_yug.json:10` · 화자 시계지기 유그

> 멀리서 [drop]쾅[/drop] 하는 소리가 들립니다. 노인은 놀라지도 않고 지팡이로 땅에 금을 하나 긋습니다. 「열둘. 점심때군.」 그러고는 솥을 불에 올립니다. 당신이 보기에 해는 아까 그 자리 그대로입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저 소리로 시간을 재세요? | — | → [time](#node-time) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 저 배는 뭐예요? | — | → [ship](#node-ship) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 내려가는 길이 있어요? | — | → [way](#node-way) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 점심 맛있게 드세요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node time

`data/dialogues/sw_yug.json:11` · 화자 시계지기 유그

> 「해가 안 움직이는데 달리 뭘로 재나. 저 배는 한 시간에 한 번 떨어지네. 하루 스물네 번. 이 경계 안에서 제시간 지키는 건 저거 하나야. 고요골 빵집도 내 금을 보고 불을 넣지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 저걸 멈추면 곤란하시겠네요. | — | → [stop](#node-stop) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 다른 것도 여쭤볼게요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 유그가 솥뚜껑을 닫고 당신을 봅니다. 「물어보게. 다음에 떨어질 때까지는 시간이 있으니.」 | 구현 완료 — 엔진 실행 | `11` |

### node stop

`data/dialogues/sw_yug.json:12` · 화자 시계지기 유그

> 유그는 당신을 보지 않고 솥만 젓습니다. 「[sad]여기 온 첫해에는 밤마다 들었네. 비명을. 한 시간에 한 번. [wave]똑같은 비명을.[/wave] …[slow]멈춰 주게.[/slow] 빵이야 냄새로 구우면 돼.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해 볼게요. | — | → [way](#node-way)<br>깃발 켬: [`sw_asked_by_yug`](../10_World_State_and_Flags/flags_stuv.md#sw_asked_by_yug)<br>대답(도착 글 대신): 유그의 국자가 잠깐 멈췄다가 다시 움직입니다. 「…고맙네. 내려가는 길은 셋이야. 동쪽 돌계단이 제일 무난해. 야영지 옆에 밧줄이 있고. 서쪽에 떠 있는 파편은 말리고 싶군. 밟을 수는 있는데 중간이 비었거든. 뛸 자신 있으면 갑판까지 바로야.」 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node ship

`data/dialogues/sw_yug.json:13` · 화자 시계지기 유그

> 「별에서 왔다더군. 해가 멈추기 다섯 해 전이야. 하늘이 한 번 접힌 것처럼 보이더니 저게 떨어졌네. 마을로 오다가 마지막에 홱 꺾었지. 누가 꺾었는지는 몰라도, 밥 한 그릇은 빚졌어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 살아남은 사람은요? | — | → [alive](#node-alive)<br>깃발 켬: [`sw_heard_ship`](../10_World_State_and_Flags/flags_stuv.md#sw_heard_ship) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 내려가는 길이 있어요? | — | → [way](#node-way)<br>깃발 켬: [`sw_heard_ship`](../10_World_State_and_Flags/flags_stuv.md#sw_heard_ship) | 구현 완료 — 엔진 실행 | `13` |

### node alive

`data/dialogues/sw_yug.json:14` · 화자 시계지기 유그

> 「[calm]몇은 걸어 나왔네. 북쪽 굴에서 한 달쯤 지내다 흩어졌지. 그중 하나가 유난히 젊었는데, 마지막까지 배에 대고 이름을 불렀어. [fade]아인, 아인, 하고.[/fade][/calm]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저희가 가 볼게요. 내려가는 길은요? | — | → [way](#node-way) | 구현 완료 — 엔진 실행 | `14` |
| 2 | (고개를 숙인다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node way

`data/dialogues/sw_yug.json:15` · 화자 시계지기 유그

> 「셋이야. 동쪽 돌계단이 제일 무난해. 야영지 옆에 밧줄이 있고. 서쪽에 떠 있는 파편은 말리고 싶군. 밟을 수는 있는데 중간이 비었거든. 뛸 자신 있으면 갑판까지 바로야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워요. 뛰는 건… 봐서요. | — | 깃발 켬: [`sw_heard_ship`](../10_World_State_and_Flags/flags_stuv.md#sw_heard_ship) / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |
| 2 | 배 얘기를 더 해 주세요. | — | → [ship](#node-ship) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |

### node quiet

`data/dialogues/sw_yug.json:16` · 화자 시계지기 유그

> 유그가 지팡이를 든 채 서서 귀를 기울이고 있습니다. 땅에 그은 금은 열아홉에서 멈췄습니다. 「[surprise]안 떨어지더군. …[slow]조용해.[/slow] [whisper]이게 조용한 거였구나.[/whisper][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 시간은 어떻게 재요? | — | → [bread](#node-bread)<br>깃발 켬: [`sw_yug_thanked`](../10_World_State_and_Flags/flags_stuv.md#sw_yug_thanked) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |
| 2 | (같이 듣는다) | — | 깃발 켬: [`sw_yug_thanked`](../10_World_State_and_Flags/flags_stuv.md#sw_yug_thanked) / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node bread

`data/dialogues/sw_yug.json:17` · 화자 시계지기 유그

> 유그가 솥에서 한 그릇을 떠서 당신에게 내밉니다. 「[smile]배고프면 점심이지. 이건 자네들 몫이야. 스무 해 치 금값이라 생각하게.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) | — | 아이템 얻음: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×2 / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |

### node later

`data/dialogues/sw_yug.json:18` · 화자 시계지기 유그

> 유그가 느긋하게 솥을 젓고 있습니다. 이제는 땅에 금을 긋지 않습니다. 「배가 고프니 점심이군.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 맛있게 드세요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `18` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sw_asked_by_yug`](../10_World_State_and_Flags/flags_stuv.md#sw_asked_by_yug) | 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 yug |
| [`sw_heard_ship`](../10_World_State_and_Flags/flags_stuv.md#sw_heard_ship) | 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 3 — 선택지 조건 |
| [`sw_yug_thanked`](../10_World_State_and_Flags/flags_stuv.md#sw_yug_thanked) | 이 대화 안에서만 쓰임 |

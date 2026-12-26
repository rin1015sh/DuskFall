# dying_merchant — 쓰러진 상인 하몬

| 항목 | 내용 |
|---|---|
| 화자 | 쓰러진 상인 하몬 / Hamon, Fallen Merchant |
| 인물 | [쓰러진 상인 하몬](../03_NPC_Database/hamon.md) |
| 상태 | **구현 완료** |
| 맵 | [무너진 초소](../02_World_and_Maps/fallen_watch.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 7(조건 1, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/dying_merchant.json` |
| 기획 메모(원본 note_ko) | [1-01] 습격당한 행렬의 상인. 첫 목표(치유사)를 주는 짧은 대화. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [무너진 초소](../02_World_and_Maps/fallen_watch.md)의 [쓰러진 상인 하몬](../03_NPC_Database/hamon.md)에게 말 걸기(칸 4,25) | 조건 없음(항상) | `data/maps/fallen_watch.json:315` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/dying_merchant.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>마차 바퀴에 기대앉은 남자가 자기 손등을…"]
  n1(["wound<br/>손을 치우자 배에 난 깊은 상처가 보입니…<br/>⚑heard_ashbrook_healer"])
  class n1 fin
  n2["mark<br/>「몰라. 아프지도 않아. 이만큼 생겼으면…<br/>⚑heard_ashbrook_healer"]
  n3["goblins<br/>「넷, 다섯. 눈이 굶었어. 우리 짐을,…"]
  n4["tl_stay<br/>당신이 곁에 앉자 남자의 가쁜 숨이 조금…<br/>⚑tl_stay_said<br/>＋potion_of_healing"]
  n0 -->|"1. 정신 차려요. 손 치워 봐요, 상…"| n1
  n0 -->|"2. 이거 뭐예요? 우리 손등에 있는 …"| n2
  n0 -->|"3. 고블린은 몇이었어요? 어디로 갔어…"| n3
  n0 -->|"🔒4. 끝까지 여기 있을게요. 이름이 뭐…"| n4
  n2 -->|"1. 당신은요? 배에서 피가 나잖아요."| n1
  n3 -->|"1. 얘기는 그만하고, 당신부터 봐요.…"| n1
  n4 -->|"1. 하몬. 손 치워 봐요. 배 좀 볼…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/dying_merchant.json:9` · 화자 쓰러진 상인 하몬

> 마차 바퀴에 기대앉은 남자가 자기 손등을 움켜쥐고 있습니다. 손가락 사이로 잿빛 반원이 보입니다. 당신 손등에 있는 것과 똑같습니다. 「…너도냐. 너도 그거 생겼냐. 하늘이… [tremble]시발, 하늘이 꿀렁했어.[/tremble] 하늘이. 그러더니 다들 손을 쥐고 [fade]픽픽…[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 정신 차려요. 손 치워 봐요, 상처 좀 볼게요. | — | → [wound](#node-wound) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 이거 뭐예요? 우리 손등에 있는 거. | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 3 | 고블린은 몇이었어요? 어디로 갔어요? | — | → [goblins](#node-goblins) | 구현 완료 — 엔진 실행 | `12` |
| 4 | 끝까지 여기 있을게요. 이름이 뭐예요? | ([직업: cleric] 또는 [직업: paladin] 또는 [숙련: medicine]) 그리고 꺼짐(`tl_stay_said`) | → [tl_stay](#node-tl_stay) | 구현 완료 — 엔진 실행 | `13` |

### node wound

`data/dialogues/dying_merchant.json:15` · 화자 쓰러진 상인 하몬 · **대화 끝**

> 손을 치우자 배에 난 [red]깊은 상처[/red]가 보입니다. 이미 손쓸 수 있는 때는 지났습니다. 「[tired]됐어, 됐어. [slow]장사꾼은 손해 보는 셈은 할 줄 알아.[/slow] …잿개울. 골짜기 지나 길가 사당에, 사제가 있댔어. 사람도 고치고 죽은 것도 눕힌다고. 거기로 가. 그 손 보여 줘.[/tired]」

도착 효과: 깃발 켬: [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer)

### node mark

`data/dialogues/dying_merchant.json:16` · 화자 쓰러진 상인 하몬

> 「[fear]몰라. 아프지도 않아. 이만큼 생겼으면 아파야 되잖아. 안 아파. 그게 더, 염병… 잿개울 사당에 사제가 있댔어. 거기 가 봐.[/fear]」

도착 효과: 깃발 켬: [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신은요? 배에서 피가 나잖아요. | — | → [wound](#node-wound) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |

### node goblins

`data/dialogues/dying_merchant.json:19` · 화자 쓰러진 상인 하몬

> 「넷, 다섯. 눈이 굶었어. 우리 짐을, 빵부터 뜯더라고. …탑 위에 용병 하나가 버티고 있을 거야. 행렬 호위. 고집이 더럽게 세.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얘기는 그만하고, 당신부터 봐요. 두고는 못 가요. | — | → [wound](#node-wound) | 구현 완료 — 엔진 실행 | `20` |

### node tl_stay

`data/dialogues/dying_merchant.json:22` · 화자 쓰러진 상인 하몬

> 당신이 곁에 앉자 남자의 가쁜 숨이 조금 느려집니다. 「하몬. 하몬 텔. …마차 바닥 판자 하나가 들려. 거기 있는 거, [slow]딸 주려고 산 건데.[/slow] 셈이 이상하게 됐네. [fade]네가 가져.[/fade]」

도착 효과: 깃발 켬: [`tl_stay_said`](../10_World_State_and_Flags/flags_stuv.md#tl_stay_said) / 아이템 얻음: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하몬. 손 치워 봐요. 배 좀 볼게요. | — | → [wound](#node-wound) | 구현 완료 — 엔진 실행 | `23` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [wound](#node-wound) | greet「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 | 깃발 켬: [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 healer_hint<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 go |
| [`tl_stay_said`](../10_World_State_and_Flags/flags_stuv.md#tl_stay_said) | 이 대화 안에서만 쓰임 |

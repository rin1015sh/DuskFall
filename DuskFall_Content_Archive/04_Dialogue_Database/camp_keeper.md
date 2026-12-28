# camp_keeper — 캠프지기 우르사

| 항목 | 내용 |
|---|---|
| 화자 | 캠프지기 우르사 / Ursa the Campkeeper |
| 인물 | [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md) |
| 상태 | **구현 완료** |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 5(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/camp_keeper.json` |
| 기획 메모(원본 note_ko) | 캠프지기(자체 NPC): 부활(200gp)·재분배(100gp — 말하는 사람)·보급관 상점·떠나기. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp.json:315` |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp_amber.json:320` |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp_ash.json:314` |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp_cave.json:306` |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp_city.json:281` |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp_crag.json:334` |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp_march.json:334` |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp_marsh.json:309` |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md)에게 말 걸기(칸 30,19) | 조건 없음(항상) | `data/maps/camp_snow.json:315` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_keeper.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「불 꺼지기 전에 왔군. 앉게. 앉아서 …"]
  n1["revived<br/>「숨 돌아왔네. 등 두드리지 말고 물부터…"]
  n2(["respec<br/>「눈 감게. 불 쪽으로 더 붙어. 손에 …"])
  class n2 fin
  n3(["shop<br/>「골라 보게. 만졌으면 제자리에 놓고.」"])
  class n3 fin
  n4(["bye<br/>「밥은 먹고 가나? …됐네, 가게. 불은…"])
  class n4 fin
  n0 -->|"1. 쓰러진 동료를 살려 주세요. (한…"| n1
  n0 -->|"2. 처음부터 다시 배우고 싶어요. 전…"| n2
  n0 -->|"3. 물건 좀 볼게요."| n3
  n0 -->|"4. 이제 가 볼게요."| n4
  n1 -->|"1. 고마워요. 정말로요."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_keeper.json:13` · 화자 캠프지기 우르사

> 「불 꺼지기 전에 왔군. 앉게. 앉아서 말하게. 뭐가 필요한가?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쓰러진 동료를 살려 주세요. (한 명에 금화 200닢) | 금화 200 필요 | → [revived](#node-revived)<br>쓰러진 동료를 되살림(캠프지기) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 처음부터 다시 배우고 싶어요. 전부 다. (금화 100닢) | 금화 100 필요 | → [respec](#node-respec)<br>다시 배우기 창 열기 | 구현 완료 — 엔진 실행 | `33` |
| 3 | 물건 좀 볼게요. | — | → [shop](#node-shop)<br>상점 열기: 캠프 보급관 | 구현 완료 — 엔진 실행 | `46` |
| 4 | 이제 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `59` |

### node revived

`data/dialogues/camp_keeper.json:68` · 화자 캠프지기 우르사

> 「숨 돌아왔네. 등 두드리지 말고 물부터 먹이게. …다음엔 업고 오지 말고 걸어서들 오고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워요. 정말로요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `75` |

### node respec

`data/dialogues/camp_keeper.json:85` · 화자 캠프지기 우르사 · **대화 끝**

> 「눈 감게. 불 쪽으로 더 붙어. 손에 밴 것부터 하나씩 풀어 보지.」

### node shop

`data/dialogues/camp_keeper.json:93` · 화자 캠프지기 우르사 · **대화 끝**

> 「골라 보게. 만졌으면 제자리에 놓고.」

### node bye

`data/dialogues/camp_keeper.json:101` · 화자 캠프지기 우르사 · **대화 끝**

> 「밥은 먹고 가나? …됐네, 가게. 불은 켜 두지.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [respec](#node-respec) | greet「처음부터 다시 배우고 싶어요. 전부 다. (금화…」 | 변화 없음 |
| [shop](#node-shop) | greet「물건 좀 볼게요.」 | 변화 없음 |
| [bye](#node-bye) | greet「이제 가 볼게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

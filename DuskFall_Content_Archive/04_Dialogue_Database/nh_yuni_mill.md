# nh_yuni_mill — 치유사 유니

| 항목 | 내용 |
|---|---|
| 화자 | 치유사 유니 / Yuni the Healer |
| 인물 | [치유사 유니](../03_NPC_Database/nh_yuni.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 5(조건 2, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/nh_yuni_mill.json` |
| 기획 메모(원본 note_ko) | 2막 물방앗간 — 유니를 풀어 주었을 때만(nh_yuni_free). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)에게 말 걸기(칸 41,110) | `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) | `data/maps/amber_fields.json:1413` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_yuni_mill.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>유니가 그늘에 앉아 몸이 느려진 사람의 …"]
  n1["help<br/>「낫게는 못 해요. 덜 무섭게는 해요. …"]
  n2["salve<br/>「많이 만들었어요. 덴 데 말고 다른 데…"]
  n0 -->|"1. 그러면 좀 나아져?"| n1
  n0 -->|"🔒2. 그때 그 연고, 더 있어?"| n2
  n1 -->|"🔒1. 그때 그 연고, 더 있어?"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_yuni_mill.json:10` · 화자 치유사 유니

> 유니가 그늘에 앉아 몸이 느려진 사람의 손을 주무르고 있습니다. 곁에 있는 것은 물 대야와 헝겊뿐이고, 거울은 보이지 않습니다. 「[smile]왔어요? 여기 사람들은 빛을 쐬면 오히려 더 느려져요. 그래서 그늘에서 해요. 손으로요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그러면 좀 나아져? | — | → [help](#node-help) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 그때 그 연고, 더 있어? | 꺼짐(`nh_yuni_mill_gift`) | → [salve](#node-salve) | 구현 완료 — 엔진 실행 | `10` |

### node help

`data/dialogues/nh_yuni_mill.json:11` · 화자 치유사 유니

> 「낫게는 못 해요. 덜 무섭게는 해요. 옆에 누가 있으면 느려지는 게 덜 무섭대요.」 유니가 명부에 이름을 하나 적습니다. 수도원 명부와 달리, 여기에는 [b]나간 날[/b]을 적는 칸도 하나씩 채워지고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그때 그 연고, 더 있어? | 꺼짐(`nh_yuni_mill_gift`) | → [salve](#node-salve) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 잘하고 있어. 정말로. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node salve

`data/dialogues/nh_yuni_mill.json:12` · 화자 치유사 유니

> 「[proud]많이 만들었어요. 덴 데 말고 다른 데도 들어요. 원장님 것보다 내 게 나아요. …이런 말 하면 참회방인데. 이제 해도 되죠?[/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) | — | 깃발 켬: [`nh_yuni_mill_gift`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_mill_gift) / 아이템 얻음: [정오의 연고](../07_Item_and_Equipment_Database/item_potion.md#noon_salve) ×3 / 아이템 얻음: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 브루나 오스케 | 조건 없음(항상) | 저 애, 손이 따뜻해요. 웬만한 사제보다 나아요. …웬만한 사제가 저고요. | `data/dialogues/nh_yuni_mill.json:8` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_yuni_mill_gift`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_mill_gift) | 이 대화 안에서만 쓰임 |

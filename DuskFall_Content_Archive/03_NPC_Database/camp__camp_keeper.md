# 캠프지기 우르사 (camp.camp_keeper)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 산적 두목 |
| 영어 이름 | Ursa the Campkeeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | — |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [산적 두목](../08_Combat_and_Character_Database/monsters.md#bandit_captain) 수치 |
| 대화 | 가능 |
| 거래 | [캠프 보급관](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp.json:315` |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp_amber.json:320` |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp_ash.json:314` |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp_cave.json:306` |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp_city.json:281` |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp_crag.json:334` |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp_march.json:334` |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp_marsh.json:309` |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md) | — | 30,19 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp_snow.json:315` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 camp_keeper

전체 분기: [camp_keeper](../04_Dialogue_Database/camp_keeper.md) · 기획 메모: 캠프지기(자체 NPC): 부활(200gp)·재분배(100gp — 말하는 사람)·보급관 상점·떠나기.

- 언제: 숲속 캠프의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 언제: 밀밭 가 캠프의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 언제: 재 들판 캠프의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 언제: 바위 밑 캠프의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 언제: 성문 밖 여인숙 마당의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 언제: 옛 단 위의 캠프의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 언제: 무너진 담 밑 캠프의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 언제: 갈대섬 캠프의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 언제: 눈막이 캠프의 산적 두목에게 말 걸기(칸 30,19) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_keeper.md#node-greet) | `revived` 1번 | 「불 꺼지기 전에 왔군. 앉게. 앉아서 말하게. 뭐가 필요한가?」 | `bye`, `respec`, `revived`, `shop` |
| [revived](../04_Dialogue_Database/camp_keeper.md#node-revived) | `greet` 1번 | 「숨 돌아왔네. 등 두드리지 말고 물부터 먹이게. …다음엔 업고 오지 말고 걸어서들 오고.」 | `greet` |
| [respec](../04_Dialogue_Database/camp_keeper.md#node-respec) | `greet` 2번 | 「눈 감게. 불 쪽으로 더 붙어. 손에 밴 것부터 하나씩 풀어 보지.」 | 끝 |
| [shop](../04_Dialogue_Database/camp_keeper.md#node-shop) | `greet` 3번 | 「골라 보게. 만졌으면 제자리에 놓고.」 | 끝 |
| [bye](../04_Dialogue_Database/camp_keeper.md#node-bye) | `greet` 4번 | 「밥은 먹고 가나? …됐네, 가게. 불은 켜 두지.」 | 끝 |

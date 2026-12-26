# 인양꾼 (drowned_bells.diver_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 인양꾼 잠수꾼 |
| 영어 이름 | Salvager |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `salvagers` |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [인양꾼 잠수꾼](../08_Combat_and_Character_Database/monsters.md#salvage_diver) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 인양꾼 터 | 38,71 | `diver_0` | 중립 | 항상 | [db_diver](../04_Dialogue_Database/db_diver.md) | `data/maps/drowned_bells.json:119` |
| [종골](../02_World_and_Maps/drowned_bells.md) | 인양꾼 터 | 49,69 | `diver_1` | 중립 | 항상 | [db_diver](../04_Dialogue_Database/db_diver.md) | `data/maps/drowned_bells.json:120` |
| [종골](../02_World_and_Maps/drowned_bells.md) | 인양꾼 터 | 34,70 | `diver_2` | 중립 | 항상 | [db_diver](../04_Dialogue_Database/db_diver.md) | `data/maps/drowned_bells.json:121` |
| [종골](../02_World_and_Maps/drowned_bells.md) | 인양꾼 터 | 51,71 | `diver_3` | 중립 | 항상 | [db_diver](../04_Dialogue_Database/db_diver.md) | `data/maps/drowned_bells.json:122` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 db_diver

전체 분기: [db_diver](../04_Dialogue_Database/db_diver.md)

- 언제: 종골의 인양꾼 잠수꾼에게 말 걸기(칸 38,71) — 조건 없음(항상)
- 언제: 종골의 인양꾼 잠수꾼에게 말 걸기(칸 49,69) — 조건 없음(항상)
- 언제: 종골의 인양꾼 잠수꾼에게 말 걸기(칸 34,70) — 조건 없음(항상)
- 언제: 종골의 인양꾼 잠수꾼에게 말 걸기(칸 51,71) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: (`db_lasko_cleared` 또는 `db_salvage_deal`)이면 → `b`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/db_diver.md#node-a) | 시작 | 「[surprise]물 밑에서 손을 잡혔어. 염병, 놓으라니까 놓더라고. …[slow]말을 알아들은 거잖아, 그거.[/slow][/surprise]」 | — |
| [b](../04_Dialogue_Database/db_diver.md#node-b) | 시작 | 「[grin]라스코 저 새끼가 밥을 먹어. 석 달 만에. 내 것까지 처먹더라니까.[/grin]」 입으로는 욕을 하는데 자꾸 웃음이 새어 나옵니다. 어지간히 마음을 졸였던 모양입니다. | — |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [db_lasko/fight](../04_Dialogue_Database/db_lasko.md#node-fight) | — | 「[grin]니 애미가 물가에서 뒈지라고 키웠디?[/grin]」 |

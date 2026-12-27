# 그물 깁는 사람 (drowned_bells.folk_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 그물 깁는 사람 |
| 영어 이름 | Net-Mender |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `stilts` — 공동체 물말뚝 마을 |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md)(퀘스트 단계 heard, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 말뚝마을 | 38,23 | `folk_0` | 중립 | 꺼짐(`db_bell_sold`) | [db_folk](../04_Dialogue_Database/db_folk.md) | `data/maps/drowned_bells.json:106` |

겉모습: 인형 설정 `{"hair": "#4a3020", "skin": "#c09070", "tunic": "#5a6a5a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 db_folk

전체 분기: [db_folk](../04_Dialogue_Database/db_folk.md)

- 언제: 종골의 그물 깁는 사람에게 말 걸기(칸 38,23) — 꺼짐(`db_bell_sold`)
- 언제: 종골의 늙은 어부에게 말 걸기(칸 53,22) — 꺼짐(`db_bell_sold`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `db_oda_exposed`이면 → `c`
- 말머리: (`db_bell_right` 또는 `db_bell_broken`)이면 → `b`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/db_folk.md#node-a) | 시작 | 「쉰둘 세고 나면 자도 돼요. 여긴 그래요.」 | `a2` |
| [a2](../04_Dialogue_Database/db_folk.md#node-a2) | `a` 1번 | 「[calm]아래 있는 사람들요. [tremble]이름을 부르면 울까 봐[/tremble] 수로 세요.[/calm]」 | — |
| [b](../04_Dialogue_Database/db_folk.md#node-b) | 시작 | 「어제는 아무도 안 셌어요. 자다가 깼는데 조용해서. 다시 잤어요.」 | — |
| [c](../04_Dialogue_Database/db_folk.md#node-c) | 시작 | 「오다가 갔대요. 욕해 주려고 밤새 말을 골라 갔는데 빈집이더라고요. 골라 둔 말은 이제 어디다 버려요?」 | — |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_drowned_bells_10` | 꺼짐(`db_hagen_done`) · 종골 | 늙은 어부: 어젯밤에는 스물두 번 쳤어.<br>그물 깁는 사람: 스물한 번이야.<br>늙은 어부: 하나는 나한테 친 거야. |
| `gossip_drowned_bells_11` | `db_hagen_done` · 종골 | 촌장 오다 벨름: 조용하구나.<br>그물 깁는 사람: 그러게요. 잠이 안 와요. |

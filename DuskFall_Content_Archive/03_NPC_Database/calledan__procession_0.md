# 쉼터에서 깨어난 이 (calledan.procession_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 쉼터에서 깨어난 이 |
| 영어 이름 | One Awakened from the Hospice |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `arrival_talk`) > 칼레단 성문 마당 | 26,122 | `procession_0` | 중립 | `house_kept_freed` | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | `data/maps/calledan.json:1478` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 칼레단 성문 마당 | 27,124 | `procession_1` | 중립 | `house_kept_freed` | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | `data/maps/calledan.json:1479` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `arrival_talk`) > 칼레단 성문 마당 | 25,120 | `procession_2` | 중립 | `house_kept_freed` | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | `data/maps/calledan.json:1480` |

겉모습: 인형 설정 `{"hair": "#8a8074", "skin": "#d8b090", "tunic": "#8a8478", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 calledan_awakened

전체 분기: [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) · 기획 메모: [3-01] house_kept_freed — 쉼터에서 깨어난 이들의 행렬.

- 언제: 왕도 칼레단의 쉼터에서 깨어난 이에게 말 걸기(칸 26,122) — `house_kept_freed`
- 언제: 왕도 칼레단의 쉼터에서 깨어난 이에게 말 걸기(칸 27,124) — `house_kept_freed`
- 언제: 왕도 칼레단의 쉼터에서 깨어난 이에게 말 걸기(칸 25,120) — `house_kept_freed`
- 언제: 왕도 칼레단의 쉼터에서 깨어난 노인에게 말 걸기(칸 19,113) — `house_kept_freed`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_awakened.md#node-greet) | 시작 | 「[smile]우리도 보러 왔어요. 해가 지는 거. 15년 동안 못 봤으니까.[/smile]」 | `hurt`, `stay` |
| [stay](../04_Dialogue_Database/calledan_awakened.md#node-stay) | `greet` 1번 | 「[smile]걱정 마요. 천천히 걸으니까. 넘어지기 전에 잡아 줄 사람도 많고요.[/smile]」 | 끝 |
| [hurt](../04_Dialogue_Database/calledan_awakened.md#node-hurt) | `greet` 2번 | 「[smile]알아요. 깨어날 때도 아팠어요. 그래도 그날 아침에 배가 고팠어요. 15년 만에. 그게 얼마나 좋았는지 몰라요.[/smile]」 그러면서 손으로 배를 문지르며 웃습니다. | 끝 |

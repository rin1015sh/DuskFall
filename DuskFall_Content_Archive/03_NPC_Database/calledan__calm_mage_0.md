# 황혼 물든 마법사 (calledan.calm_mage_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 황혼 물든 마법사 |
| 영어 이름 | Dusk-Stained Mage |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `mage_calm` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [황혼 물든 마법사](../08_Combat_and_Character_Database/monsters.md#dusk_mage) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 천문원 구역 | 107,30 | `calm_mage_0` | 중립 | `observatory_calmed` | [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) | `data/maps/calledan.json:1463` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 천문원 구역 | 117,31 | `calm_mage_1` | 중립 | `observatory_calmed` | [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) | `data/maps/calledan.json:1464` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 천문원 구역 | 110,38 | `calm_mage_2` | 중립 | `observatory_calmed` | [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) | `data/maps/calledan.json:1465` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

## 상황별 대사 전문

### 대화 calledan_calm_mage

전체 분기: [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) · 기획 메모: observatory_calmed — 같은 주문을 멈춘 천문원 마법사.

- 언제: 왕도 칼레단의 황혼 물든 마법사에게 말 걸기(칸 107,30) — `observatory_calmed`
- 언제: 왕도 칼레단의 황혼 물든 마법사에게 말 걸기(칸 117,31) — `observatory_calmed`
- 언제: 왕도 칼레단의 황혼 물든 마법사에게 말 걸기(칸 110,38) — `observatory_calmed`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_calm_mage.md#node-greet) | 시작 | 마법사가 자기 빈손을 내려다보고 있습니다. 15년 동안 주문의 모양대로 굽어 있던 손가락이 하나씩 펴집니다. 「[slow]…조용하군.[/slow] 내 머릿속이, 15년 만에. 서고는 열려 있소. 이름의 책은 1층 독서대에 있고. 왕께서 마지막으로 놓고 가신 자리 그대로요.」 | 끝 |

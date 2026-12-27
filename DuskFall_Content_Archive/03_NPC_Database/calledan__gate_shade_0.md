# 긴 그림자 (calledan.gate_shade_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 늘어진 그림자 |
| 영어 이름 | Long Shadow |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_lamp` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [늘어진 그림자](../08_Combat_and_Character_Database/monsters.md#long_shadow) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 125,69 | `gate_shade_0` | 중립 | 꺼짐(`gate_open`) | [st_gate_shade](../04_Dialogue_Database/st_gate_shade.md) | `data/maps/calledan.json:3542` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 127,74 | `gate_shade_1` | 중립 | 꺼짐(`gate_open`) | [st_gate_shade](../04_Dialogue_Database/st_gate_shade.md) | `data/maps/calledan.json:3543` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ghoul.webp`

## 상황별 대사 전문

### 대화 st_gate_shade

전체 분기: [st_gate_shade](../04_Dialogue_Database/st_gate_shade.md)

- 언제: 왕도 칼레단의 늘어진 그림자에게 말 걸기(칸 125,69) — 꺼짐(`gate_open`)
- 언제: 왕도 칼레단의 늘어진 그림자에게 말 걸기(칸 127,74) — 꺼짐(`gate_open`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_gate_shade.md#node-greet) | 시작 | 그림자는 등불 빛이 닿는 데까지만 서 있습니다. 당신이 다가서자 고개로 짐작되는 부분이 기울어집니다. 「[wave]…줄은… 이쪽…[/wave]」 | `q0` |
| [q0](../04_Dialogue_Database/st_gate_shade.md#node-q0) | `greet` 1번 | 「[wave]…축제… 표…[/wave]」 그림자가 손을 내밉니다. 손바닥 자리에 표 한 장만 한 빛이 비어 있습니다. | — |

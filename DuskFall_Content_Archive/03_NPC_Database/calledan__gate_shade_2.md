# 긴 그림자 (calledan.gate_shade_2)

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
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 138,74 | `gate_shade_2` | 중립 | 꺼짐(`gate_open`) | [st_gate_shade_b](../04_Dialogue_Database/st_gate_shade_b.md) | `data/maps/calledan.json:3546` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 141,69 | `gate_shade_3` | 중립 | 꺼짐(`gate_open`) | [st_gate_shade_b](../04_Dialogue_Database/st_gate_shade_b.md) | `data/maps/calledan.json:3547` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ghoul.webp`

## 상황별 대사 전문

### 대화 st_gate_shade_b

전체 분기: [st_gate_shade_b](../04_Dialogue_Database/st_gate_shade_b.md)

- 언제: 왕도 칼레단의 늘어진 그림자에게 말 걸기(칸 138,74) — 꺼짐(`gate_open`)
- 언제: 왕도 칼레단의 늘어진 그림자에게 말 걸기(칸 141,69) — 꺼짐(`gate_open`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_gate_shade_b.md#node-greet) | 시작 | 그림자가 벽에 붙은 제 몸을 손끝으로 더듬고 있습니다. 「[wave]…내 발… 여기 있었는데…[/wave]」 | `q0` |
| [q0](../04_Dialogue_Database/st_gate_shade_b.md#node-q0) | `greet` 1번 | 빛이 옮겨 가자 벽 아래로 두 발의 그림자가 길게 생깁니다. 「[wave]…아. 있다.[/wave]」 그림자가 발을 한 번 굴러 봅니다. 소리는 나지 않습니다. | — |

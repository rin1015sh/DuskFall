# 저녁의 집 수사 (amber_fields.debt_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_debt` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 black |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 50,88 | `debt_0` | 중립 | `act1_odric_blackmailed` | [st_debt_monk](../04_Dialogue_Database/st_debt_monk.md) | `data/maps/amber_fields.json:1181` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 50,93 | `debt_1` | 중립 | `act1_odric_blackmailed` | [st_debt_monk](../04_Dialogue_Database/st_debt_monk.md) | `data/maps/amber_fields.json:1192` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## 상황별 대사 전문

### 대화 st_debt_monk

전체 분기: [st_debt_monk](../04_Dialogue_Database/st_debt_monk.md)

- 언제: 호박 평원의 저녁의 집 수사에게 말 걸기(칸 50,88) — `act1_odric_blackmailed`
- 언제: 호박 평원의 저녁의 집 수사에게 말 걸기(칸 50,93) — `act1_odric_blackmailed`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_debt_monk.md#node-greet) | 시작 | 「바르탄 영주께서 약속을 물리셨다지요. 저희는 원망하지 않습니다. 다만 열 자리를 비워 두고 왔으니, 빈자리를 보러 나온 것뿐입니다.」 | `q0` |
| [q0](../04_Dialogue_Database/st_debt_monk.md#node-q0) | `greet` 1번 | 「빈 그릇을 오래 두면 금이 갑니다.」 수사는 그 말을 외운 것처럼 합니다. 손은 소매 속에 있습니다. | — |

# 재망토 기사 (calledan.gate_knight_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 기사 |
| 영어 이름 | Ashcloak Knight |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak_ally` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 122,64 | `gate_knight_0` | 중립 | `act3_with_ashcloak` | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | `data/maps/calledan.json:1474` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 122,68 | `gate_knight_1` | 중립 | `act3_with_ashcloak` | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | `data/maps/calledan.json:1475` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 해시계탑 정문 광장 | 121,66 | `gate_knight_2` | 중립 | `act3_with_ashcloak` | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | `data/maps/calledan.json:1476` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 해시계탑 정문 광장 | 120,69 | `gate_knight_3` | 중립 | `act3_with_ashcloak` | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | `data/maps/calledan.json:1477` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 calledan_ally_knight

전체 분기: [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) · 기획 메모: act3_with_ashcloak — 정문 광장에 선 재망토 기사.

- 언제: 왕도 칼레단의 재망토 기사에게 말 걸기(칸 122,64) — `act3_with_ashcloak`
- 언제: 왕도 칼레단의 재망토 기사에게 말 걸기(칸 122,68) — `act3_with_ashcloak`
- 언제: 왕도 칼레단의 재망토 기사에게 말 걸기(칸 121,66) — `act3_with_ashcloak`
- 언제: 왕도 칼레단의 재망토 기사에게 말 걸기(칸 120,69) — `act3_with_ashcloak`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_ally_knight.md#node-greet) | 시작 | 「[stern]등불은 우리가 붙잡는다. 너희는 문만 봐라. …카스가 이 자리에 섰어도 그렇게 말했을 거다.[/stern]」 | 끝 |

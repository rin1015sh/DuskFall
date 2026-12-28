# 등불 간수 (lightless_gaol.block_a)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 등불 간수 |
| 영어 이름 | Lamplit Turnkey |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lg_block` |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [등불 간수](../08_Combat_and_Character_Database/monsters.md#lg_turnkey) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 첫째 옥 > 옥사 | 21,11 | `block_a` | 중립 | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `data/maps/lightless_gaol.json:277` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 첫째 옥 > 옥사 | 44,12 | `block_b` | 중립 | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `data/maps/lightless_gaol.json:289` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | (이름 없는 구역 `guard_post`) > 옥사 | 24,18 | `post_a` | 중립 | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `data/maps/lightless_gaol.json:301` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/bone_knight.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [lg_turnkey/caught](../04_Dialogue_Database/lg_turnkey.md#node-caught) | **전투 시작/적대**: 등불 간수와 그 세력 |

## 상황별 대사 전문

### 대화 lg_turnkey

전체 분기: [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) · 기획 메모: 중립 간수 모두가 쓴다. 교대인 척하면 lg_pass(온 옥을 걸어 다닌다) — 간수장 대화가 그것을 알아본다.

- 언제: 빛 없는 옥의 등불 간수에게 말 걸기(칸 24,33) — 꺼짐(`lg_gate_up`)
- 언제: 빛 없는 옥의 등불 간수에게 말 걸기(칸 44,36) — 꺼짐(`lg_gate_up`)
- 언제: 빛 없는 옥의 사슬잡이 간수에게 말 걸기(칸 35,29) — 꺼짐(`lg_gate_up`)
- 언제: 빛 없는 옥의 등불 간수에게 말 걸기(칸 21,11) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`)
- 언제: 빛 없는 옥의 등불 간수에게 말 걸기(칸 44,12) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`)
- 언제: 빛 없는 옥의 등불 간수에게 말 걸기(칸 24,18) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`)
- 언제: 빛 없는 옥의 사슬잡이 간수에게 말 걸기(칸 27,16) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`)
- 언제: 빛 없는 옥의 등불 간수에게 말 걸기(칸 157,12) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`)
- 언제: 빛 없는 옥의 등불 간수에게 말 걸기(칸 165,4) — 꺼짐(`lg_gate_up`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_turnkey.md#node-greet) | 시작 | 간수는 당신 얼굴은 쳐다보지도 않습니다. 손에 등불이 있는지만 봅니다. 「[slow]…교대인가.[/slow]」 | `blank`, `caught`, `hand`, `orders`, `relief` |
| [orders](../04_Dialogue_Database/lg_turnkey.md#node-orders) | `greet` 3번 | 「등을 맡긴 분이 있다. 꺼지기 전에는 온다고 하셨다.」 간수는 거기서 말을 멈춥니다. 등불이 두 번 일렁이고 나서야 다음 말이 나옵니다. 「[sad][slow]…안 꺼지더군.[/slow][/sad]」 | `greet2` |
| [greet2](../04_Dialogue_Database/lg_turnkey.md#node-greet2) | `orders` 1번 | 그 이름을 듣자 간수의 등불이 조금 흔들립니다. 「그 이름을 아는구나. 그럼 묻자. [slow]밖은 밤이 되었나?[/slow]」 | `caught`, `notyet`, `relief` |
| [notyet](../04_Dialogue_Database/lg_turnkey.md#node-notyet) | `greet2` 1번 | 「[slow]그럼 계속 걸어야겠군.[/slow]」 간수는 등을 고쳐 들고 가던 길을 마저 갑니다. 발소리가 조금도 빨라지거나 느려지지 않습니다. | 끝 |
| [hand](../04_Dialogue_Database/lg_turnkey.md#node-hand) | `greet` 2번 성공 | 등자루를 쥔 손가락은 그대로 굳어서 펴지지도 않을 것 같습니다. 등불이 깜박이면 걸음이 멎고, 불이 살아나면 다시 걷습니다. 가만히 보니 벽에 걸린 등에서 등으로만 다닙니다. [b]등이 꺼진 구석[/b]으로는 고개도 돌리지 않습니다. | `caught`, `relief` |
| [blank](../04_Dialogue_Database/lg_turnkey.md#node-blank) | `greet` 2번 실패 | 등불에 눈이 부셔서 손이 잘 보이지 않습니다. 그런데 간수는 똑같은 불빛을 코앞에서 받으면서도 눈 한 번 깜박이지 않습니다. | — |
| [relief](../04_Dialogue_Database/lg_turnkey.md#node-relief) | `greet` 1번 성공; `greet` 6번; `greet2` 2번 성공; `hand` 1번 성공 | 「[slow]…교대.[/slow]」 간수는 그 말을 몇 번이고 입안에서 굴려 봅니다. 「[tired]십오 년 만이군. 스무 밤이었나.[/tired]」 그러고는 허리에서 표찰을 떼어 당신에게 건네줍니다. 이걸 달고 있으면 [b]다른 간수들도[/b] 당신을 돌아보지 않을 겁니다. | — |
| [caught](../04_Dialogue_Database/lg_turnkey.md#node-caught) | `greet` 1번 실패; `greet` 4번; `greet2` 2번 실패; `hand` 1번 실패 | 등불이 당신 눈높이까지 쑥 올라옵니다. 「얼굴이 없다. [b]표찰도 없다.[/b]」 그 말이 떨어지자마자 다른 등불들이 한꺼번에 이쪽으로 돌아섭니다. | 끝 |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | gate_hall | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 첫째 옥 | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | guard_post | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |

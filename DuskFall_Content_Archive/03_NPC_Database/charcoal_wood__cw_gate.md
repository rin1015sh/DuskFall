# 문지기 우그 (charcoal_wood.cw_gate)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 문지기 우그 |
| 영어 이름 | Ugg the Gatekeeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `cw_band` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [버그베어 전사](../08_Combat_and_Character_Database/monsters.md#bugbear_warrior) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 레오닉 — 점등인 = 거두는 '손', 옛 신하 · **받아들임** · 점등인 **카일렌 모르**: 칼레단 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람이 이제 저녁에 사람을 거둔다. 3막 해시계탑 문지기(새 몬스터, CR 9). 레오닉의 눈을 빌린 이유는 경계 밖을 보기 위해 — 헌납할 마을을 고르려고 · `docs/story/00_overview.md:297`
- · **관문지기의 죽음** · E1·E1b·E2 + `torvan_held_gate` · 그는 열린 관문을 지키다 쓰러진다. 그날 밤 관문으로 나온 사람이 사백 명. 리네가 커서 문 옆에 그의 이름을 새긴다. · `docs/story/companions.md:115`
- · **관문지기의 귀가** · E5 + `torvan_held_gate` · (E5는 다정한 끝맺음이라) 관문의 혼란이 없다. 그는 문 앞에서 저녁 하나를 리네와 보낸다. 그리고 살아서 늙는다. · `docs/story/companions.md:116`
- · **새 신의 문지기** · E3 · 주인공의 마지막 선택(끝을 남김/없앰)에 따라 위 둘 중 하나. · `docs/story/companions.md:118`
- · 레오닉 바르탄 · 워락 · 티플링 23 · 귀족 · 1막 후반 바르탄 장원 · 아버지의 인정, 점등인 계약 · 점등인이 해시계탑의 문지기 · `docs/story/00_overview.md:224`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | — | 19,22 | `cw_gate` | 중립 | 꺼짐(`cw_drove`) | [cw_gate](../04_Dialogue_Database/cw_gate.md) | `data/maps/charcoal_wood.json:135` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/orc_warrior.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [cw_gate/war](../04_Dialogue_Database/cw_gate.md#node-war) | **전투 시작/적대**: 문지기 우그와 그 세력 |

## 상황별 대사 전문

### 대화 cw_gate

전체 분기: [cw_gate](../04_Dialogue_Database/cw_gate.md) · 기획 메모: 숯굽는 숲 진영 문 — 들여보내는 까닭을 말해야 한다.

- 언제: 숯굽는 숲의 문지기 우그에게 말 걸기(칸 19,22) — 꺼짐(`cw_drove`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cw_deal`이면 → `deal`
- 말머리: `cw_let_in`이면 → `inside`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_gate.md#node-greet) | 시작 | 말뚝 문 앞에서 버그베어가 앞발을 내밉니다. 「[stern]멈춰.[/stern] 암호.」 한참 있다가 덧붙입니다. 「…암호가 뭔지는 나도 몰라. 오늘은 아무도 안 알려 줬어.」 | `buy`, `leave`, `move`, `pw`, `winter` |
| [buy](../04_Dialogue_Database/cw_gate.md#node-buy) | `greet` 1번 | 「사는 거야? 뺏는 거 말고?」 우그가 뒤를 보고 외칩니다. 「대장! [shout]손님이래![/shout]」 안에서 짧은 대답이 옵니다. 우그가 옆으로 비킵니다. 「무기는 칼집에. 안 그러면 내가 혼나.」 | 끝 |
| [winter](../04_Dialogue_Database/cw_gate.md#node-winter) | `greet` 2번 | 우그의 귀가 천천히 내려갑니다. 「[slow]…아는구나.[/slow] 들어가. 대장은 불 옆에 있어.」 | 끝 |
| [pw](../04_Dialogue_Database/cw_gate.md#node-pw) | `greet` 3번 | 우그가 아주 오래 생각합니다. 「[surprise]맞는 것 같은데.[/surprise]」 문이 열립니다. | 끝 |
| [move](../04_Dialogue_Database/cw_gate.md#node-move) | `greet` 4번 | 「싫어.」 우그가 망치를 듭니다. 「할 거야? 진짜로?」 | `leave`, `war` |
| [war](../04_Dialogue_Database/cw_gate.md#node-war) | `move` 1번 | 「[shout]적이다! 암호 틀린 적![/shout]」 | 끝 |
| [inside](../04_Dialogue_Database/cw_gate.md#node-inside) | 시작 | 「대장은 불 옆에 있어. 웃기지 마. 나도 해 봤는데 안 웃어.」 | 끝 |
| [deal](../04_Dialogue_Database/cw_gate.md#node-deal) | 시작 | 「[grin]이제 암호 있어. '이틀 굽고 하루 쉬고.'[/grin] 외우기 쉽지.」 | 끝 |
| [leave](../04_Dialogue_Database/cw_gate.md#node-leave) | `greet` 5번; `move` 2번 | 「응. 가. [tired]나도 가고 싶다.[/tired]」 | 끝 |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 말뚝 진영 | 거기 서. 대장이 부르지 않은 사람은 울타리 안에 못 들어간다. |

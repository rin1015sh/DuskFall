# 이름 없는 문지기 (calledan.lc_gatekeeper)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 이름 없는 문지기 |
| 영어 이름 | The Nameless Gatekeeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [영지 경비](../08_Combat_and_Character_Database/monsters.md#vartan_guard) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [마지막 손님](../05_Quest_Database/sq_last_cup.md)(퀘스트 단계 d) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 레오닉 — 점등인 = 거두는 '손', 옛 신하 · **받아들임** · 점등인 **카일렌 모르**: 칼레단 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람이 이제 저녁에 사람을 거둔다. 3막 해시계탑 문지기(새 몬스터, CR 9). 레오닉의 눈을 빌린 이유는 경계 밖을 보기 위해 — 헌납할 마을을 고르려고 · `docs/story/00_overview.md:297`
- · **관문지기의 죽음** · E1·E1b·E2 + `torvan_held_gate` · 그는 열린 관문을 지키다 쓰러진다. 그날 밤 관문으로 나온 사람이 사백 명. 리네가 커서 문 옆에 그의 이름을 새긴다. · `docs/story/companions.md:115`
- · **관문지기의 귀가** · E5 + `torvan_held_gate` · (E5는 다정한 끝맺음이라) 관문의 혼란이 없다. 그는 문 앞에서 저녁 하나를 리네와 보낸다. 그리고 살아서 늙는다. · `docs/story/companions.md:116`
- · **새 신의 문지기** · E3 · 주인공의 마지막 선택(끝을 남김/없앰)에 따라 위 둘 중 하나. · `docs/story/companions.md:118`
- · 레오닉 바르탄 · 워락 · 티플링 23 · 귀족 · 1막 후반 바르탄 장원 · 아버지의 인정, 점등인 계약 · 점등인이 해시계탑의 문지기 · `docs/story/00_overview.md:224`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 술집 '마지막 잔' > 술집 '마지막 잔' | 48,107 | `lc_gatekeeper` | 중립 | 항상 | [sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md) | `data/maps/calledan.json:661` |

겉모습: 인형 설정 `{"hair": "#4a3020", "skin": "#d8b090"}` · 그림 `res://assets/actors/monsters/steel_hill_guard.webp`

## 상황별 대사 전문

### 대화 sq_gatekeeper

전체 분기: [sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md) · 기획 메모: 마지막 손님 ④ — 그날 성문을 닫은 병사. 여관 숙박부의 '이름 모를 병사'(inn_ledger)로 풀린다.

- 언제: 왕도 칼레단의 이름 없는 문지기에게 말 걸기(칸 48,107) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lc_d`이면 → `done`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_gatekeeper.md#node-greet) | 시작 | 구석 자리에 갑옷을 벗지 않은 병사가 앉아 있습니다. 당신이 의자를 당기자 그가 먼저 말합니다. 「[stern]밖에서 왔나. 그럼 저 성문을 봤겠군.[/stern]」 그는 자기 두 손을 식탁 위에 올려놓고 있습니다. 증거라도 되는 것처럼. | `closed`, `leave`, `name` |
| [name](../04_Dialogue_Database/sq_gatekeeper.md#node-name) | `greet` 2번 | 「없다.」 대답이 빠릅니다. 여러 번 해 본 대답 같군요. 「그런 놈한테는 필요 없어.」 | `book`, `closed`, `leave` |
| [closed](../04_Dialogue_Database/sq_gatekeeper.md#node-closed) | `greet` 1번; `name` 2번 | 「명령이었다.」 그가 말합니다. 「해가 이상하니 문을 닫으라고. 밖에 줄이 서 있었어. [slow]마흔 명쯤.[/slow] 두드리더군. 나는 빗장을 걸고 열까지 셌다. 그러고 나니 [b]안이[/b] 조용해졌어. 밖이 아니라.」 | `blame`, `book`, `leave`, `lived` |
| [lived](../04_Dialogue_Database/sq_gatekeeper.md#node-lived) | `closed` 1번; `blame` 1번 | 병사의 손이 식탁 위에서 움찔합니다. 「…뭐라고?」 그는 열다섯 해 동안 문 안쪽에서만 생각했습니다. 밖에 남은 사람들은 [b]굳지 않았습니다.[/b] 「[tremble]거기 애도 있었어. 빨간 모자 쓴.[/tremble] …그 애가, 컸겠군.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [blame](../04_Dialogue_Database/sq_gatekeeper.md#node-blame) | `closed` 2번 | 「[slow]아니.[/slow] 그래서 여기 앉아 있는 거다.」 그는 화를 내지 않습니다. 차라리 누가 그 말을 해 주기를 기다린 사람 같습니다. 잔은 비어 있습니다. | `leave`, `lived` |
| [book](../04_Dialogue_Database/sq_gatekeeper.md#node-book) | `name` 1번; `closed` 3번 | 당신은 숙박부의 그 줄을 들려줍니다. 큰 해넘이제 전날, 어느 손님이 '내일 부를 이름' 칸에 적은 것입니다. 이름 모를 병사. 그가 오래 말이 없다가 투구를 벗습니다. 「…비 오는 날에 어떤 노인을 안에 들인 적이 있어. 규칙을 어기고. [slow]이름을 묻기에 안 가르쳐 줬지.[/slow] 혼날까 봐.」 그가 손을 식탁에서 내립니다. 「[b]아렌[/b]이다. 내 이름.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [done](../04_Dialogue_Database/sq_gatekeeper.md#node-done) | 시작 | 병사는 투구를 의자 위에 올려놓고 잔을 들고 있습니다. 「[slow]해 지면 문을 열어야지.[/slow] 그건 내가 한다.」 | 끝 |
| [leave](../04_Dialogue_Database/sq_gatekeeper.md#node-leave) | `greet` 3번; `name` 3번; `closed` 4번; `blame` 2번 | 그의 손은 식탁 위에 그대로 있습니다. | 끝 |

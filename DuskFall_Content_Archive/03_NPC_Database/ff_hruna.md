# 서리 거인 흐루나 (ff_hruna)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 서리 거인 흐루나 |
| 영어 이름 | Hruna of the Frost |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ff_giants` |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [서리 거인](../08_Combat_and_Character_Database/monsters.md#frost_giant) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ff_hruna`](../10_World_State_and_Flags/flags_def.md#dead_ff_hruna)이(가) 켜진다. |
| 관련 퀘스트 | [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md)(퀘스트 단계 hruna, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 흐름: 1) 어둠·바위 턱(기존) 2) 벽 문자 `cave_runes`(기존: '절벽 위 큰 놈은 열쇠를 목에 건다') 3) 짐 더미 조사 4) 상자(열쇠는 절벽 [1-04] 근처 고블린 거인? — 기존 raider_key_hint 유지) `docs/story/01_act1.md:112`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 거인이 앉은 둑 | 38,20 | `ff_hruna` | 중립 | 꺼짐(`dead_ff_hruna`) | [ff_hruna](../04_Dialogue_Database/ff_hruna.md) | `data/maps/frozen_ford.json:85` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ice_golem.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ff_hruna`](../10_World_State_and_Flags/flags_def.md#dead_ff_hruna) | 대화 [ff_orm](../04_Dialogue_Database/ff_orm.md) — 시작 노드 갈림(lone2)<br>대화 [ff_orm](../04_Dialogue_Database/ff_orm.md) — 시작 노드 갈림(lone)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md)(`ff_hruna`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low` — 장치 사용 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` — 장치 사용 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_up` — 장치 사용 조건<br>에필로그 `byroads/ff_ferry` — 에필로그 장면(꺼져 있어야 함)<br>에필로그 `byroads/ff_name` — 에필로그 장면 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [ff_hruna/war](../04_Dialogue_Database/ff_hruna.md#node-war) | **전투 시작/적대**: 서리 거인 흐루나와 그 세력 |

## 상황별 대사 전문

### 대화 ff_hruna

전체 분기: [ff_hruna](../04_Dialogue_Database/ff_hruna.md) · 기획 메모: 얼어붙은 여울 — 얼음 너머로 아이의 손을 잡고 있는 거인. 불을 막는다. 벌레를 죽이거나, 얼음 여는 차례를 알고 설득하면 허락한다.

- 언제: 얼어붙은 여울의 서리 거인 흐루나에게 말 걸기(칸 38,20) — 꺼짐(`dead_ff_hruna`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ff_thaw`이면 → `after`
- 말머리: `ff_hruna_yes`이면 → `wait`
- 말머리: `ff_worm_dead`이면 → `yes`
- 말머리: `ff_hruna_deal`이면 → `deal`
- 말머리: `ff_hruna_met`이면 → `family`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ff_hruna.md#node-greet) | 시작 | 언덕인 줄 알았던 것이 눈을 뜹니다. 거인은 한 손을 얼음에 붙인 채 고개만 돌려 당신을 봅니다. 「[slow]불을 들었느냐, 작은 것.[/slow]」 | `empty`, `family`, `no` |
| [empty](../04_Dialogue_Database/ff_hruna.md#node-empty) | `greet` 1번 | 「[tired]되었다.[/tired] 앉아라. 얼음은 밟지 말고.」 거인의 손 둘레만 눈이 없습니다. 얼음이 거울처럼 맑습니다. | `family` |
| [family](../04_Dialogue_Database/ff_hruna.md#node-family) | `greet` 2번; `empty` 1번; `no` 3번 | 「내 남자와 내 아이다. 얼음이 꺼졌고, 나는 아이의 손을 잡았다. [slow]그때 모든 것이 멈췄다.[/slow] 잡고는 있다. 얼음을 사이에 두고. 열다섯 해째.」 | `doubt`, `rest`, `worm`, `yes` |
| [rest](../04_Dialogue_Database/ff_hruna.md#node-rest) | `family` 1번 | 「한 번. 하루를 잤다. 깨어 보니 손이 [b]한 뼘[/b] 미끄러져 있었다. [drop]그 뒤로는 자지 않는다.[/drop]」 | `doubt` |
| [doubt](../04_Dialogue_Database/ff_hruna.md#node-doubt) | `family` 2번; `rest` 1번; `deal` 2번 | 「얼음이 녹으면 물이 된다. 나는 물에 빠진 것들을 보았다.」 거인의 숨이 당신의 눈썹에 서리로 앉습니다. 「너는 무엇을 보았느냐.」 | `leave`, `notyet`, `yes2` |
| [notyet](../04_Dialogue_Database/ff_hruna.md#node-notyet) | `doubt` 1번 실패; `doubt` 2번 실패 | 「말은 얼지 않아서 믿을 수가 없다.」 거인이 얼음으로 눈을 돌립니다. 「요즘 아이의 손이 따뜻하다. [slow]왜 그런지 알아 오면 듣겠다.[/slow] 동쪽 벼랑에 틈이 있다. 나는 못 들어간다.」 | 끝 |
| [worm](../04_Dialogue_Database/ff_hruna.md#node-worm) | `family` 3번; `deal` 1번 | 「[surprise]…따뜻해졌다고 생각했다.[/surprise] 아이의 손이.」 거인이 하마터면 얼음에서 손을 뗄 뻔합니다. 「나는 그 틈에 못 들어간다. 네가 가라. [b]그것을 죽이면 불을 허락하겠다.[/b]」 | 끝 |
| [deal](../04_Dialogue_Database/ff_hruna.md#node-deal) | 시작 | 「아직 따뜻하다.」 거인의 손끝이 얼음을 더듬습니다. 「동쪽 벼랑의 틈이다. [stern]서둘러라, 작은 것.[/stern]」 | `doubt`, `leave`, `worm` |
| [yes](../04_Dialogue_Database/ff_hruna.md#node-yes) | `family` 4번 | 거인이 얼음에 귀를 댑니다. 아주 오래. 「[slow]…얼음이 땀을 그쳤다.[/slow] 불을 들어라, 작은 것. 나는 손을 잡고 있겠다.」 | 끝 |
| [yes2](../04_Dialogue_Database/ff_hruna.md#node-yes2) | `doubt` 1번 성공; `doubt` 2번 성공 | 「물이 갈 데를 먼저 만든다….」 거인이 그 말을 입 안에서 굴립니다. 「불을 들어라. 네 말이 맞기를 빌어라. [stern]틀리면, 나는 이 손으로 너를 찾는다.[/stern]」 | 끝 |
| [wait](../04_Dialogue_Database/ff_hruna.md#node-wait) | 시작 | 「나는 여기 있다.」 거인의 손이 얼음을 덮고 있습니다. 「[whisper]불을 피우거든 말해 다오. 세게 잡아야 하니까.[/whisper]」 | 끝 |
| [no](../04_Dialogue_Database/ff_hruna.md#node-no) | `greet` 3번 | 「그러면 나를 치워라.」 거인이 남은 손으로 도끼를 끌어당깁니다. 얼음에 댄 손은 떼지 않습니다. | `family`, `leave`, `war` |
| [war](../04_Dialogue_Database/ff_hruna.md#node-war) | `no` 1번 | 거인이 한 손으로 일어섭니다. 「[whisper]잠깐만 놓으마.[/whisper]」 당신에게 한 말이 아닙니다. | 끝 |
| [after](../04_Dialogue_Database/ff_hruna.md#node-after) | 시작 | 서 있는 거인은 생각보다 훨씬 큽니다. 한 손에 아이가 매달려 있습니다. 「[smile]손이 저리다.[/smile] 열다섯 해 만에 처음으로 저리다.」 | `leave2`, `sword` |
| [sword](../04_Dialogue_Database/ff_hruna.md#node-sword) | `after` 1번; `after` 2번 | 「아직.」 거인이 깔고 앉았던 눈 속에서 긴 쇠붙이를 끄집어냅니다. 「내 동족을 베려고 만든 칼이다. [slow]누가 쓸까 봐 깔고 앉아 있었다.[/slow] 가져가라. 너는 쓸 수 있었는데 쓰지 않았다.」 | 끝 |
| [leave2](../04_Dialogue_Database/ff_hruna.md#node-leave2) | `after` 3번 | 아이가 당신에게 손을 흔듭니다. 잡히지 않은 쪽 손입니다. | 끝 |
| [leave](../04_Dialogue_Database/ff_hruna.md#node-leave) | `doubt` 3번; `deal` 3번; `no` 2번 | 거인의 눈은 벌써 얼음으로 돌아가 있습니다. | 끝 |

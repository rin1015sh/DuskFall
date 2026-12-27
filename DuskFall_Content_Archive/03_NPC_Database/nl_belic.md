# 채권관 벨리크 (nl_belic)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 채권관 벨리크 |
| 영어 이름 | Belic, Officer of Debts |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `nl_debt` |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [채권관 벨리크](../08_Combat_and_Character_Database/monsters.md#belic) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_nl_belic`](../10_World_State_and_Flags/flags_def.md#dead_nl_belic)이(가) 켜진다. |
| 관련 퀘스트 | [이름 대부계](../05_Quest_Database/sq_name_loans.md)(퀘스트 단계 belic, 퀘스트 단계 bribed (완료), 퀘스트 단계 free_dead (완료), 퀘스트 단계 free_evicted (완료), 퀘스트 단계 gone, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md) | 이름 대부계 > 이름의 서고 | 23,6 | `nl_belic` | 중립 | 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`) | [nl_belic](../04_Dialogue_Database/nl_belic.md) | `data/maps/name_library.json:17` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/deathfiend.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_nl_belic`](../10_World_State_and_Flags/flags_def.md#dead_nl_belic) | 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 gone<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_dead (완료)<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_stolen (완료)(꺼져 있어야 함)<br>에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [nl_belic/war](../04_Dialogue_Database/nl_belic.md#node-war) | **전투 시작/적대**: 채권관 벨리크와 그 세력 |

## 상황별 대사 전문

### 대화 nl_belic

전체 분기: [nl_belic](../04_Dialogue_Database/nl_belic.md) · 기획 메모: 이름의 서고 — 해가 멈춰 만기가 한 건도 오지 않은 채권관. 해가 지기를 누구보다 바란다. 싸우거나, 매수되거나, 규칙·법으로 몰아낼 수 있다.

- 언제: 이름의 서고의 채권관 벨리크에게 말 걸기(칸 23,6) — 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nl_names_free`이면 → `robbed`
- 말머리: `nl_belic_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nl_belic.md#node-greet) | 시작 | 뿔 달린 거구가 작은 안경을 고쳐 쓰고 일어나 정중히 허리를 굽힙니다. 「어서 오십시오. 이름 대부계입니다. 번호표는 뽑으셨습니까? [tired]…뽑지 않으셔도 됩니다. 다음 번호가 사백열둘인데, 부를 일이 없군요.[/tired]」 | `due`, `leave`, `loan`, `why` |
| [why](../04_Dialogue_Database/nl_belic.md#node-why) | `greet` 1번 | 「영혼은 요즘 [slow]거래가 없습니다.[/slow] 아무도 죽지를 않으니까요. 본사에서는 '유연하게 대처하라'고만 합니다.」 악마가 한숨을 쉽니다. 유황 냄새가 조금 납니다. 「이름은 가볍고, 쌓아 두기 좋고, [b]다들 거저인 줄 압니다.[/b]」 | `due`, `trick` |
| [due](../04_Dialogue_Database/nl_belic.md#node-due) | `greet` 2번; `why` 1번; `trick` 2번 | 「'다음 해가 뜰 때'입니다.」 악마가 창도 없는 벽을 봅니다. 「열다섯 해입니다. 만기가 한 건도 오지 않았습니다. [tired]저는 삼천 건의 서류를 들고 내일을 기다립니다.[/tired] 해를 풀려는 분들이 있다더군요. [grin]진심으로 응원합니다.[/grin]」 | `then`, `trick` |
| [then](../04_Dialogue_Database/nl_belic.md#node-then) | `due` 1번; `again` 1번 | 「전부 제 것이 됩니다. [slow]삼천 명이 한날한시에요.[/slow]」 벨리크가 안경을 닦습니다. 「아침 햇살을 받으며 눈을 뜨는데, 옆에 있는 사람을 뭐라고 불러야 할지 모르는 거지요. 울지는 않을 겁니다. [drop]뭘 잃었는지 모르니까요.[/drop]」 | `stop`, `void` |
| [trick](../04_Dialogue_Database/nl_belic.md#node-trick) | `why` 2번; `due` 2번 | 「속이다니요. [b]약정서에 다 있습니다.[/b]」 악마가 상처받은 얼굴로 서류를 가리킵니다. 「글씨가 작은 것은 종이를 아끼려고 그런 겁니다.」 | `due`, `leave` |
| [stop](../04_Dialogue_Database/nl_belic.md#node-stop) | `then` 1번 | 「그러시겠지요.」 악마가 서랍을 닫습니다. 「하지만 저는 세 들어 있는 몸이고, 월세도 밀리지 않았고, [b]조용히 합니다.[/b] 무슨 수로 막으시겠습니까?」 | `leave`, `void`, `war` |
| [void](../04_Dialogue_Database/nl_belic.md#node-void) | `then` 2번; `stop` 1번; `again` 2번 | 벨리크가 안경을 벗습니다. 이마에 땀이 맺혀 있습니다. 「…'왕의 이름책에 오를 수 있는 이름.' 책이 끝났으면, 오를 수 있는 이름도….」 그가 목소리를 낮춥니다. 「[whisper]옆방 감사관께는 말씀드리지 않으셨지요? 금화 천 닢. 못 들은 걸로 해 주십시오.[/whisper]」 | `auditor`, `bribe`, `war` |
| [bribe](../04_Dialogue_Database/nl_belic.md#node-bribe) | `void` 1번 | 「현명하십니다.」 자루는 묵직합니다. 벨리크가 손수 문까지 배웅합니다. 기다리는 방에서 누군가 번호표를 만지작거리는 소리가 들립니다. | 끝 |
| [auditor](../04_Dialogue_Database/nl_belic.md#node-auditor) | `void` 2번 | 「잠깐, 잠깐만요. [shake]잠깐만요![/shake]」 등 뒤에서 의자가 넘어집니다. | 끝 |
| [loan](../04_Dialogue_Database/nl_belic.md#node-loan) | `greet` 3번; `again` 3번 | 「물론입니다.」 악마의 얼굴이 [grin]환해집니다.[/grin] 「이름 하나에 금화 오백 닢. 이자 없음. 만기는 다음 해가 뜰 때. 만기에 원금을 갚으시면 이름은 돌려 드립니다. 여기, 그리고 여기에 서명하십시오.」 | `leave`, `sign` |
| [sign](../04_Dialogue_Database/nl_belic.md#node-sign) | `loan` 1번 | 펜이 종이를 긁는데, 글씨가 써지자마자 사라집니다. 돈은 진짜입니다. 동료가 당신을 부르려다 [drop]한 박자 멈춥니다.[/drop] 아주 잠깐이었습니다. 「…저기.」 | 끝 |
| [again](../04_Dialogue_Database/nl_belic.md#node-again) | 시작 | 「다시 오셨군요. [tired]오늘도 어제입니다.[/tired]」 벨리크가 도장에 묻은 먼지를 불어 냅니다. | `leave`, `loan`, `repay`, `then`, `void`, `war` |
| [repay](../04_Dialogue_Database/nl_belic.md#node-repay) | `again` 4번 | 「…만기 전에요?」 벨리크는 정말로 [surprise]놀란[/surprise] 듯합니다. 「그런 분은 처음입니다.」 종이 위에 당신의 이름이 천천히 돌아옵니다. 누군가 뒤에서 그 이름을 [smile]부릅니다.[/smile] | 끝 |
| [robbed](../04_Dialogue_Database/nl_belic.md#node-robbed) | 시작 | 벨리크가 빈 병 하나를 거꾸로 들고 있습니다. 탁, 탁. 아무것도 나오지 않습니다. 「삼천 건입니다.」 목소리가 아주 정중합니다. 「삼천 건. [stern]전액, 일시불로 청구하겠습니다.[/stern]」 | `flee`, `war` |
| [flee](../04_Dialogue_Database/nl_belic.md#node-flee) | `robbed` 2번 | 벨리크가 옆방의 문을 봅니다. 문틈에서 서리가 새어 나옵니다. 그가 안경을 챙기고, 도장을 챙기고, 화분을 챙깁니다. 「…저는 [whisper]휴가 중이었던 걸로[/whisper] 하겠습니다.」 유황 냄새만 남습니다. | 끝 |
| [war](../04_Dialogue_Database/nl_belic.md#node-war) | `stop` 2번; `void` 3번; `again` 5번; `robbed` 1번 | 「서면으로 해 주시면 좋았을 텐데요.」 벨리크가 안경을 접어 안주머니에 넣습니다. | 끝 |
| [leave](../04_Dialogue_Database/nl_belic.md#node-leave) | `greet` 4번; `trick` 1번; `stop` 3번; `loan` 2번; `again` 6번 | 「번호표는 [slow]꼭[/slow] 뽑아 가십시오.」 | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「벨리크 — 조기 상환을 요구한다」 | 약정 제구 조. 채권자가 위협을 느끼면 전액을 즉시 청구할 수 있습니다! | `data/monsters/belic.json:1` |

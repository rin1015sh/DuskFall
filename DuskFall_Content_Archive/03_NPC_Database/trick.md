# 거간꾼 트릭 (trick)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 거간꾼 트릭 |
| 영어 이름 | Trick the Broker |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_trick` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [거간꾼 트릭](../08_Combat_and_Character_Database/monsters.md#broker_trick) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_trick`](../10_World_State_and_Flags/flags_def.md#dead_trick), [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone)이(가) 켜진다. |
| 관련 퀘스트 | [시간 금고](../05_Quest_Database/sq_vault.md)(퀘스트 단계 gone (완료), 퀘스트 단계 kept (완료), 퀘스트 단계 returned (완료), 퀘스트 단계 ways, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 8 · 시간 금고 `sq_vault` · 하루장터 · 잠입·절도 · 거간꾼 트릭의 제안 · 지붕길 · 지붕 / 열쇠 / 말로 들어감 · 경보면 골렘이 깨어남 · 첫 시간(반지) · `docs/content_expansion/DESIGN.md:73`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 등 꺼진 골목 | 49,61 | `trick` | 중립 | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | [lm_trick](../04_Dialogue_Database/lm_trick.md) | `data/maps/lent_market.json:57` |

겉모습: 인형 설정 `{"accent": "#a84038", "hair": "#1e1a1a", "hair_style": "hair_swept", "outfit_parts": ["glove_left"], "skin": "#c8a080", "tunic": "#3a4a3a"}` · 그림 `res://assets/actors/monsters/raider_archer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_trick`](../10_World_State_and_Flags/flags_def.md#dead_trick) | 이름의 책 `trick` — 이름의 책에 적힘 |
| [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) | [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 gone (완료) |
| [`spared_trick`](../10_World_State_and_Flags/flags_stuv.md#spared_trick) | 이름의 책 `trick` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [lm_trick/fight](../04_Dialogue_Database/lm_trick.md#node-fight) | **전투 시작/적대**: 거간꾼 트릭와 그 세력 |

## 상황별 대사 전문

### 대화 lm_trick

전체 분기: [lm_trick](../04_Dialogue_Database/lm_trick.md) · 기획 메모: 8 시간 금고의 의뢰인. 반지: 건넴(returned — 값 400 또는 물약)·가짐(kept — 위협 또는 싸움)·조합에 돌려줌(sold, 살로메).

- 언제: 하루장터의 거간꾼 트릭에게 말 걸기(칸 49,61) — 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lm_heist_kept`이면 → `kept`
- 말머리: `lm_first_hour` 그리고 꺼짐(`lm_heist_sold`)이면 → `ring`
- 말머리: `lm_heist_known`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_trick.md#node-greet) | 시작 | 이 골목은 등이 꺼져 있는데도 트릭의 손은 제 빠르기로 움직입니다. 손가락 위로 동전 하나를 굴리는 솜씨가 여간 아닙니다. 몸에 모래를 꽤 지니고 있는 모양입니다. 「[proud]조합 모래를 제일 많이 훔친 사람을 만나셨네. 자랑이 아니라 이력서야. 큰 걸 같이 할 사람을 찾거든.[/proud]」 | `bye`, `offer` |
| [offer](../04_Dialogue_Database/lm_trick.md#node-offer) | `greet` 1번; `again` 1번 | 트릭이 손가락 셋을 펴 보입니다. 「지하 금고에 반지가 하나 있어. [gold]'첫 시간.'[/gold] 이 장터에서 처음 깎은 모래로 만든 거. 가져오면 사백. 길은 셋. 창구의 벨로를 말로 녹이든가, 창고 지붕을 타고 문서고 창으로 들어가든가, 야적장 밑에서 기어 올라가든가. 모래시계 차례를 틀리면 골렘이 일어나니까 읽고 뒤집어.」 | `bye`, `filed` |
| [filed](../04_Dialogue_Database/lm_trick.md#node-filed) | `offer` 2번 | 손가락 위를 구르던 동전이 멈춥니다. 「[stern]…모르고 온 거야? 골목 깨진 등 밑을 봐. 나는 그걸 보고 나서 이 일을 시작했어. 그 전에는 그냥 도둑이었고.[/stern]」 | `bye` |
| [again](../04_Dialogue_Database/lm_trick.md#node-again) | 시작 | 「[grin]빈손이네. 서두를 건 없어. 이 땅에서 제일 흔한 게 낮이니까.[/grin]」 | `bye`, `offer` |
| [ring](../04_Dialogue_Database/lm_trick.md#node-ring) | 시작 | 트릭이 동전을 떨어뜨리고는 줍지도 않습니다. 반지 쪽으로 손을 내밀다가 도로 거둡니다. 「[surprise]…염병, 진짜 가져왔네. [slow]그거 우리 할머니 거야.[/slow] 처음 들어온 사람. 묻어 주려고. 믿든 안 믿든 사백은 사백이고.[/surprise]」 | `given`, `keep`, `true`, `unsure` |
| [true](../04_Dialogue_Database/lm_trick.md#node-true) | `ring` 1번 성공 | 트릭은 반지를 보지 않으려고 애쓰고 있습니다. 값을 매기는 장사꾼이라면 오히려 뚫어져라 보았을 겁니다. | `gift`, `given`, `keep` |
| [unsure](../04_Dialogue_Database/lm_trick.md#node-unsure) | `ring` 1번 실패 | 당신은 트릭의 표정을 읽지 못합니다. 손이 떨리는 것은 보이는데, 욕심 때문인지 다른 것 때문인지는 알 수 없습니다. | `given`, `keep` |
| [given](../04_Dialogue_Database/lm_trick.md#node-given) | `ring` 2번; `true` 2번; `unsure` 1번; `keep` 2번 | 돈주머니에는 정확히 사백이 들어 있습니다. 트릭은 세어 보라는 말도 하지 않습니다. 골목 벽에서 벽돌 하나를 빼내 그 안에 반지를 넣고는, 벽돌을 도로 끼워 막습니다. 「[sad]가게 하나 차릴까 했는데. 오늘은 그냥 쉬련다.[/sad]」 | — |
| [gift](../04_Dialogue_Database/lm_trick.md#node-gift) | `true` 1번 | 트릭은 무슨 말을 하려다가 그만둡니다. 돈주머니 대신 허리띠에서 작은 병 셋을 풀어 당신에게 내밉니다. 「도둑 물건이지만 깨끗한 거야.」 그러고는 벽에서 벽돌 하나를 빼내 반지를 넣고, 다시 제자리에 끼워 놓습니다. | — |
| [keep](../04_Dialogue_Database/lm_trick.md#node-keep) | `ring` 3번; `true` 3번; `unsure` 2번 | 벽에 기대 있던 칼잡이 둘이 몸을 일으킵니다. 트릭의 얼굴에서도 웃음기가 가셨습니다. 「[stern]그건 안 돼. 딴 건 다 돼도 [b]그건 안 돼.[/b][/stern]」 | `backed`, `fight`, `given` |
| [backed](../04_Dialogue_Database/lm_trick.md#node-backed) | `keep` 1번 성공 | 트릭이 한 손을 들자 칼잡이들이 칼을 내립니다. 「[stern]끼고 다녀. 대신 낄 때마다 생각해. [slow]누구 한 시간인지.[/slow][/stern]」 | — |
| [fight](../04_Dialogue_Database/lm_trick.md#node-fight) | `keep` 1번 실패; `keep` 3번 | 트릭이 칼을 뽑아 듭니다. 「[angry]그건 못 들고 나가. [whisper]할머니, 미안. 좀 시끄러울 거야.[/whisper][/angry]」 말이 끝나기도 전에 칼이 당신에게 날아듭니다. | 끝 |
| [kept](../04_Dialogue_Database/lm_trick.md#node-kept) | 시작 | 트릭은 당신 손에 끼워진 반지를 보더니 고개를 돌려 버립니다. 「[fade]…잘 맞네.[/fade]」 | — |
| [bye](../04_Dialogue_Database/lm_trick.md#node-bye) | `greet` 2번; `offer` 1번; `filed` 1번; `filed` 2번; `again` 2번 | 트릭은 다시 손가락 위로 동전을 굴리기 시작합니다. | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 60% — 「트릭 — 연막」 | 흥정은 끝났고, 난 저쪽이야! | `data/monsters/broker_trick.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 본명은 아무도 모른다.

`data/content/name_lines.json:60`

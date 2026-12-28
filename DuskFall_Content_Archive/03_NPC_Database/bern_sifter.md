# 체질꾼 베른 (bern_sifter)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 체질꾼 베른 |
| 영어 이름 | Bern the Sifter |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_bern_sifter`](../10_World_State_and_Flags/flags_def.md#dead_bern_sifter)이(가) 켜진다. |
| 관련 퀘스트 | [모래의 출처](../05_Quest_Database/sq_sand_source.md)(퀘스트 단계 bern, 퀘스트 단계 witness, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 9 · 모래의 출처 `sq_sand_source` · 하루장터 · 숨은 사건·선택 · 모래 속의 손톱 · 체질꾼 · 폭로 / 불태움 / 지분을 받음 · 장터의 두 상태 · 체질꾼의 장갑 / 조합 인장 · `docs/content_expansion/DESIGN.md:74`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | (이름 없는 구역 `sift_yard`) | 67,59 | `bern` | 중립 | 꺼짐(`dead_bern_sifter`) | [lm_bern](../04_Dialogue_Database/lm_bern.md) | `data/maps/lent_market.json:325` |

겉모습: 인형 설정 `{"accent": "#d8d0c0", "hair": "#8a8074", "outfit_parts": ["glove_left"], "skin": "#c09070", "tunic": "#5a5044"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_bern_sifter`](../10_World_State_and_Flags/flags_def.md#dead_bern_sifter) | 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [체질꾼 베른](../03_NPC_Database/bern_sifter.md)(`bern`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `bern_sifter` — 이름의 책에 적힘 |
| [`spared_bern_sifter`](../10_World_State_and_Flags/flags_stuv.md#spared_bern_sifter) | 이름의 책 `bern_sifter` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lm_bern

전체 분기: [lm_bern](../04_Dialogue_Database/lm_bern.md) · 기획 메모: 9 모래의 출처. 깎은 사람. 문을 열어 주고(lm_sift_known), 설득하면 장종 때 증인이 된다. 장터가 풀려나면 장갑.

- 언제: 하루장터의 체질꾼 베른에게 말 걸기(칸 67,59) — 꺼짐(`dead_bern_sifter`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lm_gloves_given`이면 → `done`
- 말머리: `lm_market_freed`이면 → `gloves`
- 말머리: `lm_share`이면 → `signed`
- 말머리: `lm_bern_told`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_bern.md#node-greet) | 시작 | 베른이 야적장 상자에 앉아 있습니다. 장갑 낀 두 손을 무릎에 올려놓았는데, 서로 닿지 않게 하려는 듯 멀찍이 벌려 두었습니다. 「[wary]창고 일꾼입니다. 별것 안 옮겨요.[/wary]」 | `bye`, `shut`, `told` |
| [shut](../04_Dialogue_Database/lm_bern.md#node-shut) | `greet` 3번 실패 | 베른이 두 손을 얼른 겨드랑이에 넣어 감춥니다. 거친 손을 부끄러워하는 것치고는 너무 서두르는 것 같습니다. 「[wary]거칠어서요.[/wary]」 | `bye` |
| [told](../04_Dialogue_Database/lm_bern.md#node-told) | `greet` 1번; `greet` 2번; `greet` 3번 성공 | 베른은 대답을 미루다가, 제 장갑을 내려다보며 입을 엽니다. 「[sad]…지난달에 아는 손이 올라왔어요. 우리 동네 우편 마차 몰던 이. 손등에 덴 자국이 있어서 알았습니다. 상에 올라온 걸 보고도 줄을 들었어요. [slow]왼손부터 하는 게 규칙이라, 오른손은 아직 있습니다.[/slow][/sad]」 베른이 허리춤에서 열쇠를 꺼냅니다. 「[sad]문은 열어 두겠습니다. 가서 보세요. 저는 못 내려가요.[/sad]」 | `afraid`, `bye`, `witness` |
| [witness](../04_Dialogue_Database/lm_bern.md#node-witness) | `told` 1번 성공; `told` 3번; `again` 1번 성공 | 베른이 장갑 낀 손을 내려다봅니다. 「[sad]벗어야겠지요. 보여 주려면.[/sad]」 장갑 손가락 끝을 하나씩 당겨 보더니, 마음을 정했는지 고개를 끄덕입니다. 「[stern]종을 치세요. [drop]가겠습니다.[/drop][/stern]」 | — |
| [afraid](../04_Dialogue_Database/lm_bern.md#node-afraid) | `told` 1번 실패; `again` 1번 실패 | 「사람들이 제 손을 보면… [tremble]아니. 못 합니다.[/tremble] 문은 열어 뒀어요. 그건 할 수 있었습니다.」 | `bye` |
| [again](../04_Dialogue_Database/lm_bern.md#node-again) | 시작 | 베른은 말하면서도 야적장 쪽으로는 눈을 돌리지 않습니다. 「[sad]문은 열려 있습니다.[/sad]」 | `afraid`, `witness` |
| [signed](../04_Dialogue_Database/lm_bern.md#node-signed) | 시작 | 베른이 당신 목에 걸린 인장을 알아봅니다. 「[tired]…그렇군요.[/tired]」 더 묻지 않고 장갑을 도로 낍니다. 「[tired]내일도 내려가야겠네요.[/tired]」 | — |
| [gloves](../04_Dialogue_Database/lm_bern.md#node-gloves) | 시작 | 베른이 오늘은 맨손입니다. 손금마다 호박빛 가루가 박혀 있는데, 씻는다고 빠질 것 같지 않습니다. 벗어 둔 장갑은 깨끗이 빨아 놓았습니다. 「이제 필요 없습니다. 저는 밀밭에 가 있으려고요. 세워 놓은 사람들 어깨에 먼지가 앉아서. 털어 줄 사람은 있어야지요.」 | — |
| [done](../04_Dialogue_Database/lm_bern.md#node-done) | 시작 | 베른은 밀밭에서 막 돌아왔습니다. 소매에 먼지가 잔뜩 묻어 있습니다. 「다 털었습니다. 내일이면 또 앉겠지요. 그럼 내일 또 갑니다.」 | — |
| [bye](../04_Dialogue_Database/lm_bern.md#node-bye) | `greet` 4번; `shut` 1번; `told` 2번; `afraid` 1번 | 베른은 두 손이 서로 닿지 않게 벌린 채 그대로 앉아 있습니다. | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [lm_rally_talk/witness](../04_Dialogue_Database/lm_rally_talk.md#node-witness) | — | 「[sad]내가 깎았습니다. 열네 해 동안. 하루 품삯이 세 시간이었어요.[/sad]」 |

## 이름의 책에 적히는 줄(죽으면)

> 모래에서 이름을 골라내던 손.

`data/content/name_lines.json:7`

# 문지기 수사 가브 (gav)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 문지기 수사 가브 |
| 영어 이름 | Brother Gav, Keeper of the Stair |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `noon_gate` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [한낮의 파수 수사](../08_Combat_and_Character_Database/monsters.md#noon_warden) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_gav`](../10_World_State_and_Flags/flags_def.md#dead_gav), [`nh_gate_open`](../10_World_State_and_Flags/flags_klmn.md#nh_gate_open)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 하오체 · 옛 신분의 말. 남성·연장자만(2026-12-18 결정) · 오드릭(공석), 브렉, 페란, 하스킨, 욜, 가브, 하벨, 로엔 · `docs/story/VOICE_GUIDE.md:134`
- · 하벨·가브·욜(하오체 남성) · 하벨 = 끊어 보고하는 군인, 가브 = 외운 문답, 욜 = 확신에 찬 순례자 · `docs/story/VOICE_GUIDE.md:354`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 무너진 아랫계단 | 38,50 | `gav` | 중립 | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | [nh_gav](../04_Dialogue_Database/nh_gav.md) | `data/maps/noonhold.json:181` |

겉모습: 인형 설정 `{"accent": "#f0e0a8", "accent2": "#a8742a", "armor": "chain_shirt", "hair": "#2e241c", "hair_style": "hair_short", "outfit_parts": ["stole"], "skin": "#a87850", "tunic": "#d8c48a", "weapon": "spear"}` · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_gav`](../10_World_State_and_Flags/flags_def.md#dead_gav) | 이름의 책 `gav` — 이름의 책에 적힘 |
| [`nh_gate_open`](../10_World_State_and_Flags/flags_klmn.md#nh_gate_open) | 대화 [nh_gav](../04_Dialogue_Database/nh_gav.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [nh_gav](../04_Dialogue_Database/nh_gav.md) — 시작 노드 갈림(again) |
| [`spared_gav`](../10_World_State_and_Flags/flags_stuv.md#spared_gav) | 이름의 책 `gav` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [nh_gav/fight](../04_Dialogue_Database/nh_gav.md#node-fight) | **전투 시작/적대**: 세력 `noon_gate` |

## 상황별 대사 전문

### 대화 nh_gav

전체 분기: [nh_gav](../04_Dialogue_Database/nh_gav.md) · 기획 메모: 정문의 문지기. 표식을 보이면 '환자'로 들어간다(nh_admitted). 협곡·벼랑으로 돌아가면 만나지 않는다.

- 언제: 한낮 수도원의 문지기 수사 가브에게 말 걸기(칸 38,50) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)
- 언제: 구역 진입: 한낮 수도원 구역 「무너진 아랫계단」(`broken_stairs`) · 필요한 인물 `gav` — 꺼짐(`nh_gate_open`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nh_gate_open`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_gav.md#node-greet) | 시작 | 계단 끝에 창을 든 수사가 서 있습니다. 뜰에서 쏟아진 빛이 사방에서 비추는 바람에, 그에게는 그림자가 없습니다. 묻는 말과 답하는 말이 한 숨에 나옵니다. 「멈추시오. 묻겠소. 표식이 있소? 있으면 오르오. 없으면 처마에서 기다리오.」 | `fight`, `mark`, `pass`, `shoes`, `stay` |
| [mark](../04_Dialogue_Database/nh_gav.md#node-mark) | `greet` 1번 | 손등의 표식을 보자 가브가 창끝을 내립니다. 「잘 오셨소. 원장님은 꼭대기에 계시오. 신은 벗고, 이름은 명부에. 아프냐고 다들 묻는데, 금방이오. [slow]다들 금방이었소.[/slow]」 | `cured` |
| [cured](../04_Dialogue_Database/nh_gav.md#node-cured) | `mark` 1번 | 「[wary]묻기를, 표식은 남는가. 답하기를, [slow]하나도 남지 않았다.[/slow][/wary]」 그렇게 외우면서도 가브의 눈은 계단 아래로 가 있습니다. 신발들이 놓여 있는 쪽입니다. | — |
| [shoes](../04_Dialogue_Database/nh_gav.md#node-shoes) | `greet` 3번 | 가브가 창을 고쳐 쥡니다. 「[wary]견습 유니요. 참회방에 있소.[/wary]」 그다음은 외워 둔 말이 없는지 더듬거립니다. 「[sad]…치우라고 하셨소. 그 신들. [tremble]나는, 안 치웠소.[/tremble][/sad]」 | `pass` |
| [pass](../04_Dialogue_Database/nh_gav.md#node-pass) | `greet` 2번 성공; `greet` 4번 성공; `greet` 7번; `greet` 8번; `shoes` 1번 | 가브가 옆으로 한 걸음 비켜서서 길을 내줍니다. 「[wary]본당까지요. 숙사는 안 되오. …묻지 마시오. 그건 답을 못 배웠소.[/wary]」 | — |
| [stay](../04_Dialogue_Database/nh_gav.md#node-stay) | `greet` 2번 실패 | 창이 내려와 길을 가로로 막습니다. 「[stern]볼일이 있으면 부르심을 받소. 원장님은 아무도 부르신 적이 없소.[/stern]」 | 끝 |
| [fight](../04_Dialogue_Database/nh_gav.md#node-fight) | `greet` 4번 실패; `greet` 5번 | 「묻기를, 한낮을 더럽히는 자를 [shout]어찌하는가![/shout]」 이번에는 답을 외우지 않습니다. 대신 그의 창끝에 [gold]빛[/gold]이 고이기 시작합니다. | 끝 |
| [again](../04_Dialogue_Database/nh_gav.md#node-again) | 시작 | 가브는 계단 아래를 내려다보고 있습니다. 창을 쥔 손을 보니 샌들 끈 한 가닥이 감겨 있습니다. | — |

## 이름의 책에 적히는 줄(죽으면)

> 문을 열어 줄 때마다 신발을 털라고 했다.

`data/content/name_lines.json:15`

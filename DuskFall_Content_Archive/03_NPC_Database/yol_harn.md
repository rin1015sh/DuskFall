# 욜 하른 (yol_harn)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 욜 하른 |
| 영어 이름 | Yol Harn |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `eaves`, `noon_kept` — 공동체 처마 밑 |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_yol_harn`](../10_World_State_and_Flags/flags_def.md#dead_yol_harn)이(가) 켜진다. |
| 관련 퀘스트 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md)(퀘스트 단계 yol_free, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 순례자 처마 | 46,67 | `yol_eaves` | 중립 | `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`) | [nh_yol](../04_Dialogue_Database/nh_yol.md) | `data/maps/noonhold.json:91` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | (이름 없는 구역 `noon_dorm`) > 수사 숙사 | 182,9 | `yol_cell` | 중립 | 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`) | [nh_yol](../04_Dialogue_Database/nh_yol.md) | `data/maps/noonhold.json:130` |

겉모습: 인형 설정 `{"hair": "#2e241c", "hair_style": "hair_short", "skin": "#b88860", "tunic": "#5a6a7a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_yol_harn`](../10_World_State_and_Flags/flags_def.md#dead_yol_harn) | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `yol_harn` — 이름의 책에 적힘 |
| [`spared_yol_harn`](../10_World_State_and_Flags/flags_stuv.md#spared_yol_harn) | 이름의 책 `yol_harn` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 nh_yol

전체 분기: [nh_yol](../04_Dialogue_Database/nh_yol.md) · 기획 메모: 스스로 타러 온 사람. 헤스타의 샌들, 증거, 설득 가운데 하나로 마음을 돌린다. 하룬과 손잡으면 정오에 든다(nh_yol_burned).

- 언제: 한낮 수도원의 욜 하른에게 말 걸기(칸 46,67) — `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`)
- 언제: 한낮 수도원의 욜 하른에게 말 걸기(칸 182,9) — 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nh_yol_free`이면 → `home`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_yol.md#node-greet) | 시작 | 남자는 벽을 보고 앉아 있습니다. 문이 열렸는데도 돌아보지 않습니다. 얼마나 문질러 씻었는지 손등이 다 헐었습니다. 「난 갇힌 게 아니오. 차례를 받은 거요. 내일 정오라오. 여긴 늘 정오지만, [slow]내 정오는 내일이오.[/slow]」 | `hesta`, `leave`, `no`, `proof` |
| [hesta](../04_Dialogue_Database/nh_yol.md#node-hesta) | `greet` 1번 | 그제야 욜이 고개를 돌립니다. 「…끈은 달았소?」 당신의 대답을 듣고 그가 일어서는데, 무릎이 한 번에 펴지지 않습니다. 「[sad]그 사람은 끈을 맨 나중에 달아. 내가 온 다음에 길이를 재려고. [tremble]화났겠군. 많이 났겠어.[/tremble][/sad]」 | — |
| [proof](../04_Dialogue_Database/nh_yol.md#node-proof) | `greet` 2번; `greet` 3번 성공; `greet` 4번; `greet` 6번 | 욜이 헐어 버린 제 손등을 들여다봅니다. 「[sad]나 하나 타는 건 괜찮다고 믿었소. 이게 없어지기만 하면 되니까. 그런데 [slow]재는 그 사람이 받게 되겠군.[/slow] 그건… 생각을 안 했소.[/sad]」 그러고는 소매를 내려 표식을 덮습니다. 「내려가겠소.」 | — |
| [no](../04_Dialogue_Database/nh_yol.md#node-no) | `greet` 3번 실패 | 「[stern]나와서 안 보이는 게 아니라, 나아서 간 거요. [slow]나을 사람은 의심하지 않소.[/slow] 그래서 낫는 거요.[/stern]」 그는 다시 벽을 보고 앉아, 헐어 버린 손등을 다른 손으로 덮습니다. | 끝 |
| [leave](../04_Dialogue_Database/nh_yol.md#node-leave) | `greet` 5번 | 「[sad]고맙소. 말리지 않은 사람은 처음이오.[/sad]」 욜은 끝내 돌아보지 않습니다. 그런데 고맙다면서도 어깨는 축 내려앉습니다. | 끝 |
| [home](../04_Dialogue_Database/nh_yol.md#node-home) | 시작 | 욜이 표식이 그대로 남은 손등을 펴 보입니다. 「[smile]손은 그대로요. 이 사람이 이쪽 손을 잡고 자오. 바꿔 달라고 했더니 싫다는구려.[/smile]」 | — |

## 이름의 책에 적히는 줄(죽으면)

> 하른 집안의 문패에 아직 이름이 있다.

`data/content/name_lines.json:63`

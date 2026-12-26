# 사냥꾼 게르트 (nh_gert)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 사냥꾼 게르트 |
| 영어 이름 | Gert the Hunter |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `eaves` — 공동체 처마 밑 |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_nh_gert`](../10_World_State_and_Flags/flags_def.md#dead_nh_gert)이(가) 켜진다. |
| 관련 퀘스트 | [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md)(퀘스트 단계 bait, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 평상시 · 버릇인 인물만 1단계 · 보르스, 라스코, 마디, 게르트 · `docs/story/VOICE_GUIDE.md:114`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 순례자 처마 | 50,69 | `gert` | 중립 | 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`) | [nh_gert](../04_Dialogue_Database/nh_gert.md) | `data/maps/noonhold.json:39` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 순례자 처마 | 50,69 | `gert_back` | 중립 | `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`) | [nh_gert](../04_Dialogue_Database/nh_gert.md) | `data/maps/noonhold.json:52` |

겉모습: 인형 설정 `{"accent": "#5a3a26", "hair": "#8a8074", "hair_style": "hair_short", "outfit_parts": ["glove_left"], "skin": "#a87850", "tunic": "#4a4a34"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_nh_gert`](../10_World_State_and_Flags/flags_def.md#dead_nh_gert) | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `nh_gert` — 이름의 책에 적힘 |
| [`spared_nh_gert`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_gert) | 이름의 책 `nh_gert` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 nh_gert

전체 분기: [nh_gert](../04_Dialogue_Database/nh_gert.md) · 기획 메모: 와이번을 십 년 이웃으로 둔 사냥꾼. 미끼 방법을 알려 준다.

- 언제: 한낮 수도원의 사냥꾼 게르트에게 말 걸기(칸 50,69) — 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`)
- 언제: 한낮 수도원의 사냥꾼 게르트에게 말 걸기(칸 50,69) — `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nh_gert_paid`이면 → `calm`
- 말머리: `nh_wyvern_slain`이면 → `slain`
- 말머리: `nh_wyvern_left`이면 → `left`
- 말머리: `nh_gert_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_gert.md#node-greet) | 시작 | 한쪽 팔을 묶은 사냥꾼이 이로 활줄을 물어 당기고 있습니다. 「벼랑길로 갈 거면 유언부터 해 둬. 파란 와이번이야. 열흘째 염소고 사람이고 안 가려. 빌어먹을, 원래 그런 놈이 아니었는데.」 | `before`, `bye`, `how` |
| [before](../04_Dialogue_Database/nh_gert.md#node-before) | `greet` 1번 | 「십 년을 이웃으로 살았지. 그쪽은 위에서, 나는 아래서. 눈이 마주치면 서로 돌아갔어. 열흘 전부터 계단을 뒤져. 먹지도 않고 뒤져. 뭘 찾는 거야, 저건.」 | `egg`, `how` |
| [egg](../04_Dialogue_Database/nh_gert.md#node-egg) | `before` 1번; `again` 1번 | 게르트가 당기던 활줄을 놓습니다. 「[angry]샌들이면 수사들이지. 뭐 하러… 아. 정오에 알이 깨면 저녁을 모르는 짐승이 된다, 뭐 그런 개소리겠지.[/angry]」 그러다 묶은 제 팔을 내려다봅니다. 「[sad]내가 쏜 게 배였어. 새끼 찾는 놈 배를. …[shake]젠장.[/shake][/sad]」 | `bye`, `how` |
| [how](../04_Dialogue_Database/nh_gert.md#node-how) | `greet` 2번; `before` 2번; `egg` 2번; `again` 2번 | 「미끼지. 벼랑길 끝 말뚝에 염소를 매고 피를 뿌려. 위에 바위 둘을 괴어 놨어. 쐐기를 쏘면 굴러. 그 자리로 부르면 반은 이긴 거야. 둥지로 올라가면 날갯짓에 날아가. 나처럼.」 | `bye` |
| [slain](../04_Dialogue_Database/nh_gert.md#node-slain) | 시작 | 게르트는 비늘을 한 장씩 뒤집어 보다가, 배 쪽 비늘 하나에서 손을 멈춥니다. 거기에는 화살 자국이 나 있습니다. 「좋은 비늘이야. 십 년을 봤는데 [slow]이렇게 가까이서는 처음이네.[/slow]」 | — |
| [left](../04_Dialogue_Database/nh_gert.md#node-left) | 시작 | 게르트가 빈 화살통을 당신 앞에 내려놓습니다. 「서쪽 능선 너머로 갔어. 발에 뭘 쥐고. 눈이 마주쳤는데, 서로 돌아갔지. 옛날처럼. 이건 이제 됐어. 가져가.」 | — |
| [calm](../04_Dialogue_Database/nh_gert.md#node-calm) | 시작 | 게르트가 염소에게 풀을 먹이며 이름을 부릅니다. 미끼로 쓰려던 그 염소에게, 이제는 이름이 생겼습니다. | — |
| [again](../04_Dialogue_Database/nh_gert.md#node-again) | 시작 | 「아직 저 위에 있어. 저놈도 나도 잠을 안 자.」 | `bye`, `egg`, `how` |
| [bye](../04_Dialogue_Database/nh_gert.md#node-bye) | `greet` 3번; `egg` 1번; `how` 1번; `again` 3번 | 「죽지 마. 묻어 줄 팔이 하나밖에 없어.」 말을 마치기가 무섭게 게르트는 다시 활줄을 입에 뭅니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 한낮에 사냥하는 법을 알았다.

`data/content/name_lines.json:42`

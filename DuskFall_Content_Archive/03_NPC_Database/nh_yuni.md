# 치유사 유니 (nh_yuni)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 견습 수사 유니, 치유사 유니 |
| 영어 이름 | Yuni the Healer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `mill`, `eaves`, `noon_kept` — 공동체 물방앗간 사람들, 처마 밑 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [처마 밑 보따리](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni)이(가) 켜진다. |
| 관련 퀘스트 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md)(퀘스트 단계 truth, 퀘스트 단계 yuni, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 돌아오는 사람**: 견습 수도사 **유니** — 풀려나면 2막 호박 평원에 치유사로. `docs/content_expansion/DESIGN.md:37`
- · 4 · 사라진 순례자 `sq_pilgrims` · 한낮 수도원 · 수사·구조 · 계단의 신발 · 견습 유니 · 순례 명부 · 증거로 폭로 / 잠입해 빼냄 / 원장과 싸움 · 수도원의 두 상태 · 정오의 연고, 유니 · `docs/content_expansion/DESIGN.md:69`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 41,110 | `yuni_mill` | 중립 | `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) | [nh_yuni_mill](../04_Dialogue_Database/nh_yuni_mill.md) | `data/maps/amber_fields.json:1414` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 순례자 처마 | 35,70 | `yuni_eaves` | 중립 | `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) | [nh_yuni](../04_Dialogue_Database/nh_yuni.md) | `data/maps/noonhold.json:104` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | (이름 없는 구역 `noon_dorm`) > 수사 숙사 | 180,8 | `yuni_cell` | 중립 | 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) | [nh_yuni](../04_Dialogue_Database/nh_yuni.md) | `data/maps/noonhold.json:117` |

겉모습: 인형 설정 `{"accent": "#8a9a8a", "accent2": "#a8742a", "hair": "#3a2a1e", "hair_style": "hair_messy", "outfit_parts": ["shawl"], "skin": "#d8b090", "tunic": "#c8b478"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni) | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `nh_yuni` — 이름의 책에 적힘 |
| [`spared_nh_yuni`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_yuni) | 이름의 책 `nh_yuni` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 nh_yuni_mill

전체 분기: [nh_yuni_mill](../04_Dialogue_Database/nh_yuni_mill.md) · 기획 메모: 2막 물방앗간 — 유니를 풀어 주었을 때만(nh_yuni_free).

- 언제: 호박 평원의 치유사 유니에게 말 걸기(칸 41,110) — `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_yuni_mill.md#node-greet) | 시작 | 유니가 그늘에 앉아 몸이 느려진 사람의 손을 주무르고 있습니다. 곁에 있는 것은 물 대야와 헝겊뿐이고, 거울은 보이지 않습니다. 「[smile]왔어요? 여기 사람들은 빛을 쐬면 오히려 더 느려져요. 그래서 그늘에서 해요. 손으로요.[/smile]」 | `help`, `salve` |
| [help](../04_Dialogue_Database/nh_yuni_mill.md#node-help) | `greet` 1번 | 「낫게는 못 해요. 덜 무섭게는 해요. 옆에 누가 있으면 느려지는 게 덜 무섭대요.」 유니가 명부에 이름을 하나 적습니다. 수도원 명부와 달리, 여기에는 [b]나간 날[/b]을 적는 칸도 하나씩 채워지고 있습니다. | `salve` |
| [salve](../04_Dialogue_Database/nh_yuni_mill.md#node-salve) | `greet` 2번; `help` 1번 | 「[proud]많이 만들었어요. 덴 데 말고 다른 데도 들어요. 원장님 것보다 내 게 나아요. …이런 말 하면 참회방인데. 이제 해도 되죠?[/proud]」 | — |

### 대화 nh_yuni

전체 분기: [nh_yuni](../04_Dialogue_Database/nh_yuni.md) · 기획 메모: 신발을 놓은 견습. '표식만 태우는 법은 없다'(nh_brand_truth). 풀려나면 2막 호박 평원 물방앗간의 치유사.

- 언제: 한낮 수도원의 견습 수사 유니에게 말 걸기(칸 35,70) — `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`)
- 언제: 한낮 수도원의 견습 수사 유니에게 말 걸기(칸 180,8) — 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nh_yuni_salve`이면 → `eaves2`
- 말머리: `nh_yuni_free`이면 → `eaves`
- 말머리: `nh_yuni_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_yuni.md#node-greet) | 시작 | 좁은 방 안에 두 사람이 갇혀 있습니다. 어린 수사가 당신을 보자마자 입에 손가락을 댑니다. 「[wary][whisper]큰 소리 내면 숙사 지기가 와요.[/whisper] 계단에 신발 보셨어요? 그거 보고도 올라오셨어요?[/wary]」 | `noon`, `shoes` |
| [shoes](../04_Dialogue_Database/nh_yuni.md#node-shoes) | `greet` 1번 | 「말로 하면 안 믿으니까요. 다들 낫고 싶어서 오는데, 내가 '가지 마세요' 하면 원장님께 일러요. 신발은 이르지 못하잖아요.」 유니가 옆에 앉은 욜을 봅니다. 욜은 못 들은 척 벽만 보고 있습니다. | `noon` |
| [noon](../04_Dialogue_Database/nh_yuni.md#node-noon) | `greet` 2번; `shoes` 1번 | 「거울 일곱을 손등에 모아요. '표식은 타고 사람은 남는다.' 그렇게 외워요. 표식은 정말 없어져요. [red]근데 빛이 안 멈춰요.[/red] 원장님은 다음엔 멈춘댔어요. 스물두 번을요.」 유니가 소매를 끌어 내리지만, 당신은 팔에 덴 자국을 이미 보았습니다. 「[sad]내가 거울을 잡고 있었어요. [b]표식만 태우는 법은 없어요.[/b] 이제 알아요.[/sad]」 | `free`, `wait` |
| [again](../04_Dialogue_Database/nh_yuni.md#node-again) | 시작 | 「[wary][whisper]갔나요? 숙사 지기요.[/whisper][/wary]」 | `free`, `wait` |
| [wait](../04_Dialogue_Database/nh_yuni.md#node-wait) | `noon` 2번; `again` 2번 | 「'기다림은 한낮의 기도다.' …이건 진짜로 잘해요. 여기선 시간이 안 가니까.」 | 끝 |
| [free](../04_Dialogue_Database/nh_yuni.md#node-free) | `noon` 1번; `again` 1번 | 「지하에 [b]재 버리는 구멍[/b]이 있어요. 협곡으로 나가요. 재 내리는 게 내 일이었어요.」 방을 나서던 유니가 문간에서 신발장을 돌아봅니다. 주인 없는 신발이 스물두 켤레입니다. 「[sad]…저건 나중에 가지러 올게요. [tremble]꼭요.[/tremble][/sad]」 | — |
| [eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) | 시작 | 유니가 처마 끝에 신발을 한 켤레씩 늘어놓고 있습니다. 「이름을 외우고 있었어요. 명부는 원장님 거지만 이름은 아니잖아요. 이거 드릴게요. 덴 데 바르는 건데, 내가 만들었어요.」 | `heir` |
| [eaves2](../04_Dialogue_Database/nh_yuni.md#node-eaves2) | 시작 | 「동쪽에 아픈 사람이 많대요. 느려지는 병이요. 나는 빛으로 고치는 건 이제 안 해요. 손으로 할 거예요.」 | `heir` |
| [heir](../04_Dialogue_Database/nh_yuni.md#node-heir) | `eaves` 2번; `eaves2` 2번 | 「제가 메고 있어요. 매듭을 풀 줄 몰라서 반은 못 꺼내요. 할머니가 다시 묶으러 오실 것 같아서 자르지는 않았어요.」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 우리 상처도 꿰맨 적이 있다.

`data/content/name_lines.json:44`

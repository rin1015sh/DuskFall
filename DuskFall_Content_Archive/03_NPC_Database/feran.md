# 페란 (feran)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 페란 |
| 영어 이름 | Peran |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `amber_folk` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_feran`](../10_World_State_and_Flags/flags_def.md#dead_feran)이(가) 켜진다. |
| 관련 퀘스트 | [입장료](../05_Quest_Database/cq_orso.md)(퀘스트 단계 confessed, 퀘스트 단계 lied, 퀘스트 단계 paid) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 기회주의 루트 전용 동료 **오르소 케인** · 장원 지하실 [1-S06] 영입 → 유물 창고 → [2-S02] 빚쟁이에게 넘기기 가능 · [2-S07] 페란 → [3-01] 어머니. 대화 7개(+ `debt_collector`), `cq_orso`·`sq_deferred_tithe`, 에필로그 7줄 · `docs/story/00_overview.md:455`
- 호박 평원 [2-S07]:** 3년 전 오르소가 노래를 부르며 반지를 빼 간 굳은 여인, 그 곁의 남편 페란(늘어짐 — 아내를 쫓아 들어왔다). `orso_toll` — 고백 `orso_confessed`(어머니의 은방울 목걸이를 건넴) / [기만 15] 거짓말 `orso_lied` / 금화 100 `orso_paid_off`. `docs/story/companions.md:589`
- · 남성 인물 · 하오체 그대로(오드릭·브렉·페란·하스킨 등) · `docs/story/00_overview.md:466`
- 장소: `amber_fields` 동쪽 — 굳은 여인과 아주 느리게 움직이는 남편 페란(늘어짐, 3년 전 아내를 쫓아 들어옴) `docs/story/02_act2.md:414`
- 계기: 오르소 동행 시 구역 진입(H6) / 없으면 페란 클릭 — 짧은 대화(greet → leave) `docs/story/02_act2.md:415`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `feran`) | 129,63 | `feran` | 중립 | 항상 | [orso_toll](../04_Dialogue_Database/orso_toll.md) | `data/maps/amber_fields.json:628` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_feran`](../10_World_State_and_Flags/flags_def.md#dead_feran) | 이름의 책 `feran` — 이름의 책에 적힘 |
| [`spared_feran`](../10_World_State_and_Flags/flags_stuv.md#spared_feran) | 이름의 책 `feran` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 orso_toll

전체 분기: [orso_toll](../04_Dialogue_Database/orso_toll.md) · 기획 메모: [C-오르소-2] 호박 평원 동쪽. 3년 전 오르소가 반지를 턴 굳은 여인과, 아내를 찾아 들어온 남편 페란(늘어짐). 고백(orso_confessed)·거짓말(orso_lied)·돈(orso_paid_off).

- 언제: 호박 평원의 페란에게 말 걸기(칸 129,63) — 조건 없음(항상)
- 언제: 구역 진입: 호박 평원 구역 「feran」(`feran`) · 필요한 인물 `feran` — [동행: orso]
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`orso_paid_off` 또는 `orso_confessed` 또는 `orso_lied`)이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/orso_toll.md#node-greet) | 시작 | 굳은 여인 곁에 한 남자가 있습니다. 여인의 맨손가락을 감싸 쥐고 있는데, 움직임이 이상하리만치 느립니다. 그 고개가 천천히 오르소 쪽으로 돕니다. 「[stern][slow]…그 노래.[/slow] 3년 전에 들었소. 아내가 굳은 걸 알고 쫓아 들어왔더니 손에 반지가 없었지. 누가 노래를 부르며 가져갔다고, 들판의 아이가 말해 줬소.[/stern]」 | `leave`, `orso` |
| [orso](../04_Dialogue_Database/orso_toll.md#node-orso) | `greet` 1번 | 오르소가 당신에게만 들리게 목소리를 낮춥니다. 오르소: 「[sad][whisper]…입장료였어. 내가 그렇게 불렀지. 노래 한 곡에 반지 하나.[/whisper][/sad]」 늘 하던 대로 웃어 보이려는데, 이번에는 입꼬리가 따라 주지 않습니다. | `caught`, `confessed`, `lied`, `paid` |
| [confessed](../04_Dialogue_Database/orso_toll.md#node-confessed) | `orso` 1번; `caught` 1번 | 오르소: 「[sad][drop]내가 가져갔어.[/drop] 칼레단 갈 여비로 팔아서, 이제 없어.[/sad]」 오르소가 목에서 은방울 목걸이를 풀어 내밉니다. 오르소: 「[sad]이건 우리 엄마가 준 거야. 반지값은 못 돼. 그래도 받아.[/sad]」 페란은 방울을 손바닥에 올려놓고 들여다봅니다. 「[tired]…돌려받을 것은 반지가 아니었소. 이 사람이 깨어날 때 누가 곁에 있느냐지. 가시오.[/tired]」 | 끝 |
| [caught](../04_Dialogue_Database/orso_toll.md#node-caught) | `orso` 2번 실패 | 남자가 고개를 젓습니다. 「[calm]반음 낮은 줄까지, 아이가 흉내 낸 그대로요. 당신 어머니는 아시오? [shake]아들이 산 사람 손에서 반지를 빼 먹고사는 걸.[/shake][/calm]」 어머니 이야기가 나오자 오르소의 얼굴에서 웃음이 사라집니다. 무슨 말이든 농담으로 받던 사람이 이번에는 대꾸를 못 합니다. | `confessed` |
| [lied](../04_Dialogue_Database/orso_toll.md#node-lied) | `orso` 2번 성공 | 페란은 당신이 아니라 오르소의 입을 보고 있습니다. 「[stern]…그렇소? 그럼 그 가수를 만나거든 전해 주시오. [slow]노래는 좋았다고.[/slow][/stern]」 한마디쯤 받아칠 만한데, 오르소는 대답할 때를 놓치고 맙니다. | 끝 |
| [paid](../04_Dialogue_Database/orso_toll.md#node-paid) | `orso` 3번 | 페란이 금화를 받아 아내의 굳은 손에 쥐여 줍니다. 굳은 손가락은 금화를 문 채 그대로 멈춥니다. 「깨어나면 반지를 사 주겠소. …그때까지는 이 사람이 들고 있겠지.」 | 끝 |
| [leave](../04_Dialogue_Database/orso_toll.md#node-leave) | `greet` 2번 | 남자는 대답 없이 아내의 손가락을 계속 감싸 쥐고 있습니다. | 끝 |
| [settled](../04_Dialogue_Database/orso_toll.md#node-settled) | 시작 | 페란은 아내의 손가락을 감싸 쥔 채 당신을 돌아보지 않습니다. 더 할 말은 없는 모양입니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 밭에 등을 걸던 사람.

`data/content/name_lines.json:14`

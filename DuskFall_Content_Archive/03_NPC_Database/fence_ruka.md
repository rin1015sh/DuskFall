# 루카 (fence_ruka)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 루카 |
| 영어 이름 | Ruka |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [이름 없는 가게](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_fence_ruka`](../10_World_State_and_Flags/flags_def.md#dead_fence_ruka), [`dead_ruka`](../10_World_State_and_Flags/flags_def.md#dead_ruka)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 그가 원하는 것:** 끝이 없는 세상. 죽음·이별·상실이 없는 세상. 그는 끝맺음의 여신 올루네의 자리를 빼앗아 **"끝나지 않는 저녁"의 신**이 되려 한다. `docs/story/00_overview.md:66`
- · 9 · **2막 중** · 꿈속 노인 = 베스페론. 목적: 끝맺음의 여신 자리를 빼앗아 끝없는 저녁의 신이 됨 · 호박 정원 대면 + 올루네 사원 · [2-10], [C-브루나-2] · `docs/story/00_overview.md:150`
- 1. **베스페론의 목적** — "끝맺음의 여신 자리를 빼앗아 끝없는 저녁의 신이 된다." 이 방향으로 가도 될까요? `docs/story/00_overview.md:388`
- · 8 · 퀘스트 JSON이 5.2 조건만 · **통과** · 25개 — flag·tag·zone_cleared·map·all만 사용. 없는 조건(not·any·실패)은 engine_needs 5절 우회 규칙 · `docs/story/00_overview.md:413`
- · **떠난 경비병** · `torvan_left` · 바르탄 피난민들과 남는다. 경계가 영지를 삼키는 해, 피난민을 이끌고 남쪽으로 간다. 리네 소식은 끝까지 듣지 못한다(E1·E5면 마지막 줄: "그해 겨울, 수염 없는 남자를 찾는 소녀가 남쪽 마을에 왔다"). · `docs/story/companions.md:116`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | — | 51,72 | `fence_ruka` | 중립 | 항상 | [calledan_fence](../04_Dialogue_Database/calledan_fence.md) | `data/maps/calledan.json:1494` |

겉모습: 인형 설정 `{"accent": "#8a6a3a", "hair": "#1e1a1c", "hair_style": "hair_short", "outfit_parts": ["shawl"], "skin": "#a87850", "tunic": "#3a3440"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_fence_ruka`](../10_World_State_and_Flags/flags_def.md#dead_fence_ruka) | 이름의 책 `fence_ruka` — 이름의 책에 적힘 |
| [`spared_fence_ruka`](../10_World_State_and_Flags/flags_stuv.md#spared_fence_ruka) | 이름의 책 `fence_ruka` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [calledan_fence/tis2](../04_Dialogue_Database/calledan_fence.md#node-tis2) | 상점 신뢰 +60: 이름 없는 가게 |

## 상황별 대사 전문

### 대화 calledan_fence

전체 분기: [calledan_fence](../04_Dialogue_Database/calledan_fence.md) · 기획 메모: 칼레단 골목의 장물아비 루카 — 상점 shop_fence. 티스가 있으면 먼저 알아본다.

- 언제: 왕도 칼레단의 루카에게 말 걸기(칸 51,72) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_fence.md#node-greet) | 시작 | 한 사람이 벽에 기대서서 사과를 깎고 있습니다. 길게 늘어진 껍질이 한 번도 끊어지지 않았습니다. 「[wary]여긴 가게가 아니에요. 그러니까 살 것도 없고, 팔 것도 없고, 저는 당신을 못 봤어요. …뭐 찾아요?[/wary]」 | `bye`, `hot`, `long`, `shop`, `tis` |
| [shop](../04_Dialogue_Database/calledan_fence.md#node-shop) | `greet` 1번; `moves` 1번 | 「보기만 하는 건 공짜예요. 만지면 만진 거고요.」 | 끝 |
| [tis](../04_Dialogue_Database/calledan_fence.md#node-tis) | `greet` 2번 | 사과를 깎던 칼이 멈추고, 여태 이어지던 껍질이 툭 끊어집니다. 「[surprise]아. 저 사람 살아 있었네. 제 첫 손님이에요. 가짜 금반지를 진짜 값에 사 줬어요. 다음 날 진짜 금반지를 가짜 값에 팔아먹고 갔고. 어느 쪽이 손해인지 아직도 계산 중이에요. 다섯 해째.[/surprise]」 | `tis2` |
| [tis2](../04_Dialogue_Database/calledan_fence.md#node-tis2) | `tis` 1번 | 「'첫 손님 할인'이었대요. 할인은 제가 해 주는 건데. 뒤쪽 물건도 보여 드릴게요. 저 사람 앞에서 아닌 척하면 저만 우스워지니까.」 루카가 혀를 차면서 발치의 상자를 끌어냅니다. | 끝 |
| [hot](../04_Dialogue_Database/calledan_fence.md#node-hot) | `greet` 3번 | 「곤란한 물건은 없어요. 곤란한 주인이 있을 뿐이지. 반값이에요. 나머지 반은 제가 못 본 값이고요.」 | 끝 |
| [long](../04_Dialogue_Database/calledan_fence.md#node-long) | `greet` 4번 | 「해가 저기 걸린 날부터요. 여기 골목은 하루 종일 그늘이에요. 십오 년 동안 한 번도 자리를 안 옮겼어요. 그늘이 안 옮기니까.」 | `moves` |
| [moves](../04_Dialogue_Database/calledan_fence.md#node-moves) | `long` 1번 | 루카가 사과를 반으로 갈라 한쪽을 당신에게 내밉니다. 「그럼 이사해야죠. 생각만 해도 귀찮네.」 | `bye`, `shop` |
| [bye](../04_Dialogue_Database/calledan_fence.md#node-bye) | `greet` 5번; `moves` 2번 | 「누가요? 여기 아무도 안 왔는데.」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 값을 묻지 않는 사람이었다.

`data/content/name_lines.json:12`

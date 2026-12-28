# 여인숙 주인 오르벤 (orven)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 여인숙 주인 오르벤 |
| 영어 이름 | Orven, the Innkeeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_orven`](../10_World_State_and_Flags/flags_def.md#dead_orven)이(가) 켜진다. |
| 관련 퀘스트 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md)(퀘스트 단계 carry, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **하루장터** `lent_market` · 2막 6 · 호박 평원 남쪽 끝 · 모래등이 켜진 곳만 제 시간. 꺼진 곳에서는 발이 느리다 · 흥정 + 금고털이 + 투기장 · 빚꾼 여인숙 · `docs/content_expansion/DESIGN.md:22`
- 공간**: 남문 앞 마당 · 장마당 · 저울 회관(2층 + 금고 지하) · 빚꾼 여인숙 · 모래 투기장 · 지붕길 · 뒷골목 · 체질장(숨은 지하) `docs/content_expansion/DESIGN.md:41`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | (이름 없는 구역 `debtor_inn`) > 빚꾼 여인숙 | 15,34 | `orven` | 중립 | 항상 | [lm_orven](../04_Dialogue_Database/lm_orven.md) | `data/maps/lent_market.json:277` |

겉모습: 인형 설정 `{"accent": "#c8a040", "hair": "#c8c0b0", "outfit_parts": ["tabard"], "skin": "#d0a888", "tunic": "#5a6a4a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_orven`](../10_World_State_and_Flags/flags_def.md#dead_orven) | 이름의 책 `orven` — 이름의 책에 적힘 |
| [`spared_orven`](../10_World_State_and_Flags/flags_stuv.md#spared_orven) | 이름의 책 `orven` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lm_orven

전체 분기: [lm_orven](../04_Dialogue_Database/lm_orven.md) · 기획 메모: 빚꾼 여인숙 — 비어 가는 방(9번 실마리).

- 언제: 하루장터의 여인숙 주인 오르벤에게 말 걸기(칸 15,34) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lm_dariya_lost`이면 → `lost`
- 말머리: `lm_orven_fed`이면 → `later`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_orven.md#node-greet) | 시작 | 오르벤은 묻지도 않고 당신들 앞에 그릇 넷을 내려놓습니다. 「방은 외상, 죽도 외상. 여기 묵는 사람은 다 빚꾼이라 현금 달라는 말을 잊어버렸어요.」 | `news` |
| [news](../04_Dialogue_Database/lm_orven.md#node-news) | `greet` 1번; `later` 1번 | 「[wary]방이 자꾸 비어요. 다 갚고 나간 거라고 조합은 그러는데, 짐을 두고 나갔거든요. [b]신발까지요.[/b] 안쪽 방 다리야네도 곧이에요. 누가 좀 봐 주면 좋겠는데.[/wary]」 | — |
| [later](../04_Dialogue_Database/lm_orven.md#node-later) | 시작 | 오르벤이 그릇을 닦다가 당신을 보고 아는 체를 합니다. 「죽값은 아직도 외상이에요.」 | `news` |
| [lost](../04_Dialogue_Database/lm_orven.md#node-lost) | 시작 | 오르벤은 안쪽 방 문을 닫아 두었습니다. 이번에는 당신 앞에 그릇을 내려놓지 않습니다. 「[stern]방 없습니다.[/stern]」 | — |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_lent_market_12` | 꺼짐(`lm_market_freed`) · 하루장터 | 밀을 파는 사람: 외상 되나?<br>여인숙 주인 오르벤: 여긴 외상밖에 안 돼. |
| `gossip_lent_market_13` | `lm_market_freed` · 하루장터 | 여인숙 주인 오르벤: 방값은 뭐로 받지?<br>밀을 파는 사람: 돈으로 받게.<br>여인숙 주인 오르벤: 그게 얼만데? |

## 이름의 책에 적히는 줄(죽으면)

> 방값을 숨으로 받지 않았다.

`data/content/name_lines.json:48`

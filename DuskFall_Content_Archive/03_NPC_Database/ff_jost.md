# 뱃사공 요스트 (ff_jost)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 뱃사공 요스트 |
| 영어 이름 | Jost the Ferryman |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ff_landing` |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ff_jost`](../10_World_State_and_Flags/flags_def.md#dead_ff_jost)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 돌아오는 사람(⑥)**: 뱃사공 아이 **핌** — 2막 하루장터의 심부름꾼, 3막 해시계탑에서 종골의 종을 울려 준다. `docs/content_expansion/DESIGN.md:31`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 엘케의 나루터 | 34,42 | `jost` | 중립 | `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) | [ff_jost](../04_Dialogue_Database/ff_jost.md) | `data/maps/frozen_ford.json:51` |

겉모습: 인형 설정 `{"accent": "#3a302a", "beard": "beard_short", "body_type": "body_m", "hair": "#7a5030", "hair_style": "hair_short", "outfit_parts": ["suspenders", "rolled_sleeves"], "skin": "#d0a080", "tunic": "#6a7a5a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ff_jost`](../10_World_State_and_Flags/flags_def.md#dead_ff_jost) | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) — 인물·적 등장 조건(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 ff_jost

전체 분기: [ff_jost](../04_Dialogue_Database/ff_jost.md) · 기획 메모: 얼어붙은 여울 — 얼음에서 나온 뱃사공. 스물둘. 어제 결혼했다.

- 언제: 얼어붙은 여울의 뱃사공 요스트에게 말 걸기(칸 34,42) — `ff_thaw` 그리고 꺼짐(`dead_ff_jost`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ff_jost.md#node-greet) | 시작 | 「[surprise]눈 깜짝할 새였어요.[/surprise] 손을 흔들고, 그 손을 내렸는데… 저기 서 있는 사람이 [slow]엘케보다 더 엘케 같은 거예요.[/slow]」 | `ok`, `rider` |
| [ok](../04_Dialogue_Database/ff_jost.md#node-ok) | `greet` 1번; `rider` 1번 | 「모르겠어요. 저는 지난주에 결혼했거든요. 엘케는 열다섯 해 전에 했고.」 요스트가 자기 손을 뒤집어 봅니다. 「들을 얘기가 열다섯 해어치 있대요. [slow]듣는 데 열다섯 해쯤 걸리겠죠.[/slow] 급할 거 없어요.」 | `bye`, `gift` |
| [rider](../04_Dialogue_Database/ff_jost.md#node-rider) | `greet` 2번 | 「아, 그 손님. 내리자마자 뛰어갔어요. [grin]약속에 늦었다고.[/grin] 얼마나 늦었는지는 차마 말을 못 했어요.」 | `ok` |
| [gift](../04_Dialogue_Database/ff_jost.md#node-gift) | `ok` 1번 | 「이거 받아요. 뱃삯으로 받은 반진데, 저는 반지 낄 손가락이 하나뿐이고 [smile]거긴 찼어요.[/smile]」 | 끝 |
| [bye](../04_Dialogue_Database/ff_jost.md#node-bye) | `ok` 2번 | 「배 타러 와요. 노는 젓지 말고요. 그건 제가 해요.」 | 끝 |

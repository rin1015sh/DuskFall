# 흐루나의 남편 오름 (frozen_ford.ff_orm)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 흐루나의 남편 오름 |
| 영어 이름 | Orm, Hruna's Husband |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ff_giants` |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [서리 거인](../08_Combat_and_Character_Database/monsters.md#frost_giant) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 호박 평원 [2-S07]:** 3년 전 오르소가 노래를 부르며 반지를 빼 간 굳은 여인, 그 곁의 남편 페란(늘어짐 — 아내를 쫓아 들어왔다). `orso_toll` — 고백 `orso_confessed`(어머니의 은방울 목걸이를 건넴) / [기만 15] 거짓말 `orso_lied` / 금화 100 `orso_paid_off`. `docs/story/companions.md:592`
- [C-티스-1] 속은 과부 — 이다가 티스를 알아본다("그때 남편 목소리 들려준 분!"). `tis_in_party` 필요. `docs/story/01_act1.md:360`
- 장소: `amber_fields` 동쪽 — 굳은 여인과 아주 느리게 움직이는 남편 페란(늘어짐, 3년 전 아내를 쫓아 들어옴) `docs/story/02_act2.md:419`
- · `orso_confessed` + `world_sun_set` · 페란의 아내가 깨어났을 때, 남편 목에 작은 은방울 목걸이가 있었다. 그녀는 그게 누구 것인지 끝내 몰랐다. · When Peran's wife woke, there was a little silver bell at her husband's throat. She never learned whose it was. · `docs/story/03_act3.md:419`
- 진실(선택지 "왜 떠났어요?"): "지쳤어. 아픈 남편, 우는 아이, 끝나지 않는 일. 그날 밤 경계가 마을을 스쳤을 때, 나는 무서워서 도망친 게 아니야. 걸어 들어간 거야. 아무것도 안 해도 되는 곳으로. 여기선 아무도 나를 부르지 않아. 그게 얼마나 좋은지 넌 모를 거야." / "I was tired. A sick husband, a crying child, work that never ended. The night the border brushed the village, I didn't flee in terror. I walked in. To a place where I didn't have to do anything. No one calls my name here. You can't know how good that is." `docs/story/companions.md:165`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 거인이 앉은 둑 | 42,16 | `ff_orm` | 중립 | `ff_thaw` | [ff_orm](../04_Dialogue_Database/ff_orm.md) | `data/maps/frozen_ford.json:97` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ice_golem.webp`

## 상황별 대사 전문

### 대화 ff_orm

전체 분기: [ff_orm](../04_Dialogue_Database/ff_orm.md) · 기획 메모: 얼어붙은 여울 — 얼음에서 나온 거인. 흐루나를 죽였다면 그 앞에 서야 한다.

- 언제: 얼어붙은 여울의 흐루나의 남편 오름에게 말 걸기(칸 42,16) — `ff_thaw`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `dead_ff_hruna` 그리고 `ff_orm_told`이면 → `lone2`
- 말머리: `dead_ff_hruna`이면 → `lone`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ff_orm.md#node-greet) | 시작 | 「아이가 손을 안 놓는다.」 거인이 물기를 털자 비가 옵니다. 「[smile]나도 안 놓는다.[/smile] 셋이서 걸으려면 다리가 꼬인다.」 | 끝 |
| [lone](../04_Dialogue_Database/ff_orm.md#node-lone) | 시작 | 거인이 얼음이 있던 자리를 보고 있습니다. 「내 여자가 위에 있었다. 손이 닿아 있었다. [slow]그런데 마지막에는 손이 없었다.[/slow]」 거인이 당신에게 고개를 돌립니다. 「너는 아느냐.」 | `lied`, `quiet`, `told` |
| [told](../04_Dialogue_Database/ff_orm.md#node-told) | `lone` 1번 | 오래 바람 소리만 납니다. 「[drop]그렇구나.[/drop]」 거인이 아이의 눈을 손바닥으로 가립니다. 「아이가 보고 있다. 가라. [stern]이 아이가 크면, 그때 네 이름을 말해 주겠다.[/stern]」 | 끝 |
| [lied](../04_Dialogue_Database/ff_orm.md#node-lied) | `lone` 2번 | 「작은 것은 거짓말을 하면 [slow]더 작아진다.[/slow]」 거인은 더 묻지 않습니다. 당신의 무기에서 녹은 서리가 떨어집니다. | 끝 |
| [quiet](../04_Dialogue_Database/ff_orm.md#node-quiet) | `lone` 3번 | 거인이 당신의 손을 봅니다. 그리고 당신의 얼굴을 봅니다. 「[drop]…말하지 않아도 된다.[/drop]」 | 끝 |
| [lone2](../04_Dialogue_Database/ff_orm.md#node-lone2) | 시작 | 거인은 아이를 안고 강을 봅니다. 당신을 돌아보지 않습니다. | 끝 |

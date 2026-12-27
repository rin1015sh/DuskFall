# 마고의 남편 루드 (rud)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 마고의 남편 루드 |
| 영어 이름 | Rud, Mago's Husband |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `cw_burners` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_rud`](../10_World_State_and_Flags/flags_def.md#dead_rud)이(가) 켜진다. |
| 관련 퀘스트 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md)(퀘스트 단계 freed, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 호박 평원 [2-S07]:** 3년 전 오르소가 노래를 부르며 반지를 빼 간 굳은 여인, 그 곁의 남편 페란(늘어짐 — 아내를 쫓아 들어왔다). `orso_toll` — 고백 `orso_confessed`(어머니의 은방울 목걸이를 건넴) / [기만 15] 거짓말 `orso_lied` / 금화 100 `orso_paid_off`. `docs/story/companions.md:592`
- [C-티스-1] 속은 과부 — 이다가 티스를 알아본다("그때 남편 목소리 들려준 분!"). `tis_in_party` 필요. `docs/story/01_act1.md:360`
- 장소: `amber_fields` 동쪽 — 굳은 여인과 아주 느리게 움직이는 남편 페란(늘어짐, 3년 전 아내를 쫓아 들어옴) `docs/story/02_act2.md:419`
- · `orso_confessed` + `world_sun_set` · 페란의 아내가 깨어났을 때, 남편 목에 작은 은방울 목걸이가 있었다. 그녀는 그게 누구 것인지 끝내 몰랐다. · When Peran's wife woke, there was a little silver bell at her husband's throat. She never learned whose it was. · `docs/story/03_act3.md:419`
- 진실(선택지 "왜 떠났어요?"): "지쳤어. 아픈 남편, 우는 아이, 끝나지 않는 일. 그날 밤 경계가 마을을 스쳤을 때, 나는 무서워서 도망친 게 아니야. 걸어 들어간 거야. 아무것도 안 해도 되는 곳으로. 여기선 아무도 나를 부르지 않아. 그게 얼마나 좋은지 넌 모를 거야." / "I was tired. A sick husband, a crying child, work that never ended. The night the border brushed the village, I didn't flee in terror. I walked in. To a place where I didn't have to do anything. No one calls my name here. You can't know how good that is." `docs/story/companions.md:165`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 숯광 > 숯광 | 111,9 | `rud` | 중립 | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`) | [cw_rud](../04_Dialogue_Database/cw_rud.md) | `data/maps/charcoal_wood.json:68` |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 숯마당 | 32,31 | `rud_yard` | 중립 | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`) | [cw_rud](../04_Dialogue_Database/cw_rud.md) | `data/maps/charcoal_wood.json:81` |

겉모습: 인형 설정 `{"accent": "#7a4a3a", "beard": "beard_full", "body_type": "body_m", "hair": "#4a4038", "hair_style": "hair_short", "outfit_parts": ["scarf"], "skin": "#b08060", "tunic": "#6a5a48", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_rud`](../10_World_State_and_Flags/flags_def.md#dead_rud) | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [cw_rud/wake](../04_Dialogue_Database/cw_rud.md#node-wake) | **전투 시작/적대**: 세력 `cw_band` |

## 상황별 대사 전문

### 대화 cw_rud

전체 분기: [cw_rud](../04_Dialogue_Database/cw_rud.md) · 기획 메모: 숯굽는 숲 숯광 — 갇힌 사람들. 도랑 구멍으로 빼낼 수 있다(간수를 재우거나 조용히).

- 언제: 숯굽는 숲의 마고의 남편 루드에게 말 걸기(칸 111,9) — 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`)
- 언제: 숯굽는 숲의 마고의 남편 루드에게 말 걸기(칸 32,31) — (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`)이면 → `yard`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_rud.md#node-greet) | 시작 | 수염에 숯가루가 앉은 남자가 아이들 앞을 막아섭니다. 당신이 고블린이 아닌 것을 보고 천천히 앉습니다. 「[whisper]목소리 낮춰요. 저쪽에 하나 자요.[/whisper] 자는 척일 수도 있고.」 | `how`, `hurt`, `mago` |
| [mago](../04_Dialogue_Database/cw_rud.md#node-mago) | `greet` 2번 | 「[tremble]마고 괜찮아요?[/tremble] 밥은 먹고 있대요?」 루드가 웃는 것 같기도 하고 아닌 것 같기도 한 소리를 냅니다. 「저 사람 화나면 밥을 안 먹는데.」 | `how` |
| [hurt](../04_Dialogue_Database/cw_rud.md#node-hurt) | `greet` 3번 | 「다치진 않았어요. 이상하죠. 대장이 하루에 한 번 와서 [slow]애들 손을 봐요.[/slow] 텄는지, 얼었는지. 기름도 주고 갔어요.」 | `how` |
| [how](../04_Dialogue_Database/cw_rud.md#node-how) | `greet` 1번; `mago` 1번; `mago` 2번; `hurt` 1번 | 「구멍은 우리도 알아요. 근데 애들이 기어가면 흙이 쏟아져서 소리가 나요. [b]저놈이 깨면 끝이에요.[/b]」 | `out`, `wait`, `wake` |
| [wait](../04_Dialogue_Database/cw_rud.md#node-wait) | `how` 3번 | 「빨리요. 막내가 재채기를 참고 있어요.」 | 끝 |
| [wake](../04_Dialogue_Database/cw_rud.md#node-wake) | `how` 1번 실패 | 흙덩이 하나가 [drop]쿵[/drop] 떨어집니다. 그림자 속에서 버그베어가 벌떡 일어납니다. 「[shout]어? 누구야![/shout]」 | 끝 |
| [out](../04_Dialogue_Database/cw_rud.md#node-out) | `how` 1번 성공; `how` 2번 | 한 명, 또 한 명. 마지막으로 루드가 구멍 앞에서 돌아봅니다. 벽에 숯으로 그은 줄이 서른한 개 있습니다. 루드가 손바닥으로 그 줄을 전부 문질러 지우고 나갑니다. | 끝 |
| [yard](../04_Dialogue_Database/cw_rud.md#node-yard) | 시작 | 루드가 마고 옆에서 장작을 패고 있습니다. 두 사람은 한마디도 하지 않는데, 도끼질과 삽질이 같은 박자입니다. | 끝 |

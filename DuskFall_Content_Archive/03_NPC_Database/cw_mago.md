# 숯막 주인 마고 (cw_mago)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 숯막 주인 마고 |
| 영어 이름 | Mago of the Kilns |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `cw_burners` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_cw_mago`](../10_World_State_and_Flags/flags_def.md#dead_cw_mago)이(가) 켜진다. |
| 관련 퀘스트 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md)(퀘스트 단계 done_deal (완료), 퀘스트 단계 done_drove (완료), 퀘스트 단계 done_slain (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 mago, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 첫 닻이 끊어진 밤 해가 손가락 한 마디만큼 내려앉았다. 그때 흩어진 해의 조각이 변경 땅의 사람들 몸에 박혔다 — **반해 낙인**. 주인공과 동료들이다. `docs/story/00_overview.md:15`
- 4. "나는 신이 되고 싶은 게 아니다. 나는 늙었다. 해를 잡는 손이 내 손이 아니어도 좋다. 끝이 없는 세상이면 된다." — 그래서 그는 **주인공에게 자리를 권한다.** `docs/story/00_overview.md:72`
- · **제 시간** · **낙인자**(몸 안의 해 조각이 자기 시간을 붙들어 줌), 닻(해를 붙든 대가로 깨어 있음) · 평소대로 움직이고 말한다. 다만 경계 안에선 늙지도 않는다 · 주인공 일행, 이렌, 이세른, 카스·테반·마렌 · `docs/story/00_overview.md:99`
- · **반해 낙인**(지금의 낙인) · 게임 시작 밤, 셋째 닻(마렌)의 고리가 끊어지며 **부서진 조각**이 흩어져 박힘. 조각은 끝내지 못한 것을 품은 사람에게 끌린다 · 주인공, 토르방·티스·브루나·레오닉 · 고리의 **부스러기**. 혼자서는 해를 못 붙들지만, 여럿이 모이면 지는 해를 붙잡을 통로가 된다. 주인공의 것만 부스러기가 아니라 **고리의 심(심지)** · `docs/story/00_overview.md:118`
- 주인공의 낙인:** 반원 한가운데 **작은 점** — 끊어진 셋째 닻 고리의 심(심지). 부스러기가 아니라 고리의 가운데가 통째로 박힌 것. 해를 잡을 그릇으로 가장 알맞다. 그래서 꿈속 노인(베스페론)이 주인공만 찾아온다. `docs/story/00_overview.md:123`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 숯마당 | 30,30 | `mago` | 중립 | 꺼짐(`dead_cw_mago`) | [cw_mago](../04_Dialogue_Database/cw_mago.md) | `data/maps/charcoal_wood.json:25` |

겉모습: 인형 설정 `{"accent": "#3a302a", "accent2": "#2a2422", "body_type": "body_f", "hair": "#8a8278", "hair_style": "hair_bun", "outfit_parts": ["apron", "rolled_sleeves", "belt"], "skin": "#b88868", "tunic": "#4a3a34", "weapon": "handaxe"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_cw_mago`](../10_World_State_and_Flags/flags_def.md#dead_cw_mago) | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯막 주인 마고](../03_NPC_Database/cw_mago.md)(`mago`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 lost (실패) |

## 상황별 대사 전문

### 대화 cw_mago

전체 분기: [cw_mago](../04_Dialogue_Database/cw_mago.md) · 기획 메모: 숯굽는 숲 — 일을 시키는 이는 그대로 마고인데, 채찍은 고블린이 든다. 남편과 아이들이 숯광에 갇혔다.

- 언제: 숯굽는 숲의 숯막 주인 마고에게 말 걸기(칸 30,30) — 꺼짐(`dead_cw_mago`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cw_done`이면 → `after`
- 말머리: `cw_deal`이면 → `deal`
- 말머리: `cw_drove`이면 → `drove`
- 말머리: `dead_cw_captain`이면 → `slain`
- 말머리: `cw_free`이면 → `freed`
- 말머리: `cw_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_mago.md#node-greet) | 시작 | 얼굴이 새까만 여자가 흙삽으로 가마의 갈라진 데를 메우고 있습니다. 당신을 보고도 손을 멈추지 않습니다. 「[whisper]숯 사러 온 척해요.[/whisper] 저기 투구 쓴 놈이 보고 있으니까.」 | `leave`, `play`, `turn`, `what` |
| [play](../04_Dialogue_Database/cw_mago.md#node-play) | `greet` 1번 | 「[grin]잘하네.[/grin] 한 자루에 은화 넷. 전에는요.」 마고가 숯을 하나 집어 당신 손에 쥐여 주고, 흥정하는 사람처럼 고개를 젓습니다. 「지금은 전부 저놈들 거예요. 우리까지 포함해서.」 | `what` |
| [turn](../04_Dialogue_Database/cw_mago.md#node-turn) | `greet` 3번 | 투구 쓴 병사가 당신과 눈이 마주치자 창을 고쳐 잡습니다. 마고가 [stern]삽으로 당신의 정강이를 툭 칩니다.[/stern] 「하지 말라니까. 남편이 저 밑에 있다고요.」 | `what` |
| [what](../04_Dialogue_Database/cw_mago.md#node-what) | `greet` 2번; `play` 1번; `turn` 1번 | 「한 달 됐어요. 북쪽에서 고블린이 내려왔는데, 약탈을 안 하고 [slow]숯을 굽자는 거예요.[/slow] 싫다고 했더니 남편하고 애들을 숯광에 넣었어요. 진영 바로 밑. 하루에 가마 하나씩 비우면 밥은 줘요. [tired]웃기죠. 밥은 맛있어요.[/tired]」 | `captain`, `ditch`, `fight`, `why` |
| [ditch](../04_Dialogue_Database/cw_mago.md#node-ditch) | `what` 1번; `why` 2번; `captain` 1번; `fight` 1번; `again` 1번 | 「서쪽 도랑. 옛날에 재 버리던 구멍이 있어요. 흙으로 막아 놨는데 [b]안에서 바람이 새요.[/b] 우리는 하루 종일 저놈 눈앞에 있어야 돼서 못 가요. 당신들은 아니고.」 | `captain`, `go` |
| [why](../04_Dialogue_Database/cw_mago.md#node-why) | `what` 2번 | 「겨울이라고만 해요. 전쟁이냐고 물었더니 화를 내던데요. [slow]화를 냈다기보다…[/slow] 아니, 모르겠어요. 썰매에 자루 말고 뭘 싣기는 해요. 털실 뭉치 같은 거.」 | `ditch`, `go` |
| [captain](../04_Dialogue_Database/cw_mago.md#node-captain) | `what` 3번; `ditch` 1번 | 「카락 검은손. 말은 짧고 셈은 정확해요. 우리 애들 이름을 다 외웠더라고요. 그게 더 무서워요. [stern]울타리 안에는 함부로 들어가지 마요. 문지기한테 먼저 말해요.[/stern]」 | `ditch`, `go` |
| [fight](../04_Dialogue_Database/cw_mago.md#node-fight) | `what` 4번 | 「[angry]남편이 저 밑에 있다니까요.[/angry]」 마고가 처음으로 손을 멈춥니다. 「사람부터 꺼내고 싸워요. 순서가 있어야죠, 뭐든.」 | `ditch` |
| [go](../04_Dialogue_Database/cw_mago.md#node-go) | `ditch` 2번; `why` 1번; `captain` 2번; `again` 2번 | 「[whisper]연기 조심해요. 흰 것하고 누런 것은 건드리지 마요.[/whisper]」 마고가 다시 삽을 들고, 크게 말합니다. 「안 팔아요! 가요!」 | 끝 |
| [again](../04_Dialogue_Database/cw_mago.md#node-again) | 시작 | 「[whisper]아직 저 밑에 있어요.[/whisper]」 마고가 가마를 두드려 보고 고개를 젓습니다. 「서쪽 도랑이든 앞문이든, 빨리요.」 | `ditch`, `go` |
| [freed](../04_Dialogue_Database/cw_mago.md#node-freed) | 시작 | 남편의 목을 안은 채 마고가 당신을 봅니다. 얼굴의 숯이 두 줄로 지워졌습니다. 「[tremble]다 셌어요. 다 있어요.[/tremble] 근데 저놈이 알면 다시 잡으러 올 거예요. 끝을 내든 쫓아내든, 뭐든 해 줘요.」 | `go2` |
| [go2](../04_Dialogue_Database/cw_mago.md#node-go2) | `freed` 1번; `freed` 2번 | 「조심해요. 도끼에 불이 붙어요. [grin]우리 숯이라 잘 타요.[/grin]」 | 끝 |
| [slain](../04_Dialogue_Database/cw_mago.md#node-slain) | 시작 | 마고가 진영 쪽을 한참 봅니다. 「[drop]죽었구나.[/drop] 밥은 진짜 맛있었는데.」 그러고는 삽을 땅에 꽂습니다. 「미안해할 생각은 없어요. 고마워요. 진짜로.」 | `end_slain`, `kids` |
| [kids](../04_Dialogue_Database/cw_mago.md#node-kids) | `slain` 1번 | 마고가 대답하지 않습니다. 숯을 하나 집어 들고 오래 굴립니다. 「…썰매는 그대로 있죠? [slow]반만 실어 보낼게요.[/slow] 값은 안 받아요. 받을 사람이 없으니까.」 | `end_slain` |
| [end_slain](../04_Dialogue_Database/cw_mago.md#node-end_slain) | `slain` 2번; `kids` 1번; `drove` 1번 | 「이거 가져가요. 가마 밑에 묻어 뒀던 건데, 이제 묻어 둘 이유가 없네요.」 숯 묻은 주머니가 묵직합니다. | 끝 |
| [deal](../04_Dialogue_Database/cw_mago.md#node-deal) | 시작 | 「[surprise]돈을 준대요. 저놈이.[/surprise]」 마고가 손바닥 위의 은화를 세 번 셉니다. 「이틀 굽고 하루 쉬고. 아플 때는 안 굽고. 내가 불렀는데 다 그러자고 하잖아요. [angry]그럴 거면 처음부터 물어보지![/angry]」 | `end_deal`, `forgive` |
| [forgive](../04_Dialogue_Database/cw_mago.md#node-forgive) | `deal` 1번 | 「아뇨.」 대답이 빠릅니다. 「한 달을 가둬 놨는데. [slow]근데 애들 추운 건 다른 얘기잖아요.[/slow] 숯은 숯이고 나는 나예요.」 | `end_deal` |
| [end_deal](../04_Dialogue_Database/cw_mago.md#node-end_deal) | `deal` 2번; `forgive` 1번 | 「자, 이건 첫 품삯에서 떼는 거예요. 사양하지 마요. [grin]나 이제 돈 버는 사람이니까.[/grin]」 | 끝 |
| [drove](../04_Dialogue_Database/cw_mago.md#node-drove) | 시작 | 「진짜 갔어요? 뒤도 안 돌아보고?」 마고가 빈 울타리를 봅니다. 「숯을 반 가져갔네요. [tired]반은 남겼고.[/tired] 하여튼 셈은 정확하다니까.」 | `end_slain` |
| [after](../04_Dialogue_Database/cw_mago.md#node-after) | 시작 | 「가마 하나 또 익었어요. 이번엔 진짜 우리 거.」 푸른 연기가 가늘게 올라갑니다. | 끝 |
| [leave](../04_Dialogue_Database/cw_mago.md#node-leave) | `greet` 4번 | 마고가 삽질을 계속합니다. 삽 소리에 맞춰 입술만 움직입니다. [whisper]제발.[/whisper] | 끝 |

# 별 줍는 노인 (osk)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 별 줍는 노인 |
| 영어 이름 | The Old Star Picker |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `wreck_folk` |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_osk`](../10_World_State_and_Flags/flags_def.md#dead_osk)이(가) 켜진다. |
| 관련 퀘스트 | [별 줍는 사람](../05_Quest_Database/sq_star_picker.md)(퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 주인공의 낙인:** 반원 한가운데 **작은 점** — 끊어진 셋째 닻 고리의 심(심지). 부스러기가 아니라 고리의 가운데가 통째로 박힌 것. 해를 잡을 그릇으로 가장 알맞다. 그래서 꿈속 노인(베스페론)이 주인공만 찾아온다. `docs/story/00_overview.md:123`
- 긴 휴식마다(1막 2회, 2막 3회) 주인공 꿈에 **늘 같은 저녁 정원**이 나온다. 백발의 다정한 노인이 시든 꽃을 꺾지 못하게 손으로 받치고 있다. `docs/story/00_overview.md:131`
- · 9 · **2막 중** · 꿈속 노인 = 베스페론. 목적: 끝맺음의 여신 자리를 빼앗아 끝없는 저녁의 신이 됨 · 호박 정원 대면 + 올루네 사원 · [2-10], [C-브루나-2] · `docs/story/00_overview.md:150`
- 2막(Lv 5~9) — "고칠 방법은 경계 안에 있다." 멈춘 저녁 속 폐허를 걸으며 몰락의 진실, 꿈속 노인의 정체, 일곱 닻의 비밀을 맞춘다. 끝에 남은 시한이 드러난다: **일곱 번의 종**. `docs/story/00_overview.md:21`
- 쓸 때마다 낙인이 번진다: 플래그 단계 `mark_spread_1` → `_2` → `_3`(숫자 변수 없음 — 단계 플래그로). 번질수록 힘이 세지고, 꿈속 노인의 목소리가 또렷해지고, **3단계면 3막에서 주인공이 해를 잡을 수 있다.** `docs/story/00_overview.md:125`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 벼랑 야영지 | 28,40 | `osk` | 중립 | 항상 | [sq_osk](../04_Dialogue_Database/sq_osk.md) | `data/maps/starwreck.json:29` |

겉모습: 인형 설정 `{"hair": "#d8d4cc", "skin": "#c09070", "tunic": "#4a5a5a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_osk`](../10_World_State_and_Flags/flags_def.md#dead_osk) | 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) — 퀘스트 단계 lost (실패) |

## 상황별 대사 전문

### 대화 sq_osk

전체 분기: [sq_osk](../04_Dialogue_Database/sq_osk.md) · 기획 메모: 작은 퀘스트 '별 줍는 사람' — 배를 지은 조선공 오스크. 별쇠 못(star_rivet) 다섯. 넷은 부러졌고 하나는 빠졌다. 그 하나가 자기가 박은 못이다.

- 언제: 별배 무덤의 별 줍는 노인에게 말 걸기(칸 28,40) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `st_done` 그리고 `st_kept` 그리고 [소지품: star_rivet*5]이면 → `after_kept`
- 말머리: `st_done` 그리고 `st_kept`이면 → `after_kept`
- 말머리: `st_done`이면 → `after`
- 말머리: `st_asked`이면 → `wait`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_osk.md#node-greet) | 시작 | 노인이 무릎을 꿇고 모래를 체로 치고 있습니다. 체에 남은 것을 하나씩 햇빛에 비춰 보고 버립니다. 「[tired]아니고. 이것도 아니고.[/tired]」 | `glass`, `leave`, `what` |
| [glass](../04_Dialogue_Database/sq_osk.md#node-glass) | `greet` 2번 | 「유리는 마디 거야. 나는 쇠를 찾아.」 체를 든 손의 마디가 굵습니다. 평생 망치를 쥔 손입니다. | `what` |
| [what](../04_Dialogue_Database/sq_osk.md#node-what) | `greet` 1번; `glass` 1번 | 「못. [b]별쇠 못 다섯 개.[/b] 저 배 옆구리를 잡고 있던 거야.」 그가 갈라진 선체를 턱으로 가리킵니다. 「내가 지은 배거든. 서른네 명이 탔고.」 | `ask`, `whyfor` |
| [whyfor](../04_Dialogue_Database/sq_osk.md#node-whyfor) | `what` 1번 | 「못이 [b]부러졌으면[/b] 하늘이 부순 거고, [b]빠졌으면[/b] 내가 잘못 박은 거야.」 체가 다시 흔들립니다. 「그거 하나만 알면 돼. [slow]어느 쪽이든 알면 자겠어.[/slow]」 | `ask` |
| [ask](../04_Dialogue_Database/sq_osk.md#node-ask) | `what` 2번; `whyfor` 1번 | 「밤에 보면 푸르스름해. 배가 끌려간 자국을 따라가 봐.」 | 끝 |
| [wait](../04_Dialogue_Database/sq_osk.md#node-wait) | 시작 | 「찾았나?」 체를 내려놓는 손이 조심스럽습니다. | `count`, `notyet`, `price` |
| [price](../04_Dialogue_Database/sq_osk.md#node-price) | `wait` 3번 | 「그렇지. 하나에 예순은 받아.」 노인은 화를 내지 않습니다. 「팔 거면 팔아. 마디가 살 거야. 다만 팔기 전에 [slow]부러졌는지만 봐 줘.[/slow]」 | 끝 |
| [notyet](../04_Dialogue_Database/sq_osk.md#node-notyet) | `wait` 2번 | 「급할 것 없어. 여기서는 시간이 떨어지지 않으니까. 배만 떨어지지.」 | 끝 |
| [count](../04_Dialogue_Database/sq_osk.md#node-count) | `wait` 1번; `after_kept` 1번 | 못 다섯 개를 손바닥에 늘어놓습니다. 넷은 허리가 부러졌습니다. 하나는 멀쩡합니다. 휘지도 않고, 뿌리까지 깨끗합니다. 그냥 빠졌습니다. 노인은 눈이 어두워서 아직 모릅니다. | `keep`, `lie`, `lie_no`, `proof`, `truth` |
| [truth](../04_Dialogue_Database/sq_osk.md#node-truth) | `count` 1번; `count` 3번 실패; `lie_no` 1번 | 노인이 그 하나를 집어 들고 엄지로 오래 문지릅니다. 「…왼쪽 셋째 줄. 그날 술을 마셨어. 딸이 태어난 날이라서.」 그가 고개를 끄덕입니다. 「[slow]알았으니 됐어.[/slow]」 울지는 않습니다. 다만 체를 접어 넣습니다. | 끝 |
| [proof](../04_Dialogue_Database/sq_osk.md#node-proof) | `count` 3번 성공 | 당신은 못을 순서대로 늘어놓습니다. 부러진 넷의 단면은 녹이 슬었고, 빠진 하나의 구멍 자리는 깨끗합니다. 넷이 먼저였습니다. 노인이 그 순서를 세 번 다시 봅니다. 「[shake]…마지막까지 남아 있던 놈이구나. 이놈이.[/shake]」 | 끝 |
| [lie](../04_Dialogue_Database/sq_osk.md#node-lie) | `count` 2번 성공 | 노인이 길게 숨을 내쉽니다. 「하늘이 그랬군.」 그가 못을 받아 하나씩 주머니에 넣습니다. 멀쩡한 하나에서 손이 멈춥니다. 아주 잠깐입니다. 「…고맙네. 그렇게 말해 줘서.」 | 끝 |
| [lie_no](../04_Dialogue_Database/sq_osk.md#node-lie_no) | `count` 2번 실패 | 「[stern]젊은이.[/stern]」 노인이 손을 내밉니다. 「눈은 어두워도 손은 안 어두워. 줘 봐.」 | `truth` |
| [keep](../04_Dialogue_Database/sq_osk.md#node-keep) | `count` 4번 | 「그래. 쇠는 줍는 사람 거지.」 노인은 다시 체를 집어 듭니다. 이제 무엇을 찾는지는 당신도 모르겠습니다. | 끝 |
| [after](../04_Dialogue_Database/sq_osk.md#node-after) | 시작 | 노인이 벼랑 끝에 앉아 다리를 흔들고 있습니다. 체는 보이지 않습니다. 「[smile]어제는 일곱 시간을 잤어.[/smile]」 | 끝 |
| [after_kept](../04_Dialogue_Database/sq_osk.md#node-after_kept) | 시작 | 노인은 여전히 모래를 치고 있습니다. 체가 비어 있는데도 흔듭니다. | `count`, `leave` |
| [leave](../04_Dialogue_Database/sq_osk.md#node-leave) | `greet` 3번; `after_kept` 2번 | 체에서 모래가 떨어지는 소리가 [whisper]사르르[/whisper] 이어집니다. | 끝 |

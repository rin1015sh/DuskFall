# 차례를 기다리는 가렛 (house_of_evening.pilgrim_3)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 차례를 기다리는 가렛 |
| 영어 이름 | Garet, Waiting for a Turn |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `pilgrims` — 공동체 순례자들 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 효과 모델(제안 — 수치는 결정 필요):** 「멈춘 숨」 — 한 번, 쓰러질 피해를 받는 순간 그 순간을 멈춰 쓰러지지 않음. 「저녁 걸음」 — 그림자에서 그림자로 짧은 순간이동. 「호박 시선」 — 적 하나의 차례를 한 번 멈춤. `docs/story/00_overview.md:124`
- · **별배 무덤** `starwreck` · 2막 7~8 · 호박 평원 북쪽 갈라진 벼랑 · 마지막 한 시간이 되풀이된다. 차례를 맞춰야 다음으로 간다 · 되풀이 퍼즐 + 도덕적 선택 · 추락 자리 야영지 · `docs/content_expansion/DESIGN.md:24`
- · 12 · 스무 해째 추락 `sq_long_fall` · 별배 · 퍼즐 · 하늘에서 떨어지는 같은 불빛 · 차례를 알아냄 / 셈으로 풂 / 별심장을 부숨 · 되풀이가 풀림 · 별빛 나침반 · `docs/content_expansion/DESIGN.md:77`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 순례자 들 | 98,128 | `pilgrim_3` | 중립 | 꺼짐(`waiting_sent_home`) | [house_waiting](../04_Dialogue_Database/house_waiting.md) | `data/maps/house_of_evening.json:472` |

겉모습: 인형 설정 `{"hair": "#a89c8c", "tunic": "#5a6450"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [house_waiting/home](../04_Dialogue_Database/house_waiting.md#node-home) | 공동체 평판 +1: 순례자들 — 저녁의 집 앞에서 두 사람을 돌려보냈다 |

## 상황별 대사 전문

### 대화 house_waiting

전체 분기: [house_waiting](../04_Dialogue_Database/house_waiting.md) · 기획 메모: 저녁의 집 문 앞에서 차례를 기다리는 두 사람(기획서 7-1) — waiting_sent_home(돌아감) · waiting_swapped(번호표를 바꿈) · waiting_went_in

- 언제: 저녁의 집 본원의 차례를 기다리는 소프에게 말 걸기(칸 97,128) — 꺼짐(`waiting_sent_home`)
- 언제: 저녁의 집 본원의 차례를 기다리는 가렛에게 말 걸기(칸 98,128) — 꺼짐(`waiting_sent_home`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `waiting_swapped`이면 → `still`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/house_waiting.md#node-greet) | `know` 1번; `pair` 2번; `winter` 1번 | 두 사람이 번호표를 하나씩 쥐고 기다리고 있습니다. 삼백십사번과 삼백십오번입니다. 둘 다 기침을 하는데, 한 사람이 조금 더 심합니다. 소프: 「앞에 한 분 남았어요. 한 달 기다렸는데 이제 한 분. …막상 가까우니까 이상하네요.」 | `know`, `leave`, `pair`, `truth` |
| [know](../04_Dialogue_Database/house_waiting.md#node-know) | `greet` 1번 | 소프: 「안 아프대요.」 옆에 있던 사람도 고개를 끄덕이며 똑같이 말합니다. 가렛: 「안 아프대요.」 | `greet` |
| [pair](../04_Dialogue_Database/house_waiting.md#node-pair) | `greet` 2번 | 소프가 옆에 앉은 가렛의 담요를 당겨 덮어 줍니다. 소프: 「[smile]여기서 만났어요. 그쪽은 가슴, 이쪽은 피. 의사가 둘 다 겨울까지랬어요. 겨울이 안 와서 이러고 있죠.[/smile]」 | `greet`, `winter` |
| [truth](../04_Dialogue_Database/house_waiting.md#node-truth) | `greet` 3번 | 가렛이 번호표를 뒤집어 봅니다. 혹시 그런 말이 적혀 있나 본 모양인데, 뒷면에는 아무 글도 없습니다. 가렛: 「[tired]…닳는다고요.[/tired]」 먼저 웃어 버린 건 소프입니다. 웃음에 기침이 섞입니다. 소프: 「[grin]그럼 여기서 닳으나 저기서 닳으나. 저기는 서서 닳네요. 지랄, 다리 아프게.[/grin]」 | `choice`, `home`, `swapped`, `unsure` |
| [winter](../04_Dialogue_Database/house_waiting.md#node-winter) | `pair` 1번 | 두 사람이 그 생각은 못 했다는 듯 서로를 봅니다. 가렛: 「[surprise]…그러네. 의사 말대로면 우린 아직 가을이네요.[/surprise]」 | `greet` |
| [home](../04_Dialogue_Database/house_waiting.md#node-home) | `truth` 1번; `truth` 2번 성공 | 가렛이 번호표를 접어 종이배를 만듭니다. 가렛: 「…바르탄까지 이틀이죠. 이틀은 가 봤으니까. 죽을 때 죽더라도 앉아서 죽어야지, 서서가 뭐야.」 옆을 보니 소프는 벌써 담요를 개고 있습니다. | 끝 |
| [swapped](../04_Dialogue_Database/house_waiting.md#node-swapped) | `truth` 3번 성공 | 수사가 나와서 삼백십사번을 부르는데 일어서는 사람이 없습니다. 가렛이 제 번호표를 내려다봅니다. 거기에는 [b]사백이십칠[/b]이라고 적혀 있습니다. 가렛: 「[surprise]…어. 한참 남았네.[/surprise]」 소프: 「[surprise]아이고, 다행—[/surprise]」 소프는 어깨에서 힘이 쭉 빠졌다가, 얼른 제 입을 막습니다. | 끝 |
| [unsure](../04_Dialogue_Database/house_waiting.md#node-unsure) | `truth` 2번 실패; `truth` 3번 실패 | 소프는 번호표를 가지런히 모아 쥐고 문을 봅니다. 소프: 「마음은 고마워요. 그래도… 한 달을 기다렸으니까요.」 | `choice` |
| [choice](../04_Dialogue_Database/house_waiting.md#node-choice) | `truth` 4번; `unsure` 1번 | 두 사람은 대답하지 않습니다. 소프가 담요를 당겨 가렛의 어깨까지 덮어 줄 뿐입니다. | 끝 |
| [leave](../04_Dialogue_Database/house_waiting.md#node-leave) | `greet` 4번 | 소프: 「저녁은 기다려요. …우리도요.」 | 끝 |
| [still](../04_Dialogue_Database/house_waiting.md#node-still) | 시작 | 두 사람이 사백이십칠번 번호표를 부채 삼아 부치고 있습니다. 소프: 「[smile]아직 멀었대요. 어제는 둘이 노래를 했어요. 가사를 다 까먹어서 그냥 소리만요.[/smile]」 | 끝 |

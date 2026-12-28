# 이야기꾼 니브 (hollow_boss)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 고블린 두목 |
| 영어 이름 | Niv the Storyteller |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `hollow_goblins` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 적 |
| 전투 능력 | [고블린 두목](../08_Combat_and_Character_Database/monsters.md#goblin_boss) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_hollow_boss`](../10_World_State_and_Flags/flags_def.md#dead_hollow_boss)이(가) 켜진다. |
| 관련 퀘스트 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md)(퀘스트 단계 resettled (완료), 퀘스트 단계 scattered (완료), 퀘스트 단계 slain, 퀘스트 단계 sold (완료), 퀘스트 단계 story) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **회색귀 고블린** (밀려난 자들) · 먹고 살 땅. 언젠가 옛 굴로 돌아가기 · 두목 그루샥(기존 goblin_boss 재해석), 늙은 이야기꾼 니브 · 1막 감시탑에서 통행세·식량으로 화해 → 잿개울 움푹 땅 무리 설득(`goblins_resettled`) · 감시탑·움푹 땅에서 몰살(`goblins_slain`), 바르탄에 노역으로 팔면(`goblins_sold`) · `docs/story/00_overview.md:205`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 고블린 움푹 땅 | 30,41 | `hollow_boss` | 적 | 항상 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) | `data/maps/ashbrook_vale.json:742` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/goblin_trap_king.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_hollow_boss`](../10_World_State_and_Flags/flags_def.md#dead_hollow_boss) | 이름의 책 `hollow_boss` — 이름의 책에 적힘 |
| [`spared_hollow_boss`](../10_World_State_and_Flags/flags_stuv.md#spared_hollow_boss) | 이름의 책 `hollow_boss` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [greyear_hollow/resettle](../04_Dialogue_Database/greyear_hollow.md#node-resettle) | 평화: 이야기꾼 니브이(가) 중립이 됨 |
| [greyear_hollow/sold](../04_Dialogue_Database/greyear_hollow.md#node-sold) | 평화: 이야기꾼 니브이(가) 중립이 됨 |
| [greyear_hollow/scatter](../04_Dialogue_Database/greyear_hollow.md#node-scatter) | 평화: 이야기꾼 니브이(가) 중립이 됨 |
| [greyear_hollow/fight](../04_Dialogue_Database/greyear_hollow.md#node-fight) | **전투 시작/적대**: 이야기꾼 니브와 그 세력 |

## 상황별 대사 전문

### 대화 greyear_hollow

전체 분기: [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) · 기획 메모: [1-11] 움푹 땅 회색귀 고블린 무리의 늙은 이야기꾼 니브. B1-2: 정착(goblins_resettled)·팔기(goblins_sold)·쫓기(goblins_scattered)·전투(goblins_slain).

- 언제: 잿개울 골짜기의 고블린 두목에게 말 걸기(칸 30,41) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`goblins_resettled` 또는 `goblins_sold` 또는 `goblins_scattered`)이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) | `why` 1번; `calm` 1번; `grushak` 2번; `refuse` 1번; `refuse_truth` 1번; `tl_spores` 1번 | 「[proud]흐흥, 키 큰 것들. 우리 아기들 겁주지 마라. 말은 이 할매가 한다.[/proud]」<br>— 자동 판정 `hollow_hungry`: 무리를 둘러보니 절반이 새끼와 늙은이입니다. 제대로 싸울 수 있는 고블린은 몇 되지 않습니다.<br>— 자동 판정 `greyear_origin_known`: 당신은 회색귀라는 이름을 기억해 냅니다. 원래는 동쪽 국경 너머 버섯굴에 살던 고블린 부족입니다. | `calm`, `fight`, `grushak`, `known`, `refuse`, `resettle`, `scatter`, `sold_offer`, `tl_spores`, `why` |
| [why](../04_Dialogue_Database/greyear_hollow.md#node-why) | `greet` 2번; `known` 1번 | 「[sad]저녁이 우리 굴을 먹었다. [b]해가 안 지는 저녁.[/b] 버섯밭도, 우물도, 내 동생도. [slow]서서 굳었지. 호박 속 벌레처럼.[/slow] 그래서 걸었다. 키 큰 것들은 우리가 훔친다고 한다. 맞다. 아기들은 옛이야기로 배가 안 차더라.[/sad]」 | `greet` |
| [known](../04_Dialogue_Database/greyear_hollow.md#node-known) | `greet` 3번 | 당신을 겨누던 니브의 칼끝이 천천히 땅으로 내려갑니다. 「[surprise]오? 우리 이름을 아는 키 큰 것이라니. 그래. 그 굴. 이제는 이야기로만 있는 굴.[/surprise]」 | `why` |
| [calm](../04_Dialogue_Database/greyear_hollow.md#node-calm) | `greet` 4번 | 니브가 뒤에 있는 새끼들을 힐끗 돌아봅니다. 싸우면 어떻게 될지는 니브도 잘 아는 눈치입니다. 「[wary]…눈이 좋구나, 키 큰 것. 그 눈, 까마귀가 안 파먹기를 빌어 주마. 좋다. 말로 하지.[/wary]」 | `greet` |
| [grushak](../04_Dialogue_Database/greyear_hollow.md#node-grushak) | `greet` 1번 | 니브가 이 하나 없는 입으로 씩 웃습니다. 「[grin]그 멍청한 손자 놈이 할매 있는 데를 다 불고 다니는군. 나눠 먹었다니 이 할매도 듣지. 뭘 원하나?[/grin]」 | `greet`, `refuse`, `resettle` |
| [resettle](../04_Dialogue_Database/greyear_hollow.md#node-resettle) | `greet` 5번 성공; `greet` 6번 성공; `grushak` 1번 성공; `tl_deed` 1번 | 「[wary]…지붕이 있나? 땅 밑에 그늘이 있나?[/wary]」 니브가 아기들 머릿수를 셉니다. 빠뜨린 아이가 있을까 봐 처음부터 한 번 더 셉니다. 「좋다. 가 보지. 쫓겨나면 다시 여기 온다. 그리고 그땐 너를 저주한다. [whisper]다정하게.[/whisper]」 | 끝 |
| [refuse](../04_Dialogue_Database/greyear_hollow.md#node-refuse) | `greet` 5번 실패; `greet` 6번 실패; `grushak` 1번 실패 | 「[stern]말은 쉽다, 키 큰 것. 농가 주인이 돌아오면? 너희 영주가 오면? 그런 집 나오는 이야기를 셋 안다. 셋 다 불탄다. …싫다.[/stern]」 | `fight`, `greet`, `tl_deed` |
| [sold_offer](../04_Dialogue_Database/greyear_hollow.md#node-sold_offer) | `greet` 7번 | 밥이라는 말에 뒤에 있던 새끼 하나가 벌떡 일어납니다. 니브가 그 어깨를 눌러 도로 앉힙니다. 「[wary]밥을? …사슬은 안 채우겠지? 대답해 봐라, 키 큰 것.[/wary]」 | `fight`, `refuse_truth`, `sold` |
| [sold](../04_Dialogue_Database/greyear_hollow.md#node-sold) | `sold_offer` 1번 성공 | 「좋다. 아기들이 먹을 수 있다면.」 니브가 무리를 이끌고 동쪽 길로 떠납니다. 길 저편에서 감독관 브렉이 이쪽으로 손을 흔들고 있습니다. | 끝 |
| [refuse_truth](../04_Dialogue_Database/greyear_hollow.md#node-refuse_truth) | `sold_offer` 2번 | 「정직하구나. 이야기에도 잘 안 나오는 놈이다. 그럼 안 간다.」 | `greet` |
| [scatter](../04_Dialogue_Database/greyear_hollow.md#node-scatter) | `greet` 8번 성공 | 「일어나라, 아기들. 다 아는 이야기지.」 고블린들이 짐을 챙겨 능선 너머로 뿔뿔이 흩어집니다. 맨 뒤에 가던 니브가 당신을 돌아봅니다. 「[stern]발톱이 안으로 자라거라, 키 큰 것.[/stern]」 | 끝 |
| [fight](../04_Dialogue_Database/greyear_hollow.md#node-fight) | `greet` 8번 실패; `greet` 9번; `refuse` 2번 실패; `sold_offer` 1번 실패 | 「[stern]아기들, 뒤로 가서 눈 감아라. …그럼 이 할매도 칼을 든다. [red]선 채로 굳어라, 키 큰 것.[/red] [slow]천천히.[/slow][/stern]」 | 끝 |
| [settled](../04_Dialogue_Database/greyear_hollow.md#node-settled) | 시작 | 니브는 아기들의 보따리를 묶느라 바쁩니다. 「갈 준비를 한다, 키 큰 것. 이야기는 다 했다.」 | 끝 |
| [tl_spores](../04_Dialogue_Database/greyear_hollow.md#node-tl_spores) | `greet` 10번 | 니브는 항아리를 얼른 품에 끌어안았다가, 천천히 도로 내려놓습니다. 「[sad]…할매의 할매 버섯이다. 굴에서 이거 하나 들고 뛰었다. 저녁이 쫓아왔다. 해가 안 지는 저녁.[/sad]」 그러다 당신 손에 묻은 흙을 봅니다. 「[surprise]너, 키만 큰 게 아니구나.[/surprise]」 | `greet` |
| [tl_deed](../04_Dialogue_Database/greyear_hollow.md#node-tl_deed) | `refuse` 2번 성공; `refuse` 3번 | 니브는 종이를 거꾸로 들고 냄새를 맡더니, 한 귀퉁이를 씹어 보기까지 합니다. 「…글씨는 모른다. 그런데 이거 쓰는 동안 네 손이 안 떨렸다. 키 큰 것들은 거짓말을 쓸 때 손을 떤다.」 | `resettle` |

## 이름의 책에 적히는 줄(죽으면)

> 부하들은 두목이라고만 불렀다. 우리도 이름을 모른다.

`data/content/name_lines.json:22`

# goblin_a (test_arena.goblin_a)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | goblin_a |
| 영어 이름 | goblin_a |
| 상태 | **사용되지 않음** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | — |
| 맵 | [무너진 초소](../02_World_and_Maps/fallen_watch.md), [시험 동굴](../02_World_and_Maps/test_arena.md) |
| 처음 태도 | 중립 |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md)(퀘스트 시작); [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md)(퀘스트 단계 chest, 퀘스트 단계 fed, 퀘스트 단계 ledge, 퀘스트 단계 peace (완료), 퀘스트 단계 toll, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [시험 동굴](../02_World_and_Maps/test_arena.md) | (이름 없는 구역 `arena`) | 12,3 | `goblin_a` | 중립 | 항상 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md) | `data/maps/test_arena.json:204` |

겉모습: 몬스터·클래스 기본 인형

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) | 평화: 세력 `cave_goblins` 전체이(가) 중립이 됨 |
| [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) | 평화: 세력 `cave_goblins` 전체이(가) 중립이 됨 |
| [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/let_pass](../04_Dialogue_Database/goblin_toll.md#node-let_pass) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/paid](../04_Dialogue_Database/goblin_toll.md#node-paid) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/angry](../04_Dialogue_Database/goblin_toll.md#node-angry) | **전투 시작/적대**: 회색귀 두목 그루샥와 그 세력 |
| [goblin_toll/fight](../04_Dialogue_Database/goblin_toll.md#node-fight) | **전투 시작/적대**: 회색귀 두목 그루샥와 그 세력 |
| [goblin_toll/tl_short_paid](../04_Dialogue_Database/goblin_toll.md#node-tl_short_paid) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |

## 상황별 대사 전문

### 대화 goblin_toll

전체 분기: [goblin_toll](../04_Dialogue_Database/goblin_toll.md) · 기획 메모: [1-02] 공터의 회색귀 고블린 선발대 두목 그루샥(기존 대화 개정). 통행세 → 굶주림 → 식량 약속 평화 해결. 기존 플래그 goblin_toll_passed·knows_cave_chest 유지.

- 언제: 무너진 초소의 고블린 두목에게 말 걸기(칸 14,22) — 조건 없음(항상)
- 언제: 시험 동굴의 goblin_a에게 말 걸기(칸 12,3) — 조건 없음(항상)
- 언제: 시험 동굴 주인 있는 상자 `chest`를 건드림 — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `goblin_toll_passed`이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/goblin_toll.md#node-greet) | `origin` 2번; `origin2` 1번; `hungry` 3번; `secret` 1번; `tl_short` 2번 | 「[shout]멈춰![/shout] 이 길 우리 거다. 지나가려면 금화 20닢. 없으면 신발.」<br>— 자동 판정 `goblin_bluffing`: 큰소리를 치는데 말끝이 떨립니다. 자꾸 덤불 쪽을 돌아보지만 거기서 대답하는 놈은 없습니다. 아무래도 보이는 것만큼 수가 많지는 않은 모양입니다.<br>— 자동 판정 `goblin_starving`: 당신은 고블린의 갈비뼈가 그대로 드러난 것을 알아차립니다. 활을 쥔 손보다 배를 움켜쥔 손에 힘이 더 들어가 있습니다. 분명 며칠은 굶었을 겁니다. | `angry`, `fight`, `flee`, `hungry`, `let_pass`, `origin`, `paid`, `secret`, `tl_grave`, `tl_lift`, `tl_short` |
| [origin](../04_Dialogue_Database/goblin_toll.md#node-origin) | `greet` 5번 | 「[sad]해 지는 쪽. 거기 우리 굴이 있었다. 회색귀 굴. 저녁이 와서 먹었다. 굴도, 버섯밭도, 할매 동생도. 그래서 걸었다. 여기까지.[/sad]」 | `greet`, `origin2` |
| [origin2](../04_Dialogue_Database/goblin_toll.md#node-origin2) | `origin` 1번 | 「해 안 지는 저녁. 들어가면 안 나온다. 서서 굳는다. 니브 할매가 그랬다. 할매는 서쪽 움푹 땅에 있다. 나머지 애들이랑.」 | `greet` |
| [hungry](../04_Dialogue_Database/goblin_toll.md#node-hungry) | `greet` 3번; `tl_grave` 1번 | 「[sad][shake]…배고픈 게 죄냐.[/shake] 동굴 상자에 먹을 거 있다. 열쇠는 절벽 위 큰 놈이 목에 걸었다. 우리 배 다 합쳐도 그놈 배 하나다. 못 이긴다.[/sad]」 | `angry`, `deal`, `fed`, `greet` |
| [deal](../04_Dialogue_Database/goblin_toll.md#node-deal) | `hungry` 1번 성공 | 「[surprise]반? 진짜 반? …약속이다, 키 큰 것. 약속 깨면 우리가 네 신발을 먹는다.[/surprise]」 | 끝 |
| [fed](../04_Dialogue_Database/goblin_toll.md#node-fed) | `hungry` 2번 | 고블린들이 두 손으로 빵을 받아 듭니다. 그중 한 마리가 울음을 터뜨리자 그루샥이 녀석의 뒤통수를 때립니다. 「울지 마, 멍청아. …지나가라. 서쪽 움푹 땅에 가면 할매한테 그루샥이 보냈다고 해. 그럼 안 찌른다. 아마.」 | 끝 |
| [let_pass](../04_Dialogue_Database/goblin_toll.md#node-let_pass) | `greet` 1번 성공 | 「…좋다. 오늘만이다. 내일 오면 또 받는다.」 | 끝 |
| [flee](../04_Dialogue_Database/goblin_toll.md#node-flee) | `greet` 2번 성공; `tl_lift` 1번 | 고블린들이 슬금슬금 물러납니다. 그런데 한 놈이 동굴 쪽 바위 턱을 힐끔 올려다보다가 그루샥에게 발등을 밟힙니다. 거기 뭔가 있는 모양입니다. 「[wary]안 봤다. 아무것도 안 봤다. 가라.[/wary]」 | 끝 |
| [secret](../04_Dialogue_Database/goblin_toll.md#node-secret) | `greet` 4번 | 고블린의 머릿속을 들여다보니 온통 한 가지 생각뿐입니다. 「[whisper]배고프다. 배고프다.[/whisper] 동굴 안 상자에 먹을 거. 냄새가 난다. 열쇠가 없다. [whisper]배고프다.[/whisper]」 | `greet` |
| [paid](../04_Dialogue_Database/goblin_toll.md#node-paid) | `greet` 6번 | 「[grin]히히. 진짜 금이다. 지나가라. 신발은 봐준다.[/grin]」 | 끝 |
| [angry](../04_Dialogue_Database/goblin_toll.md#node-angry) | `greet` 1번 실패; `greet` 2번 실패; `greet` 8번 실패; `hungry` 1번 실패 | 「말 많다! 말은 못 먹는다! [shout]쳐라![/shout]」 | 끝 |
| [fight](../04_Dialogue_Database/goblin_toll.md#node-fight) | `greet` 7번 | 「[grin]좋다! 이긴 쪽이 진 쪽 짐 다 먹는다![/grin]」 | 끝 |
| [settled](../04_Dialogue_Database/goblin_toll.md#node-settled) | 시작 | 「지나가라니까. 두 번 말하면 배고프다.」 | 끝 |
| [tl_lift](../04_Dialogue_Database/goblin_toll.md#node-tl_lift) | `greet` 8번 성공 | 고블린 셋이 상자를 봤다가 당신 팔을 봤다가 합니다. 그루샥은 침을 꿀꺽 삼킵니다. 「[surprise]…셋이서. 쉬면서.[/surprise]」 | `flee` |
| [tl_grave](../04_Dialogue_Database/goblin_toll.md#node-tl_grave) | `greet` 9번 | 그루샥이 들고 있던 활을 내립니다. 「피크. 빵 제일 작은 거 먹던 놈.」 당신이 돌무더기 앞에서 그 이름을 불러 주자, 고블린들이 하나둘 귀를 접습니다. 「[sad][slow]…그놈 배고파서 죽었다.[/slow] 우리도 배고프다.[/sad]」 | `hungry` |
| [tl_short](../04_Dialogue_Database/goblin_toll.md#node-tl_short) | `greet` 10번 | 그루샥이 당신을 위아래로 훑어봅니다. 그러더니 손가락을 꼽아 셈을 하는데, 두 번이나 틀립니다. 「[wary]…너도냐. 목 아프지. 반값. 키 작은 값. 열 닢.[/wary]」 | `greet`, `tl_short_paid` |
| [tl_short_paid](../04_Dialogue_Database/goblin_toll.md#node-tl_short_paid) | `tl_short` 1번 | 「[grin]히히. 키 작은 것끼리는 속이는 거 아니다. 한 닢은 도로 가져가라.[/grin]」 | 끝 |

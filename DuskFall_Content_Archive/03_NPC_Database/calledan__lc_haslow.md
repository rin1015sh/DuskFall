# 하슬로 (calledan.lc_haslow)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 하슬로 |
| 영어 이름 | Haslow |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [마지막 손님](../05_Quest_Database/sq_last_cup.md)(퀘스트 단계 a) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 술집 '마지막 잔' > 술집 '마지막 잔' | 41,105 | `lc_haslow` | 중립 | 항상 | [sq_haslow](../04_Dialogue_Database/sq_haslow.md) | `data/maps/calledan.json:628` |

겉모습: 인형 설정 `{"accent": "#a8281c", "hair": "#a8a09a", "skin": "#d8b090", "tunic": "#4a5a6a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_haslow

전체 분기: [sq_haslow](../04_Dialogue_Database/sq_haslow.md) · 기획 메모: 마지막 손님 ① 간판장이 — 위니의 할아버지. 빨간 문.

- 언제: 왕도 칼레단의 하슬로에게 말 걸기(칸 41,105) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lc_a`이면 → `done`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_haslow.md#node-greet) | 시작 | 늙수그레한 남자가 손톱 밑의 빨간 페인트를 파내고 있습니다. 앞에는 빈 잔이 놓여 있습니다. 「간판은 다 그렸는데 마르질 않아. 마르면 집에 가야지. 딸애가 [b]여섯 살[/b]이거든.」 | `door`, `leave`, `long`, `red` |
| [red](../04_Dialogue_Database/sq_haslow.md#node-red) | `greet` 2번 | 「우리 집 문 색이야. 떠나는 날 아침에 칠했지. 딸애가 [slow]'아빠가 못 찾으면 어떡해'[/slow] 하고 울어서.」 그가 손톱을 들여다봅니다. 「이것만 안 지워지네.」 | `hard`, `leave`, `long`, `saw`, `soft` |
| [long](../04_Dialogue_Database/sq_haslow.md#node-long) | `greet` 3번; `red` 3번 | 「반나절쯤.」 그가 대답합니다. 그러고는 제 손을 뒤집어 봅니다. 「[slow]…반나절이라고 해 줘.[/slow]」 | `half`, `leave`, `truth` |
| [half](../04_Dialogue_Database/sq_haslow.md#node-half) | `long` 1번 | 「[smile]그렇지. 반나절.[/smile]」 그가 고개를 끄덕입니다. 잔은 그대로 비어 있습니다. | 끝 |
| [truth](../04_Dialogue_Database/sq_haslow.md#node-truth) | `long` 2번; `hard` 1번 | 남자는 화를 내지 않습니다. 손톱을 파던 손이 멈출 뿐입니다. 「[slow]…그 애가 여섯 살인 채로 있을 리가 없지.[/slow] 알고는 있었어. 그래, 어떤 어른이 됐대?」 | `door`, `hard`, `soft`, `soft2` |
| [saw](../04_Dialogue_Database/sq_haslow.md#node-saw) | `red` 1번 | 「[surprise]봤다고? 아직 [b]빨갛던가?[/b][/surprise]」 그가 벌떡 일어섰다가 앉습니다. 「벗겨졌으면 덧칠을 했다는 건데. 누가. …[slow]그 애가 했겠네.[/slow]」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [door](../04_Dialogue_Database/sq_haslow.md#node-door) | `greet` 1번; `truth` 1번 | 남자의 입이 두어 번 벙긋거리다가 닫힙니다. 「열다섯 해면 세 번은 벗겨졌을 텐데. [slow]그 애가 칠했구나. 세 번을.[/slow]」 그가 소매로 얼굴을 문지르자 빨간 물감이 뺨에 묻습니다. 잔에 [gold]호박빛 술[/gold]이 차오릅니다. 「손녀가 신발을 바꿔 신는다고? [grin]지 엄마도 그랬어.[/grin]」 | 끝 |
| [soft](../04_Dialogue_Database/sq_haslow.md#node-soft) | `red` 2번 성공; `truth` 2번 성공 | 남자가 천천히 고개를 끄덕입니다. 「…그렇지. [slow]나 찾으라고 칠한 게 아니라, 그 애 찾으라고 칠한 거라고 하면 되겠네.[/slow]」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [soft2](../04_Dialogue_Database/sq_haslow.md#node-soft2) | `truth` 3번 | 「직접 보러.」 그가 그 말을 입안에서 굴려 봅니다. 「[b]그래.[/b] 간판이 안 말라도 그냥 가야겠어. 바보같이.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [hard](../04_Dialogue_Database/sq_haslow.md#node-hard) | `red` 2번 실패; `truth` 2번 실패 | 남자가 다시 손톱을 파기 시작합니다. 「듣기 좋은 말이네.」 | `leave`, `truth` |
| [done](../04_Dialogue_Database/sq_haslow.md#node-done) | 시작 | 하슬로가 뺨에 빨간 물감을 묻힌 채 잔을 들어 보입니다. 「마르든 말든.」 | 끝 |
| [leave](../04_Dialogue_Database/sq_haslow.md#node-leave) | `greet` 4번; `red` 4번; `long` 3번; `hard` 2번 | 그는 당신이 일어난 것도 모르고 손톱을 들여다봅니다. | 끝 |

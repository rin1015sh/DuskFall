# 종지기 그렌 (gren)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 종지기 그렌 |
| 영어 이름 | Gren the Bell Ringer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `stilts` — 공동체 물말뚝 마을 |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_gren`](../10_World_State_and_Flags/flags_def.md#dead_gren)이(가) 켜진다. |
| 관련 퀘스트 | [조용한 종](../05_Quest_Database/sq_quiet_bells.md)(퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 hint, 퀘스트 단계 lost (실패), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 말뚝마을 | 36,19 | `gren` | 중립 | 항상 | [sq_gren](../04_Dialogue_Database/sq_gren.md) | `data/maps/drowned_bells.json:21` |

겉모습: 인형 설정 `{"hair": "#c8c4bc", "skin": "#b88860", "tunic": "#3e5a6a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_gren`](../10_World_State_and_Flags/flags_def.md#dead_gren) | 퀘스트 [조용한 종](../05_Quest_Database/sq_quiet_bells.md) — 퀘스트 단계 lost (실패) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [sq_gren/gift](../04_Dialogue_Database/sq_gren.md#node-gift) | 공동체 평판 +3: 물말뚝 마을 — 저녁 종을 바로잡았다 |

## 상황별 대사 전문

### 대화 sq_gren

전체 분기: [sq_gren](../04_Dialogue_Database/sq_gren.md) · 기획 메모: 작은 퀘스트 '조용한 종' — 귀먹은 종지기. 물결이 가장 적은 종부터 차례로(qb_right). 마을은 틀렸다고 말해 주지 못했다.

- 언제: 종골의 종지기 그렌에게 말 걸기(칸 36,19) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `qb_done`이면 → `after`
- 말머리: `qb_right`이면 → `done`
- 말머리: `qb_asked`이면 → `wait`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_gren.md#node-greet) | 시작 | 노인이 작은 종 넷 앞에 서 있습니다. 하나를 치고, 고개를 갸웃하고, 다시 칩니다. 당신이 인사를 해도 돌아보지 않습니다. 어깨를 건드리자 그제야 웃습니다. 「미안하네. [smile]귀가 문을 닫아서.[/smile] 천천히 말해 주게. 입 모양은 읽거든.」 | `deaf`, `leave`, `what` |
| [deaf](../04_Dialogue_Database/sq_gren.md#node-deaf) | `greet` 2번 | 「손은 들려.」 그가 당신의 손을 잡아 종에 댑니다. 떨림이 손바닥으로 올라옵니다. 「[slow]…그런데 이놈들이 다 비슷하게 떨어.[/slow]」 | `what` |
| [what](../04_Dialogue_Database/sq_gren.md#node-what) | `greet` 1번; `deaf` 1번 | 「저녁 종이야. 넷을 [b]낮은 소리부터[/b] 차례로 쳐. 물에 잠긴 사람들한테 저녁 먹으라고.」 그가 마을 쪽을 봅니다. 「다들 잘 들었다고 하지. 그런데 요새는 [sad]내가 치기 시작하면 창문을 닫더라고.[/sad] 맞게 치고 있는지 봐 주겠나.」 | `ask`, `bowl`, `nice` |
| [bowl](../04_Dialogue_Database/sq_gren.md#node-bowl) | `what` 2번 성공 | 그렌의 눈이 커집니다. 「[surprise]…물결.[/surprise] 낮은 종은 물을 천천히 흔들지. 그러면 [b]겹이 적겠군.[/b] 이십 년을 물 위에 살면서 그걸 몰랐네.」 | 끝 |
| [ask](../04_Dialogue_Database/sq_gren.md#node-ask) | `what` 1번; `what` 2번 실패; `nice` 1번 | 「종마다 앞에 물그릇이 있어. 전에는 거기다 손을 씻었지.」 그가 멋쩍게 웃습니다. 「나는 손으로도 모르겠으니, 자네는 [b]눈으로[/b] 들어 보게.」 | 끝 |
| [nice](../04_Dialogue_Database/sq_gren.md#node-nice) | `what` 3번 | 「그래?」 그렌이 당신의 입을 유심히 봅니다. 「[slow]…자네도 창문 닫는 얼굴이군.[/slow]」 | `ask`, `leave` |
| [wait](../04_Dialogue_Database/sq_gren.md#node-wait) | 시작 | 「[b]물결이 적은 종부터[/b]일세. 많은 놈이 높은 놈이고.」 그렌이 뒷짐을 지고 물그릇을 하나하나 들여다봅니다. | 끝 |
| [done](../04_Dialogue_Database/sq_gren.md#node-done) | 시작 | 네 번째 종의 물결이 잦아듭니다. 마을 쪽에서 창문이 하나 열립니다. 그리고 하나 더. 누군가 물가에 나와 서고, 그 옆에 또 한 사람이 섭니다. 그렌은 듣지 못합니다. 대신 다 봅니다. 「[shake]…맞았나 보구먼.[/shake]」 | `gift`, `told` |
| [told](../04_Dialogue_Database/sq_gren.md#node-told) | `done` 2번 | 「말해 줬지. 창문으로.」 그렌이 웃습니다. 「[slow]내가 못 들었을 뿐이야.[/slow]」 | `gift` |
| [gift](../04_Dialogue_Database/sq_gren.md#node-gift) | `done` 1번; `told` 1번 | 그렌이 종 밑의 상자에서 천으로 싼 것을 꺼냅니다. 「물에서 건진 걸세. 터지는 물건이라는데, 나한테는 [grin]아주 조용한 물건이라서.[/grin]」 | 끝 |
| [after](../04_Dialogue_Database/sq_gren.md#node-after) | 시작 | 그렌이 물그릇을 보며 종을 칩니다. 창문은 모두 열려 있습니다. 그가 당신에게 한쪽 눈을 찡긋합니다. | 끝 |
| [leave](../04_Dialogue_Database/sq_gren.md#node-leave) | `greet` 3번; `nice` 2번 | 등 뒤에서 종이 울립니다. 듣기에 따라서는, 조금 용감한 소리입니다. | 끝 |

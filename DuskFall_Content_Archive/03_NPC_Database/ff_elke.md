# 나루터의 엘케 (ff_elke)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 나루터의 엘케 |
| 영어 이름 | Elke of the Landing |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ff_landing` |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ff_elke`](../10_World_State_and_Flags/flags_def.md#dead_ff_elke)이(가) 켜진다. |
| 관련 퀘스트 | [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md)(퀘스트 단계 elke, 퀘스트 단계 fuel, 퀘스트 단계 left (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 thaw (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 엘케의 나루터 | 33,41 | `elke` | 중립 | 꺼짐(`dead_ff_elke`) | [ff_elke](../04_Dialogue_Database/ff_elke.md) | `data/maps/frozen_ford.json:37` |

겉모습: 인형 설정 `{"accent": "#a04a3a", "accent2": "#2e3640", "body_type": "body_f", "cloak": "cloak_of_protection", "cloak_color": "#5a4a3a", "hair": "#9a8a78", "hair_style": "hair_braid", "outfit_parts": ["scarf", "belt"], "skin": "#c89878", "tunic": "#4a5a6a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ff_elke`](../10_World_State_and_Flags/flags_def.md#dead_ff_elke) | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [나루터의 엘케](../03_NPC_Database/ff_elke.md)(`elke`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) — 퀘스트 단계 lost (실패) |

## 상황별 대사 전문

### 대화 ff_elke

전체 분기: [ff_elke](../04_Dialogue_Database/ff_elke.md) · 기획 메모: 얼어붙은 여울 — 얼음 속 나룻배의 뱃사공은 남편이고, 아직 스물둘이다. 화로 셋을 켠 뒤 이 대화에서 강이 풀린다(ff_thaw).

- 언제: 얼어붙은 여울의 나루터의 엘케에게 말 걸기(칸 33,41) — 꺼짐(`dead_ff_elke`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ff_thaw`이면 → `after`
- 말머리: `ff_lit` 그리고 꺼짐(`ff_left`)이면 → `lit`
- 말머리: `ff_left`이면 → `left`
- 말머리: `ff_elke_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ff_elke.md#node-greet) | 시작 | 나루터 끝에 한 사람이 앉아 얼음 속의 배를 보고 있습니다. 무릎에 빵이 두 개 놓였는데, 김이 나지 않습니다. 「배는 안 떠요. 열다섯 해째 안 떠요. …그래도 하나 드실래요?」 | `bread`, `leave`, `man` |
| [bread](../04_Dialogue_Database/ff_elke.md#node-bread) | `greet` 2번 | 돌처럼 언 빵입니다. 「[smile]매일 구워요. 저 사람 주려고요. 매일 안 먹네요.[/smile]」 | `man` |
| [man](../04_Dialogue_Database/ff_elke.md#node-man) | `greet` 1번; `bread` 1번 | 「남편이요. 열다섯 해 전 새벽에 건너편 손님을 데리고 오던 길이었어요. 저는 여기서 손을 흔들었고요. [slow]봐요. 아직 마주 흔들고 있잖아요.[/slow] 그때 우리 둘 다 스물둘이었어요. [drop]저 사람은 아직도 스물둘이고요.[/drop]」 | `how`, `say` |
| [say](../04_Dialogue_Database/ff_elke.md#node-say) | `man` 2번 | 「매일 연습했죠. 처음 몇 해는 보고 싶었다는 말. 그다음 몇 해는 욕.」 엘케가 무릎의 빵을 뒤집어 놓습니다. 「[tired]요즘은 '빵 식는다'예요.[/tired]」 | `how` |
| [how](../04_Dialogue_Database/ff_elke.md#node-how) | `man` 1번; `say` 1번; `again` 1번 | 「강에 화로가 셋 있어요. 봄마다 저걸 피워서 얼음을 열었어요. 차례가 있는데, [b]나루터 말뚝에 새겨 놨어요.[/b] 틀리면 얼음이 화로를 덮어요. 근데 땔감이 없고, 있어도 저 거인이 꺼 버려요. 벌써 두 번이나.」 | `fuel`, `giant`, `go` |
| [giant](../04_Dialogue_Database/ff_elke.md#node-giant) | `how` 1번 | 「흐루나요. 건너편 둑에 앉아 있어요. 나쁜 이는 아니에요. [slow]우리 둘 다 같은 얼음을 보고 앉아 있는걸요.[/slow] 저쪽은 녹을까 봐 무서워하고, 저는 안 녹을까 봐 무서워하고.」 | `fuel`, `go` |
| [fuel](../04_Dialogue_Database/ff_elke.md#node-fuel) | `how` 2번; `giant` 1번; `again` 2번 | 「마른 나무는 열다섯 해 전에 다 땠어요. 서쪽 천막에 고블린 아이들이 사는데, 거기 할멈한테는 숯이 있을지도 몰라요. 거기도 없으면…」 엘케가 자기 집을 돌아봅니다. 「침대가 있어요. 둘이 쓰던 거.」 | `bed`, `go` |
| [bed](../04_Dialogue_Database/ff_elke.md#node-bed) | `fuel` 2번 | 「…그래요. 이불만 두고 가요.」 둘이서 침대를 끌어내 쪼갭니다. 엘케는 도끼질을 한 번도 빗맞히지 않습니다. 「[slow]왼쪽이 저 사람 자리였어요.[/slow] 왼쪽부터 때요.」 | 끝 |
| [again](../04_Dialogue_Database/ff_elke.md#node-again) | 시작 | 「아직 안 떴어요.」 엘케가 배를 보며 말합니다. 「농담이에요. 열다섯 해 동안 저 혼자 하던 거.」 | `fuel`, `go`, `how` |
| [go](../04_Dialogue_Database/ff_elke.md#node-go) | `how` 3번; `giant` 2번; `fuel` 1번; `again` 3번; `left` 2번 | 「[whisper]미끄러워요.[/whisper] 저는 매일 넘어져요.」 | 끝 |
| [lit](../04_Dialogue_Database/ff_elke.md#node-lit) | 시작 | 강 전체가 낮게 웁니다. 엘케는 일어섰는데, 물가로 가지 못합니다. 「[tremble]저 사람은 스물둘이에요. 저는 서른일곱이고요.[/tremble] 얼음이 풀리면 제일 먼저 보는 게… [drop]저잖아요.[/drop]」 | `go2`, `lie`, `stay` |
| [lie](../04_Dialogue_Database/ff_elke.md#node-lie) | `lit` 3번 | 「[grin]거짓말 진짜 못하시네요.[/grin]」 웃느라고 떨던 손이 멎었습니다. | `go2` |
| [go2](../04_Dialogue_Database/ff_elke.md#node-go2) | `lit` 1번; `lit` 2번; `lie` 1번; `left` 1번 | 「[shout]물러서요! 강 열려요![/shout]」 열다섯 해 만에 지른 소리가 온 여울을 울립니다. 아래쪽에서부터 얼음이 [shake]쩍, 쩍[/shake] 갈라집니다. 배가 기우뚱하고, 배 위에서 반쯤 들었던 손이 마저 흔들립니다. | 끝 |
| [stay](../04_Dialogue_Database/ff_elke.md#node-stay) | `lit` 4번 | 「…하루만 더 볼게요.」 엘케가 다시 앉습니다. 「저 웃는 얼굴이 좋아요. [slow]저를 보고 웃는 건 아니지만요.[/slow] 스물두 살짜리를 보고 웃는 거지. 그래도요.」 | 끝 |
| [left](../04_Dialogue_Database/ff_elke.md#node-left) | 시작 | 화로가 아직 탑니다. 엘케는 그 앞에 앉아 있습니다. 「하루만 더라고 했는데, 여긴 하루가 안 가잖아요. [tired]제가 저를 속였네요.[/tired]」 | `go`, `go2` |
| [after](../04_Dialogue_Database/ff_elke.md#node-after) | 시작 | 「[whisper]빵이 맛이 없대요.[/whisper]」 엘케가 웃다가 눈가를 닦습니다. 「열다섯 해 만에 들은 첫마디가 그거예요. 딱딱하다고.」 | `age`, `bye` |
| [age](../04_Dialogue_Database/ff_elke.md#node-age) | `after` 1번 | 「한참 보더니 그러더라고요. '[slow]많이 기다렸구나.[/slow]' 그게 다예요.」 엘케가 배를 봅니다. 배에는 지금 아무도 없습니다. 「그걸로 됐어요.」 | `bye` |
| [bye](../04_Dialogue_Database/ff_elke.md#node-bye) | `after` 2번; `age` 1번 | 「뱃삯은 평생 공짜예요. 근데 이제 [grin]진짜로[/grin] 떠요. 늦으면 두고 가요.」 | 끝 |
| [leave](../04_Dialogue_Database/ff_elke.md#node-leave) | `greet` 3번 | 빵 두 개가 무릎 위에 그대로 있습니다. | 끝 |

# 베스나 (gs_vesna)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 베스나 |
| 영어 이름 | Vesna |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `gs_giants` |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [폭풍 거인](../08_Combat_and_Character_Database/monsters.md#storm_giant) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_gs_vesna`](../10_World_State_and_Flags/flags_def.md#dead_gs_vesna)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 단](../05_Quest_Database/sq_last_step.md)(퀘스트 단계 alone (완료), 퀘스트 단계 vesna, 퀘스트 단계 vesna_yes, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 마지막 단 | 31,12 | `vesna` | 중립 | 꺼짐(`dead_gs_vesna`) | [gs_vesna](../04_Dialogue_Database/gs_vesna.md) | `data/maps/giant_stair.json:73` |

겉모습: 인형 설정 `{"anatomy": {"skull": "giant", "weight": "heavy"}, "armor": "breastplate", "body_mul": {"head_r": 0.85, "leg": 1.08, "shoulder": 1.05}, "body_type": "body_f", "hair": "#d8e0e8", "hair_style": "hair_long", "skin": "#7a9aa8", "tunic": "#2e4a5a", "weapon": ""}` · 그림 `res://assets/actors/monsters/sand_colossus.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_gs_vesna`](../10_World_State_and_Flags/flags_def.md#dead_gs_vesna) | 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(top_alone)<br>대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(up_alone)<br>대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1 — 선택지 조건<br>대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(alone)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [베스나](../03_NPC_Database/gs_vesna.md)(`vesna`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 met (완료)(꺼져 있어야 함)<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 alone (완료)<br>에필로그 `byroads/gs_sunrise` — 에필로그 장면(꺼져 있어야 함)<br>에필로그 `byroads/gs_empty_seat` — 에필로그 장면 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [gs_vesna/war](../04_Dialogue_Database/gs_vesna.md#node-war) | **전투 시작/적대**: 베스나와 그 세력 |

## 상황별 대사 전문

### 대화 gs_vesna

전체 분기: [gs_vesna](../04_Dialogue_Database/gs_vesna.md) · 기획 메모: 거인의 돌계단 — 꼭대기에 숨어 단을 밀어 떨어뜨리는 폭풍 거인. 보룬의 손이 탈까 봐서다.

- 언제: 거인의 돌계단의 베스나에게 말 걸기(칸 31,12) — 꺼짐(`dead_gs_vesna`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `dead_gs_borun`이면 → `dead`
- 말머리: `gs_met`이면 → `top`
- 말머리: `gs_vesna_yes`이면 → `wait`
- 말머리: `gs_vesna_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gs_vesna.md#node-greet) | 시작 | 거인이 단 끝에 엎드려 아래를 내려다보고 있습니다. 당신을 보자 손가락을 입술에 댑니다. 「[whisper]쉿. 지금 먼지 불 차례야.[/whisper]」 아래에서 후, 하는 소리가 올라옵니다. 거인이 [smile]소리 없이[/smile] 웃습니다. | `down`, `look`, `push` |
| [look](../04_Dialogue_Database/gs_vesna.md#node-look) | `greet` 2번 | 한참 아래에서 거인 하나가 돌을 쓰다듬고 있습니다. 「저 사람은 돌한테 말을 걸어. 돌은 대답을 안 하는데, [slow]꼭 대답할 틈을 줘.[/slow]」 | `down`, `push` |
| [push](../04_Dialogue_Database/gs_vesna.md#node-push) | `greet` 1번; `look` 1번 | 「맨 위 세 단만. 매일.」 베스나가 손을 폅니다. 손금에서 작은 번개가 기어 다닙니다. 「다 쌓으면 저 바보가 맨손으로 해를 밀 거야. [drop]열을 셀 때까지 버틴다고 자랑하더라.[/drop] 해는 열을 세어 주지 않아.」 | `down`, `foryou` |
| [down](../04_Dialogue_Database/gs_vesna.md#node-down) | `greet` 3번; `look` 2번; `push` 1번; `again` 3번 | 「내려가면 저 사람은 그만둘 거야. 나 때문에.」 거인이 턱을 괴고 있습니다. 「그럼 내가 [slow]저 사람한테서 계단을 뺏은 게[/slow] 되잖아. 바람이 뺏는 건 괜찮아. 바람은 미워해도 되니까. [whisper]근데 미워하지도 않더라.[/whisper]」 | `foryou`, `knows`, `notyet`, `yes` |
| [foryou](../04_Dialogue_Database/gs_vesna.md#node-foryou) | `push` 2번; `down` 1번; `again` 1번 | 베스나의 머리카락이 천천히 떠오릅니다. 비가 오기 직전의 냄새가 납니다. 「내가 뭐라고 했는데.」 「'한 번만 더 뜨는 걸 봤으면.'」 「[surprise]…그건 그냥, 졸려서 한 말이야.[/surprise]」 거인이 두 손으로 얼굴을 덮습니다. 「[tremble]졸려서 한 말로 열다섯 해를….[/tremble]」 | `yes` |
| [knows](../04_Dialogue_Database/gs_vesna.md#node-knows) | `down` 2번; `again` 2번 | 「[surprise]안다고?[/surprise]」 발밑에서 천둥이 한 번 굴러갑니다. 아래의 망치 소리가 잠깐 멈췄다가 다시 이어집니다. 「…알면서 '바람이 세군' 그랬어? 매일?」 | `yes` |
| [notyet](../04_Dialogue_Database/gs_vesna.md#node-notyet) | `down` 3번 실패 | 「그래. 양쪽 끝. [slow]딱 좋은 거리야.[/slow]」 거인이 다시 엎드립니다. 「저 사람이 왜 저러는지 알게 되면 말해 줘. 해가 뭐가 그렇게 좋다고.」 | 끝 |
| [yes](../04_Dialogue_Database/gs_vesna.md#node-yes) | `down` 3번 성공; `foryou` 1번; `knows` 1번 | 「…하루만.」 거인이 뒤로 물러나 앉아 머리를 매만집니다. 정전기 때문에 [grin]더 엉망이 됩니다.[/grin] 「하나 더한테 시켜. 돌은 걔가 놓으니까. 그리고, 나 여기 있다고… [whisper]말하지 마. 아니, 말해. 아니….[/whisper]」 | 끝 |
| [wait](../04_Dialogue_Database/gs_vesna.md#node-wait) | 시작 | 베스나가 똑바로 앉아 있습니다. 다리를 꼬았다가, 풀었다가, 다시 꼽니다. 「[whisper]오고 있어?[/whisper]」 | 끝 |
| [again](../04_Dialogue_Database/gs_vesna.md#node-again) | 시작 | 「[whisper]엎드려. 보인다.[/whisper]」 | `down`, `foryou`, `knows`, `leave`, `war0` |
| [war0](../04_Dialogue_Database/gs_vesna.md#node-war0) | `again` 4번 | 「끝내면 저 사람 손이 타.」 엎드려 있던 거인이 일어섭니다. 하늘이 그만큼 낮아집니다. 「그건 안 돼.」 | `leave`, `war` |
| [war](../04_Dialogue_Database/gs_vesna.md#node-war) | `war0` 1번 | 「[shout]바람이 세지![/shout]」 아래에서 들으라는 듯이, 거인이 천둥으로 외칩니다. | 끝 |
| [dead](../04_Dialogue_Database/gs_vesna.md#node-dead) | 시작 | 베스나는 끌을 쥔 채 식은 손을 오래 잡고 있습니다. 비가 그치지 않습니다. 「[drop]가. 나는 이제 밀 것도 없어.[/drop]」 | 끝 |
| [top](../04_Dialogue_Database/gs_vesna.md#node-top) | 시작 | 「[grin]올라오자마자 뭐랬는지 알아? '바람이 세군.'[/grin]」 베스나는 아직도 웃고 있습니다. 「뜨는 건 나중에 같이 보기로 했어. 너희가 [slow]꺼내 준다며.[/slow]」 | `gift`, `leave2` |
| [gift](../04_Dialogue_Database/gs_vesna.md#node-gift) | `top` 1번 | 「그럼 이거 가져가.」 거인에게는 포크만 한 삼지창이 당신에게는 장창입니다. 「번개 부르는 거야. 나는 이제 [smile]비만 부르면 돼.[/smile]」 | 끝 |
| [leave2](../04_Dialogue_Database/gs_vesna.md#node-leave2) | `top` 2번 | 이슬비가 당신의 어깨에도 조금 떨어집니다. 따뜻합니다. | 끝 |
| [leave](../04_Dialogue_Database/gs_vesna.md#node-leave) | `again` 5번; `war0` 2번 | 거인은 벌써 다시 아래를 보고 있습니다. | 끝 |

# 거울 속의 나 (sunless_trial.tl_reflection)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 거울 속의 나 |
| 영어 이름 | The One in the Mirror |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tl_mirror` |
| 맵 | [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [거울 속의 나](../08_Combat_and_Character_Database/monsters.md#mirror_self) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`tl_mirror_done`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_done)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 말 속의 인용 · '작은따옴표' · 'single' · `docs/story/VOICE_GUIDE.md:14`
- · 9 · 모래의 출처 `sq_sand_source` · 하루장터 · 숨은 사건·선택 · 모래 속의 손톱 · 체질꾼 · 폭로 / 불태움 / 지분을 받음 · 장터의 두 상태 · 체질꾼의 장갑 / 조합 인장 · `docs/content_expansion/DESIGN.md:74`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [해 없는 시험](../02_World_and_Maps/sunless_trial.md) | 거울 앞의 나 > 해 없는 시험 | 39,36 | `tl_reflection` | 중립 | `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`) | [trial_mirror](../04_Dialogue_Database/trial_mirror.md) | `data/maps/sunless_trial.json:17` |

겉모습: 몬스터·클래스 기본 인형

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`tl_mirror_done`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_done) | 대화 [trial_mirror](../04_Dialogue_Database/trial_mirror.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>[해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)(`tl_reflection`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` — 장치 사용 조건 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [trial_mirror/lay](../04_Dialogue_Database/trial_mirror.md#node-lay) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [trial_mirror/fight](../04_Dialogue_Database/trial_mirror.md#node-fight) | **전투 시작/적대**: 세력 `tl_mirror` |

## 상황별 대사 전문

### 대화 trial_mirror

전체 분기: [trial_mirror](../04_Dialogue_Database/trial_mirror.md) · 기획 메모: 해 없는 시험 넷째 방 — 무기를 내려놓거나(tl_mirror_done) 싸운다. 싸움은 한 라운드 동안 때리지 않으면 끝난다(trials.gd).

- 언제: 해 없는 시험의 거울 속의 나에게 말 걸기(칸 39,36) — `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`)
- 언제: 구역 진입: 해 없는 시험 구역 「거울 앞의 나」(`tl_mirror`) · 조건이 맞는 동안 되풀이 · 우선순위 20 — 꺼짐(`tl_mirror_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/trial_mirror.md#node-greet) | 시작 | 거울 앞에 당신이 서 있습니다. 같은 얼굴에 같은 상처까지 있습니다. 당신이 고개를 기울이자 그도 기울입니다. 딱 한 박자 늦게. | `blind`, `copy`, `fight`, `lay`, `leave`, `who` |
| [who](../04_Dialogue_Database/trial_mirror.md#node-who) | `greet` 1번 | 「넌 누구야?」 당신의 목소리입니다. 대답을 기다리는 표정까지 같습니다. | `again`, `me`, `who2` |
| [who2](../04_Dialogue_Database/trial_mirror.md#node-who2) | `who` 1번 | 「내가 먼저 물었어.」 [grin]둘 다 조금 웃었습니다.[/grin] 누가 먼저였는지는 모르겠습니다. | `again` |
| [me](../04_Dialogue_Database/trial_mirror.md#node-me) | `who` 2번 | 그가 따라 하지 않습니다. 당신의 손을 봅니다. 무기를 쥔 손을. | `again` |
| [copy](../04_Dialogue_Database/trial_mirror.md#node-copy) | `greet` 2번 성공 | 발을 구르면 발을 구르고, 주먹을 쥐면 주먹을 쥡니다. 당신이 하지 않은 일은 하나도 하지 않습니다. 그렇다면 [b]먼저 때릴 리도 없습니다.[/b] | `again` |
| [blind](../04_Dialogue_Database/trial_mirror.md#node-blind) | `greet` 2번 실패 | 눈을 마주 보고 있으니 어지럽습니다. 누가 누구를 따라 하는지 헷갈리기 시작합니다. | `leave` |
| [again](../04_Dialogue_Database/trial_mirror.md#node-again) | `who` 3번; `who2` 1번; `me` 1번; `copy` 1번 | 그가 당신을 기다립니다. 정확히는, 당신이 무엇을 할지를 기다립니다. | `fight`, `lay`, `leave` |
| [lay](../04_Dialogue_Database/trial_mirror.md#node-lay) | `greet` 3번; `again` 1번 | 쇠가 돌바닥에 닿는 소리가 두 번 납니다. 그가 빈손을 내밀고, 당신도 내밉니다. 손끝이 닿은 자리는 차가운 유리입니다. 거울에는 이제 당신 혼자 있고, 등 뒤에서 빛 조각이 켜집니다. | 끝 |
| [fight](../04_Dialogue_Database/trial_mirror.md#node-fight) | `greet` 4번; `again` 2번 | 당신이 무기를 뽑습니다. 그도 같은 무기를, 같은 손으로 뽑습니다. [drop]이번에는 늦지 않았습니다.[/drop] | 끝 |
| [leave](../04_Dialogue_Database/trial_mirror.md#node-leave) | `greet` 5번; `blind` 1번; `again` 3번 | 당신이 물러서자 그도 물러섭니다. 거울은 급할 것이 없습니다. | 끝 |

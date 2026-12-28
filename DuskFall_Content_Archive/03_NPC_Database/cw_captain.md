# 카락 검은손 (cw_captain)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 카락 검은손 |
| 영어 이름 | Karak Blackhand |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `cw_band`, `ff_kids` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [카락 검은손](../08_Combat_and_Character_Database/monsters.md#karak_blackhand) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain)이(가) 켜진다. |
| 관련 퀘스트 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md)(퀘스트 단계 deal, 퀘스트 단계 done_deal (완료), 퀘스트 단계 done_drove (완료), 퀘스트 단계 done_slain (완료), 퀘스트 단계 drove, 퀘스트 단계 freed, 퀘스트 단계 mittens, 퀘스트 단계 slain, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 말뚝 진영 | 15,13 | `cw_captain` | 중립 | 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | [cw_captain](../04_Dialogue_Database/cw_captain.md) | `data/maps/charcoal_wood.json:123` |
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 마흔한 켤레의 천막 | 20,44 | `karak_ford` | 중립 | (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | [ff_karak](../04_Dialogue_Database/ff_karak.md) | `data/maps/frozen_ford.json:190` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/hobgoblin.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) | 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(slain)<br>대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)<br>대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 2 — 선택지 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 slain<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_slain (완료)<br>에필로그 `byroads/cw_cold` — 에필로그 장면 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [cw_captain/war](../04_Dialogue_Database/cw_captain.md#node-war) | **전투 시작/적대**: 카락 검은손와 그 세력 |

## 상황별 대사 전문

### 대화 cw_captain

전체 분기: [cw_captain](../04_Dialogue_Database/cw_captain.md) · 기획 메모: 숯굽는 숲 우두머리 — 얼어붙은 여울의 아이들에게 보낼 숯이 필요하다. 흥정·위협·싸움.

- 언제: 숯굽는 숲의 카락 검은손에게 말 걸기(칸 15,13) — 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cw_deal`이면 → `after`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_captain.md#node-greet) | 시작 | 홉고블린이 불 옆에서 털실과 싸우고 있습니다. 당신을 보자 아주 천천히 등 뒤로 감춥니다. 손이 손목까지 새까맣습니다. 「사러 왔다고. 숯은 안 판다. 사람도 안 팔고.」 | `empty`, `leave`, `threat`, `truth`, `why`, `yarn` |
| [yarn](../04_Dialogue_Database/cw_captain.md#node-yarn) | `greet` 1번 | 「[stern]아무것도 아니다.[/stern]」 털실이 등 뒤에서 굴러 나옵니다. 뜨다 만 벙어리장갑입니다. 엄지가 두 개입니다. | `truth` |
| [why](../04_Dialogue_Database/cw_captain.md#node-why) | `greet` 2번 | 「겨울.」 카락이 불에 장작을 하나 넣습니다. 더 말할 생각이 없어 보입니다. | `threat`, `truth` |
| [truth](../04_Dialogue_Database/cw_captain.md#node-truth) | `greet` 3번; `yarn` 1번; `yarn` 2번; `why` 1번; `empty` 1번; `threat` 2번 | 한참 불만 봅니다. 「북쪽 여울이 얼었다. 열다섯 해 전에. 안 녹는다. 우리는 거기서 태어난 놈들을 거기에 두고 왔다. 걸을 만큼 크지 못해서.」 카락이 손을 폅니다. 「[drop]마흔하나.[/drop] 숯 한 썰매가 닷새다.」 | `bargain`, `mirror`, `war` |
| [mirror](../04_Dialogue_Database/cw_captain.md#node-mirror) | `truth` 2번 | 불똥이 튑니다. 카락은 피하지 않습니다. 「…매일 내려가서 손을 봤다. [slow]안 텄더군.[/slow] 그걸 보고 나면 밥이 안 넘어갔다.」 | `bargain` |
| [bargain](../04_Dialogue_Database/cw_captain.md#node-bargain) | `truth` 1번; `mirror` 1번; `mirror` 2번 | 「사람이 고블린한테 숯을 판다고.」 비웃는 말인데 끝이 올라갑니다. 묻는 말입니다. | `deal`, `doubt`, `war` |
| [doubt](../04_Dialogue_Database/cw_captain.md#node-doubt) | `bargain` 1번 실패 | 「못 믿는다. [slow]믿었다가 둘을 잃었다.[/slow]」 카락이 고개를 젓습니다. 「사람을 풀면 숯이 끊긴다. 그게 셈이다.」 | `deal`, `drove`, `leave`, `war` |
| [empty](../04_Dialogue_Database/cw_captain.md#node-empty) | `greet` 4번 | 카락이 아무 말도 하지 않습니다. 병사 하나가 뛰어 내려갔다가, 고개를 젓고 올라옵니다. 「[slow]…다친 놈은 없었나.[/slow]」 이상한 질문입니다. | `drove`, `truth`, `war` |
| [threat](../04_Dialogue_Database/cw_captain.md#node-threat) | `greet` 5번; `why` 2번 | 「[grin]끝이라고.[/grin]」 카락이 웃지 않고 말합니다. 「우리는 끝에서 왔다.」 | `drove`, `truth`, `war` |
| [deal](../04_Dialogue_Database/cw_captain.md#node-deal) | `bargain` 1번 성공; `bargain` 2번; `doubt` 1번; `doubt` 2번 | 카락이 새까만 손을 내밉니다. 잡고 나니 [smile]당신 손도 새까맣습니다.[/smile] 「한 썰매에 은화 마흔. 이틀 굽고 하루 쉬고. [slow]숯광은 숯만 넣는 데다.[/slow]」 병사가 뚜껑을 열러 뛰어갑니다. | 끝 |
| [drove](../04_Dialogue_Database/cw_captain.md#node-drove) | `doubt` 3번 성공; `empty` 3번 성공; `threat` 1번 성공; `threat` 4번 | 카락이 주위를 봅니다. 남은 병사를 세는 눈입니다. 「…반.」 그가 일어섭니다. 「반이면 사흘이다. [slow]사흘 뒤 일은 사흘 뒤에.[/slow]」 진영이 소리 없이 짐을 싸기 시작합니다. | 끝 |
| [war](../04_Dialogue_Database/cw_captain.md#node-war) | `truth` 3번; `bargain` 3번; `doubt` 3번 실패; `empty` 2번; `empty` 3번 실패; `threat` 1번 실패 | 「[drop]그래. 그럼 셈은 이걸로 하지.[/drop]」 도끼날이 불에서 나옵니다. | 끝 |
| [leave](../04_Dialogue_Database/cw_captain.md#node-leave) | `greet` 6번; `doubt` 4번 | 「문은 들어온 데로.」 등 뒤에서 털실 굴러가는 소리가 납니다. | 끝 |
| [after](../04_Dialogue_Database/cw_captain.md#node-after) | 시작 | 「마고라는 여자.」 카락이 불을 봅니다. 「한 자루에 두 푼을 더 부르더군. [slow]줬다.[/slow]」 벙어리장갑은 이제 [smile]엄지가 하나입니다.[/smile] | 끝 |

### 대화 ff_karak

전체 분기: [ff_karak](../04_Dialogue_Database/ff_karak.md) · 기획 메모: 얼어붙은 여울 — 숯을 싣고 돌아온 카락(숯굽는 숲에서 흥정했거나 쫓아냈을 때).

- 언제: 얼어붙은 여울의 카락 검은손에게 말 걸기(칸 20,44) — (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `deal`
- 말머리: `ff_thaw`이면 → `spring`
- 말머리: `cw_drove`이면 → `drove`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [deal](../04_Dialogue_Database/ff_karak.md#node-deal) | 시작 | 카락이 양어깨에 아이를 하나씩 태우고 서 있습니다. 「왔나. 숯값은 치렀다. 영수증도 있다.」 그가 아주 진지하게 덧붙입니다. 「마고가 나를 '손님'이라고 불렀다.」 | `bye`, `thumb` |
| [drove](../04_Dialogue_Database/ff_karak.md#node-drove) | 시작 | 카락의 손이 도끼로 갔다가, 어깨 위의 아이 때문에 멈춥니다. 「반으로도 겨울은 난다. [drop]반으로 나는 법을 배웠거든.[/drop] …여기서는 싸우지 않는다. 너도 그래라.」 | `bye`, `thumb` |
| [thumb](../04_Dialogue_Database/ff_karak.md#node-thumb) | `deal` 1번; `drove` 1번 | 「한 아이가 그것만 낀다. [proud]엄지가 하나 더 따뜻하다고.[/proud]」 카락이 헛기침을 합니다. 「기술이다. 실수가 아니라.」 | 끝 |
| [spring](../04_Dialogue_Database/ff_karak.md#node-spring) | 시작 | 아이들이 물가에서 비명을 지르며 도망쳤다가 다시 몰려갑니다. 「[smile]흐르는 물을 처음 보거든.[/smile]」 카락은 도끼 대신 수건 마흔한 장을 들고 있습니다. | 끝 |
| [bye](../04_Dialogue_Database/ff_karak.md#node-bye) | `deal` 2번; `drove` 2번 | 「[stern]발밑을 봐라.[/stern] 애들이 낮아서 안 보인다.」 | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「카락 — 불씨를 밟는다」 | 겨울보다 네가 무섭겠나! | `data/monsters/karak_blackhand.json:1` |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 말뚝 진영 | 거기 서. 대장이 부르지 않은 사람은 울타리 안에 못 들어간다. |

# 사서 (nl_golem)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 사서 |
| 영어 이름 | The Librarian |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `nl_library` |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [강철 골렘](../08_Combat_and_Character_Database/monsters.md#iron_golem) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_nl_golem`](../10_World_State_and_Flags/flags_def.md#dead_nl_golem)이(가) 켜진다. |
| 관련 퀘스트 | [이름 대부계](../05_Quest_Database/sq_name_loans.md)(퀘스트 단계 free_evicted (완료), 퀘스트 단계 gone) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md) | 조용한 열람실 > 이름의 서고 | 23,27 | `nl_golem` | 중립 | 꺼짐(`dead_nl_golem`) | [nl_golem](../04_Dialogue_Database/nl_golem.md) | `data/maps/name_library.json:16` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/copper_golem.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_nl_golem`](../10_World_State_and_Flags/flags_def.md#dead_nl_golem) | [이름의 서고](../02_World_and_Maps/name_library.md)의 [사서](../03_NPC_Database/nl_golem.md)(`nl_golem`) — 인물·적 등장 조건(꺼져 있어야 함)<br>에필로그 `byroads/nl_patron` — 에필로그 장면(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [nl_golem/fire](../04_Dialogue_Database/nl_golem.md#node-fire) | **전투 시작/적대**: 사서와 그 세력 |

## 상황별 대사 전문

### 대화 nl_golem

전체 분기: [nl_golem](../04_Dialogue_Database/nl_golem.md) · 기획 메모: 이름의 서고 — 규칙대로만 하는 강철 골렘 사서. 책을 훼손한 증거를 보이면 벨리크를 퇴실시킨다.

- 언제: 이름의 서고의 사서에게 말 걸기(칸 23,27) — 꺼짐(`dead_nl_golem`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nl_bookmark`이면 → `after2`
- 말머리: `nl_evicted`이면 → `after`
- 말머리: `nl_golem_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nl_golem.md#node-greet) | 시작 | 쇠로 된 거인이 책 한 권을 두 손가락으로 집어 제자리에 꽂습니다. 책장이 구겨지지 않습니다. 눈구멍의 불빛이 당신을 향합니다. 「[whisper]정숙.[/whisper]」 | `book`, `leave`, `what` |
| [what](../04_Dialogue_Database/nl_golem.md#node-what) | `greet` 1번 | 「[whisper]대부계. 임대. 계약서 있음. 조용함.[/whisper]」 골렘이 잠깐 멈춥니다. 「[whisper]…아주 조용함.[/whisper]」 골렘이 책등을 쓰다듬습니다. | `book`, `names` |
| [names](../04_Dialogue_Database/nl_golem.md#node-names) | `what` 1번 | 「[whisper]규칙에 없음.[/whisper]」 골렘은 벽에 붙은 네 줄을 가리킵니다. 정숙. 불. 훼손. 연체. [drop]사람에 대한 규칙은 없습니다.[/drop] | `card`, `leave`, `margin` |
| [book](../04_Dialogue_Database/nl_golem.md#node-book) | `greet` 2번; `what` 2번; `again` 1번 | 「[whisper]제목.[/whisper]」 | `card`, `leave`, `upstairs` |
| [upstairs](../04_Dialogue_Database/nl_golem.md#node-upstairs) | `book` 2번; `again` 3번 | 「[whisper]이름의 책. 왕의 책. 위층. 열람 가능. 반출 금지.[/whisper]」 골렘이 천장을 가리킵니다. 「[whisper]마지막 장이 비었음. 훼손 아님. 확인함.[/whisper]」 | `leave` |
| [card](../04_Dialogue_Database/nl_golem.md#node-card) | `names` 1번; `book` 1번 | 골렘이 카드를 들여다봅니다. 「[whisper]반납일. 큰 해넘이제 다음 날.[/whisper]」 천장을 봅니다. 위의 저녁을 봅니다. 「[whisper]…다음 날. 오지 않음. 연체 [b]아님.[/b][/whisper]」 어딘가에서 악마가 [grin]웃은 것 같습니다.[/grin] | `leave`, `margin` |
| [margin](../04_Dialogue_Database/nl_golem.md#node-margin) | `names` 2번; `card` 1번; `again` 2번 | 골렘이 『계약법 총론』을 펼칩니다. 한 장. 또 한 장. 붉은 글씨가 지날 때마다 눈의 불빛이 조금씩 밝아집니다. 마지막 장이 있던 자리에서, 손가락이 멎습니다. 「…[b]찢음.[/b]」 속삭임이 아닙니다. | `evict` |
| [evict](../04_Dialogue_Database/nl_golem.md#node-evict) | `margin` 1번; `margin` 2번 | 쇠 발소리가 대부계로 들어갑니다. 「아, 사서님. 무슨 일로—」 그리고 [shake]무언가 큰 것이 계단을 한 칸씩 끌려 올라가는 소리[/shake]가 납니다. 「약정서에 따르면! 제 임차권은! [shout]이건 부당한—[/shout]」 「[b]퇴실.[/b]」 문이 닫힙니다. 골렘이 돌아와 손을 텁니다. 「[whisper]정숙.[/whisper]」 | 끝 |
| [again](../04_Dialogue_Database/nl_golem.md#node-again) | 시작 | 「[whisper]정숙.[/whisper]」 | `book`, `fire0`, `leave`, `margin`, `upstairs` |
| [fire0](../04_Dialogue_Database/nl_golem.md#node-fire0) | `again` 4번 | 불씨를 꺼내기도 전에 골렘이 당신의 손을 봅니다. 열람실이 아주 조용해집니다. | `fire`, `leave` |
| [fire](../04_Dialogue_Database/nl_golem.md#node-fire) | `fire0` 1번 | 「규칙 둘째 줄.」 골렘이 들고 있던 책을 조심스럽게 내려놓습니다. 그다음에 칼날 팔을 폅니다. | 끝 |
| [after](../04_Dialogue_Database/nl_golem.md#node-after) | 시작 | 골렘이 『계약법 총론』의 여백을 아주 작은 지우개로 문지르고 있습니다. 당신을 보고 멈추더니, 책갈피처럼 접힌 두루마리를 하나 내밉니다. 「[whisper]우수 이용자.[/whisper]」 | 끝 |
| [after2](../04_Dialogue_Database/nl_golem.md#node-after2) | 시작 | 「[whisper]정숙.[/whisper]」 오늘은 [smile]조금 다정하게[/smile] 들립니다. | 끝 |
| [leave](../04_Dialogue_Database/nl_golem.md#node-leave) | `greet` 3번; `names` 3번; `book` 3번; `upstairs` 1번; `card` 2번; `again` 5번 | 골렘은 다음 책을 집습니다. | 끝 |

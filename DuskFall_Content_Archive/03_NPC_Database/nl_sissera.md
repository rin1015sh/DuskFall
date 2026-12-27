# 감사관 시세라 (nl_sissera)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 감사관 시세라 |
| 영어 이름 | Auditor Sissera |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `nl_audit` |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [얼음 악마](../08_Combat_and_Character_Database/monsters.md#ice_devil) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_nl_sissera`](../10_World_State_and_Flags/flags_def.md#dead_nl_sissera)이(가) 켜진다. |
| 관련 퀘스트 | [이름 대부계](../05_Quest_Database/sq_name_loans.md)(퀘스트 단계 free_void (완료), 퀘스트 단계 gone) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md) | 감사관의 방 > 이름의 서고 | 41,8 | `nl_sissera` | 중립 | 꺼짐(`dead_nl_sissera`) | [nl_sissera](../04_Dialogue_Database/nl_sissera.md) | `data/maps/name_library.json:18` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ice_orc_shaman.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_nl_sissera`](../10_World_State_and_Flags/flags_def.md#dead_nl_sissera) | [이름의 서고](../02_World_and_Maps/name_library.md)의 [감사관 시세라](../03_NPC_Database/nl_sissera.md)(`nl_sissera`) — 인물·적 등장 조건(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [nl_sissera/war](../04_Dialogue_Database/nl_sissera.md#node-war) | **전투 시작/적대**: 감사관 시세라와 그 세력 |

## 상황별 대사 전문

### 대화 nl_sissera

전체 분기: [nl_sissera](../04_Dialogue_Database/nl_sissera.md) · 기획 메모: 이름의 서고 — 벨리크의 장부를 열다섯 해째 감사 중인 얼음 악마. 규정을 어긴 약정은 직접 무효로 만든다.

- 언제: 이름의 서고의 감사관 시세라에게 말 걸기(칸 41,8) — 꺼짐(`dead_nl_sissera`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nl_void`이면 → `done`
- 말머리: `nl_names_free`이면 → `closed`
- 말머리: `nl_sissera_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nl_sissera.md#node-greet) | 시작 | 방이 얼어 있습니다. 창백한 것이 장부를 넘기며 고개도 들지 않습니다. 「감사 중. 용건은 [b]열 단어 이내.[/b]」 | `audit`, `bribe`, `leave`, `void` |
| [audit](../04_Dialogue_Database/nl_sissera.md#node-audit) | `greet` 1번 | 「삼천 건. 만기 도래, 없음. 회수, 없음.」 손톱이 장부를 긁자 서리가 핍니다. 「열다섯 해째 [slow]같은 장부[/slow]를 감사하고 있다. 틀린 곳이 하나라도 있으면 돌아갈 수 있다. [tired]틀린 곳이 없다.[/tired]」 | `error`, `void` |
| [error](../04_Dialogue_Database/nl_sissera.md#node-error) | `audit` 1번; `again` 3번 | 「전부 무효. 채권관은 [slow]소환.[/slow]」 감사관이 고개를 듭니다. 겹눈이 [b]기대에 차[/b] 있습니다. 「담보의 요건을 보라. 거기가 늘 약하다. 나는 위층에 올라갈 수 없다. [whisper]신전 종이 있어서.[/whisper]」 | `leave`, `void` |
| [bribe](../04_Dialogue_Database/nl_sissera.md#node-bribe) | `greet` 3번; `again` 2번 | 「매수.」 감사관의 펜이 멎습니다. 「증언인가, 소문인가.」 펜 끝에서 고드름이 자랍니다. 「무엇을 덮으려고 했는지 가져와라. 그것이 있으면 끝난다.」 | `leave`, `void` |
| [void](../04_Dialogue_Database/nl_sissera.md#node-void) | `greet` 2번; `audit` 2번; `error` 1번; `bribe` 1번; `again` 1번 | 감사관이 장부를 봅니다. 약정서를 봅니다. 천장을 봅니다. 아주 오래 아무 말이 없습니다. 「…'오를 수 있는 이름.' 책이 끝났으면 오를 수 없다. 첫 건부터. [b]전부.[/b]」 겹눈에 물기가 어리더니 그대로 업니다. 「집에, [tremble]간다.[/tremble]」 | `void2` |
| [void2](../04_Dialogue_Database/nl_sissera.md#node-void2) | `void` 1번; `void` 2번 | 「[stern]벨리크.[/stern]」 큰 소리는 아닌데, 옆방에서 무언가가 [shake]우당탕[/shake] 넘어집니다. 「서류 챙겨라. 본사에서 [slow]아주 궁금해한다.[/slow]」 감사관은 얼음 궤짝에서 검은 갑옷을 꺼내 당신 앞에 놓습니다. 「압류품. 장부에 없으니 [whisper]없는 물건이다.[/whisper]」 | 끝 |
| [again](../04_Dialogue_Database/nl_sissera.md#node-again) | 시작 | 「열 단어.」 | `bribe`, `error`, `leave`, `void`, `war0` |
| [war0](../04_Dialogue_Database/nl_sissera.md#node-war0) | `again` 4번 | 손이 장부에 닿기도 전에 손가락 끝이 하얗게 됩니다. 「감사 방해.」 | `leave`, `war` |
| [war](../04_Dialogue_Database/nl_sissera.md#node-war) | `war0` 1번 | 「기록해 두겠다.」 감사관이 [b]일어섭니다.[/b] 천장에 머리가 닿습니다. | 끝 |
| [done](../04_Dialogue_Database/nl_sissera.md#node-done) | 시작 | 감사관이 짐을 싸고 있습니다. 짐은 펜 하나입니다. 「집은 [slow]춥다.[/slow]」 그 말이 이렇게 [smile]따뜻하게[/smile] 들릴 수도 있군요. | 끝 |
| [closed](../04_Dialogue_Database/nl_sissera.md#node-closed) | 시작 | 「채권관 없음. 담보 없음.」 감사관이 장부를 덮습니다. 표지에 '[b]종결[/b]' 도장을 찍고, 잠깐 보다가, 한 번 더 찍습니다. | 끝 |
| [leave](../04_Dialogue_Database/nl_sissera.md#node-leave) | `greet` 4번; `error` 2번; `bribe` 2번; `again` 5번; `war0` 2번 | 펜 소리가 다시 이어집니다. | 끝 |

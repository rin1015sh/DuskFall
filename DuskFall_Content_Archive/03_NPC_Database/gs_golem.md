# 하나 더 (gs_golem)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 하나 더 |
| 영어 이름 | One More |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `gs_giants` |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [돌 골렘](../08_Combat_and_Character_Database/monsters.md#stone_golem) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_gs_golem`](../10_World_State_and_Flags/flags_def.md#dead_gs_golem)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 단](../05_Quest_Database/sq_last_step.md)(퀘스트 단계 laid) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 물방앗간 피난민이 굳지 않는 이유** = 제 발로 들어온 늘어짐 단계라서. 그래서 선 루트의 구원은 진짜지만 **시한이 있다** — 해가 지지 않으면 그들도 몇 해 안에 굳는다. 이것이 3막에서 "해가 지게 둔다"를 고를 이유 하나가 된다(02_act2 [2-02] 바크, 03_act3 [3-01]). `docs/story/00_overview.md:103`
- 정체(정본 규칙): 낙인은 하나다 — "해를 묶은 사슬의 고리".** 15년 전 베스페론은 해를 일곱 사람에게 묶었다. 묶인 자리마다 손등에 반쪽 해가 새겨졌다 — 이것이 **원래의 낙인(닻의 표식)**. 모양이 왕국 문장(반쪽 해)과 같은 건 왕이 그렇게 새겼기 때문이다. 같은 고리가 생기는 길은 셋뿐이다. `docs/story/00_overview.md:111`
- · **계산자의 표식** · 15년 전, 일곱 점을 하나씩 맞춰 묶은 손에 고리가 남음 · 이세른 · 닻에 묶이지 않은 '여분의 고리' — 그래서 **예비 닻**. 기억 봉인과 함께 잠들었다가, 마렌(셋째 닻)이 끊어진 밤 깨어남 · `docs/story/00_overview.md:116`
- · **점등인의 표식** · 점등인이 왕명으로 등불을 대어 새김 — 경계 안에 '손님'을 하나씩 들일 때 · 이렌(10년 전, 저녁의 집 첫 환자 — 왕이 오래 사는 아스트란을 예비 닻으로 골랐다) · 역시 '여분의 고리' — 예비 닻 · `docs/story/00_overview.md:117`
- 효과 모델(제안 — 수치는 결정 필요):** 「멈춘 숨」 — 한 번, 쓰러질 피해를 받는 순간 그 순간을 멈춰 쓰러지지 않음. 「저녁 걸음」 — 그림자에서 그림자로 짧은 순간이동. 「호박 시선」 — 적 하나의 차례를 한 번 멈춤. `docs/story/00_overview.md:124`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | (이름 없는 구역 `stair_three`) | 23,40 | `one_more` | 중립 | 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`) | [gs_golem](../04_Dialogue_Database/gs_golem.md) | `data/maps/giant_stair.json:98` |
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 거인의 일터 | 37,30 | `one_more_top` | 중립 | `gs_laid` 그리고 꺼짐(`dead_gs_golem`) | [gs_golem](../04_Dialogue_Database/gs_golem.md) | `data/maps/giant_stair.json:110` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/stone_golem.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_gs_golem`](../10_World_State_and_Flags/flags_def.md#dead_gs_golem) | [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more_top`) — 인물·적 등장 조건(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 gs_golem

전체 분기: [gs_golem](../04_Dialogue_Database/gs_golem.md) · 기획 메모: 거인의 돌계단 — 들은 말을 글자 그대로만 하는 돌 골렘. '아래부터, 빈자리부터'가 옳은 명령이다. 베스나가 허락해야(또는 없어야) 세 단이 남는다.

- 언제: 거인의 돌계단의 하나 더에게 말 걸기(칸 23,40) — 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`)
- 언제: 거인의 돌계단의 하나 더에게 말 걸기(칸 37,30) — `gs_laid` 그리고 꺼짐(`dead_gs_golem`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `gs_laid`이면 → `done`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gs_golem.md#node-greet) | 시작 | 돌로 된 일꾼이 돌을 안고 서 있습니다. 눈빛이 당신을 향합니다. 「[slow]하나 더?[/slow]」 | `leave`, `order`, `who` |
| [who](../04_Dialogue_Database/gs_golem.md#node-who) | `greet` 1번 | 「하나 더.」 골렘이 고개를 끄덕입니다. 그러고는 돌을 내려다봅니다. 품에 안은 돌에 작은 얼굴이 새겨져 있습니다. 심심했던 모양입니다. 「…하나 더.」 | `leave`, `order` |
| [order](../04_Dialogue_Database/gs_golem.md#node-order) | `greet` 2번; `who` 1번; `top` 1번; `clear` 1번; `help` 1번 | 골렘이 돌을 내려놓고 귀가 있을 자리를 당신 쪽으로 기울입니다. 한 마디도 놓치지 않을 기세입니다. | `clear`, `help`, `leave`, `right`, `top` |
| [top](../04_Dialogue_Database/gs_golem.md#node-top) | `order` 1번; `order` 5번 실패 | 골렘이 달려가 부서진 단 [b]맨 위[/b]에 돌을 올립니다. 돌은 삐뚤어진 자리에서 잠깐 버티다가 굴러떨어집니다. 골렘이 그것을 주워 옵니다. 「하나 더?」 | `leave`, `order` |
| [clear](../04_Dialogue_Database/gs_golem.md#node-clear) | `order` 2번 | 골렘이 부서진 돌을 나릅니다. 깨진 기둥도, 금 간 기둥도 나릅니다. 그러고는 당신 앞에 서서, 당신 파티의 멍든 데를 유심히 봅니다. 「[whisper]하나 더…?[/whisper]」 | `leave`, `order` |
| [help](../04_Dialogue_Database/gs_golem.md#node-help) | `order` 3번 | 골렘이 넷째 단으로 가서 보룬을 [b]번쩍 들어 올립니다.[/b] 위에서 거인의 목소리가 들립니다. 「…고맙소. [slow]이제 내려 주겠소?[/slow]」 한참 뒤에 골렘이 뿌듯하게 돌아옵니다. | `leave`, `order` |
| [right](../04_Dialogue_Database/gs_golem.md#node-right) | `order` 4번; `order` 5번 성공 | 골렘의 눈빛이 [b]환해집니다.[/b] 열다섯 해 동안 처음 들어 보는, 끝이 있는 명령입니다. | `laid`, `laid0` |
| [laid0](../04_Dialogue_Database/gs_golem.md#node-laid0) | `right` 2번 | 첫 단. 둘째 단. 셋째 단. 돌이 반듯하게 물립니다. 그리고 큰 손 둘이 위에서 내려와 셋을 한꺼번에 밀어 버립니다. 골렘은 굴러온 돌을 내려다봅니다. 「…하나 더.」 | 끝 |
| [laid](../04_Dialogue_Database/gs_golem.md#node-laid) | `right` 1번 | 첫 단. 둘째 단. 셋째 단. 골렘이 마지막 돌을 손바닥으로 두드려 앉힙니다. 아무것도 떨어지지 않습니다. 골렘은 빈 두 팔을 내려다보고, 위를 보고, 다시 팔을 봅니다. 「하나….」 그러고는 [b]처음 해 보는 말[/b]을 합니다. 「[proud]끝.[/proud]」 | 끝 |
| [done](../04_Dialogue_Database/gs_golem.md#node-done) | 시작 | 골렘이 빈손으로 해를 보고 서 있습니다. 손을 어디에 두어야 할지 모르는 것 같습니다. 「[smile]끝.[/smile]」 | 끝 |
| [leave](../04_Dialogue_Database/gs_golem.md#node-leave) | `greet` 3번; `who` 2번; `order` 6번; `top` 2번; `clear` 2번; `help` 2번 | 「하나 더.」 골렘이 돌을 고쳐 안습니다. | 끝 |

# 후추 (lent_market.cat_pepper)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 후추 |
| 영어 이름 | Pepper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_cats` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고양이](../08_Combat_and_Character_Database/monsters.md#cat) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [고양이 회의](../05_Quest_Database/sq_cat_council.md)(퀘스트 단계 truth, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 지붕길 | 66,48 | `cat_pepper` | 중립 | 항상 | [sq_pepper](../04_Dialogue_Database/sq_pepper.md) | `data/maps/lent_market.json:44` |

겉모습: 인형 설정 `{"hair": "#5a5e68", "skin": "#7a7e88", "skin2": "#b4b8c0"}` · 그림 `res://assets/actors/monsters/canyon_bat.webp`

## 상황별 대사 전문

### 대화 sq_pepper

전체 분기: [sq_pepper](../04_Dialogue_Database/sq_pepper.md) · 기획 메모: 고양이 회의 — 지붕 위의 대장. 짐승의 말이거나 여섯 마리와 다 친해지면 사정을 알려 준다(ct_truth).

- 언제: 하루장터의 후추에게 말 걸기(칸 66,48) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ct_cruel`이면 → `scorn`
- 말머리: `ct_done`이면 → `sleep`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_pepper.md#node-greet) | 시작 | 지붕 한가운데에 회색 고양이가 앉아 있습니다. 둘레의 기왓장에는 발자국이 [b]둥글게[/b] 나 있습니다. 회의라도 하는 자리 같습니다. | `circle`, `leave`, `proud`, `talk` |
| [talk](../04_Dialogue_Database/sq_pepper.md#node-talk) | `greet` 1번 | 「앉아라. 회의 중이다. 안건은 하나다.」 후추의 꼬리가 기와를 탁 칩니다. 「밀라가 우리 낮잠을 팔았다. 한 마리에 은화 하나. [stern]나는 거절했다. 그래서 나만 잔다. 대장이 혼자 자는 것은 옳지 않다.[/stern]」 | `debt`, `terms` |
| [circle](../04_Dialogue_Database/sq_pepper.md#node-circle) | `greet` 2번 | 당신이 빈자리에 앉자 여섯 마리가 어디선가 하나씩 나타나 제자리에 앉습니다. 후추가 발밑에서 종이 한 장을 밀어냅니다. [b]낮잠 여섯, 은화 여섯. 파는 이의 자리에는 발도장, 받은 이의 자리에는 밀라.[/b] | `go` |
| [debt](../04_Dialogue_Database/sq_pepper.md#node-debt) | `talk` 1번 | 후추가 눈을 가늘게 뜹니다. 한참 만에 말합니다. 「…그건 회의에 없던 말이다.」 기와 위의 꼬리가 조금 느려집니다. | `terms` |
| [terms](../04_Dialogue_Database/sq_pepper.md#node-terms) | `talk` 2번; `debt` 1번 | 「낮잠을 돌려주면 돌아간다. 못 돌려주면 와서 말해라. 여기까지, 제 발로. 거짓말은 필요 없다. [slow]고양이는 냄새를 맡는다.[/slow]」 | `go` |
| [proud](../04_Dialogue_Database/sq_pepper.md#node-proud) | `greet` 3번 | 후추가 물고기를 봅니다. 당신을 봅니다. 앞발로 물고기를 지붕 밖으로 [drop]툭[/drop] 밀어 버립니다. 아래에서 버터의 환호성이 들립니다. | 끝 |
| [go](../04_Dialogue_Database/sq_pepper.md#node-go) | `circle` 1번; `terms` 1번 | 후추가 눈을 천천히 감았다가 뜹니다. 고양이들 사이에서는 악수 같은 것입니다. | 끝 |
| [sleep](../04_Dialogue_Database/sq_pepper.md#node-sleep) | 시작 | 후추가 여섯 마리의 한가운데에서 자고 있습니다. 회의는 끝났습니다. 한쪽 눈이 떠지더니 당신을 확인하고 다시 감깁니다. | 끝 |
| [scorn](../04_Dialogue_Database/sq_pepper.md#node-scorn) | 시작 | 후추가 당신에게서 등을 돌리고 앉습니다. 회의에서 당신의 이름이 나왔습니다. | 끝 |
| [leave](../04_Dialogue_Database/sq_pepper.md#node-leave) | `greet` 4번 | 발자국 하나가 비어 있습니다. 당신 자리인지도 모릅니다. | 끝 |

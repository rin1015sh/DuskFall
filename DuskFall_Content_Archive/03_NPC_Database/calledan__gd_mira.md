# 미라 (calledan.gd_mira)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 미라 |
| 영어 이름 | Mira |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_out` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 사람 일곱: 미라·오스크·루오(두 턴), 욘·넬라·델·테오(한 턴). 나가면 `gd_out_<id>` — 지금 만난다(`gd_<id>`). 남으면 광장에 굳어 있다. `docs/story/02_act2.md:269`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `arrival_talk`) > 칼레단 성문 마당 | 34,121 | `gd_mira` | 중립 | `gd_out_mira` | [gd_mira](../04_Dialogue_Database/gd_mira.md) | `data/maps/calledan.json:3861` |

겉모습: 인형 설정 `{"hair": "#6a5a50", "hair_style": "hair_bun", "skin": "#d8b090", "tunic": "#5a5a6a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 gd_mira

전체 분기: [gd_mira](../04_Dialogue_Database/gd_mira.md) · 기획 메모: 문을 닫은 날에 먼저 나간 사람 — 아이를 업은 어머니. 아이 토비는 열여섯이 됐다

- 언제: 왕도 칼레단의 미라에게 말 걸기(칸 34,121) — `gd_out_mira`
- 언제: 왕도 칼레단 그 자리의 사람에게 말 걸기(칸 33,121) — `gd_out_mira`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [동행: torvan]이면 → `torvan`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gd_mira.md#node-greet) | 시작 | 여자가 키 큰 소년의 신발 끈을 다시 묶어 주고 있습니다. 미라: 「일곱째 관문에서 나왔어요. 이 애는 그때 제 등에 있었고요.」 소년: 「저는 하나도 기억 안 나요. 엄마는 문 얘기만 나오면 제 신발 끈을 봐요.」 | `know` |
| [know](../04_Dialogue_Database/gd_mira.md#node-know) | `greet` 1번 | 「그 사람이 등을 밀었어요. 멍이 한 달 갔죠.」 미라가 끈을 두 번 당겨 봅니다. 「전해 주세요. 애가 저만큼 컸다고.」 | 끝 |
| [torvan](../04_Dialogue_Database/gd_mira.md#node-torvan) | 시작 | 여자가 키 큰 소년의 신발 끈을 묶다가 토르방을 봅니다. 손이 멎습니다. 미라: 「…토비. 인사해. 엄마 등 민 아저씨야.」 소년이 꾸벅합니다. 토르방: 「몇 살이냐.」 소년: 「열여섯이요.」 | `torvan2` |
| [torvan2](../04_Dialogue_Database/gd_mira.md#node-torvan2) | `torvan` 1번 | 토르방이 손을 들어 소년의 키를 재 보고는 도로 내립니다. 토르방: 「…신발 끈은 네가 묶어라. 다 컸다.」 미라가 소리 내어 웃습니다. 눈은 닦지 않습니다. | 끝 |

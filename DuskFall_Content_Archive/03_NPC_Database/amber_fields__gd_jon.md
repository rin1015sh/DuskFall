# 대장장이 욘 (amber_fields.gd_jon)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 대장장이 욘 |
| 영어 이름 | Jon the Smith |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_out` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | — | 149,130 | `gd_jon` | 중립 | `gd_out_jon` | [gd_jon](../04_Dialogue_Database/gd_jon.md) | `data/maps/amber_fields.json:1455` |

겉모습: 인형 설정 `{"beard": "beard_short", "hair": "#2e241c", "hair_style": "hair_short", "skin": "#b88860", "tunic": "#3a3a40", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 gd_jon

전체 분기: [gd_jon](../04_Dialogue_Database/gd_jon.md) · 기획 메모: 문을 닫은 날에 먼저 나간 사람 — 혼자서도 나갈 수 있었다고 원망한다

- 언제: 호박 평원의 대장장이 욘에게 말 걸기(칸 149,130) — `gd_out_jon`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [동행: torvan]이면 → `torvan`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gd_jon.md#node-greet) | 시작 | 대장장이가 말굽을 두드리다가 멈춥니다. 「일곱째 관문? 난 제일 빨랐소. 스무 살이었고. 혼자 뛰어도 나갔을 거요.」 다시 망치질을 합니다. 「그런데 하사가 날 잡아 던졌지.」 | `angry` |
| [angry](../04_Dialogue_Database/gd_jon.md#node-angry) | `greet` 1번 | 「그 손으로 딴 사람을 잡았으면 둘이 나갔소. 그게 다요.」 말굽은 이미 식었는데 욘은 계속 두드립니다. | 끝 |
| [torvan](../04_Dialogue_Database/gd_jon.md#node-torvan) | 시작 | 욘이 망치를 내려놓습니다. 욘: 「당신이군.」 토르방: 「그래.」 욘: 「[angry]난 혼자서도 나갔어. 왜 나였소? 왜 그 손을 나한테 썼냐고.[/angry]」 | `torvan2`, `torvan3` |
| [torvan2](../04_Dialogue_Database/gd_jon.md#node-torvan2) | `torvan` 1번 | 토르방: 「잘못 골랐다.」 욘이 다음 말을 기다립니다. 토르방은 더 말하지 않습니다. 욘이 식은 말굽을 화덕에 도로 넣습니다. 욘: 「…끈 줘 보쇼. 버클이 다 닳았네.」 | 끝 |
| [torvan3](../04_Dialogue_Database/gd_jon.md#node-torvan3) | `torvan` 2번 | 욘: 「당신한테 안 물었소.」 토르방이 고개를 젓습니다. 토르방: 「나는 알았어야 했다. 문지기니까.」 욘은 대꾸 없이 망치를 듭니다. | 끝 |

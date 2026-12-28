# 우편꾼 델 (lent_market.gd_dell)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 우편꾼 델 |
| 영어 이름 | Dell the Postman |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_out` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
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
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 38,35 | `gd_dell` | 중립 | `gd_out_dell` | [gd_dell](../04_Dialogue_Database/gd_dell.md) | `data/maps/lent_market.json:613` |

겉모습: 인형 설정 `{"hair": "#7a5a48", "hair_style": "hair_short", "skin": "#d0a080", "tunic": "#4a5a72", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 gd_dell

전체 분기: [gd_dell](../04_Dialogue_Database/gd_dell.md) · 기획 메모: 문을 닫은 날에 먼저 나간 사람 — 편지 서른네 통

- 언제: 하루장터의 우편꾼 델에게 말 걸기(칸 38,35) — `gd_out_dell`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [동행: torvan]이면 → `torvan`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gd_dell.md#node-greet) | 시작 | 남자의 편지 자루는 한쪽 귀퉁이가 뜯겨 있습니다. 「관문에서요. 자루가 문틈에 끼었는데 안 놨거든요. 서른네 통이었어요. 스물다섯 통은 배달했고요.」 | `rest` |
| [rest](../04_Dialogue_Database/gd_dell.md#node-rest) | `greet` 1번 | 델이 끈으로 묶은 아홉 통을 보여 줍니다. 「받는 사람이 문 안쪽이에요.」 겉봉마다 날짜가 같습니다. | 끝 |
| [torvan](../04_Dialogue_Database/gd_dell.md#node-torvan) | 시작 | 델이 자루를 등 뒤로 숨기다가 멋쩍게 도로 내놓습니다. 델: 「버릇이에요. 하사님이 '그거 놔' 하고 소리 질러서.」 토르방: 「안 놨잖아.」 델: 「안 놨죠.」 | `torvan2` |
| [torvan2](../04_Dialogue_Database/gd_dell.md#node-torvan2) | `torvan` 1번 | 「서른네 통이요. 아홉 통은 아직 못 갔어요. 받는 사람이 문 안쪽이라.」 토르방이 묶음 맨 위의 이름을 읽습니다. 토르방: 「…빵집 헨. 외상값 얘기겠군.」 | 끝 |

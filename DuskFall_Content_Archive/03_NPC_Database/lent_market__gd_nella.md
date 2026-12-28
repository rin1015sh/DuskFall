# 산파 넬라 (lent_market.gd_nella)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 산파 넬라 |
| 영어 이름 | Nella the Midwife |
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

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 사람 일곱: 미라·오스크·루오(두 턴), 욘·넬라·델·테오(한 턴). 나가면 `gd_out_<id>` — 지금 만난다(`gd_<id>`). 남으면 광장에 굳어 있다. `docs/story/02_act2.md:269`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 36,40 | `gd_nella` | 중립 | `gd_out_nella` | [gd_nella](../04_Dialogue_Database/gd_nella.md) | `data/maps/lent_market.json:614` |

겉모습: 인형 설정 `{"hair": "#d8d4c8", "hair_style": "hair_bun", "skin": "#c09070", "tunic": "#b8b0a0", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 gd_nella

전체 분기: [gd_nella](../04_Dialogue_Database/gd_nella.md) · 기획 메모: 문을 닫은 날에 먼저 나간 사람 — 그날 뒤로 아이를 이백열하나 받았다

- 언제: 하루장터의 산파 넬라에게 말 걸기(칸 36,40) — `gd_out_nella`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [동행: torvan]이면 → `torvan`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gd_nella.md#node-greet) | 시작 | 손이 붉은 할머니가 대야를 비웁니다. 「이백열하나. 일곱째 관문에서 나온 뒤로 받은 애들이에요. 누가 세라고 한 건 아닌데 세게 되데요.」 | `gate` |
| [gate](../04_Dialogue_Database/gd_nella.md#node-gate) | `greet` 1번 | 「내 뒤에 하나 더 있었어요. 만삭이었고.」 넬라가 대야를 털어 엎어 놓습니다. 「이백열둘째는 아직 문 안에 있는 거지.」 | 끝 |
| [torvan](../04_Dialogue_Database/gd_nella.md#node-torvan) | 시작 | 손이 붉은 할머니가 토르방을 보자마자 말합니다. 넬라: 「이백열하나.」 토르방: 「뭐가.」 넬라: 「자네가 날 먼저 밀어내고 나서 받은 애들. 듣고 싶지 않아도 들어.」 | `torvan2` |
| [torvan2](../04_Dialogue_Database/gd_nella.md#node-torvan2) | `torvan` 1번 | 토르방이 입속으로 숫자를 한 번 되풀이합니다. 넬라가 젖은 손으로 그의 뺨을 두 번 두드립니다. 넬라: 「수염은 깎고. 딸이 못 알아봐.」 | 끝 |

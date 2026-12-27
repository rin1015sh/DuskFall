# 등잔 가게 미라 (lent_market.lm_lamplighter)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 등잔 가게 미라 |
| 영어 이름 | Mira of the Lamp Shop |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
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
| [하루장터](../02_World_and_Maps/lent_market.md) | 등잔 가게 > 하루장터 | 46,28 | `lm_lamplighter` | 중립 | 항상 | [st_lamplighter](../04_Dialogue_Database/st_lamplighter.md) | `data/maps/lent_market.json:2060` |

겉모습: 인형 설정 `{"hair": "#2a2220", "skin": "#8a5a3c", "tunic": "#7a4a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_lamplighter

전체 분기: [st_lamplighter](../04_Dialogue_Database/st_lamplighter.md)

- 언제: 하루장터의 등잔 가게 미라에게 말 걸기(칸 46,28) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_lamplighter.md#node-greet) | 시작 | 「기름 등이에요. 모래 등보다 어둡고, 냄새나고, 비싸죠. 그래도 이건 태워도 아무도 안 늙어요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_lamplighter.md#node-q0) | `greet` 1번 | 「어제 하나요. 산 사람이 다시 와서 하나 더 사 갔어요. [smile]그래서 둘이네.[/smile]」 | — |

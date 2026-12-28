# 밥집 도나 (lent_market.lm_cook)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 밥집 도나 |
| 영어 이름 | Donna of the Eating House |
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

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 밥집 > 하루장터 | 24,44 | `lm_cook` | 중립 | 항상 | [st_market_cook](../04_Dialogue_Database/st_market_cook.md) | `data/maps/lent_market.json:2076` |

겉모습: 인형 설정 `{"hair": "#7a3a1e", "skin": "#e0bc98", "tunic": "#a06a4a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_market_cook

전체 분기: [st_market_cook](../04_Dialogue_Database/st_market_cook.md)

- 언제: 하루장터의 밥집 도나에게 말 걸기(칸 24,44) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_market_cook.md#node-greet) | 시작 | 「앉아요. 오늘은 콩죽, 내일은 어제 남은 콩죽. 돈으로 내요. 시간으로는 안 받아요, 우리 집은.」 | `q0` |
| [q0](../04_Dialogue_Database/st_market_cook.md#node-q0) | `greet` 1번 | 「매일요. 죽 한 그릇에 십 분이래요. 십 분이면 [sad]애가 넘어졌다 일어나서 자랑하러 올 시간인데.[/sad]」 | — |

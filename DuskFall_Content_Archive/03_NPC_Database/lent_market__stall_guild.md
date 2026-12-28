# 조합 가게 점원 (lent_market.stall_guild)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 조합 가게 점원 |
| 영어 이름 | Guild Stallkeeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_guild` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [조합 가게](../07_Item_and_Equipment_Database/shops.md), [조합 가게(지분 가진 이)](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md)(퀘스트 단계 sold) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 40,41 | `stall_guild` | 중립 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | [lm_stall](../04_Dialogue_Database/lm_stall.md) | `data/maps/lent_market.json:411` |

겉모습: 인형 설정 `{"accent": "#c8a040", "hair": "#3a2a1e", "outfit_parts": ["stole"], "skin": "#d0a888", "tunic": "#4a4a6a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 lm_stall

전체 분기: [lm_stall](../04_Dialogue_Database/lm_stall.md)

- 언제: 하루장터의 조합 가게 점원에게 말 걸기(칸 40,41) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `lm_share`이면 → `p`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_stall.md#node-a) | 시작 | 「모래는 한 사람에 두 줌까지예요. 빵은 얼마든지.」 | `morning` |
| [p](../04_Dialogue_Database/lm_stall.md#node-p) | 시작 | 「인장 가지신 분은 안쪽 선반도 보여 드려요. 병에 든 하루도 있고요. [whisper]어디 하루인지는 묻지 마시고.[/whisper]」 | `morning` |
| [morning](../04_Dialogue_Database/lm_stall.md#node-morning) | `a` 2번; `p` 2번 | 점원이 상자에 귀를 대 보고는 문부터 닫습니다. 「[whisper]이거 아침이잖아요.[/whisper] 어디서 났는지는 안 물을게요. 금화 백오십. 두 번은 안 불러요.」 | `morning_sold` |
| [morning_sold](../04_Dialogue_Database/lm_stall.md#node-morning_sold) | `morning` 1번 | 상자는 안쪽 선반으로 들어갑니다. 천을 덮기 전에 새소리가 한 번 들립니다. | 끝 |

# 줄 선 여행자 (lent_market.folk_3)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 줄 선 여행자 |
| 영어 이름 | Traveler in Line |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 북문 앞마당 | 30,22 | `folk_3` | 중립 | (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) | [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) | `data/maps/lent_market.json:144` |

겉모습: 인형 설정 `{"hair": "#a07040", "skin": "#e0b898", "tunic": "#7a4a6a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 lm_folk_3

전체 분기: [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md)

- 언제: 하루장터의 줄 선 여행자에게 말 걸기(칸 30,22) — (`lm_market_freed` 또는 꺼짐(`lm_uprising`))
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `lm_sand_burned`이면 → `dark`
- 말머리: `lm_market_freed`이면 → `freed`
- 말머리: `lm_share`이면 → `share`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_folk_3.md#node-a) | 시작 | 「[tired]저 앞에 마흔 명이에요. 한 시간 사려고 두 시간 섰어요. 웃기죠? 웃을 시간도 아까운데.[/tired]」 | 끝 |
| [freed](../04_Dialogue_Database/lm_folk_3.md#node-freed) | 시작 | 「[surprise]줄이 없어졌어요. 저도 모르게 그 자리에 계속 서 있었네.[/surprise]」 | 끝 |
| [dark](../04_Dialogue_Database/lm_folk_3.md#node-dark) | 시작 | 여행자가 손에 쥔 밧줄을 흔들어 보입니다. 「[slow]줄을… 서 있어요.[/slow] 이번엔… 밧줄이요.」 | 끝 |
| [share](../04_Dialogue_Database/lm_folk_3.md#node-share) | 시작 | 「먼저 가세요. 인장 있는 분은 줄 안 서잖아요.」 | 끝 |

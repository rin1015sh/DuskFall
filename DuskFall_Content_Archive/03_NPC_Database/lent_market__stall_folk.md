# 빚꾼 장사꾼 (lent_market.stall_folk)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 빚꾼 장사꾼 |
| 영어 이름 | Debtor Stallkeeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [빚꾼들의 장](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **목소리 장사꾼** · 그 밖의 조합 + `tis_last_lie` · 다시 장사를 한다. 다만 이제는 표식 없이, 원래 실력으로. 손님들은 예전만큼 울지 않는다. 그녀는 그게 다행이라고 생각한다. · `docs/story/companions.md:198`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 40,41 | `stall_folk` | 중립 | `lm_market_freed` | [lm_stall_folk](../04_Dialogue_Database/lm_stall_folk.md) | `data/maps/lent_market.json:168` |

겉모습: 인형 설정 `{"accent": "#c88a3a", "hair": "#6a3a1e", "hair_style": "hair_braid", "outfit_parts": ["shawl"], "skin": "#b88860", "tunic": "#8a5a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 lm_stall_folk

전체 분기: [lm_stall_folk](../04_Dialogue_Database/lm_stall_folk.md)

- 언제: 하루장터의 빚꾼 장사꾼에게 말 걸기(칸 40,41) — `lm_market_freed`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_stall_folk.md#node-a) | 시작 | 「모래는 안 팔아요. 나머지는 다 팔고. 외상도 돼요. 이자는 없고, 이름만 적어요.」 | — |

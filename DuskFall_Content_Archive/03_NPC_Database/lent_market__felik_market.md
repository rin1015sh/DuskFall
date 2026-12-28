# 펠릭 (lent_market.felik_market)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 펠릭 |
| 영어 이름 | Felik |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `farmer` |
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
| [하루장터](../02_World_and_Maps/lent_market.md) | 북문 앞마당 | 28,23 | `felik_market` | 중립 | `bt_met` | [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) | `data/maps/lent_market.json:127` |

겉모습: 인형 설정 `{"hair": "#6a5a48", "skin": "#c89a78", "tunic": "#7a6238", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_felik_market

전체 분기: [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) · 기획 메모: 왼짝 장화의 뒷일(하루장터).

- 언제: 하루장터의 펠릭에게 말 걸기(칸 28,23) — `bt_met`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `bare`
- 말머리: `bt_after`이면 → `again`
- 말머리: `bt_buried`이면 → `buried`
- 말머리: (`bt_let` 또는 `bt_fooled`)이면 → `let`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [buried](../04_Dialogue_Database/sq_felik_market.md#node-buried) | 시작 | 「[smile]아, 당신들![/smile]」 농부는 두 발에 장화를 신고 짐수레를 밀고 있습니다. 「그 집 사람들 다 묻었소. 여섯 명. 이름은 문설주에 적혀 있더군. 애들 키 잰 자국 옆에.」 그가 주머니에서 말린 사과를 한 줌 꺼내 줍니다. 「[slow]리스가 좋아했소.[/slow]」 | 끝 |
| [let](../04_Dialogue_Database/sq_felik_market.md#node-let) | 시작 | 농부가 당신을 알아보고 걸음을 멈춥니다. 두 발 다 장화를 신었지만 여전히 절뚝입니다. 「…반지는 팔았소. 열흘치 밀가루가 되더군. [slow]맛은 없었소.[/slow]」 | 끝 |
| [bare](../04_Dialogue_Database/sq_felik_market.md#node-bare) | 시작 | 농부는 이제 두 발 다 맨발입니다. 발에는 천을 감았습니다. 「하나 남은 건 팔았소. 산 사람이 있더라고. [grin]다리가 하나인 양반이.[/grin]」 그러고는 당신의 발을 봅니다. 「…그거 편하오?」 | 끝 |
| [again](../04_Dialogue_Database/sq_felik_market.md#node-again) | 시작 | 농부가 수레 너머로 손을 듭니다. 발은 좀 어떠냐고 묻자, 걷고 있다고 대답합니다. | 끝 |

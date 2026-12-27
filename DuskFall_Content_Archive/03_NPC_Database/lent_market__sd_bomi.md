# 보미 (lent_market.sd_bomi)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 보미 |
| 영어 이름 | Bomi |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md)(퀘스트 단계 bomi, 퀘스트 단계 kaya (완료)) |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 37,45 | `sd_bomi` | 중립 | `sd_sold` | [sd_bomi](../04_Dialogue_Database/sd_bomi.md) | `data/maps/lent_market.json:608` |

겉모습: 인형 설정 `{"body_mul": {"head_r": 1.16}, "hair": "#3a2a1e", "hair_style": "hair_braid", "skin": "#d8b090", "template": "small", "tunic": "#a86a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sd_bomi

전체 분기: [sd_bomi](../04_Dialogue_Database/sd_bomi.md) · 기획 메모: 팔아 버린 하루 — 빚꾼 카야의 딸. 어제의 나에게 고맙다고 한다

- 언제: 하루장터의 보미에게 말 걸기(칸 37,45) — `sd_sold`
- 언제: 하루장터 그 자리의 사람에게 말 걸기(칸 38,45) — `sd_sold` 그리고 꺼짐(`sd_given_kaya`)
- 언제: 하루장터 그 자리의 사람에게 말 걸기(칸 38,45) — `sd_given_kaya`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `sd_given_kaya`이면 → `happy`
- 말머리: (`sd_given_guild` 또는 `sd_given_harl`)이면 → `cold`
- 말머리: `sd_bottle`이면 → `bottle`
- 말머리: `sd_c_bomi`이면 → `wait`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sd_bomi.md#node-greet) | 시작 | 「어제 그 목마!」 아이가 손을 흔들며 뛰어오다가 당신 얼굴을 보고 멈춥니다. 「…왜 모르는 척해요? 어제 우리 엄마 업어다 등 밑에 놔줬잖아요. 나는 목에 태우고.」 | `sold` |
| [sold](../04_Dialogue_Database/sd_bomi.md#node-sold) | `greet` 1번 | 「하루 팔았구나.」 아이는 놀라지 않습니다. 「괜찮아요. 어제 그랬어요. 내일 모른 척해도 화내지 말라고. 그리고 문패에 '[b]집에 없음[/b]'이라고 써 줬어요.」 아이 뒤에서 여자 하나가 눈을 반쯤 감은 채 서 있습니다. | 끝 |
| [wait](../04_Dialogue_Database/sd_bomi.md#node-wait) | 시작 | 보미가 어머니의 손가락을 하나씩 펴 주고 있습니다. 「오늘은 눈꺼풀이 조금 움직였어요. 어제보다요. 아마도.」 | 끝 |
| [bottle](../04_Dialogue_Database/sd_bomi.md#node-bottle) | 시작 | 아이가 당신 손의 병을 봅니다. 종이에 적힌 이름을 소리 내어 읽습니다. 「…카야. 우리 엄마 거예요.」 | `give` |
| [give](../04_Dialogue_Database/sd_bomi.md#node-give) | `bottle` 1번 | 아이가 두 손으로 병을 기울입니다. 한 알도 흘리지 않습니다. 여자의 가슴이 천천히 올라갔다가 내려옵니다. 카야: 「…보미야. 머리 누가 묶어 줬어?」 보미: 「어제 이 사람이요. 되게 못 묶어요.」 | 끝 |
| [happy](../04_Dialogue_Database/sd_bomi.md#node-happy) | 시작 | 보미가 손가락을 꼽습니다. 「하루치니까 다 말하려면 빨리 해야 돼요. 서른두 개 적어 놨어요. 지금 아홉 개째.」 카야가 아이의 머리를 풀어 다시 묶습니다. | 끝 |
| [cold](../04_Dialogue_Database/sd_bomi.md#node-cold) | 시작 | 보미가 어머니 앞을 막아섭니다. 「[sad]어제 그 사람은 안 이랬어요.[/sad]」 | 끝 |

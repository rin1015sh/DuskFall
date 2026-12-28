# 저울추 깎는 놀 (lent_market.lm_weigher)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저울추 깎는 놀 |
| 영어 이름 | Noll, Who Cuts Weights |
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

- 그 밤**(`torvan_daughter_woken`): 토르방이 잠든 리네 곁에서 나무 말을 깎는다. "애가 나를 '아저씨'라고 부른다. …괜찮다. 아저씨면 됐다. 살아만 있으면." 선택지 "[통찰] 괜찮지 않잖소." → "…안 괜찮다. 안 괜찮은데, 그래도 된다. 그게 아버지라는 거다." `docs/story/companions.md:91`
- · **아버지로 늙어 감** · E1·E1b·E5 + `torvan_stayed_with_rine` · 해가 지고 리네는 자란다. 토르방은 마침내 나무 말을 다 깎는다. 리네가 그 말을 자기 딸에게 준다. · `docs/story/companions.md:114`
- 존댓말로 비꼬기**: 말끝은 올리고 내용은 깎는다. "대단하시네요. 문까지 여셨어요. 혼자서." `docs/story/VOICE_GUIDE.md:154`
- · B12 · 토르방 ↔ 리네(캠프 NPC) · 2막 `torvan_daughter_woken` 뒤 캠프 · 토르방 파티 · 리네 "아저씨, 이거 다리 하나 없어." 토르방 "…알아. 깎는 중이다." 리네 "우리 아빠도 나무 깎는데." 토르방 (칼이 멈춘다) "…그래?" 리네 "응. 근데 못해." · `docs/story/companions.md:635`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 저울추 가게 > 하루장터 | 32,28 | `lm_weigher` | 중립 | 항상 | [st_weigher](../04_Dialogue_Database/st_weigher.md) | `data/maps/lent_market.json:1926` |

겉모습: 인형 설정 `{"hair": "#8a8078", "skin": "#d8b088", "tunic": "#5a5a4a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_weigher

전체 분기: [st_weigher](../04_Dialogue_Database/st_weigher.md)

- 언제: 하루장터의 저울추 깎는 놀에게 말 걸기(칸 32,28) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_weigher.md#node-greet) | 시작 | 「만지지 마쇼. 손기름 묻으면 반 시간은 무거워지니까. 농담 아니오.」 | `q0` |
| [q0](../04_Dialogue_Database/st_weigher.md#node-q0) | `greet` 1번 | 「[whisper]…주문서에 그렇게 적혀 있었소.[/whisper] 나는 적힌 대로 깎아요. 우리 집사람도 그 저울에 올랐었고. 그때는 몰랐지.」 | — |

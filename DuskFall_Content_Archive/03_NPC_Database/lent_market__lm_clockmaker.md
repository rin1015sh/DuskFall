# 늙은 시계공 하르 (lent_market.lm_clockmaker)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 늙은 시계공 하르 |
| 영어 이름 | Old Harr the Clockmaker |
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
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 15년 전 그날 · 동쪽 일곱째 관문. 왕실 기사 **마로크 엘스**가 천문원 경고("지금 나오는 자는 왕의 씨앗을 품는다")를 전하며 관문 폐쇄 명령. 하사관 토르방 하르크가 문을 닫음. 딸 리네가 안쪽에 남음 · `docs/story/00_overview.md:56`
- 기본**: 해체. **욕**: 3 / 4, 욕이 버릇인 인물. 애정도 욕으로 한다. **호칭**: 꼬마, 하르크. `docs/story/VOICE_GUIDE.md:327`
- · 토르방 하르크 · 파이터 · 인간 37 · 군인 · 1막 감시탑 · 닫은 문, 딸 리네 · 해가 지면 리네가 깨어난다 — 살지 죽을지 모른다 · `docs/story/00_overview.md:220`
- 등장: 토르방 하르크(인간 파이터 Lv1, indifferent, 영입 가능), 절벽 고블린(기존 cliff 구역 적 — 토르방을 포위 중) `docs/story/01_act1.md:124`
- 등장: 리네 하르크(굳음), 마을 사람들(굳음 / 그림자 구역에서 호박 망령) `docs/story/02_act2.md:260`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 늙은 시계공 집 > 하루장터 | 14,45 | `lm_clockmaker` | 중립 | 항상 | [st_clockmaker](../04_Dialogue_Database/st_clockmaker.md) | `data/maps/lent_market.json:2015` |

겉모습: 인형 설정 `{"hair": "#d0c8b8", "skin": "#c8a080", "tunic": "#4a4a5a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_clockmaker

전체 분기: [st_clockmaker](../04_Dialogue_Database/st_clockmaker.md)

- 언제: 하루장터의 늙은 시계공 하르에게 말 걸기(칸 14,45) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_clockmaker.md#node-greet) | 시작 | 「지금 몇 시냐고 묻지 마. 열셋이 다 다른 소리를 하는데, 나는 열셋 다 좋아하거든.」 | `q0` |
| [q0](../04_Dialogue_Database/st_clockmaker.md#node-q0) | `greet` 1번 | 「저건 우리 딸 거야. 한 해를 꿔 주고 나서부터 느려졌지. 고칠 수는 있는데, 고치면 딸보다 빨리 가잖아.」 | — |

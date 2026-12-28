# 진흙 파는 토비 (drowned_bells.db_mud_digger)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 진흙 파는 토비 |
| 영어 이름 | Tobb, Up to the Elbows |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 전투(거부 시): 조우 `ag_keepers` — 정원 수호자×6(돌 골렘 바탕, CR 4), Lv8. **해법:** ① 정면 ② 떠 있는 꽃잎 구역 = 수호자의 이동을 늦추는 장식이 아니라 '시간이 느린 표면'(새 표면: 느림 — 이동 반, engine_needs 낮음; 없으면 진흙으로 대체) ③ 정원을 그냥 빠져나가기(입구까지 12칸 — 수호자는 정원 밖으로 안 나옴). `docs/story/02_act2.md:338`
- 전투: 조우 `ab_shrine` — zombie×4, skeleton×2, 권장 Lv2. 지형: 기름 등잔 깨기 → 불 표면(시체 약점), 돌담 뒤 길 쪽에서 받기(브루나 조언), 무덤 사이는 진흙(이동 반). 피하는 법: 노래(종교·공연), 그냥 떠나기(무덤은 밤마다 일어남 — 아무 일 없음). `docs/story/01_act1.md:242`
- · 낮음 · 새 표면 '느림' · [2-15] · 진흙 · `docs/story/02_act2.md:472`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 물에 잠겼던 집 4 > 물에 묻은 마을 | 44,59 | `db_mud_digger` | 중립 | 항상 | [st_mud_digger](../04_Dialogue_Database/st_mud_digger.md) | `data/maps/drowned_bells.json:1524` |

겉모습: 인형 설정 `{"hair": "#2a2220", "skin": "#b08060", "tunic": "#5a4a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_mud_digger

전체 분기: [st_mud_digger](../04_Dialogue_Database/st_mud_digger.md)

- 언제: 종골의 진흙 파는 토비에게 말 걸기(칸 44,59) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_mud_digger.md#node-greet) | 시작 | 「가만, 거기 밟지 마요! 거기가 우리 집 부엌이에요. 여기가 문이고, 저기가 우리 형 자리. 형이 저 구석에서 맨날 방귀 뀌었는데.」 | `q0` |
| [q0](../04_Dialogue_Database/st_mud_digger.md#node-q0) | `greet` 1번 | 「문패요. 우리 집 이름이 뭐였는지 까먹었어요. 살던 데는 다 기억나는데, 이름만요.」 | — |

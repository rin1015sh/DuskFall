# 긴 그림자 (house_of_evening.long_shadow_2)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 늘어진 그림자 |
| 영어 이름 | Long Shadow |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [늘어진 그림자](../08_Combat_and_Character_Database/monsters.md#long_shadow) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, king, leave, seat, solo, talk, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 새 몬스터(개념만):** 호박 망령(굳은 사람이 그림자가 길어질 때 움직임 — 바탕 좀비/와이트, CR 1~4), 늘어진 그림자(바탕 구울+은신, CR 1/2~2), 황혼 물든 마법사(바탕 priest/cultist_fanatic, CR 3~7), 재망토 기사(바탕 bandit_captain+팔라딘 주문, CR 3~5), 점등인 카일렌(바탕 와이트+마법, CR 9), 해시계 수호자(바탕 쇠 골렘, CR 10), 베스페론(새, CR 12 — 전투는 피할 수 있음). `docs/story/00_overview.md:343`
- 새 몬스터(1막): **재망토 기사**(CR 1~2, 바탕 bandit+활; 2막엔 CR 3~5판), **늘어진 그림자**(CR 1/2, 바탕 ghoul+은신, 빛에 약함), **호박 망령**(CR 2, 바탕 zombie, 그림자 속에서만 움직임), **사이라 벨**(CR 2, 바탕 bandit_captain), **이렌 1막판**(팔라딘 Lv4 상당 — 동료 데이터 재사용). `docs/story/01_act1.md:503`
- 등장: 늘어진 그림자(새 몬스터 CR 1/2, 바탕 구울 + 은신 — 그림자에서만 보임)×4, 세력 `dusk_shades` / 이세른(영입 안 했으면 여기서 기록을 뒤지는 중, indifferent — `recruit_isern` 재사용) `docs/story/01_act1.md:330`
- 흐름: 1) 마차 잔해 사이 그림자가 몸보다 길게 늘어진 곳 → 그림자 기습 2) 상자 조사 `docs/story/01_act1.md:332`
- 전투: 조우 `er_wreck` — 늘어진 그림자×4, Lv3. 지형: 빛이 약점(횃불·빛 주문 → 그림자 드러남·약화), 불탄 마차 = 엄폐. 피하는 법: 빛을 들고 들어가면 그림자가 마차 밑으로 물러남(전투 없이 상자만), 은신. `docs/story/01_act1.md:334`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 91,45 | `long_shadow_2` | 중립 | 꺼짐(`evening_lamp_broken`) | [st_house_shadow_b](../04_Dialogue_Database/st_house_shadow_b.md) | `data/maps/house_of_evening.json:568` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ghoul.webp`

## 상황별 대사 전문

### 대화 st_house_shadow_b

전체 분기: [st_house_shadow_b](../04_Dialogue_Database/st_house_shadow_b.md)

- 언제: 저녁의 집 본원의 늘어진 그림자에게 말 걸기(칸 91,45) — 꺼짐(`evening_lamp_broken`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_house_shadow_b.md#node-greet) | 시작 | 그림자가 문 앞에 서서 고개를 젓습니다. 막는 것인지 말리는 것인지 분명하지 않습니다. 「[wave]…들어가면… 나올 때… 나처럼…[/wave]」 | `q0` |
| [q0](../04_Dialogue_Database/st_house_shadow_b.md#node-q0) | `greet` 1번 | 「[wave]…문지기.[/wave]」 이번에는 끊기지 않고 말합니다. 「[wave]교대가… 안 와.[/wave]」 | — |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

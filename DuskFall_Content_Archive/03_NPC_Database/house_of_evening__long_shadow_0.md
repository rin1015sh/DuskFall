# 긴 그림자 (house_of_evening.long_shadow_0)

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
| 실행 확인 | 줄거리 시뮬레이션 alt, black, king, leave, seat, solo, talk, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 73,30 | `long_shadow_0` | 중립 | 꺼짐(`evening_lamp_broken`) | [st_house_shadow_a](../04_Dialogue_Database/st_house_shadow_a.md) | `data/maps/house_of_evening.json:128` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 91,17 | `long_shadow_1` | 중립 | 꺼짐(`evening_lamp_broken`) | [st_house_shadow_a](../04_Dialogue_Database/st_house_shadow_a.md) | `data/maps/house_of_evening.json:129` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ghoul.webp`

## 상황별 대사 전문

### 대화 st_house_shadow_a

전체 분기: [st_house_shadow_a](../04_Dialogue_Database/st_house_shadow_a.md)

- 언제: 저녁의 집 본원의 늘어진 그림자에게 말 걸기(칸 73,30) — 꺼짐(`evening_lamp_broken`)
- 언제: 저녁의 집 본원의 늘어진 그림자에게 말 걸기(칸 91,17) — 꺼짐(`evening_lamp_broken`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_house_shadow_a.md#node-greet) | 시작 | 그림자가 침상 곁에 웅크리고 앉아 누군가의 머리맡을 지킵니다. 손이 이불을 여미려다 천을 그대로 지나갑니다. 「[wave]…추울 텐데…[/wave]」 | `q0` |
| [q0](../04_Dialogue_Database/st_house_shadow_a.md#node-q0) | `greet` 1번 | 그림자가 당신 손을 오랫동안 보고 있습니다. 「[wave]…됐다…[/wave]」 벽에 드리운 어깨가 조금 내려앉습니다. | — |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

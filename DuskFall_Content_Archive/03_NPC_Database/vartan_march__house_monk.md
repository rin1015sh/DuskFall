# 저녁의 집 수사 (vartan_march.house_monk)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 저녁의 집 출장소 | 28,73 | `house_monk` | 중립 | 항상 | [st_march_monk](../04_Dialogue_Database/st_march_monk.md) | `data/maps/vartan_march.json:674` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## 상황별 대사 전문

### 대화 st_march_monk

전체 분기: [st_march_monk](../04_Dialogue_Database/st_march_monk.md)

- 언제: 바르탄 영지의 저녁의 집 수사에게 말 걸기(칸 28,73) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_march_monk.md#node-greet) | 시작 | 「담요 필요하십니까? 두 장 남았습니다. 세 분이 달라고 하셔서 셋 다 못 드리고 들고만 있습니다. 한심하지요.」 | `q0`, `q1` |
| [q0](../04_Dialogue_Database/st_march_monk.md#node-q0) | `greet` 1번; `q1` 1번 | 「조용합니다. 아픈 분들이 거기 가면 정말로 덜 아파요. 제 어머니도 계십니다. 7년째 같은 숟가락을 들고 계세요.」 | `q1` |
| [q1](../04_Dialogue_Database/st_march_monk.md#node-q1) | `greet` 2번; `q0` 1번 | 「…아.」 수사가 담요 두 장을 내려다봅니다. 귀가 빨개집니다. 「가위를 빌려 오겠습니다.」 | `q0` |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

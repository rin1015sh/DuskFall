# 경비 수사 (house_of_evening.praying_warden_1)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 경비 수사 |
| 영어 이름 | Warden Brother |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 예배당 > (이름 없는 구역 `chapel`) | 83,70 | `praying_warden_1` | 중립 | `house_wardens_away` | [st_praying_warden_b](../04_Dialogue_Database/st_praying_warden_b.md) | `data/maps/house_of_evening.json:688` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

## 상황별 대사 전문

### 대화 st_praying_warden_b

전체 분기: [st_praying_warden_b](../04_Dialogue_Database/st_praying_warden_b.md)

- 언제: 저녁의 집 본원의 경비 수사에게 말 걸기(칸 83,70) — `house_wardens_away`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_praying_warden_b.md#node-greet) | 시작 | 「어젯밤 담을 넘은 사람이 있다고 해서 다들 여기 모여 빌고 있습니다. 누군지 잡히면 큰일이라고. …그분이요. 저희 말고요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_praying_warden_b.md#node-q0) | `greet` 1번 | 「담 안에서 밖으로 넘은 줄 알았거든요. 안으로 넘었다더군요. 그건 좀 이상한 분입니다.」 | — |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

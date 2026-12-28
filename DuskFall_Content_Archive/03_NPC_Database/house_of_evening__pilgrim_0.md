# 병든 순례자 (house_of_evening.pilgrim_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 병든 순례자 |
| 영어 이름 | Ailing Pilgrim |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `pilgrims` — 공동체 순례자들 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 목적(디자인): 15년 묵은 미움의 대상이 늙고 병든 술주정꾼이라는 것. 명령은 '위'에서 왔다 — 마로크 엘스(재망토)로 이어지는 줄. 토르방이 결정을 **플레이어에게 넘기는** 눈빛 — 동료가 처음으로 자기 상처를 맡긴다. `docs/story/companions.md:52`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 순례자 들 | 70,128 | `pilgrim_0` | 중립 | 항상 | [st_pilgrim_a](../04_Dialogue_Database/st_pilgrim_a.md) | `data/maps/house_of_evening.json:175` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_pilgrim_a

전체 분기: [st_pilgrim_a](../04_Dialogue_Database/st_pilgrim_a.md)

- 언제: 저녁의 집 본원의 병든 순례자에게 말 걸기(칸 70,128) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_pilgrim_a.md#node-greet) | 시작 | 「먼저 가세요. 저는 좀 앉아 있으려고요. 앉은 김에 줄도 서고, 줄 선 김에 앉아 있고.」 | `q0` |
| [q0](../04_Dialogue_Database/st_pilgrim_a.md#node-q0) | `greet` 1번 | 「폐요. 염색 일을 스무 해 했거든요. 기침하면 파란 게 나와요. 예쁜 파랑인데, 그 색은 이제 아무도 못 내요.」 | — |

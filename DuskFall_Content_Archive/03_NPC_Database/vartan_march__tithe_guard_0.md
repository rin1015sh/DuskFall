# 바르탄 병사 (vartan_march.tithe_guard_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 영지 경비 |
| 영어 이름 | Vartan Guard |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `vartan` |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [영지 경비](../08_Combat_and_Character_Database/monsters.md#vartan_guard) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 105,90 | `tithe_guard_0` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [st_tithe_guard_a](../04_Dialogue_Database/st_tithe_guard_a.md) | `data/maps/vartan_march.json:771` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 111,89 | `tithe_guard_2` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [st_tithe_guard_a](../04_Dialogue_Database/st_tithe_guard_a.md) | `data/maps/vartan_march.json:791` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/steel_hill_guard.webp`

## 상황별 대사 전문

### 대화 st_tithe_guard_a

전체 분기: [st_tithe_guard_a](../04_Dialogue_Database/st_tithe_guard_a.md)

- 언제: 바르탄 영지의 영지 경비에게 말 걸기(칸 105,90) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)
- 언제: 바르탄 영지의 영지 경비에게 말 걸기(칸 111,89) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_tithe_guard_a.md#node-greet) | 시작 | 「[stern]구경거리 아니오. 가던 길 가시오.[/stern]」 병사는 묶인 사람들을 등지고 서 있습니다. 한 번도 돌아보지 않습니다. | `q0` |
| [q0](../04_Dialogue_Database/st_tithe_guard_a.md#node-q0) | `greet` 1번 | 「…저기 셋째 줄 여자가 우리 동네 빵집 딸이오. 됐소?」 | — |

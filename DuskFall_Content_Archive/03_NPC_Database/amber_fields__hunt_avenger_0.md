# 재망토 복수조 (amber_fields.hunt_avenger_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 복수조 |
| 영어 이름 | Ashcloak Avenger |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak_hunt` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 dead, fight, x_erase |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `ashcloak_hunt`) | 38,20 | `hunt_avenger_0` | 중립 | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `data/maps/amber_fields.json:591` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `ashcloak_hunt`) | 42,19 | `hunt_avenger_1` | 중립 | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `data/maps/amber_fields.json:592` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `ashcloak_hunt`) | 40,14 | `hunt_avenger_2` | 중립 | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `data/maps/amber_fields.json:593` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `ashcloak_hunt`) | 42,10 | `hunt_avenger_3` | 중립 | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `data/maps/amber_fields.json:594` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `ashcloak_hunt`) | 37,12 | `hunt_avenger_4` | 중립 | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `data/maps/amber_fields.json:595` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [ashcloak_hunt/pass](../04_Dialogue_Database/ashcloak_hunt.md#node-pass) | 평화: 재망토 정찰대이(가) 중립이 됨 |
| [ashcloak_hunt/spread](../04_Dialogue_Database/ashcloak_hunt.md#node-spread) | **전투 시작/적대**: 재망토 정찰대와 그 세력 |
| [ashcloak_hunt/vengeance](../04_Dialogue_Database/ashcloak_hunt.md#node-vengeance) | **전투 시작/적대**: 재망토 정찰대와 그 세력 |

## 상황별 대사 전문

### 대화 ashcloak_hunt

전체 분기: [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) · 기획 메모: [2-S03] 재망토의 추격 — 협곡. fled: 정찰대 3이 보내 줌(낙인 2단계면 전투). slain: 복수조 5 전투.

- 언제: 호박 평원의 재망토 정찰대에게 말 걸기(칸 39,18) — `ashcloak_fled`
- 언제: 호박 평원의 재망토 정찰대에게 말 걸기(칸 43,16) — `ashcloak_fled`
- 언제: 호박 평원의 재망토 정찰대에게 말 걸기(칸 41,12) — `ashcloak_fled`
- 언제: 호박 평원의 재망토 복수조에게 말 걸기(칸 38,20) — `ashcloak_slain`
- 언제: 호박 평원의 재망토 복수조에게 말 걸기(칸 42,19) — `ashcloak_slain`
- 언제: 호박 평원의 재망토 복수조에게 말 걸기(칸 40,14) — `ashcloak_slain`
- 언제: 호박 평원의 재망토 복수조에게 말 걸기(칸 42,10) — `ashcloak_slain`
- 언제: 호박 평원의 재망토 복수조에게 말 걸기(칸 37,12) — `ashcloak_slain`
- 언제: 구역 진입: 호박 평원 구역 「ashcloak_hunt」(`ashcloak_hunt`) — (`ashcloak_fled` 또는 `ashcloak_slain`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) | 시작 | 협곡 위에 재 묻은 망토들이 늘어서서 당신을 내려다보고 있습니다. 시위는 벌써 당겨져 있습니다. 당신이 이리로 올 줄 알고 기다린 모양입니다. | `pass`, `spread`, `vengeance` |
| [pass](../04_Dialogue_Database/ashcloak_hunt.md#node-pass) | `greet` 1번 | 「…아직 안 번졌군. 부관님 말이 맞았어. 가라. 오늘은 못 본 걸로 한다.」 | 끝 |
| [spread](../04_Dialogue_Database/ashcloak_hunt.md#node-spread) | `greet` 2번 | 「[sad]가려도 보인다. 거기까지 번졌잖아. …[shake]시발,[/shake] 안 번지길 바랐는데.[/sad]」 | 끝 |
| [vengeance](../04_Dialogue_Database/ashcloak_hunt.md#node-vengeance) | `greet` 3번 | 「[angry]언덕길에서 다섯. 전부 내 밥을 나눠 먹던 놈들이다. 이름은 하나씩 불러 주지. [red]네놈들이 뒈질 때까지,[/red] [slow]천천히.[/slow][/angry]」 | 끝 |

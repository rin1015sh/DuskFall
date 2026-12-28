# 재망토 정찰병 (amber_fields.crater_ally_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 정찰병 |
| 영어 이름 | Ashcloak Scout |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak_allies` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, king, leave, seat, solo, talk, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 떨어진 해 구덩이 | 100,30 | `crater_ally_0` | 중립 | (`ashcloak_truce` 또는 `ashcloak_allied`) | [st_crater_ally](../04_Dialogue_Database/st_crater_ally.md) | `data/maps/amber_fields.json:1091` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 떨어진 해 구덩이 | 108,28 | `crater_ally_1` | 중립 | (`ashcloak_truce` 또는 `ashcloak_allied`) | [st_crater_ally](../04_Dialogue_Database/st_crater_ally.md) | `data/maps/amber_fields.json:1111` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 st_crater_ally

전체 분기: [st_crater_ally](../04_Dialogue_Database/st_crater_ally.md)

- 언제: 호박 평원의 재망토 정찰병에게 말 걸기(칸 100,30) — (`ashcloak_truce` 또는 `ashcloak_allied`)
- 언제: 호박 평원의 재망토 정찰병에게 말 걸기(칸 108,28) — (`ashcloak_truce` 또는 `ashcloak_allied`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_crater_ally.md#node-greet) | 시작 | 「반쪽 해랑 나란히 서 있다니, 스승이 보면 무덤에서 나올 거다. 아, 무덤이 저 안에 있으니까 못 나오겠군. 멈춰 있어서.」 | `q0` |
| [q0](../04_Dialogue_Database/st_crater_ally.md#node-q0) | `greet` 1번 | 「조용하다. 구덩이 가장자리에서 돌을 던져 봤는데 떨어지는 소리가 아직 안 났다. 점심때 던졌다.」 | — |

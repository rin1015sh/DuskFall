# 피난민 (amber_fields.mill_refugee_1)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 피난민 |
| 영어 이름 | Refugee |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 12,110 | `mill_refugee_1` | 중립 | `act1_refugees_saved` | [st_mill_refugee_1](../04_Dialogue_Database/st_mill_refugee_1.md) | `data/maps/amber_fields.json:872` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_mill_refugee_1

전체 분기: [st_mill_refugee_1](../04_Dialogue_Database/st_mill_refugee_1.md)

- 언제: 호박 평원의 피난민에게 말 걸기(칸 12,110) — `act1_refugees_saved`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_mill_refugee_1.md#node-greet) | 시작 | 「여기 담에 금 그어도 되죠? 애 키 재려고요. 저번 건 문짝째 두고 와서.」 | `q0` |
| [q0](../04_Dialogue_Database/st_mill_refugee_1.md#node-q0) | `greet` 1번 | 「모르죠, 전에 게 없으니까. 여기서부터 다시 크는 걸로 치려고요.」 | — |

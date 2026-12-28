# 사슬에 묶인 회색귀 (vartan_march.chained_greyear_2)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 사슬에 묶인 회색귀 |
| 영어 이름 | Chained Greyear |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `greyears` — 공동체 회색귀 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 졸개](../08_Combat_and_Character_Database/monsters.md#goblin_minion) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 x_rite |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · B1-2 · 회색귀 고블린 · `goblins_resettled` / `goblins_slain` / `goblins_sold` · 정착: 2막 경계 안 옛 굴로 가는 지름길 안내(니브 동행), 고블린 상인. 몰살: 옛 굴이 망령 소굴. 팔림: 바르탄 광산에서 사슬에 묶인 그들을 다시 만남 · `docs/story/00_overview.md:241`
- 장소: `calledan` / gate_square — 37개의 등 중 하나만 켜진 광장. 가장 큰 등 아래 점등인. 오드릭 바르탄과 사슬에 묶인 바르탄 사람 열, 저녁의 집 수사 둘. `docs/story/03_act3.md:160`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 광산 | 101,20 | `chained_greyear_2` | 중립 | `goblins_sold` | [st_greyear_2](../04_Dialogue_Database/st_greyear_2.md) | `data/maps/vartan_march.json:243` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/goblin.webp`

## 상황별 대사 전문

### 대화 st_greyear_2

전체 분기: [st_greyear_2](../04_Dialogue_Database/st_greyear_2.md)

- 언제: 바르탄 영지의 사슬에 묶인 회색귀에게 말 걸기(칸 101,20) — `goblins_sold`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_greyear_2.md#node-greet) | 시작 | 고블린은 묶인 채로 돌멩이 셋을 줄 세워 놓고 있습니다. 당신이 다가가자 손바닥으로 덮어 가립니다. 「내 거야. 이건 안 팔렸어.」 | `q0` |
| [q0](../04_Dialogue_Database/st_greyear_2.md#node-q0) | `greet` 1번 | 「형. 누나. 나.」 고블린이 셋째 돌을 손가락으로 톡 밀어 둘 사이에 끼웁니다. | — |

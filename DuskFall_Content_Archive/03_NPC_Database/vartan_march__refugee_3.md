# 피난민 (vartan_march.refugee_3)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 피난민 |
| 영어 이름 | Refugee |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 80,95 | `refugee_3` | 중립 | 항상 | [st_refugee_3](../04_Dialogue_Database/st_refugee_3.md) | `data/maps/vartan_march.json:179` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_refugee_3

전체 분기: [st_refugee_3](../04_Dialogue_Database/st_refugee_3.md)

- 언제: 바르탄 영지의 피난민에게 말 걸기(칸 80,95) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_refugee_3.md#node-greet) | 시작 | 「저 언덕 너머 노란 거, 저거 밀밭 아니에요. 사람들이 자꾸 밀밭이라고 해서 하는 말인데, 아니에요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_refugee_3.md#node-q0) | `greet` 1번 | 「우리 밭이었어요. 지금은 해 지는 색이고요. 아침마다 울타리 말뚝을 세요. 그제 스물, 어제 열여덟.」 | — |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_vartan_march_2` | 꺼짐(`act1_refugees_saved`) · 바르탄 영지 | 피난민: 명단에 이름이 두 번 적힌 사람도 있대.<br>피난민: 그럼 두 번 가?<br>피난민: 밥은 한 번 주고. |
| `gossip_vartan_march_3` | `heard_house_rumor` · 바르탄 영지 | 피난민: 저녁의 집에 다녀온 사람을 봤어?<br>피난민: 다녀올 사람은 많이 봤지. |

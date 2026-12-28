# 묶인 피난민 (vartan_march.bound_refugee_3)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 묶인 피난민 |
| 영어 이름 | Bound Refugee |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `bound_refugees` — 공동체 물방앗간 사람들 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, fight, king, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 121,90 | `bound_refugee_3` | 중립 | 꺼짐(`act1_refugees_given`) | [st_bound_d](../04_Dialogue_Database/st_bound_d.md) | `data/maps/vartan_march.json:366` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 121,100 | `bound_refugee_10` | 중립 | 꺼짐(`act1_refugees_given`) | [st_bound_d](../04_Dialogue_Database/st_bound_d.md) | `data/maps/vartan_march.json:443` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_bound_d

전체 분기: [st_bound_d](../04_Dialogue_Database/st_bound_d.md)

- 언제: 바르탄 영지의 묶인 피난민에게 말 걸기(칸 121,90) — 꺼짐(`act1_refugees_given`)
- 언제: 바르탄 영지의 묶인 피난민에게 말 걸기(칸 121,100) — 꺼짐(`act1_refugees_given`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_bound_d.md#node-greet) | 시작 | 「[whisper]매듭 봐요. 이거 세 번 꼬고 만 거예요. 이 나이까지 배를 탔는데 이걸 못 풀까 봐.[/whisper]」 | `q0` |
| [q0](../04_Dialogue_Database/st_bound_d.md#node-q0) | `greet` 1번 | 「[whisper]뒤에 애가 있잖소. 내가 뛰면 저 애 것을 더 조일 테지.[/whisper]」 | — |

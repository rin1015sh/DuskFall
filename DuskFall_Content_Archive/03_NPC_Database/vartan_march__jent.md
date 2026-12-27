# 젠트 (vartan_march.jent)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 젠트 |
| 영어 이름 | Jent |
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
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 69,93 | `jent` | 중립 | `tc_rebels_free` | [st_jent_march](../04_Dialogue_Database/st_jent_march.md) | `data/maps/vartan_march.json:568` |

겉모습: 인형 설정 `{"hair": "#6a3a1e", "skin": "#c8a080", "tunic": "#7a6a50", "weapon": "club"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_jent_march

전체 분기: [st_jent_march](../04_Dialogue_Database/st_jent_march.md)

- 언제: 바르탄 영지의 젠트에게 말 걸기(칸 69,93) — `tc_rebels_free`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_jent_march.md#node-greet) | 시작 | 「오빈이 또 멍 얘기 했죠? 제가 더 세게 찬 거 맞아요. 걔는 한 번에 안 깨거든요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_jent_march.md#node-q0) | `greet` 1번 | 「목수 일이요. 여기 천막 기둥이 다 엉망이에요. 고랑 차고 돌 나를 때 계속 생각했어요. 나가면 뭐든 똑바로 세워야지, 하고.」 | — |

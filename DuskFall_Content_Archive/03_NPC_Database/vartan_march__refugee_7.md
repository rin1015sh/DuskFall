# 피난민 (vartan_march.refugee_7)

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
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 77,112 | `refugee_7` | 중립 | 항상 | [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) | `data/maps/vartan_march.json:183` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_refugee_7

전체 분기: [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md)

- 언제: 바르탄 영지의 피난민에게 말 걸기(칸 77,112) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `vm_night_saved`이면 → `saved`
- 말머리: `vm_night_sung`이면 → `sung`
- 말머리: `vm_night_ignored`이면 → `ignored`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_refugee_7.md#node-greet) | 시작 | 「수사님들 말로는 저녁의 집에 가면 배가 안 고프대요. 배가 안 고픈 게 어떤 건지 생각이 안 나서, 좋은 건지도 모르겠어요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_refugee_7.md#node-q0) | `greet` 1번 | 「우리 엄마는 가재요. 저는 엄마가 먼저 물어봐 주면 좋겠어요. 나한테도.」 | — |
| [saved](../04_Dialogue_Database/st_refugee_7.md#node-saved) | 시작 | 「엄마가 냄비 바닥이 뚫어지게 두드렸어요. 그래도 온 건 언니들뿐이었어요. …구멍은 제가 자랑하고 다녀요.」 | — |
| [sung](../04_Dialogue_Database/st_refugee_7.md#node-sung) | 시작 | 「그 노래 다시 불러 줄 수 있어요? 엄마는 둘째 절을 자꾸 까먹어요.」 | — |
| [ignored](../04_Dialogue_Database/st_refugee_7.md#node-ignored) | 시작 | 「옆 천막 할아버지가 없어졌어요. 신발은 그대로 있어요. 냄비 소리, 위에서는 안 들렸어요?」 | — |

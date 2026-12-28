# 피난민 (vartan_march.refugee_6)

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
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 53,86 | `refugee_6` | 중립 | 항상 | [st_refugee_6](../04_Dialogue_Database/st_refugee_6.md) | `data/maps/vartan_march.json:182` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_refugee_6

전체 분기: [st_refugee_6](../04_Dialogue_Database/st_refugee_6.md)

- 언제: 바르탄 영지의 피난민에게 말 걸기(칸 53,86) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_refugee_6.md#node-greet) | 시작 | 「우리 마을 이름요? 말해도 몰라요. 다섯 집이었어요. 지금은 저 혼자 알고 있으니까, 제가 마을인 셈이네요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_refugee_6.md#node-q0) | `greet` 1번 | 「…가재골이요. 도랑에 가재가 많아서. 고마워요, 물어봐 줘서. 소리 내서 말해 본 게 언젠지.」 | — |

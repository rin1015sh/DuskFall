# 피난민 (vartan_march.refugee_5)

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
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 88,88 | `refugee_5` | 중립 | 항상 | [st_refugee_5](../04_Dialogue_Database/st_refugee_5.md) | `data/maps/vartan_march.json:664` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_refugee_5

전체 분기: [st_refugee_5](../04_Dialogue_Database/st_refugee_5.md)

- 언제: 바르탄 영지의 피난민에게 말 걸기(칸 88,88) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_refugee_5.md#node-greet) | 시작 | 「[whisper]올루네님, 두 개만요. 비 안 오게 해 주시고, 저 병사 배탈 나게 해 주세요.[/whisper]」 노인이 한쪽 눈을 뜨고 당신을 봅니다. 「…들으셨수?」 | `q0` |
| [q0](../04_Dialogue_Database/st_refugee_5.md#node-q0) | `greet` 1번 | 「콧수염. 내 염소를 '맡아' 갔소. 맡긴 적이 없는데 말이오.」 | — |

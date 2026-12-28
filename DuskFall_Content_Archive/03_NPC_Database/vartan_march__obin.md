# 오빈 (vartan_march.obin)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 오빈 |
| 영어 이름 | Obin |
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
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 71,95 | `obin` | 중립 | `tc_rebels_free` | [st_obin_march](../04_Dialogue_Database/st_obin_march.md) | `data/maps/vartan_march.json:561` |

겉모습: 인형 설정 `{"accent": "#7a7a4a", "hair": "#c8c0b0", "outfit_parts": ["scarf"], "skin": "#d8b090", "tunic": "#6a5a6a", "weapon": "club"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_obin_march

전체 분기: [st_obin_march](../04_Dialogue_Database/st_obin_march.md)

- 언제: 바르탄 영지의 오빈에게 말 걸기(칸 71,95) — `tc_rebels_free`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_obin_march.md#node-greet) | 시작 | 오빈이 두 손목을 번갈아 주무르고 있습니다. 쇠고랑 자국이 아직 파랗습니다. 「밖은 바람이 부네요. 당연한 건데. 안에서는 그게 그렇게 생각이 안 나더라고요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_obin_march.md#node-q0) | `greet` 1번 | 「먹고, 자고, 자다 깨요. 깨면 젠트가 옆에 있나 발로 차 봐요. 걔도 저를 차고요. 둘 다 멍투성이예요.」 | — |

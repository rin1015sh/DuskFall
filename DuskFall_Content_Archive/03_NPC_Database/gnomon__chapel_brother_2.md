# 저녁의 수사 (gnomon.chapel_brother_2)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 수사 |
| 영어 이름 | Brother of Evening |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gn_chapel` |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md) | (이름 없는 구역 `chapel`) > 4층 — 종 없는 예배당 | 152,10 | `chapel_brother_2` | 중립 | `bruna_voice_embraced` | [st_gnomon_brother_c](../04_Dialogue_Database/st_gnomon_brother_c.md) | `data/maps/gnomon.json:670` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

## 상황별 대사 전문

### 대화 st_gnomon_brother_c

전체 분기: [st_gnomon_brother_c](../04_Dialogue_Database/st_gnomon_brother_c.md)

- 언제: 해시계탑의 저녁의 수사에게 말 걸기(칸 152,10) — `bruna_voice_embraced`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_gnomon_brother_c.md#node-greet) | 시작 | 「노래를 안 하십니다. 그분이요. 쉼터에서는 설거지할 때도 하셨는데. 저희 셋이 돌아가면서 흥얼거려 보는데, 따라 부르지를 않으세요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_gnomon_brother_c.md#node-q0) | `greet` 1번 | 제단 앞의 등이 아주 조금 움직입니다. 수사가 숨을 멈춥니다. 「[whisper]…보셨지요. 방금 보셨지요.[/whisper]」 | — |

# 재망토 기사 (calledan.square_knight_1)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 기사 |
| 영어 이름 | Ashcloak Knight |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak_square` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 king, seat, x_erase, x_rite |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 62,72 | `square_knight_1` | 중립 | 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | [st_square_knight_b](../04_Dialogue_Database/st_square_knight_b.md) | `data/maps/calledan.json:3317` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 st_square_knight_b

전체 분기: [st_square_knight_b](../04_Dialogue_Database/st_square_knight_b.md)

- 언제: 왕도 칼레단의 재망토 기사에게 말 걸기(칸 62,72) — 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_square_knight_b.md#node-greet) | 시작 | 「[whisper]저기 국수 가게 앞, 앞치마 두른 사람. 우리 아버지다. 다들 모르는 척해 주고 있으니까 너도 그래라.[/whisper]」 | `q0` |
| [q0](../04_Dialogue_Database/st_square_knight_b.md#node-q0) | `greet` 1번 | 「나보다 젊더라. 문 열리면 가 볼 거다. 뭐라고 불러야 할지 연습은 해 놨다.」 | — |

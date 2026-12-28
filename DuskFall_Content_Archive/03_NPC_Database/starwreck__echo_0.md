# 선장 오르마 (starwreck.echo_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 선장 오르마 |
| 영어 이름 | Captain Ormah |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `sw_crew` |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 처음 태도 | 적 |
| 전투 능력 | [선장 오르마](../08_Combat_and_Character_Database/monsters.md#echo_captain) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [스무 해째 추락](../05_Quest_Database/sq_long_fall.md)(퀘스트 단계 aboard) |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 기운 갑판 > 기운 갑판 | 158,33 | `echo_0` | 적 | 꺼짐(`sw_loop_broken`) | [sw_captain](../04_Dialogue_Database/sw_captain.md) | `data/maps/starwreck.json:128` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [sw_captain/watch](../04_Dialogue_Database/sw_captain.md#node-watch) | 평화: 세력 `sw_crew` 전체이(가) 중립이 됨 |
| [sw_captain/orders](../04_Dialogue_Database/sw_captain.md#node-orders) | 평화: 세력 `sw_crew` 전체이(가) 중립이 됨 |
| [sw_captain/again](../04_Dialogue_Database/sw_captain.md#node-again) | 평화: 세력 `sw_crew` 전체이(가) 중립이 됨 |
| [sw_captain/dead](../04_Dialogue_Database/sw_captain.md#node-dead) | **전투 시작/적대**: 세력 `sw_crew` |
| [sw_captain/fight](../04_Dialogue_Database/sw_captain.md#node-fight) | **전투 시작/적대**: 세력 `sw_crew` |

## 상황별 대사 전문

### 대화 sw_captain

전체 분기: [sw_captain](../04_Dialogue_Database/sw_captain.md) · 기획 메모: 되풀이하는 갑판. 순서(당직 수칙)를 알면 판정 없이 지나간다.

- 언제: 별배 무덤의 선장 오르마에게 말 걸기(칸 158,33) — 꺼짐(`sw_loop_broken`)
- 언제: 구역 진입: 별배 무덤 구역 「기운 갑판」(`ship_deck`) · 필요한 인물 `echo_0` — 꺼짐(`sw_loop_broken`) 그리고 꺼짐(`sw_aboard`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `sw_aboard`이면 → `wait`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sw_captain.md#node-greet) | 시작 | 땅에 처박힌 배인데도 갑판이 기울고, 이 골짜기에는 없는 [wave]바람[/wave]이 불어옵니다. 난간을 붙잡은 선장이 당신을 향해 소리칩니다. 「[stern]거기! 당직이 아니면 붙잡아라! [shout]떨어진다![/shout][/stern]」 선원들이 한꺼번에 이쪽을 돌아봅니다. 그들의 눈에는 여기 없는 하늘이 비치고 있습니다. | `again`, `dead`, `fight`, `orders`, `watch` |
| [watch](../04_Dialogue_Database/sw_captain.md#node-watch) | `greet` 1번 | 선장이 숨을 멈춥니다. 난간을 쥔 손에서 힘이 풀리고, 입술이 방금 들은 말을 따라 움직입니다. 「…[slow]별판부터.[/slow] 별판부터였지. 그래. 피오가 외우던 거다. 교대를 허가한다. [b]이번에는[/b] 기다리겠다.」 선장이 옆으로 비켜서 길을 내줍니다. | — |
| [orders](../04_Dialogue_Database/sw_captain.md#node-orders) | `greet` 2번 성공 | 난간을 쥔 선장의 손이 멎습니다. 「[surprise]명령? 그래. 명령. …종을 쳐라. 아니, 돛을. [fade]아니….[/fade][/surprise]」 선장은 답이 거기 적혀 있기라도 한 것처럼 제 손을 내려다봅니다. 「[sad]순서가 있었는데. 자네는 아나?[/sad]」 | — |
| [again](../04_Dialogue_Database/sw_captain.md#node-again) | `greet` 3번 성공 | 아주 잠깐, 바람이 멎습니다. 선장은 난간의 휘어진 자리를 봅니다. 붙잡힌 만큼 안쪽으로 휘었습니다. 「…[wave]매번 셋을 잃어.[/wave] 매번 이번에는 다르리라 생각하지. 자네는 [b]처음 보는 얼굴[/b]이군. 그럼 이번에는 다를지도 모르겠다.」 | — |
| [dead](../04_Dialogue_Database/sw_captain.md#node-dead) | `greet` 4번 | 선원 하나가 웃음을 터뜨리다가 뚝 그칩니다. 선장의 얼굴에서 핏기가 가십니다. 하기야 처음부터 핏기라고는 없던 얼굴입니다. 소리를 지를 줄 알았는데, 목소리는 오히려 낮아집니다. 「[stern][drop]반란이다.[/drop] 내 배에서 그런 말을 하는 자는 없다.[/stern]」 | — |
| [fight](../04_Dialogue_Database/sw_captain.md#node-fight) | `greet` 2번 실패; `greet` 3번 실패; `greet` 5번 | 「내 승무원 가운데 그런 얼굴은 없다. 침입자다! [shout]갑판을 지켜라![/shout]」 선원들이 똑같은 순간에 똑같은 몸짓으로 칼을 뽑습니다. 스무 해 동안 십만 번도 더 떨어진 이들입니다. | 끝 |
| [wait](../04_Dialogue_Database/sw_captain.md#node-wait) | 시작 | 선장은 난간을 붙잡은 채 같은 말을 자꾸 중얼거립니다. 「[wave]별판. 종. 돛. 심장. 별판. 종. 돛. 심장.[/wave] …이번에는 기다린다.」 | — |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「오르마 — 다시 처음부터」 | 닻부터. 아니, 돛부터. 아니, 다시. | `data/monsters/echo_captain.json:1` |

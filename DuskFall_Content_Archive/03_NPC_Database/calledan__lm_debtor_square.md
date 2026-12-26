# 장터에서 온 빚꾼 (calledan.lm_debtor_square)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 장터에서 온 빚꾼 |
| 영어 이름 | Debtor from the Market |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_debtors` — 공동체 하루장터 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [일어선 빚꾼](../08_Combat_and_Character_Database/monsters.md#debtor_blade) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 78,78 | `lm_debtor_square` | 중립 | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | `data/maps/calledan.json:1482` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 해시계탑 정문 광장 | 118,74 | `lm_debtor_gate` | 중립 | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | `data/maps/calledan.json:1484` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 lm_dariya_calledan

전체 분기: [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) · 기획 메모: 다리야를 도왔으면(lm_dariya_free) 칼레단 광장·정문에 와서 함께 싸운다(allies.gd). 말을 걸지 않아도 돕는다.

- 언제: 왕도 칼레단의 다리야에게 말 걸기(칸 70,77) — `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`)
- 언제: 왕도 칼레단의 장터에서 온 빚꾼에게 말 걸기(칸 78,78) — `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`)
- 언제: 왕도 칼레단의 다리야에게 말 걸기(칸 119,72) — `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`)
- 언제: 왕도 칼레단의 장터에서 온 빚꾼에게 말 걸기(칸 118,74) — `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lm_dariya_stands`이면 → `after`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_dariya_calledan.md#node-greet) | 시작 | 군중 끝에서 누군가 당신을 향해 손을 듭니다. 하루장터의 다리야입니다. 오늘은 등에 업은 사람이 없고, 그 대신 손에 창을 들었습니다. 「[smile]제가 온다고 했잖아요. 빌린 건 갚는다고요.[/smile]」 | `home`, `stand`, `yus`, `yus_still` |
| [yus](../04_Dialogue_Database/lm_dariya_calledan.md#node-yus) | `greet` 1번 | 동생 이야기가 나오자 다리야의 얼굴이 풀립니다. 「[smile]뛰어요. 뛰다가 넘어지고 또 뛰어요. 넘어지는 것도 빨라서 웃겨요.[/smile]」 | `stand` |
| [yus_still](../04_Dialogue_Database/lm_dariya_calledan.md#node-yus_still) | `greet` 2번 | 다리야가 대답하다 말고 해를 올려다봅니다. 「[sad]아직 물그릇을 들고 있어요. 밀밭이 보이는 창가에 앉혀 놨고요. 그러니까 [b]저건[/b] 져야 해요. 오늘이든 내일이든.[/sad]」 | `stand` |
| [home](../04_Dialogue_Database/lm_dariya_calledan.md#node-home) | `greet` 3번 | 다리야는 돌아가라는 말을 듣고도 그 자리에서 움직이지 않습니다. 「[stern]이건 제 하루예요. 어디에 쓸지는 제가 정해요.[/stern]」 | `stand` |
| [stand](../04_Dialogue_Database/lm_dariya_calledan.md#node-stand) | `greet` 4번; `yus` 1번; `yus_still` 1번; `home` 1번 | 다리야가 창 자루로 돌바닥을 두드리자, 뒤에 선 빚꾼도 따라서 두드립니다. 「[stern]하루어치요. 싸움이 나면 우리는 이쪽이에요. 끝나면 정산해요.[/stern]」 | — |
| [after](../04_Dialogue_Database/lm_dariya_calledan.md#node-after) | 시작 | 다리야가 창끝으로 하늘의 해를 가리킵니다. 「아직 하루가 안 끝났어요. 그러니까 아직 여기 있어요.」 | — |

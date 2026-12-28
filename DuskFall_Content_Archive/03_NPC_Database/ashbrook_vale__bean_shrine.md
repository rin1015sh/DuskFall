# 콩이 (ashbrook_vale.bean_shrine)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 콩이 |
| 영어 이름 | Bean |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `red_door` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [개](../08_Combat_and_Character_Database/monsters.md#mastiff) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md)(퀘스트 단계 clue, 퀘스트 단계 dog, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 길가 사당 | 62,111 | `bean_shrine` | 중립 | `wn_shrine` | [sq_bean](../04_Dialogue_Database/sq_bean.md) | `data/maps/ashbrook_vale.json:584` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 빨간 문 집 | 49,84 | `bean` | 중립 | 꺼짐(`wn_shrine`) | [sq_bean](../04_Dialogue_Database/sq_bean.md) | `data/maps/ashbrook_vale.json:596` |

겉모습: 인형 설정 `{"hair": "#8a6428", "skin": "#c89a4a", "skin2": "#ecd8a8"}` · 그림 `res://assets/actors/monsters/frost_wolf.webp`

## 상황별 대사 전문

### 대화 sq_bean

전체 분기: [sq_bean](../04_Dialogue_Database/sq_bean.md) · 기획 메모: 빨간 문 집의 개. 달래면 wn_dog(아이에게 '개를 따라가자'가 열린다). 짐승의 말이면 엄마가 간 곳까지.

- 언제: 잿개울 골짜기의 콩이에게 말 걸기(칸 62,111) — `wn_shrine`
- 언제: 잿개울 골짜기의 콩이에게 말 걸기(칸 49,84) — 꺼짐(`wn_shrine`)
- 언제: 하루장터의 콩이에게 말 걸기(칸 46,34) — 꺼짐(`wn_mother_left`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `bark`
- 말머리: `wn_dog`이면 → `glad`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [bark](../04_Dialogue_Database/sq_bean.md#node-bark) | 시작 | 누런 개 한 마리가 말뚝에 묶인 채 당신을 향해 짖습니다. 줄이 팽팽합니다. 그런데 꼬리는 흔들고 있군요. 아무래도 무서워서 짖는 것 같습니다. | `calm`, `leave`, `snap`, `talk` |
| [calm](../04_Dialogue_Database/sq_bean.md#node-calm) | `bark` 1번 성공; `bark` 3번 | 개가 당신의 손 냄새를 맡더니 갑자기 조용해집니다. 목에 건 나무 조각에 삐뚤빼뚤한 글씨가 새겨져 있습니다. '콩이. 위니 거.' 개는 남쪽 큰길을 보며 낑낑댑니다. | 끝 |
| [snap](../04_Dialogue_Database/sq_bean.md#node-snap) | `bark` 1번 실패 | 개가 당신의 소매를 덥석 물었다가, 스스로도 놀란 듯 놓습니다. 다치지는 않았습니다. 목에 건 나무 조각이 흔들립니다. '콩이'라고 적혀 있습니다. 어쨌든 이름은 알았군요. | 끝 |
| [talk](../04_Dialogue_Database/sq_bean.md#node-talk) | `bark` 2번; `glad` 1번 | 「[surprise]말한다! 사람이 말한다![/surprise] 작은 사람, 큰길로 갔다. 큰 사람, 작은 사람 찾으러 갔다. [b]탄 집[/b] 쪽. 늑대 냄새. 큰 사람, [b]땅 밑으로[/b] 숨었다. 콩이는 묶여 있다. [sad]콩이는 착한 개다. 근데 묶여 있다.[/sad]」 | 끝 |
| [glad](../04_Dialogue_Database/sq_bean.md#node-glad) | 시작 | 콩이가 짖지 않고 온몸으로 꼬리를 흔듭니다. 줄 끝까지 달려와 당신의 무릎에 앞발을 올려놓는군요. | `leave`, `talk` |
| [leave](../04_Dialogue_Database/sq_bean.md#node-leave) | `bark` 4번; `glad` 2번 | 개는 당신이 멀어질 때까지 지켜보다가, 다시 큰길 쪽으로 돌아앉습니다. | 끝 |

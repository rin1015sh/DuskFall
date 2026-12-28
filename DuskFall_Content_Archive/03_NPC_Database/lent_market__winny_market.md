# 위니 (lent_market.winny_market)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 위니 |
| 영어 이름 | Winny |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `red_door` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 44,34 | `winny_market` | 중립 | `wn_done` | [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) | `data/maps/lent_market.json:151` |

겉모습: 인형 설정 `{"body_mul": {"head_r": 1.16}, "hair": "#a05a2a", "skin": "#e0b898", "template": "small", "tunic": "#c86a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_winny_market

전체 분기: [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) · 기획 메모: 하루장터에서 다시 만난 위니 가족 — 할아버지 하슬로가 칼레단에 갔다(8 '마지막 손님'으로). 못 찾았거나 혼자 보냈으면 어머니 혼자.

- 언제: 하루장터의 위니에게 말 걸기(칸 44,34) — `wn_done`
- 언제: 하루장터의 마리엘에게 말 걸기(칸 45,33) — 꺼짐(`wn_mother_left`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `alone`
- 말머리: `wn_done` 그리고 `wn_market`이면 → `again`
- 말머리: `wn_done`이면 → `both`
- 말머리: `wn_market`이면 → `alone_again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [both](../04_Dialogue_Database/sq_winny_market.md#node-both) | 시작 | 「[surprise]당신들이군요![/surprise]」 마리엘이 빨래 바구니를 내려놓습니다. 그 뒤에서 위니가 콩이의 등에 올라타려다 미끄러집니다. 이번에도 신발은 바꿔 신었습니다. 「저 애가 매일 당신들 얘기를 해요. 키가 문보다 크다고.」 | `grandpa`, `shoes` |
| [again](../04_Dialogue_Database/sq_winny_market.md#node-again) | 시작 | 「위니! 인사해야지.」 위니가 콩이의 앞발을 잡고 대신 흔듭니다. | `bye`, `grandpa` |
| [shoes](../04_Dialogue_Database/sq_winny_market.md#node-shoes) | `both` 2번 | 위니가 발을 내려다보더니 고개를 젓습니다. 「[grin]아니야. 이게 맞아. 이러면 [b]왼쪽으로[/b] 안 가.[/grin]」 듣고 보니 말이 되는 것도 같습니다. | `bye`, `grandpa` |
| [grandpa](../04_Dialogue_Database/sq_winny_market.md#node-grandpa) | `both` 1번; `again` 1번; `shoes` 1번 | 「아버지가 칠했어요. 이름은 하슬로. 칼레단에 간판을 그리러 갔어요. 내가 위니만 할 때요. '돌아올 때 못 찾으면 안 되니까' 하면서 문을 저렇게 칠해 놓고 갔죠.」 마리엘이 웃다가 맙니다. 「[slow]그날이 해가 멈춘 날이에요.[/slow] 혹시 거기 가게 되면… 문은 아직 빨갛다고 전해 줘요.」 | `bye` |
| [alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) | 시작 | 여자 하나가 지나가는 사람마다 붙들고 묻고 있습니다. 옆에는 누런 개 한 마리뿐입니다. 「여섯 살이에요. 신발을 바꿔 신었어요. 다리 근처에서… 혹시 못 보셨어요?」 | `name`, `no`, `stone`, `truth` |
| [alone_again](../04_Dialogue_Database/sq_winny_market.md#node-alone_again) | 시작 | 여자는 여전히 사람들 사이를 오가며 묻고 있습니다. 개가 당신을 알아보고 고개를 돌립니다. | 끝 |
| [truth](../04_Dialogue_Database/sq_winny_market.md#node-truth) | `alone` 1번 | 여자는 아무 말도 하지 않습니다. 당신의 얼굴을 외우려는 듯 오래 봅니다. 「[slow]…어느 쪽으로 갔어요.[/slow]」 당신이 대답하자, 여자는 뛰기 시작합니다. 개가 그 뒤를 따릅니다. | 끝 |
| [stone](../04_Dialogue_Database/sq_winny_market.md#node-stone) | `alone` 2번 | 여자가 당신의 팔을 움켜잡습니다. 「언제요? 언제요?!」 그러고는 손을 놓고, 바구니도 놓고, 골짜기 쪽으로 뜁니다. 개가 먼저 앞질러 갑니다. | 끝 |
| [no](../04_Dialogue_Database/sq_winny_market.md#node-no) | `alone` 3번 | 「…그렇군요. 고맙습니다.」 여자는 벌써 다음 사람을 보고 있습니다. 개만 당신의 손을 킁킁거립니다. | 끝 |
| [name](../04_Dialogue_Database/sq_winny_market.md#node-name) | `alone` 4번 | 「위니요. 문이 빨간 집이에요.」 여자가 손을 떨며 치맛자락을 문지릅니다. 「[sad]내가 뛰라고 했어요.[/sad]」 | 끝 |
| [bye](../04_Dialogue_Database/sq_winny_market.md#node-bye) | `again` 2번; `shoes` 2번; `grandpa` 1번; `grandpa` 2번 | 「[smile]문 빨간 집이에요! 언제든지요![/smile]」 콩이가 배웅하듯 몇 걸음 따라옵니다. | 끝 |

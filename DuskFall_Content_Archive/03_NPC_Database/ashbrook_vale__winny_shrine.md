# 위니 (ashbrook_vale.winny_shrine)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 위니 |
| 영어 이름 | Winny |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `red_door` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md)(퀘스트 단계 clue, 퀘스트 단계 done_all (완료), 퀘스트 단계 done_latch (완료), 퀘스트 단계 done_shrine (완료), 퀘스트 단계 home) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 길가 사당 | 63,110 | `winny_shrine` | 중립 | `wn_shrine` | [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) | `data/maps/ashbrook_vale.json:628` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 위니의 집 | 47,80 | `winny_in` | 중립 | `wn_latched` | [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) | `data/maps/ashbrook_vale.json:640` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 빨간 문 집 | 45,83 | `winny_door` | 중립 | `wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`) | [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) | `data/maps/ashbrook_vale.json:652` |

겉모습: 인형 설정 `{"body_mul": {"head_r": 1.16}, "hair": "#a05a2a", "skin": "#e0b898", "template": "small", "tunic": "#c86a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_winny_home

전체 분기: [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) · 기획 메모: 빨간 문 앞. 집에는 아무도 없다 → 집에 두기·사당에 맡기기·엄마 찾기(농가 지하실).

- 언제: 잿개울 골짜기의 위니에게 말 걸기(칸 63,110) — `wn_shrine`
- 언제: 잿개울 골짜기의 위니에게 말 걸기(칸 47,80) — `wn_latched`
- 언제: 잿개울 골짜기의 위니에게 말 걸기(칸 45,83) — `wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`)
- 언제: 구역 진입: 잿개울 골짜기 구역 「빨간 문 집」(`red_door`) · 필요한 인물 `winny_door` — `wn_walk` 그리고 꺼짐(`wn_home`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `door`
- 말머리: `wn_mother` 그리고 `wn_done`이면 → `home`
- 말머리: `wn_done`이면 → `home_wait`
- 말머리: `wn_home`이면 → `wait`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [door](../04_Dialogue_Database/sq_winny_home.md#node-door) | 시작 | 「[surprise]빨간 문![/surprise]」 아이가 앞으로 달려 나가 두 손으로 문을 두드립니다. 「엄마! 나 왔어! 엄마아!」 아무도 나오지 않습니다. 문은 열려 있고, 안에는 불이 켜져 있습니다. | `inside`, `where` |
| [wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) | 시작 | 아이가 문지방에 앉아 콩이를 끌어안고 있습니다. 「엄마 찾았어?」 | `latch`, `ok`, `shrine`, `soon` |
| [inside](../04_Dialogue_Database/sq_winny_home.md#node-inside) | `door` 1번; `where` 1번 | 식탁에 식은 죽 두 그릇이 있고, 그 옆에 쪽지가 놓여 있습니다. 「[letter]위니야. 엄마는 너를 찾으러 나간다. 네가 먼저 오면 문 걸고, 콩이 풀어 주고, 할아버지 방에 있어. / 탄 농가까지만 보고 올게. [b]해 지기 전에는 돌아온다.[/b][/letter]」 해는 벌써 몇 해째 지지 않고 있습니다. | `find`, `latch`, `shrine` |
| [where](../04_Dialogue_Database/sq_winny_home.md#node-where) | `door` 2번 | 「[sad]몰라. 내가 뛰어서 그래.[/sad]」 아이가 문고리를 놓지 않습니다. 「집에 있을 줄 알았어. 집에는 있어야 되잖아.」 | `inside` |
| [find](../04_Dialogue_Database/sq_winny_home.md#node-find) | `inside` 1번 | 「[b]약속.[/b]」 아이가 새끼손가락을 내밉니다. 콩이까지 앞발을 듭니다. 쪽지대로라면 어머니는 서쪽의 불탄 농가로 갔습니다. | 끝 |
| [latch](../04_Dialogue_Database/sq_winny_home.md#node-latch) | `wait` 2번; `inside` 2번 | 당신은 콩이의 줄을 풀고, 물과 빵을 아이의 손이 닿는 곳에 내려놓습니다. 문이 닫히고, 안에서 빗장 거는 소리가 납니다. 이어서 작은 목소리가 들립니다. 「[whisper]콩이야, 이제 우리가 지키는 거야.[/whisper]」 | 끝 |
| [shrine](../04_Dialogue_Database/sq_winny_home.md#node-shrine) | `wait` 3번; `inside` 3번 | 당신은 문에 쪽지를 끼워 둡니다. 아이는 할아버지 방에서 붓 하나를 들고 나옵니다. 사당에서는 솥 끓는 냄새가 나고, 아이는 콩이와 나란히 앉아 그릇을 받습니다. 「엄마가 쪽지 보겠지? 문이 빨가니까. [slow]멀리서도 보여.[/slow]」 | 끝 |
| [soon](../04_Dialogue_Database/sq_winny_home.md#node-soon) | `wait` 1번 | 아이가 벌떡 일어섭니다. 그 순간 콩이가 귀를 세우더니, 줄을 끊을 기세로 서쪽 길을 향해 뜁니다. 그쪽에서 한 여자가 치맛자락을 움켜쥐고 달려오고 있습니다. 「[shout]엄마아![/shout]」 둘 다 너무 빨리 뛰어서, 부딪히듯 껴안습니다. | 끝 |
| [ok](../04_Dialogue_Database/sq_winny_home.md#node-ok) | `wait` 4번 | 「응. 콩이랑 있을게.」 콩이가 대답하듯 한 번 짖습니다. | 끝 |
| [home](../04_Dialogue_Database/sq_winny_home.md#node-home) | 시작 | 위니가 콩이의 배를 베고 누워 있습니다. 「[smile]엄마가 그러는데, 이제 뛰지 말래. 걸어도 된대.[/smile]」 | 끝 |
| [home_wait](../04_Dialogue_Database/sq_winny_home.md#node-home_wait) | 시작 | 위니가 콩이를 끌어안고 있습니다. 「[whisper]암호.[/whisper] …콩이. 맞았어. 들어와도 돼.」 | 끝 |

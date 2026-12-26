# 의심하는 수련자 유트 (house_of_evening.novice_1)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 의심하는 수련자 유트 |
| 영어 이름 | Yut, a Doubting Novice |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_lay` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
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
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 예배당 > (이름 없는 구역 `chapel`) | 91,70 | `novice_1` | 중립 | 항상 | [house_doubter](../04_Dialogue_Database/house_doubter.md) | `data/maps/house_of_evening.json:468` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 house_doubter

전체 분기: [house_doubter](../04_Dialogue_Database/house_doubter.md) · 기획 메모: 저녁의 집 예배당 동쪽의 어린 수련자(기획서 7-1) — house_wardens_away(회랑 경비 둘이 자리를 비운다) · house_saw_rows

- 언제: 저녁의 집 본원의 의심하는 수련자 유트에게 말 걸기(칸 91,70) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `house_kept_freed`이면 → `freed`
- 말머리: `house_wardens_away`이면 → `after`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/house_doubter.md#node-greet) | `lamp` 1번 | 어린 수련자가 등불 심지를 다듬고 있는데 가위가 자꾸 헛나갑니다. 「[surprise]저녁은 기다려요. …기다려요, 가 아니라 기다립니다, 인가. 죄송해요. 온 지 석 달이에요.[/surprise]」 | `lamp`, `leave`, `wrong` |
| [lamp](../04_Dialogue_Database/house_doubter.md#node-lamp) | `greet` 2번 | 유트가 비어 있는 종 고리를 올려다봅니다. 「[sad]종은 끝날 때 치는 거라서요. 여긴 끝나는 게 없대요. …저는 종소리가 좋았는데.[/sad]」 | `greet` |
| [wrong](../04_Dialogue_Database/house_doubter.md#node-wrong) | `greet` 1번 | 유트는 회랑 쪽에 누가 없는지 살피고 목소리를 죽입니다. 「[whisper]지난주에 아래층에 내려갔어요. 앞줄 분들 옷을 갈아입히라고.[/whisper] 소매에 팔을 넣는데… 팔이 소매보다 얇았어요. [tremble]팔 건너로 제 손이 보였어요.[/tremble]」 그러면서 그때 그 손을 펴 보입니다. | `helps`, `mistaken`, `scared` |
| [helps](../04_Dialogue_Database/house_doubter.md#node-helps) | `wrong` 1번 성공; `wrong` 2번 성공 | 유트가 가위를 내려놓습니다. 떨리던 손이 이제는 떨리지 않습니다. 「[stern]…회랑 순찰, 제가 저녁 기도 시간이라고 할게요. 두 분 다 예배당에 앉으면 안 일어나실 거예요. 원래 기도가 길거든요.[/stern]」 그러고는 가려다가 당신을 돌아봅니다. 「[smile]저, 종 치는 사람이 되고 싶었어요.[/smile]」 | 끝 |
| [scared](../04_Dialogue_Database/house_doubter.md#node-scared) | `wrong` 1번 실패; `wrong` 2번 실패 | 유트는 고개를 젓고 다시 심지를 집는데, 집자마자 또 놓칩니다. 「[sad]그런 말씀 하시면… 아니에요. 제가 석 달밖에 안 돼서 그래요. 다들 익숙해진대요.[/sad]」 | 끝 |
| [mistaken](../04_Dialogue_Database/house_doubter.md#node-mistaken) | `wrong` 3번 | 「…네. 등불이 어두웠으니까요.」 당신이 돌아설 때까지도 유트는 제 손을 들여다보고 있습니다. 앞을 보고, 뒤집어서 뒤를 봅니다. | 끝 |
| [leave](../04_Dialogue_Database/house_doubter.md#node-leave) | `greet` 3번 | 「[sad]저녁은… 기다립니다.[/sad]」 이번에는 맞게 말했는데도 유트는 입술을 깨뭅니다. | 끝 |
| [after](../04_Dialogue_Database/house_doubter.md#node-after) | 시작 | 예배당에서 기도 소리가 끝도 없이 이어집니다. 유트가 당신에게 조용히 하라고 입술에 손가락을 댑니다. 「[whisper]지금 셋째 장이에요. 아홉 장까지 있어요.[/whisper]」 | 끝 |
| [freed](../04_Dialogue_Database/house_doubter.md#node-freed) | 시작 | 종이 걸려 있어야 할 자리에 양동이가 매달려 있습니다. 유트가 숟가락으로 한 번 치는데, 솔직히 소리는 형편없습니다. 「[grin]끝났다는 소리예요. 이제 있어야 할 것 같아서.[/grin]」 유트는 웃느라 숟가락까지 떨어뜨립니다. | 끝 |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_house_of_evening_9` | 꺼짐(`house_truth_seen`) · 저녁의 집 본원 | 어린 수련자: 쉼터 문은 왜 밖에서 잠가?<br>의심하는 수련자 유트: 안에서는 아무도 안 잠가 달라고 해서 그렇대. |

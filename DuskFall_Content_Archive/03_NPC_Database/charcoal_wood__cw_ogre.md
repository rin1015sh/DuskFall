# 통나무 끄는 오우거 (charcoal_wood.cw_ogre)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 통나무 끄는 오우거 |
| 영어 이름 | The Log-Hauling Ogre |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `cw_ogre` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [오우거](../08_Combat_and_Character_Database/monsters.md#ogre) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 통나무 비탈 | 44,12 | `cw_ogre` | 중립 | 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`) | [cw_ogre](../04_Dialogue_Database/cw_ogre.md) | `data/maps/charcoal_wood.json:185` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/half_troll.webp`

## 상황별 대사 전문

### 대화 cw_ogre

전체 분기: [cw_ogre](../04_Dialogue_Database/cw_ogre.md) · 기획 메모: 숯굽는 숲 통나무 비탈 — 사슬에 묶인 오우거 뭉치. 먹이고 풀어 주면 떠나거나 편이 된다.

- 언제: 숯굽는 숲의 통나무 끄는 오우거에게 말 걸기(칸 44,12) — 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`)
- 언제: 숯굽는 숲의 뭉치에게 말 걸기(칸 34,35) — `cw_ogre_ally`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cw_ogre_ally`이면 → `friend`
- 말머리: `cw_ogre_fed`이면 → `fed`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_ogre.md#node-greet) | 시작 | 오우거가 통나무를 베고 누워 있습니다. 발목의 사슬이 그루터기에 감겨 있습니다. 당신을 보더니 배를 두 번 두드립니다. 「뭉치. 배고프다.」 | `bye`, `eat`, `free`, `stuck`, `why` |
| [eat](../04_Dialogue_Database/cw_ogre.md#node-eat) | `greet` 1번; `why` 1번 | 꾸러미가 포장째로 사라집니다. 뭉치가 손가락을 하나하나 핥고, 당신을 아주 오래 봅니다. 「[smile]너. 밥.[/smile]」 최고의 칭찬인 것 같습니다. | `bye`, `free` |
| [why](../04_Dialogue_Database/cw_ogre.md#node-why) | `greet` 4번 성공 | 「카락, 밥 준다 했다. 통나무 끌면.」 손가락을 접습니다. 하나, 둘, 하나. 「밥 줬다. [sad]뭉치 밥 아니고 작은 밥.[/sad]」 | `bye`, `eat` |
| [stuck](../04_Dialogue_Database/cw_ogre.md#node-stuck) | `greet` 2번 실패; `greet` 3번 실패; `fed` 1번 실패; `fed` 2번 실패 | 사슬이 꿈쩍도 하지 않습니다. 뭉치가 안됐다는 듯이 당신의 머리를 두드립니다. 무릎이 휘청합니다. | 끝 |
| [free](../04_Dialogue_Database/cw_ogre.md#node-free) | `greet` 2번 성공; `greet` 3번 성공; `eat` 1번; `fed` 1번 성공; `fed` 2번 성공 | 사슬이 떨어집니다. 뭉치가 발목을 돌려 봅니다. 그러고는 일어섭니다. 아주 많이 일어섭니다. 「뭉치 간다?」 | `ally`, `gone`, `rage` |
| [gone](../04_Dialogue_Database/cw_ogre.md#node-gone) | `free` 1번 | 뭉치가 숲으로 걸어갑니다. 나무들이 비켜서는 소리가 한참 들립니다. 묶여 있던 그루터기도 [grin]함께 갔습니다.[/grin] | 끝 |
| [ally](../04_Dialogue_Database/cw_ogre.md#node-ally) | `free` 2번 | 「밥 있다. 지킨다.」 뭉치가 비탈을 내려갑니다. 아래에서 벤노의 비명이 들리고, 이어서 [smile]냄비 뚜껑 소리[/smile]가 납니다. | 끝 |
| [rage](../04_Dialogue_Database/cw_ogre.md#node-rage) | `free` 3번 | 뭉치의 눈이 천천히 진영 쪽으로 돌아갑니다. 「[angry]작은 밥.[/angry]」 비탈이 울립니다. 울타리 너머에서 고함과 무언가 부러지는 소리가 나고, 뭉치가 통나무 대신 문짝을 끌며 숲으로 사라집니다. | 끝 |
| [friend](../04_Dialogue_Database/cw_ogre.md#node-friend) | 시작 | 뭉치가 솥을 안고 앉아 있습니다. 아이 둘이 무릎에 올라가 있습니다. 「뭉치 지킨다.」 [smile]솥을 말하는 것 같습니다.[/smile] | 끝 |
| [fed](../04_Dialogue_Database/cw_ogre.md#node-fed) | 시작 | 「너. 밥.」 뭉치가 사슬을 흔들어 보입니다. | `bye`, `free`, `stuck` |
| [bye](../04_Dialogue_Database/cw_ogre.md#node-bye) | `greet` 4번 실패; `greet` 5번; `eat` 2번; `why` 2번; `fed` 3번 | 뭉치가 다시 통나무를 벱니다. 배에서 천둥이 칩니다. | 끝 |

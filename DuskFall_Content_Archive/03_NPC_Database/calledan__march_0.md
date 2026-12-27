# 등을 든 사람 (calledan.march_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 등을 든 사람 |
| 영어 이름 | Lantern-Bearer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `last_march` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [등을 든 사람](../08_Combat_and_Character_Database/monsters.md#lantern_bearer) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 거리 | 31,98 | `march_0` | 중립 | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `data/maps/calledan.json:3280` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 거리 | 31,100 | `march_1` | 중립 | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `data/maps/calledan.json:3281` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 거리 | 31,102 | `march_2` | 중립 | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `data/maps/calledan.json:3282` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | — | 30,104 | `march_3` | 중립 | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `data/maps/calledan.json:3283` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | — | 30,106 | `march_4` | 중립 | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `data/maps/calledan.json:3284` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | — | 30,108 | `march_5` | 중립 | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `data/maps/calledan.json:3285` |

겉모습: 인형 설정 `{"hair": "#d8d4c8", "outfit_parts": ["shawl"], "skin": "#d8b090", "tunic": "#2e2a34", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_last_march

전체 분기: [st_last_march](../04_Dialogue_Database/st_last_march.md)

- 언제: 왕도 칼레단의 등을 든 사람에게 말 걸기(칸 31,98) — 꺼짐(`fest_march_done`)
- 언제: 왕도 칼레단의 등을 든 사람에게 말 걸기(칸 31,100) — 꺼짐(`fest_march_done`)
- 언제: 왕도 칼레단의 등을 든 사람에게 말 걸기(칸 31,102) — 꺼짐(`fest_march_done`)
- 언제: 왕도 칼레단의 등을 든 사람에게 말 걸기(칸 30,104) — 꺼짐(`fest_march_done`)
- 언제: 왕도 칼레단의 등을 든 사람에게 말 걸기(칸 30,106) — 꺼짐(`fest_march_done`)
- 언제: 왕도 칼레단의 등을 든 사람에게 말 걸기(칸 30,108) — 꺼짐(`fest_march_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_last_march.md#node-greet) | 시작 | 굳은 인파 속에 등 여섯 개가 켜져 있습니다. 맨 앞 노인은 발을 반쯤 든 채로 북쪽을 봅니다. 불꽃만 흔들립니다. 「…광장까지. 이름 읽는 데까지만 가면 되는데.」 | `go`, `why` |
| [why](../04_Dialogue_Database/st_last_march.md#node-why) | `greet` 1번 | 「앞에 서 있잖소, 저것들이.」 노인의 눈이 거리 저편을 가리킵니다. 인파 사이에서 호박빛 어깨 하나가 이쪽으로 돌아섭니다. | `go` |
| [go](../04_Dialogue_Database/st_last_march.md#node-go) | `greet` 2번; `why` 1번 | 뒤에 선 여자가 등을 고쳐 듭니다. 「그럼 걸을게요. 저것들 하나씩 다 잡으려 들지 마요. 우리 앞만 비면 돼요.」 | — |

### 대화 st_last_march_square

전체 분기: [st_last_march_square](../04_Dialogue_Database/st_last_march_square.md)

- 언제: 왕도 칼레단 그 자리의 사람에게 말 걸기(칸 68,63) — `march_lamp_1`
- 언제: 왕도 칼레단 그 자리의 사람에게 말 걸기(칸 71,62) — `march_lamp_2`
- 언제: 왕도 칼레단 그 자리의 사람에게 말 걸기(칸 80,62) — `march_lamp_3`
- 언제: 왕도 칼레단 그 자리의 사람에게 말 걸기(칸 83,63) — `march_lamp_4`
- 언제: 왕도 칼레단 그 자리의 사람에게 말 걸기(칸 70,65) — `march_lamp_5`
- 언제: 왕도 칼레단 그 자리의 사람에게 말 걸기(칸 81,65) — `march_lamp_6`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_last_march_square.md#node-greet) | 시작 | 발코니 아래에 등이 놓여 있습니다. 등을 들고 온 사람은 두 손을 모으고 빈 난간을 올려다봅니다. | `all`, `some` |
| [all](../04_Dialogue_Database/st_last_march_square.md#node-all) | `greet` 1번 | 「여섯이오.」 그 사람은 다시 셉니다. 「…여섯. 다 왔소.」 품에서 납작한 병을 꺼내 당신 손에 쥐여 줍니다. 「끝나고 마시려던 거요. 이제 우린 기다리기만 하면 되니까.」 | — |
| [some](../04_Dialogue_Database/st_last_march_square.md#node-some) | `greet` 2번 | 그 사람은 꺼진 등이 있을 자리를 비워 두고 섰습니다. 「보면 알잖소. 빈 데가 다 우리 자리요.」 | — |

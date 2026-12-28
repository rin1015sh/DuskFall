# 베 짜는 레나 (renna)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 베 짜는 레나 |
| 영어 이름 | Renna the Weaver |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `folk`, `stilts` — 공동체 물말뚝 마을, 별난파 해변 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [레나의 베틀 가게](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_renna`](../10_World_State_and_Flags/flags_def.md#dead_renna)이(가) 켜진다. |
| 관련 퀘스트 | [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md)(퀘스트 단계 lantern, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 2 · 수문을 닫은 손 `sq_who_closed` · 종골 · 조사·추리 · 수문 장부 · 하겐의 편지 · 레나가 본 등불 · 밝힘 / 덮음 / 스스로 말하게 함 · 촌장이 떠나거나 남음 · 종장이의 앞치마 · `docs/content_expansion/DESIGN.md:67`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 66,80 | `renna_asks` | 중립 | `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`) | [calledan_renna](../04_Dialogue_Database/calledan_renna.md) | `data/maps/calledan.json:612` |
| [종골](../02_World_and_Maps/drowned_bells.md) | 말뚝마을 | 48,18 | `renna` | 중립 | 꺼짐(`db_bell_sold`) | [db_renna](../04_Dialogue_Database/db_renna.md) | `data/maps/drowned_bells.json:62` |

겉모습: 인형 설정 `{"accent": "#b8864a", "hair": "#8a8074", "hair_style": "hair_braid", "outfit_parts": ["shawl"], "skin": "#b88860", "tunic": "#7a4a4a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_renna`](../10_World_State_and_Flags/flags_def.md#dead_renna) | 대화 [db_pim/greet](../04_Dialogue_Database/db_pim.md#node-greet) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) — 인물·적 등장 조건(꺼져 있어야 함)<br>에필로그 `byroads/renna_voice` — 에필로그 장면(꺼져 있어야 함)<br>이름의 책 `renna` — 이름의 책에 적힘 |
| [`spared_renna`](../10_World_State_and_Flags/flags_stuv.md#spared_renna) | 이름의 책 `renna` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [calledan_renna/told](../04_Dialogue_Database/calledan_renna.md#node-told) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [calledan_renna/lied](../04_Dialogue_Database/calledan_renna.md#node-lied) | 동료 관계(본 일의 표식): 기만(`deceit`) |

## 상황별 대사 전문

### 대화 calledan_renna

전체 분기: [calledan_renna](../04_Dialogue_Database/calledan_renna.md) · 기획 메모: 종골의 비밀을 덮은 뒤 칼레단까지 온 레나(C13). renna_told / renna_lied

- 언제: 왕도 칼레단의 베 짜는 레나에게 말 걸기(칸 66,80) — `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_renna.md#node-greet) | 시작 | 레나는 베 짜는 북을 손에 쥔 채로 왔습니다. 「[tired]여기까지 걸었어요. 하나만 물으려고요. 당신들이 다녀간 뒤로 오다가 밤마다 쉰셋까지 세요. 쉰둘이었잖아요. [slow]늘 쉰둘이었는데.[/slow][/tired]」 | `lied`, `told` |
| [told](../04_Dialogue_Database/calledan_renna.md#node-told) | `greet` 1번; `greet` 2번 | 북을 쥔 레나의 손에 힘이 꽉 들어갔다가 풀립니다. 「[sad]…장화 값은 받았어요, 거기서?[/sad]」 그렇게 물어 놓고 대답은 기다리지 않습니다. 「됐어요. 말해 줬으니까 됐어요. 돌아가서 내가 말할게요. 내 목소리로 하는 게 나아요. 거기 사람들은 내 욕은 들어 봤거든요.」 | 끝 |
| [lied](../04_Dialogue_Database/calledan_renna.md#node-lied) | `greet` 3번 | 레나의 눈이 당신의 신발로 내려가 멎습니다. 「…좋은 장화네요. [slow]둑지기 거랑 똑같이 생겼어요.[/slow]」 그러고는 북을 고쳐 쥐고 돌아섭니다. 「[sad]나이 들면 그렇죠. 그런가 봐요.[/sad]」 | 끝 |

### 대화 db_renna

전체 분기: [db_renna](../04_Dialogue_Database/db_renna.md) · 기획 메모: 베 짜는 사람 겸 가게. 둑 위의 등불을 본 증인, 문패를 받는 사람.

- 언제: 종골의 베 짜는 레나에게 말 걸기(칸 48,18) — 꺼짐(`db_bell_sold`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`db_bell_right` 또는 `db_bell_broken`)이면 → `calm`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/db_renna.md#node-greet) | 시작 | 부두 끝에 베틀이 하나 나와 있습니다. 레나는 물에서 눈을 떼지 않은 채 베를 짜는데, 그래도 손은 한 번도 틀리지 않습니다. 「[smile]물건 보러 왔어요, 이야기 들으러 왔어요? 둘 다 싸게 드려요.[/smile]」 | `bye`, `night`, `plates`, `shop` |
| [shop](../04_Dialogue_Database/db_renna.md#node-shop) | `greet` 1번; `calm` 1번 | 「젖은 건 반값, 마른 건 제값. 만져 보고 고르세요. 말랐다고 우기는 것도 있으니까.」 | 끝 |
| [night](../04_Dialogue_Database/db_renna.md#node-night) | `greet` 2번 | 레나가 베 짜던 손을 멈춥니다. 「[sad]종이 안 멎던 밤요. 난 언덕으로 뛰었어요. 뒤를 한 번 돌아봤지. 둑 위에 [gold]등불[/gold]이 하나 있더라고. 도둑은 등불 안 들고 다니잖아요? 십오 년 동안 그 생각을 했어요. [whisper]말은 안 했고.[/whisper][/sad]」 | `bye`, `why` |
| [why](../04_Dialogue_Database/db_renna.md#node-why) | `night` 1번 | 「[stern]말하면 누군지 알게 되잖아요. 알면 미워해야 하고. 여긴 백서른 명이 말뚝 위에 붙어사는 데예요. 말뚝 하나 뽑으면, 옆집까지 다 기울어요.[/stern]」 | `bye` |
| [plates](../04_Dialogue_Database/db_renna.md#node-plates) | `greet` 3번; `calm` 2번 | 레나는 문패를 한 장씩 무릎에 올려 보다가 열두 번째에서 손을 멈춥니다. 그리고 그 문패를 뒤집어 가슴에 꼭 댑니다. 「[sad]…[tremble]우리 집 거예요.[/tremble] 이거 찾으러 물에 세 번 들어갔는데.[/sad]」 베 짜던 북이 바닥에 떨어져도 줍지 않습니다. 이윽고 레나는 베틀 밑에서 천에 싼 꾸러미를 꺼내 당신에게 건넵니다. 「짜 두고 못 팔던 거예요. 가져가요.」 | — |
| [calm](../04_Dialogue_Database/db_renna.md#node-calm) | 시작 | 물가에 있던 베틀이 안쪽으로 돌려져 있습니다. 이제 레나는 물을 보지 않고 베를 짭니다. 「[smile]이제 등지고 앉아도 되겠더라고요.[/smile]」 | `plates`, `shop` |
| [bye](../04_Dialogue_Database/db_renna.md#node-bye) | `greet` 4번; `night` 2번; `why` 1번 | 레나는 다시 베를 짜기 시작합니다. 북이 오가는 소리가 당신 등 뒤로 이어집니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 베틀에 짜다 만 것이 걸려 있다.

`data/content/name_lines.json:54`

# 인양꾼 라스코 둔 (lasko_dunn)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 인양꾼 라스코 둔 |
| 영어 이름 | Lasko Dunn, Salvager |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `salvagers` |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [인양꾼 라스코 둔](../08_Combat_and_Character_Database/monsters.md#lasko_dunn) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle), [`db_lasko_dead`](../10_World_State_and_Flags/flags_def.md#db_lasko_dead), [`dead_lasko_dunn`](../10_World_State_and_Flags/flags_def.md#dead_lasko_dunn)이(가) 켜진다. |
| 관련 퀘스트 | [건져 올린 몫](../05_Quest_Database/sq_salvage.md)(퀘스트 단계 cleared (완료), 퀘스트 단계 dead (완료), 퀘스트 단계 dealt (완료), 퀘스트 단계 fought, 퀘스트 단계 handle, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 3은 입이 험한 인물(보르스·산적·칼잡이·간수·재망토 병사·라스코 무리)에게는 버릇이어도 된다. 그 밖의 인물에게는 **한 인물에 한두 번**, 가장 무너지는 장면에서만. `docs/story/VOICE_GUIDE.md:92`
- · 평상시 · 버릇인 인물만 1단계 · 보르스, 라스코, 마디, 게르트 · `docs/story/VOICE_GUIDE.md:114`
- 어미는 이미 잘 나뉘어 있고 그루샥·라스코·마디·트릭·살로메·파벨·노나는 지금도 또렷하다. 겹치는 사람만 갈라 놓는다. `docs/story/VOICE_GUIDE.md:345`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 인양꾼 터 | 44,71 | `lasko` | 중립 | 꺼짐(`dead_lasko_dunn`) | [db_lasko](../04_Dialogue_Database/db_lasko.md) | `data/maps/drowned_bells.json:106` |

겉모습: 인형 설정 `{"accent": "#8a4a2a", "hair": "#2e241c", "hair_style": "hair_swept", "outfit_parts": ["glove_left"], "skin": "#a87850", "tunic": "#5a4a34"}` · 그림 `res://assets/actors/monsters/raider_archer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) | 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(after)<br>[종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` — 살펴보기 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 handle |
| [`db_lasko_dead`](../10_World_State_and_Flags/flags_def.md#db_lasko_dead) | 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dead (완료) |
| [`dead_lasko_dunn`](../10_World_State_and_Flags/flags_def.md#dead_lasko_dunn) | [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lasko_dunn` — 이름의 책에 적힘 |
| [`spared_lasko_dunn`](../10_World_State_and_Flags/flags_stuv.md#spared_lasko_dunn) | 이름의 책 `lasko_dunn` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [db_lasko/fight](../04_Dialogue_Database/db_lasko.md#node-fight) | **전투 시작/적대**: 세력 `salvagers` |

## 상황별 대사 전문

### 대화 db_lasko

전체 분기: [db_lasko](../04_Dialogue_Database/db_lasko.md) · 기획 메모: 인양꾼 두목 — 아버지가 누명을 썼다. 협상·증거·돈·위협·싸움(훔치기는 궤짝 조사).

- 언제: 종골의 인양꾼 라스코 둔에게 말 걸기(칸 44,71) — 꺼짐(`dead_lasko_dunn`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `db_bell_sold`이면 → `sold`
- 말머리: `db_lasko_cleared`이면 → `friend`
- 말머리: `db_handle`이면 → `after`
- 말머리: `db_lasko_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/db_lasko.md#node-greet) | 시작 | 찢어진 깃발 아래에 한 사내가 갈고리창을 무릎에 올려놓고 앉아 있습니다. 당신을 보고도 일어날 생각은 없는 것 같습니다. 「[stern]마을에서 왔냐? 손잡이 얘기면 꺼져. 저 물은 내가 열어. …때 되면.[/stern]」 | `buy`, `bye`, `deal`, `father`, `fight`, `nodeal`, `scared`, `when` |
| [again](../04_Dialogue_Database/db_lasko.md#node-again) | 시작 | 「[wary]또 왔냐.[/wary]」 라스코의 눈이 그물 밑 [b]궤짝[/b]으로 갔다가 얼른 돌아옵니다. 거기 뭔가 중요한 걸 넣어 둔 모양입니다. | `buy`, `bye`, `father`, `fight` |
| [when](../04_Dialogue_Database/db_lasko.md#node-when) | `greet` 1번 | 라스코가 소리도 없이 웃습니다. 「[tired]몰라, 염병. 석 달째 이놈의 손잡이만 닦고 있다. 물이 빠지면 다 나올 거 아냐. 우리 아버지가 도둑인지 아닌지. 아니면 좋지. …맞으면? [slow]맞으면 난 뭐가 되냐.[/slow][/tired]」 | `bye`, `deal`, `father`, `nodeal` |
| [deal](../04_Dialogue_Database/db_lasko.md#node-deal) | `greet` 2번 성공; `when` 1번 성공 | 「셋이라. 우리 몫에 종은 넣지 마. 재수 없으니까.」 라스코가 그물 밑을 뒤져 [b]쇠 손잡이[/b]를 꺼내더니 당신에게 휙 던집니다. 「열거든 불러. 끌어 올리는 건 너희 같은 뭍것들이 할 일이 아냐.」 | — |
| [nodeal](../04_Dialogue_Database/db_lasko.md#node-nodeal) | `greet` 2번 실패; `when` 1번 실패 | 「나누자고? 지랄. 마을 놈들도 그랬어. 다 같이 나누자, 해 놓고 장부엔 우리 이름만 적더라. [shake]도둑이라고.[/shake] 가. 다음엔 다른 말로 와.」 라스코는 당신 발치에 침을 뱉고 고개를 돌립니다. 오늘은 더 말해 봐야 소용없을 것 같습니다. | 끝 |
| [father](../04_Dialogue_Database/db_lasko.md#node-father) | `greet` 3번; `again` 1번; `when` 2번 | 라스코는 한 글자씩 입으로 소리를 만들어 가며 읽습니다. 다 읽고 나서는 처음부터 다시 읽습니다. 갈고리창이 무릎에서 미끄러져 떨어지는데도 줍지 않고, 잠수꾼들은 못 본 척 고개를 돌립니다. 「[tired]…그냥 돌리면 됐네. 석 달을 닦았는데. [tremble]시발, 그냥 돌리면 됐는데.[/tremble][/tired]」 | — |
| [buy](../04_Dialogue_Database/db_lasko.md#node-buy) | `greet` 4번; `again` 2번 | 「육십. 석 달 품삯은 나오네.」 라스코는 돈을 세어 보지도 않고, 손잡이를 떠넘기듯 던집니다. 「[sad]가져가. 꼴도 보기 싫어.[/sad]」 말은 그렇게 하면서도, 비어 버린 손을 몇 번이나 쥐었다 폅니다. | — |
| [scared](../04_Dialogue_Database/db_lasko.md#node-scared) | `greet` 5번 성공 | 당신의 말에 잠수꾼 하나가 뒤로 물러서고, 라스코도 그걸 봅니다. 「[stern]…그래, 가져가라. 대신 저 깃발은 건드리지 마. [shake]거기 손대면 나도 앞뒤 안 가려.[/shake][/stern]」 | — |
| [fight](../04_Dialogue_Database/db_lasko.md#node-fight) | `greet` 5번 실패; `greet` 6번; `again` 3번 | 「그럼 그렇지. 마을에서 보냈네.」 라스코가 일어서고, 작살을 든 잠수꾼 하나가 히죽 웃습니다. 잠수꾼: 「[grin]니 애미가 물가에서 뒈지라고 키웠디?[/grin]」 라스코의 얼굴이 굳습니다. 그런데 그가 노려보는 것은 당신이 아니라 제 부하입니다. 「[shake]부모 얘긴 빼라, 시발.[/shake] 그건 내가 평생 들은 거다.」 그래도 작살은 하나둘 올라갑니다. | 끝 |
| [sold](../04_Dialogue_Database/db_lasko.md#node-sold) | 시작 | 라스코의 배 위에 종이 누워 있습니다. 천을 덮어 두었는데도 이따금 낮게 웁니다. 「[surprise]진짜 가져왔네, 미친. 녹이면 이름도 안 남아. 우린 그걸로 먹고살아.[/surprise]」 큰소리를 치면서도 라스코는 천을 한 번 더 여며 줍니다. | — |
| [friend](../04_Dialogue_Database/db_lasko.md#node-friend) | 시작 | 깃발이 새것으로 바뀌었습니다. 그래도 거기 적힌 이름은 그대로 '둔'입니다. 「[sad]오다가 뭐라고 떠들든 알 게 뭐야. 물 빠진 데서 아버지 갈고리를 찾았어. 수문 옆이 아니라, [slow]애들 있던 문간에서.[/slow][/sad]」 | — |
| [after](../04_Dialogue_Database/db_lasko.md#node-after) | 시작 | 「손잡이도 없는데 볼일이 남았냐?」 라스코가 젖은 그물을 텁니다. 당신에게까지 물이 튀는데, 아무래도 일부러 그러는 것 같습니다. | `father2` |
| [father2](../04_Dialogue_Database/db_lasko.md#node-father2) | `after` 1번 | 라스코는 두 번을 읽고 나서 종이를 접어 돌려줍니다. 말은 한마디도 없습니다. 대신 깃발을 내려 이름이 적힌 자리를 소매로 닦고는, 다시 높이 올립니다. | 끝 |
| [bye](../04_Dialogue_Database/db_lasko.md#node-bye) | `greet` 7번; `again` 4번; `when` 3번 | 라스코는 당신에게서 눈을 떼고 다시 창끝을 갈기 시작합니다. | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「라스코 — 통발을 끊는다」 | 내 물건에 손대지 말랬지! | `data/monsters/lasko_dunn.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 아버지는 도둑이 아니었다. 라스코도 반쯤은 아니었다.

`data/content/name_lines.json:26`

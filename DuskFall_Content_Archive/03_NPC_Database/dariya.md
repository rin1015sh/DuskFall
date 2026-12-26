# 다리야 (dariya)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 다리야, 빚꾼 다리야 |
| 영어 이름 | Dariya |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_debtors`, `lm_folk` — 공동체 하루장터 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [다리야](../08_Combat_and_Character_Database/monsters.md#dariya_blade), [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya)이(가) 켜진다. |
| 관련 퀘스트 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md)(퀘스트 단계 carry, 퀘스트 단계 dead_dariya (실패), 퀘스트 단계 met, 퀘스트 단계 stolen (완료), 퀘스트 단계 voided (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **하루장터** `lent_market` · 2막 6 · 호박 평원 남쪽 끝 · 모래등이 켜진 곳만 제 시간. 꺼진 곳에서는 발이 느리다 · 흥정 + 금고털이 + 투기장 · 빚꾼 여인숙 · `docs/content_expansion/DESIGN.md:22`
- 공간**: 남문 앞 마당 · 장마당 · 저울 회관(2층 + 금고 지하) · 빚꾼 여인숙 · 모래 투기장 · 지붕길 · 뒷골목 · 체질장(숨은 지하) `docs/content_expansion/DESIGN.md:41`
- 두 상태**: 모래등이 꺼지고 빚꾼들이 스스로 장을 꾸린다 / 조합이 남고 파티는 지분을 갖는다. `docs/content_expansion/DESIGN.md:42`
- 돌아오는 사람**: 빚꾼 **다리야** — 3막 칼레단 광장에서 빚을 갚으러 온다. `docs/content_expansion/DESIGN.md:43`
- · 7 · 빌린 하루 `sq_borrowed_day` · 하루장터 · 거래·협상 · 멈춰 가는 동생을 업은 빚꾼 · 갚음 / 계약의 구멍을 찾음 / 장부를 훔침 / 투기장에 걺 · 다리야가 3막에 돌아옴 · 빌린 하루(소모품) · `docs/content_expansion/DESIGN.md:72`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 70,77 | `dariya_square` | 중립 | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | `data/maps/calledan.json:1481` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 해시계탑 정문 광장 | 119,72 | `dariya_gate` | 중립 | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | `data/maps/calledan.json:1483` |
| [하루장터](../02_World_and_Maps/lent_market.md) | (이름 없는 구역 `debtor_inn`) > 빚꾼 여인숙 | 23,29 | `dariya` | 중립 | 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) | [lm_dariya](../04_Dialogue_Database/lm_dariya.md) | `data/maps/lent_market.json:31` |

겉모습: 인형 설정 `{"accent": "#c88a3a", "hair": "#2e241c", "hair_style": "hair_braid", "outfit_parts": ["shawl"], "skin": "#b88860", "tunic": "#6a4a5a"}` · 그림 `res://assets/actors/monsters/raider_archer.webp`, `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 dead_dariya (실패)<br>이름의 책 `dariya` — 이름의 책에 적힘 |
| [`spared_dariya`](../10_World_State_and_Flags/flags_stuv.md#spared_dariya) | 이름의 책 `dariya` — 이름의 책에 적힘(꺼져 있어야 함) |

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

### 대화 lm_dariya

전체 분기: [lm_dariya](../04_Dialogue_Database/lm_dariya.md) · 기획 메모: 7 빌린 하루. 갚음(paid)·계약의 구멍(loophole)·장부(stolen)·투기장(won)·조합이 사라짐(voided) — 어느 길이든 lm_dariya_free. 3막 칼레단에 온다.

- 언제: 하루장터의 빚꾼 다리야에게 말 걸기(칸 23,29) — 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lm_dariya_free` 그리고 꺼짐(`lm_day_repaid`)이면 → `thanks`
- 말머리: `lm_dariya_free` 그리고 `lm_sand_burned`이면 → `still`
- 말머리: `lm_dariya_free`이면 → `later`
- 말머리: `lm_market_freed`이면 → `void`
- 말머리: `lm_dariya_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_dariya.md#node-greet) | 시작 | 다리야가 누워 있는 동생의 발을 주무르고 있습니다. 동생 입가에 물그릇이 닿아 있는데, 물은 아직 넘어가지 않았습니다. 「유스가 어제 '물'이라고 했어요. 그제 시작한 말이에요. 살 거 없어요. 팔 것도 없고.」 | `bye`, `debt`, `pulse` |
| [pulse](../04_Dialogue_Database/lm_dariya.md#node-pulse) | `greet` 2번 성공 | 맥이 한 번 뛰고, 끊겼나 싶을 때 다시 한 번 뜁니다. 유스는 죽은 것도 아니고 굳은 것도 아닙니다. 곁에 모래등 하나만 있으면 돌아올 수 있는 빠르기입니다. 옆에서는 다리야가 손가락을 꼽으며 같이 세고 있었습니다. 「스물둘이죠? 어제는 스물이었어요.」 | `debt` |
| [debt](../04_Dialogue_Database/lm_dariya.md#node-debt) | `greet` 1번; `greet` 2번 실패; `pulse` 1번 | 다리야가 이야기를 꺼내며 동생의 이불을 고쳐 덮어 줍니다. 「유스가 밀밭에서 넘어졌어요. 업고 오느라 하루를 빌렸죠. [b]딱 하루[/b]요. 갚으러 갔더니 삼천 하루래요. 해가 안 져서 날짜를 자기들이 센다나. 못 갚으면 유스를 '맡아 준대요'. 맡아서 뭘 하느냐고 세 번 물었는데 세 번 다 웃기만 했어요.」 | `know`, `ways` |
| [ways](../04_Dialogue_Database/lm_dariya.md#node-ways) | `debt` 1번; `debt` 2번; `know` 1번; `again` 2번 | 「[smile]돈으로 갚으면 금화 삼백이요. 계약서는 회관 위층에 있대요. 빚 장부는 지하 금고에 있고. 투기장에서 세 판을 이기면 뭐든 하나 준다는데, 제가 이기겠어요?[/smile]」 다리야는 말해 놓고 스스로도 우스운지 웃고 맙니다. 「도와준 사람 이름은 적어 둘게요. 저는 빌린 건 갚아요.」 | `bye` |
| [know](../04_Dialogue_Database/lm_dariya.md#node-know) | `debt` 3번 | 다리야는 말없이 유스의 손을 끌어다 손톱을 하나하나 만져 봅니다. 「[sad][slow]…그럼 저는 뭘 빌린 거예요.[/slow][/sad]」 그러고는 그 손을 이불 밑에 넣고, 누가 꺼내 갈까 봐 겁나는 사람처럼 이불 끝을 꼭 여밉니다. 「[stern]갚을게요. 조합 말고, 그 사람들한테요.[/stern]」 | `ways` |
| [again](../04_Dialogue_Database/lm_dariya.md#node-again) | 시작 | 다리야는 고개도 들지 않습니다. 동생이 숨을 한 번 쉬고 다음 숨을 쉴 때까지를 세고 있습니다. 「스물넷이에요.」 | `burn`, `bye`, `ways` |
| [burn](../04_Dialogue_Database/lm_dariya.md#node-burn) | `again` 1번 | 다리야는 장부를 펴 보지도 않고 통째로 난로에 넣습니다. 여인숙이 조용해지더니, 사람들이 하나씩 난롯가로 모여듭니다. 조합이 쓴 글씨도 빚꾼이 쓴 글씨도 똑같이 타들어 갑니다. 다 타는 것을 보고 다리야가 일어섭니다. 「모래등 하나 훔쳐 올게요. 이제 도둑 소리 들어도 되니까.」 | `thanks` |
| [void](../04_Dialogue_Database/lm_dariya.md#node-void) | 시작 | 「[sad]조합이 없으면 빚도 없대요. 삼천 하루가 없어졌어요. 하나도 안 가벼워요. 이상하죠. 그래도 [b]하나[/b]는 진짜로 빌렸으니까.[/sad]」 | `thanks` |
| [thanks](../04_Dialogue_Database/lm_dariya.md#node-thanks) | `burn` 1번; `void` 1번 | 다리야가 작은 유리병을 내밉니다. 안에 호박빛 모래가 한 줌 들어 있는데, 받아 드니 거의 무게가 없습니다. 「제가 품삯으로 모은 거예요. [gold]제 하루[/gold]요. 아무한테서도 안 깎았어요. 이걸로 다 갚은 건 아니에요. 어디로 가요? 칼레단? 알았어요. 거기로 갈게요.」 | — |
| [later](../04_Dialogue_Database/lm_dariya.md#node-later) | 시작 | 유스가 일어나 앉아 물을 마시고 있습니다. 다리야는 그 모습을 보느라 제 물이 쏟아지는 줄도 모릅니다. 「[smile]사흘만 더 있다 갈 거예요. 걷는 연습 시키고요.[/smile]」 | — |
| [still](../04_Dialogue_Database/lm_dariya.md#node-still) | 시작 | 유스는 물그릇을 든 채 그대로 멈춰 있습니다. 곁에 앉은 다리야가 그릇에 앉은 먼지를 닦아 냅니다. 「[sad]등이 꺼지고 나서 반나절은 버텼어요. 마지막 말이 '괜찮아'였어요. 하루 반 걸려서 했어요. 원망 안 해요. [tremble]…아니, 해요.[/tremble] 그래도 거기 있던 사람들이 밭으로 돌아가는 건 봤어요. 칼레단에는 갈 거예요. 해가 지면 애가 물을 마저 마실 테니까.[/sad]」 | — |
| [bye](../04_Dialogue_Database/lm_dariya.md#node-bye) | `greet` 3번; `ways` 1번; `again` 3번 | 다리야는 다시 동생 쪽으로 몸을 돌려 숨을 세기 시작합니다. | 끝 |

### 대화 lm_arrive

전체 분기: [lm_arrive](../04_Dialogue_Database/lm_arrive.md) · 기획 메모: 장마당에 들어서면 한 번 — 빚꾼 다리야를 먼저 보여 준다.

- 언제: 구역 진입: 하루장터 구역 「하루장터」(`plaza`) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_met`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `start`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [start](../04_Dialogue_Database/lm_arrive.md#node-start) | 시작 | 담장 안으로 들어서자 갑자기 시끄러워집니다. 물건값을 깎는 소리, 망치 소리, 아이 우는 소리가 한꺼번에 들려옵니다. 이 평원에서 며칠 만에 듣는, 제 빠르기로 나는 소리입니다. 다만 모래등 밑에서만 그런 모양입니다. 등과 등 사이를 지날 때마다 당신의 무릎이 조금씩 무거워집니다. | `carry` |
| [carry](../04_Dialogue_Database/lm_arrive.md#node-carry) | `start` 1번 | 누군가 제 몸만 한 사람을 업고 등에서 등으로 걸어가고 있습니다. 업힌 이의 손이 어깨에서 미끄러지는데, 떨어지는 것이 이상할 만큼 느립니다. 업은 이는 멈춰 서서 그 손을 어깨에 다시 올려 주고는 여인숙 쪽으로 갑니다. 한두 번 해 본 솜씨가 아닌 것 같습니다. | — |

## 이름의 책에 적히는 줄(죽으면)

> 하루를 빌렸다. 이자가 길었다.

`data/content/name_lines.json:10`

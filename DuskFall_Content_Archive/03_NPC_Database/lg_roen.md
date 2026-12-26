# 판사 로엔 하스트 (lg_roen)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 판사 로엔 하스트 |
| 영어 이름 | Judge Roen Hast |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_faces`, `lg_judge` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen)이(가) 켜진다. |
| 관련 퀘스트 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)(퀘스트 단계 gate); [왕을 재판한 사람](../05_Quest_Database/sq_judge.md)(퀘스트 단계 end_walks (완료), 퀘스트 단계 end_written (완료), 퀘스트 단계 half, 퀘스트 단계 walks, 퀘스트 단계 written, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 역사**: 왕을 재판하려던 이들을 가둔 지하 감옥. 판사 로엔 하스트는 의식 전날 "왕은 백성의 끝을 세금이라 부를 수 없다"는 판결을 썼고, 왕은 판결문을 태우지 않고 판사를 묻었다. 간수들은 등불만 보고 걷는다. `docs/content_expansion/DESIGN.md:57`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 76,81 | `lg_face_roen` | 중립 | `lg_home` 그리고 `lg_judge_free` | [lg_face_roen](../04_Dialogue_Database/lg_face_roen.md) | `data/maps/calledan.json:1493` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 판사의 독방 > 판사의 독방 | 130,9 | `roen` | 중립 | 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`) | [lg_roen](../04_Dialogue_Database/lg_roen.md) | `data/maps/lightless_gaol.json:182` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 52,10 | `roen_wait` | 중립 | `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `data/maps/lightless_gaol.json:195` |

겉모습: 인형 설정 `{"accent": "#a8864a", "hair": "#e0dcd0", "hair_style": "hair_long", "outfit_parts": ["stole"], "skin": "#c09070", "tunic": "#2a2430"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_roen` — 이름의 책에 적힘 |
| [`spared_lg_roen`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_roen) | 이름의 책 `lg_roen` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lg_face_roen

전체 분기: [lg_face_roen](../04_Dialogue_Database/lg_face_roen.md) · 기획 메모: 데려온 판사 — 광장에서 판결을 읽는다. 왕 앞의 말(vesperon_last)로 이어진다.

- 언제: 왕도 칼레단의 판사 로엔 하스트에게 말 걸기(칸 76,81) — `lg_home` 그리고 `lg_judge_free`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_face_roen.md#node-greet) | 시작 | 판사가 분수 턱에 올라서서 판결문을 읽고, 산 사람들이 굳은 사람들 틈에 섞여 듣고 있습니다. 한 줄을 읽고 숨을 고른 다음 또 한 줄을 읽습니다. 그런데 줄과 줄 사이가 조금씩 길어지는 것 같습니다. 「[stern]열한 줄까지 왔소. 서른 줄이오. [slow]끝까지 갈 거요.[/slow][/stern]」 | `king` |
| [king](../04_Dialogue_Database/lg_face_roen.md#node-king) | `greet` 1번 | 「전할 것 없소. 탑까지 들릴 거요. 거기 있는 사람한테 하나만 물어 주시오. 물었느냐고.」 | 끝 |

### 대화 lg_roen

전체 분기: [lg_roen](../04_Dialogue_Database/lg_roen.md) · 기획 메모: sq_judge. 판결문을 완성(남는다) / 직접 데려감(광장에 선다) — 간수장에게 팔았으면 둘 다 못 한다. 판결문의 '모든 형을 멈춘다'가 타울을 푼다.

- 언제: 빛 없는 옥의 판사 로엔 하스트에게 말 걸기(칸 130,9) — 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_sold`이면 → `sold`
- 말머리: `lg_roen_stay`이면 → `waiting`
- 말머리: `lg_met_roen`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_roen.md#node-greet) | 시작 | 방에 촛불이 하나 켜져 있습니다. 이 감옥에서 책을 읽으려고 켠 불은 이것뿐일 겁니다. 판사는 책에서 고개도 들지 않고 말합니다. 「앉으시오. 의자가 하나뿐이니 누가 앉을지는 그쪽에서 정하시고. 방청인은 오랜만이라.」 | `out`, `tl_ink`, `trial` |
| [trial](../04_Dialogue_Database/lg_roen.md#node-trial) | `greet` 1번; `tl_ink` 1번 | 「[stern]피고 베스페론. 죄목은 하나였소. 백성의 끝을 세금으로 거두려 한 죄. 왕은 '내가 아니면 누가 갚느냐'고 물었지. 좋은 질문이오. 하지만 묻지 않고 거둔 순간, 그건 갚는 게 아니라 [b]빼앗는[/b] 거요. 의식 전날 그렇게 썼소. 그리고 여기.[/stern]」 | `out`, `rest` |
| [rest](../04_Dialogue_Database/lg_roen.md#node-rest) | `trial` 1번; `out` 1번; `ask` 3번 | 판사가 손가락으로 제 이마를 톡톡 두드립니다. 「여기. 하지만 종이가 있어야 판결이오. 머릿속에 있으면 의견이고. [b]앞 반쪽[/b]이 있으면 뒤는 지금이라도 쓰겠소.」 | `ask`, `bye`, `write` |
| [out](../04_Dialogue_Database/lg_roen.md#node-out) | `greet` 2번; `trial` 2번 | 판사가 책에서 눈을 떼고 당신의 대답을 기다립니다. 「나가서 무엇을 하라고? 나는 걷는 것보다 쓰는 것을 잘하오. 밖은 아직 저녁이라지. 나 같은 사람은 몇 걸음 못 가 느려질 거요. 그걸 감수할 만한 일이면 말해 보시오.」 | `ask`, `rest` |
| [write](../04_Dialogue_Database/lg_roen.md#node-write) | `rest` 1번; `decline` 1번; `again` 1번 | 판사는 반쪽을 촛불에 비춰 보더니, 그을음도 털지 않고 끊긴 자리부터 이어서 씁니다. 그사이에 십오 년이 지났는데도 글씨가 똑같습니다. 「…이에 본 법정은 왕이 거둔 것을 돌려줄 것을 명한다. 또한 이 판결이 읽히기까지 [gold]모든 형을 멈춘다.[/gold] [slow]로엔 하스트.[/slow]」 | `ask`, `seal`, `stays` |
| [seal](../04_Dialogue_Database/lg_roen.md#node-seal) | `write` 1번 | 판사가 인장을 받아 엄지로 자루를 쓸어 봅니다. 얼마나 자주 쥐었는지 손때로 반들반들합니다. 「…이것까지 압수했더군. 물건이 무슨 죄라고.」 그러고는 촛농을 떨어뜨리고 인장을 꾹 누릅니다. 이제는 누구도 이것을 의견이라고 부르지 못할 겁니다. | `stays` |
| [stays](../04_Dialogue_Database/lg_roen.md#node-stays) | `write` 2번; `seal` 1번 | 「형이 집행되기 전에 판사가 자리를 뜨면 도망이 되오. 나는 여기서 기다리겠소. 읽거든 [b]문을 두드리시오. 세 번이면[/b] 알아듣지.」 판사는 그 말을 하고 다시 책을 폅니다. 초는 아직 반 넘게 남아 있습니다. | — |
| [ask](../04_Dialogue_Database/lg_roen.md#node-ask) | `rest` 2번; `out` 2번; `write` 3번; `again` 2번 | 사각거리던 펜 소리가 멎습니다. 「내가 느려지기 전에 끝까지 읽을 수 있겠소? 판결문은 [b]서른 줄[/b]이오.」 | `come`, `decline`, `rest` |
| [decline](../04_Dialogue_Database/lg_roen.md#node-decline) | `ask` 2번 실패 | 「[stern]듣기 좋은 말이오. 듣기 좋은 말을 믿고 내려온 사람이 이 층에 여럿 있소.[/stern]」 판사는 고개를 젓고 종이를 앞으로 당겨 놓습니다. 「반쪽을 가져오시오. 쓰는 건 할 수 있으니.」 | `bye`, `write` |
| [come](../04_Dialogue_Database/lg_roen.md#node-come) | `ask` 1번; `ask` 2번 성공 | 판사가 책을 탁 덮습니다. 십오 년 동안 늘 읽던 데를 접어 두었는데, 이번에는 접지 않았습니다. 「[stern][slow]…그렇다면 가야지.[/slow] 이건 두고 가겠소. 두드리면 조용해지는 물건인데, 광장은 조용할 필요가 없을 테니.[/stern]」 그러면서 당신 손에 묵직한 판사봉을 쥐여 줍니다. | — |
| [sold](../04_Dialogue_Database/lg_roen.md#node-sold) | 시작 | 판사는 당신 얼굴을 보고, 빈손을 보고, 촛불로 눈을 돌립니다. 벌써 짐작한 모양입니다. 「값을 받았군. [slow]얼마였소?[/slow] …기록해 두려는 거요. 판결이 얼마에 팔렸는지도 판결의 일부니까.」 | `sold2` |
| [sold2](../04_Dialogue_Database/lg_roen.md#node-sold2) | `sold` 1번 | 판사가 그 액수를 종이에 받아 적습니다. 「왕의 값치고는 싸군. 내 값치고는 비싸고.」 | 끝 |
| [waiting](../04_Dialogue_Database/lg_roen.md#node-waiting) | 시작 | 판사는 읽던 줄을 손가락으로 짚은 채 당신을 맞습니다. 「아직이오? 괜찮소. 기다리는 데는 이력이 났으니.」 | — |
| [again](../04_Dialogue_Database/lg_roen.md#node-again) | 시작 | 「방청인께서 돌아오셨군.」 | `ask`, `bye`, `write` |
| [bye](../04_Dialogue_Database/lg_roen.md#node-bye) | `rest` 3번; `decline` 2번; `again` 3번 | 「서두를 것 없소. 여기서는 서른 줄이 하룻밤이니.」 | 끝 |
| [tl_ink](../04_Dialogue_Database/lg_roen.md#node-tl_ink) | `greet` 3번 | 판사가 그제야 고개를 들어 당신을 봅니다. 「[sad][slow]…편지요.[/slow] 부치지 못할 것들. 왕에게 여섯 통.[/sad]」 그러고는 서랍을 드르륵 열어 보입니다. 「판결은 공문이고, 이건 사신이오. 읽으려거든 읽으시오.」 | `trial` |

### 대화 lg_waiting

전체 분기: [lg_waiting](../04_Dialogue_Database/lg_waiting.md) · 기획 메모: 풀려난 이들이 배수로에서 함께 쓰는 말.

- 언제: 빛 없는 옥의 노래꾼 시에나에게 말 걸기(칸 51,11) — `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`)
- 언제: 빛 없는 옥의 빵장수 파벨에게 말 걸기(칸 54,12) — `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`)
- 언제: 빛 없는 옥의 심부름꾼 미로에게 말 걸기(칸 52,12) — `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`)
- 언제: 빛 없는 옥의 서기 도르나에게 말 걸기(칸 51,13) — `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`)
- 언제: 빛 없는 옥의 등지기 베라에게 말 걸기(칸 54,10) — `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`)
- 언제: 빛 없는 옥의 재망토 하벨에게 말 걸기(칸 53,14) — `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`)
- 언제: 빛 없는 옥의 판사 로엔 하스트에게 말 걸기(칸 52,10) — `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_waiting.md#node-greet) | 시작 | 물소리가 나는 곳 옆에 사람들이 등을 맞대고 앉아 있습니다. 등불은 없습니다. 그래도 숨소리만 듣고 옆에 누가 있는지 다 아는 모양입니다. | `plan` |
| [plan](../04_Dialogue_Database/lg_waiting.md#node-plan) | `greet` 1번 | 어둠 속에서 누군가 시험 삼아 숨을 크게 들이쉬는 소리가 납니다. 「[whisper]…네 번이면 돼요.[/whisper] 감개는 물 건너예요. 우리는 문 앞에 붙어 있을게요.」 | — |

## 이름의 책에 적히는 줄(죽으면)

> 옳은 판결을 하나 썼고, 그것 때문에 갇혔다.

`data/content/name_lines.json:32`

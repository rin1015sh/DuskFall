# 간수장 바스크 (lg_bask)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 간수장 바스크 |
| 영어 이름 | Warden Bask |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_upper`, `lg_pursuit` |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 적, 중립 |
| 전투 능력 | [간수장 바스크](../08_Combat_and_Character_Database/monsters.md#lg_bask) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask)이(가) 켜진다. |
| 관련 퀘스트 | [왕을 재판한 사람](../05_Quest_Database/sq_judge.md)(퀘스트 단계 bask, 퀘스트 단계 end_sold (완료)) |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 하게체 · 나이 든 사람이 대접하며 낮춤 · 테반, 유그, 바스크, 마로크(동맹 뒤) · `docs/story/VOICE_GUIDE.md:130`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 간수장의 방 > 심문실과 간수장의 방 | 170,6 | `bask` | 중립 | 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`) | [lg_bask](../04_Dialogue_Database/lg_bask.md) | `data/maps/lightless_gaol.json:346` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 52,34 | `bask_chase` | 적 | `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`) | — | `data/maps/lightless_gaol.json:367` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_bask` — 이름의 책에 적힘 |
| [`spared_lg_bask`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_bask) | 이름의 책 `lg_bask` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [lg_bask/turn](../04_Dialogue_Database/lg_bask.md#node-turn) | 평화: 세력 `lg_yard` 전체이(가) 중립이 됨 |
| [lg_bask/turn](../04_Dialogue_Database/lg_bask.md#node-turn) | 평화: 세력 `lg_block` 전체이(가) 중립이 됨 |
| [lg_bask/turn](../04_Dialogue_Database/lg_bask.md#node-turn) | 평화: 세력 `lg_upper` 전체이(가) 중립이 됨 |
| [lg_bask/sell](../04_Dialogue_Database/lg_bask.md#node-sell) | 평화: 세력 `lg_yard` 전체이(가) 중립이 됨 |
| [lg_bask/sell](../04_Dialogue_Database/lg_bask.md#node-sell) | 평화: 세력 `lg_block` 전체이(가) 중립이 됨 |
| [lg_bask/sell](../04_Dialogue_Database/lg_bask.md#node-sell) | 평화: 세력 `lg_upper` 전체이(가) 중립이 됨 |
| [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) | 평화: 세력 `lg_yard` 전체이(가) 중립이 됨 |
| [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) | 평화: 세력 `lg_block` 전체이(가) 중립이 됨 |
| [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) | 평화: 세력 `lg_upper` 전체이(가) 중립이 됨 |
| [lg_bask/fight](../04_Dialogue_Database/lg_bask.md#node-fight) | **전투 시작/적대**: 세력 `lg_upper` |

## 상황별 대사 전문

### 대화 lg_bask

전체 분기: [lg_bask](../04_Dialogue_Database/lg_bask.md) · 기획 메모: 왕을 두려워하면서 판결문을 태우지 못한 사람. 판결문을 팔면 추격이 없다(배수로가 조용하다) / 명령서로 돌려세움 / 싸움.

- 언제: 빛 없는 옥의 간수장 바스크에게 말 걸기(칸 170,6) — 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_bask_turned`이면 → `dark`
- 말머리: `lg_dealt`이면 → `quiet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_bask.md#node-greet) | 시작 | 간수장이 책상에 등불 하나를 놓고 앉아 있습니다. 다른 간수들은 등불만 보던데, 이 사람은 고개를 들어 당신 얼굴을 똑바로 봅니다. 「등불도 없이 이 방까지 왔군. 밖에서 온 산 사람이야. 염병할, 오래도 걸렸네. 칼을 뽑을 텐가, 앉을 텐가.」 | `fight`, `page`, `tag`, `terms` |
| [tag](../04_Dialogue_Database/lg_bask.md#node-tag) | `greet` 3번 | 바스크가 표찰을 들여다보다가, 당신이 대답하기도 전에 손을 내젓습니다. 「그건 오른 거야. 스무 밤째 교대를 기다리던 놈. …오른은 잠들었나? 됐네. 하려던 말이나 하게.」 | `terms` |
| [terms](../04_Dialogue_Database/lg_bask.md#node-terms) | `greet` 2번; `tag` 1번; `page` 2번 | 「내 등불이 켜져 있는 동안은 안 되네. 그게 맡은 일이야.」 바스크가 손가락으로 서랍을 두드리는데, 안에서 묵직한 돈 소리가 납니다. 「헌데 왕이 정말 무서워하는 건 죄수가 아니거든. 종이 한 장이지. 그 판결문을 넘기면 [b]오백 골드[/b]를 주고, 여섯은 못 본 걸로 하겠네. 수문도 열게. 쫓는 놈은 없을 거야.」 | `fight`, `sell`, `sell_full`, `tl_relief`, `turn` |
| [page](../04_Dialogue_Database/lg_bask.md#node-page) | `greet` 1번 | 바스크가 제 장갑을 내려다봅니다. 엄지 쪽이 까맣게 그을려 있습니다. 「불쏘시개로는 아까운 글씨였네. 그뿐이야.」 그뿐이라면서도 그을린 자리를 자꾸만 문지릅니다. | `fight`, `terms`, `turn` |
| [turn](../04_Dialogue_Database/lg_bask.md#node-turn) | `terms` 3번 성공; `page` 1번 성공; `tl_relief` 1번 | 바스크는 등불을 가만히 들여다보다가 맨손바닥으로 덮어 버립니다. 살 타는 냄새가 나고 방이 캄캄해집니다. 등불만 보던 눈이 이제야 어둠 속을 봅니다. 「[slow]…교대다. 다들 등 내려라.[/slow]」 그 말에 아래층에서 쇠 부딪는 소리가 하나씩 멎어 갑니다. | — |
| [sell](../04_Dialogue_Database/lg_bask.md#node-sell) | `terms` 1번 | 바스크가 반쪽짜리 판결문을 받아, 이번에는 끝까지 태웁니다. 책상 위에 재가 떨어지고 그 옆으로 돈주머니가 밀려옵니다. 「[tired]사람 여섯에 글 서른 줄이야. 잘 바꿨다고 생각하게. [slow]나는 스무 밤째 그러고 있네.[/slow][/tired]」 | — |
| [sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) | `terms` 2번 | 바스크는 판결문을 펴서 끝까지 다 읽고 나서야 불을 붙입니다. 「[slow]…모든 형을 멈춘다, 라.[/slow]」 종이가 다 타서 불이 꺼질 때까지 손을 치우지 않습니다. 분명 뜨거웠을 겁니다. 「[tired]염병. 안 읽을걸 그랬네.[/tired]」 | — |
| [quiet](../04_Dialogue_Database/lg_bask.md#node-quiet) | 시작 | 방에는 여전히 등불이 하나 켜져 있습니다. 바스크는 발소리를 들었을 텐데도 당신 쪽을 보지 않습니다. 「못 봤네. 가게.」 | 끝 |
| [dark](../04_Dialogue_Database/lg_bask.md#node-dark) | 시작 | 바스크는 불 꺼진 등을 무릎에 올려놓고 어둠 속에 앉아 있습니다. 「이상하군. [slow]어두우니까 문이 보여.[/slow]」 | 끝 |
| [fight](../04_Dialogue_Database/lg_bask.md#node-fight) | `greet` 4번; `terms` 3번 실패; `terms` 4번; `terms` 6번 실패; `page` 1번 실패 | 바스크가 큰 등을 들고 일어서자 방 안의 그림자가 모두 한쪽으로 쓰러집니다. 「말로 될 거였으면 스무 밤 전에 됐어, [shake]시발.[/shake] 하던 대로 하세.」 | 끝 |
| [tl_relief](../04_Dialogue_Database/lg_bask.md#node-tl_relief) | `terms` 6번 성공 | 바스크가 벌떡 일어나 열쇠 꾸러미를 내밀다가, 반쯤에서 손을 멈춥니다. 「[sad][tremble]…그 말을 스무 밤을 기다렸네.[/tremble] 해 줄 놈이 안 와서 여기까지 온 거야.[/sad]」 이윽고 꾸러미가 짤랑 소리를 내며 책상 위에 놓입니다. | `turn` |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「바스크 — 등을 끈다」 | 불을 끄면 여기선 내가 제일 잘 봐. | `data/monsters/lg_bask.json:1` |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | gaol_upper | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 간수장의 방 | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |

## 이름의 책에 적히는 줄(죽으면)

> 열쇠를 다 갖고 있었다. 나갈 데가 없었다.

`data/content/name_lines.json:27`

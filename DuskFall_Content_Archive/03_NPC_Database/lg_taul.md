# 형리 타울 (lg_taul)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 형리 타울 |
| 영어 이름 | Taul the Headsman |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_taul`, `lg_pursuit` |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 적, 중립 |
| 전투 능력 | [형리 타울](../08_Combat_and_Character_Database/monsters.md#lg_taul) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul), [`lg_taul_down`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_down)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 형](../05_Quest_Database/sq_last_sentence.md)(퀘스트 단계 door, 퀘스트 단계 end_done (완료), 퀘스트 단계 end_left (완료), 퀘스트 단계 end_loose (완료), 퀘스트 단계 end_oath (완료), 퀘스트 단계 end_wild (완료), 퀘스트 단계 oath, 퀘스트 단계 wild, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 마지막 문 > 물 감옥 | 197,22 | `taul` | 중립 | 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`) | [lg_taul](../04_Dialogue_Database/lg_taul.md) | `data/maps/lightless_gaol.json:208` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 54,15 | `taul_ally` | 중립 | `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) | [lg_taul_oath](../04_Dialogue_Database/lg_taul_oath.md) | `data/maps/lightless_gaol.json:220` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 61,20 | `taul_wild` | 적 | `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) | — | `data/maps/lightless_gaol.json:232` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/bone_knight.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_taul` — 이름의 책에 적힘 |
| [`lg_taul_down`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_down) | 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_wild (완료)<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)(꺼져 있어야 함) |
| [`spared_lg_taul`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_taul) | 이름의 책 `lg_taul` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lg_taul

전체 분기: [lg_taul](../04_Dialogue_Database/lg_taul.md) · 기획 메모: sq_last_sentence. 맹세(판결문의 '모든 형을 멈춘다' 또는 설득 17) → 배수로에서 함께 싸움 / 그냥 엶 → 배수로에서 뒤를 침 / 끝내 줌 / 남겨 둠(철사 = 아홉째 자물쇠).

- 언제: 빛 없는 옥의 형리 타울에게 말 걸기(칸 197,22) — 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_taul_left`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_taul.md#node-greet) | 시작 | 밀어 보니 문은 잠겨 있지도 않았습니다. 안에는 덩치 큰 사람이 무릎을 꿇고 앉아 있고, 그 앞에 두건이 반듯하게 개켜져 있습니다. 「[stern]글을 못 읽나. 열지 말라고 새겼는데.[/stern]」 | `who`, `why` |
| [who](../04_Dialogue_Database/lg_taul.md#node-who) | `greet` 2번 | 「왕의 형리. 마지막 형리. [b]서른한 명[/b]을 쳤다. 서른두 번째가 판사였지. 도끼를 들었다가 내려놓았다. 그래서 나도 판결을 받았다. 새벽에 사형. 그런데 [slow]새벽이 안 오더군.[/slow]」 남의 일처럼 말하면서 어깨를 으쓱합니다. | `why` |
| [why](../04_Dialogue_Database/lg_taul.md#node-why) | `greet` 1번; `who` 1번 | 「[stern]명은 아직 살아 있다. 왕이 안 거뒀어. 이 문을 나가면 나는 [red]하던 일을 마치러[/red] 간다. 몸이 그렇게 돼 있다. 그래서 안 나간다.[/stern]」 옆에 놓인 도끼는 날에 먼지 하나 없습니다. 분명 지금도 날마다 닦고 있을 겁니다. | `left`, `oath`, `want`, `wild`, `wild_warn` |
| [want](../04_Dialogue_Database/lg_taul.md#node-want) | `why` 4번 | 타울이 개켜 둔 두건을 당신 쪽으로 밉니다. 「판결대로. 깨끗하게. [slow]새벽은 더 못 기다린다.[/slow] 서른한 명한테 내가 해 준 만큼만.」 | `ended`, `left`, `oath`, `wild_warn` |
| [wild_warn](../04_Dialogue_Database/lg_taul.md#node-wild_warn) | `why` 2번 실패; `want` 3번 실패 | 「[stern]말은 좋군. [slow]도끼는 귀가 없다.[/slow][/stern]」 말하는 사이에 한 손이 저절로 도낏자루를 찾아갑니다. 타울이 다른 손으로 얼른 그 손목을 붙잡습니다. 「문을 닫고 가라. 아니면 열어 두든지. 그건 네가 정해라.」 | `ended`, `left`, `wild` |
| [oath](../04_Dialogue_Database/lg_taul.md#node-oath) | `why` 1번; `why` 2번 성공; `want` 2번; `want` 3번 성공; `again` 1번 | 타울이 그 말을 입속으로 따라 해 봅니다. 「[slow]모든 형을. 멈춘다.[/slow]」 형리에게 그 문장을 읽어 준 사람은 여태 없었던 모양입니다. 타울이 일어서자 천장이 갑자기 낮아 보입니다. 「[stern]…배수로라고 했지. 문 하나쯤은 막아 주마. [b]서른한 명 몫으로.[/b][/stern]」 | — |
| [wild](../04_Dialogue_Database/lg_taul.md#node-wild) | `why` 3번; `wild_warn` 1번; `again` 3번 | 타울은 앉은 채로 숨을 몇 번 고르더니, 도끼를 짚고 일어섭니다. 「[drop]나는 말했다.[/drop]」 무거운 발소리가 당신 곁을 지나 [b]배수로 쪽[/b] 어둠으로 멀어집니다. 바닥을 보니 개켜 둔 두건도 없습니다. 가지고 간 모양입니다. | — |
| [ended](../04_Dialogue_Database/lg_taul.md#node-ended) | `want` 1번; `wild_warn` 3번; `again` 2번 | 타울은 조금도 떨지 않습니다. 오히려 당신 손이 떨리자, 도끼를 바로 쥐도록 한 번 고쳐 잡아 줍니다. 일은 금방 끝나고, 방은 아까보다 넓어 보입니다. 벽을 더듬어 보니 이름 서른한 개가 새겨져 있습니다. 비워 두었을 서른두 번째 자리에는 방금 판 듯한 글자가 있습니다. [slow]'타울.'[/slow] | — |
| [left](../04_Dialogue_Database/lg_taul.md#node-left) | `why` 5번; `want` 4번; `wild_warn` 2번 | 「그래. 그게 제일 힘든 거다.」 타울이 창살에서 뽑아낸 철사를 당신에게 내밉니다. 끝이 [b]아홉째 자물쇠[/b]에 맞게 굽어 있습니다. 「심심해서 만들었다. 가져가라. 문은 닫고.」 | — |
| [again](../04_Dialogue_Database/lg_taul.md#node-again) | 시작 | 타울은 아까 그 자리에 그 자세 그대로 무릎을 꿇고 있습니다. 「마음이 바뀌었나.」 | `ended`, `oath`, `wild` |

### 대화 lg_taul_oath

전체 분기: [lg_taul_oath](../04_Dialogue_Database/lg_taul_oath.md) · 기획 메모: 배수로의 타울(맹세).

- 언제: 빛 없는 옥의 형리 타울에게 말 걸기(칸 54,15) — `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_taul_oath.md#node-greet) | 시작 | 타울이 도낏자루로 바닥을 드르륵 긁어 금을 하나 긋습니다. 「[drop]여기까지.[/drop] 이 금을 넘는 건 등불이든 사람이든 내가 맡는다.」 | — |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「타울 — 두건을 벗는다」 | 얼굴 보고 하는 건 오랜만이군. | `data/monsters/lg_taul.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 명령이 멈춘 뒤에도 도끼를 갈았다.

`data/content/name_lines.json:34`

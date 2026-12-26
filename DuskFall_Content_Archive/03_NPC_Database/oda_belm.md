# 촌장 오다 벨름 (oda_belm)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 촌장 오다 벨름 |
| 영어 이름 | Oda Belm, the Elder |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `stilts` — 공동체 물말뚝 마을 |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm)이(가) 켜진다. |
| 관련 퀘스트 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md)(퀘스트 단계 heard, 퀘스트 시작); [건져 올린 몫](../05_Quest_Database/sq_salvage.md)(퀘스트 시작); [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md)(퀘스트 단계 confessed (완료), 퀘스트 단계 covered (완료), 퀘스트 단계 dead_oda (실패), 퀘스트 단계 exposed (완료), 퀘스트 단계 hands, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 역사**: 올루네의 저녁 종을 부어 온 종장이 마을. 15년 전 모든 저녁 종이 한꺼번에 울린 날 구덩이의 큰 종이 멈추지 않았고, 소리가 닿은 이들이 하나씩 굳기 시작했다. 촌장 오다의 말로 종장이 하겐이 수문을 닫아 마을째 물에 묻었다. 쉰둘이 못 나왔다. 오다는 15년 동안 "도둑이 수문을 망가뜨렸다"고 말해 왔다. `docs/content_expansion/DESIGN.md:28`
- · 1 · 물 밑의 종 `sq_bell_below` · 종골 · 탐험·퍼즐·보스 · 밤마다 물 밑에서 울리는 종 · 물가의 젖은 시체 · 촌장 · 종을 깨뜨림 / 바로 세워 장례를 치름 / 인양꾼에게 팖 · 마을의 두 상태, 3막 종소리 · 종추 망치 / 저녁 종 목걸이 / 금과 상점 · `docs/content_expansion/DESIGN.md:66`
- · 2 · 수문을 닫은 손 `sq_who_closed` · 종골 · 조사·추리 · 수문 장부 · 하겐의 편지 · 레나가 본 등불 · 밝힘 / 덮음 / 스스로 말하게 함 · 촌장이 떠나거나 남음 · 종장이의 앞치마 · `docs/content_expansion/DESIGN.md:67`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 말뚝마을 | 31,19 | `oda` | 중립 | 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`) | [db_oda](../04_Dialogue_Database/db_oda.md) | `data/maps/drowned_bells.json:29` |

겉모습: 인형 설정 `{"accent": "#7a8a86", "hair": "#c8c0b0", "hair_style": "hair_bun", "outfit_parts": ["shawl"], "skin": "#c8a080", "tunic": "#4a5a5e"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm) | [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 dead_oda (실패)<br>이름의 책 `oda_belm` — 이름의 책에 적힘 |
| [`spared_oda_belm`](../10_World_State_and_Flags/flags_stuv.md#spared_oda_belm) | 이름의 책 `oda_belm` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 db_oda

전체 분기: [db_oda](../04_Dialogue_Database/db_oda.md) · 기획 메모: 종골 촌장. 수문을 닫은 사람 — 셋 중 하나(자백·폭로·덮음). 표정이 아니라 손으로 드러난다.

- 언제: 종골의 촌장 오다 벨름에게 말 걸기(칸 31,19) — 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `db_hagen_done`이면 → `quiet`
- 말머리: `db_met_oda`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/db_oda.md#node-greet) | 시작 | 「손님이군요. 종소리 때문이겠죠. 십오 년 전 도둑이 수문을 망가뜨려 아랫마을이 잠겼습니다. 쉰둘을 잃었습니다.」 그런데 이 말, 벽에 붙은 공고문과 토씨까지 똑같습니다. 「[tired]…[whisper]요즘은 그 사람들이 걸어 나와요.[/whisper][/tired]」 | `ask`, `bye`, `hands`, `thief`, `tl_hero`, `truth` |
| [again](../04_Dialogue_Database/db_oda.md#node-again) | 시작 | 오다가 물을 바라보고 서 있습니다. 당신이 온 것을 알면서도 돌아보지 않습니다. 「[tired]아직 울려요.[/tired]」 | `ask`, `bye`, `thief`, `truth` |
| [ask](../04_Dialogue_Database/db_oda.md#node-ask) | `greet` 1번; `again` 3번; `thief` 1번 | 「둑마루에 감개가 있는데 [b]손잡이[/b]가 없어요. 인양꾼들이 훔쳐 갔죠. 남쪽 물가의 라스코 둔. 물을 빼면 아랫마을이 나오고, 종은 그 밑 구덩이에 있어요. 하겐이 부은 종이에요.」 그 이름을 말하고 나서 오다는 잠깐 말을 잇지 못합니다. 「하겐을 보거든… [fade]아니, 됐어요.[/fade]」 | `bye` |
| [thief](../04_Dialogue_Database/db_oda.md#node-thief) | `greet` 2번; `greet` 3번 실패; `again` 1번; `hands` 1번 | 오다가 두 손을 소매에 넣습니다. 「바엘 둔. 물가에서 고철을 줍던 사내였습니다. 마을에서 내쫓았습니다. 겨울을 못 넘겼다고 들었습니다.」 말에 막히는 데가 없습니다. 숨 쉬는 자리까지 정해져 있는 걸 보면, 분명 여러 번 외운 말일 겁니다. | `ask`, `bye` |
| [hands](../04_Dialogue_Database/db_oda.md#node-hands) | `greet` 3번 성공; `tl_hero` 1번 | 말하는 동안 오다의 오른손이 [b]허공[/b]을 쥡니다. 반 바퀴 돌리고, 놓았다가, 다시 쥡니다. 가만히 보니 수문 이야기가 나올 때마다 그럽니다. 오다는 물만 보고 있어서, 제 손이 그러는 줄도 모르는 것 같습니다. | `thief` |
| [truth](../04_Dialogue_Database/db_oda.md#node-truth) | `greet` 4번; `again` 2번; `quiet` 1번 | 읽을 것은 한 줄뿐인데, 오다의 눈이 종이를 떠나지 않습니다. 종이를 쥔 손이 떨립니다. 「[sad]…종소리가 둑까지 왔어요. 계단에 선 아이들이 느려졌고요. 하겐이 못 멈추면 다음은 여기 백서른 명이었어요. 물이 닿으면 멎을 줄 알았어요. [slow]멎더군요.[/slow] [tremble]쉰둘이 아직 아래 있는데.[/tremble][/sad]」 | `bye`, `confess`, `cover`, `expose`, `refuse` |
| [confess](../04_Dialogue_Database/db_oda.md#node-confess) | `truth` 1번 성공 | 오다가 벽의 공고문을 떼어, 뒤집어 놓고 씁니다. '바엘 둔은 아무것도 훔치지 않았다.' '수문은 내가 닫았다.' 등 뒤에서 누군가의 울음이 터집니다. 마을 사람: 「네 손을 잡고 울었어! [shout]시발, 해마다 그 손을 잡고![/shout]」 돌 하나가 벽을 치고, 다음 돌은 오다의 이마를 칩니다. 오다는 피를 닦지 않습니다. 누가 주저앉아 악을 쓰는데, 이번에는 수가 아니라 [b]이름[/b]을 부릅니다. 또 다른 누가 등불을 들고 와서, 오다가 쓴 글씨를 비춰 줍니다. | — |
| [refuse](../04_Dialogue_Database/db_oda.md#node-refuse) | `truth` 1번 실패 | 오다가 고개를 젓습니다. 「내 입으로요. 그럼 저 백서른 명은 십오 년 동안 뭘 믿고 산 게 돼요? …말할 거면 당신들이 해요. [tremble]나는 저 얼굴들을 보고는 못 해요.[/tremble]」 | `bye`, `cover`, `expose` |
| [expose](../04_Dialogue_Database/db_oda.md#node-expose) | `truth` 2번; `refuse` 1번 | 사람들이 물가에 모입니다. 장부 한 줄을 다 읽는 데는 숨 한 번이면 충분합니다. 신발 한 짝이 날아옵니다. 마을 사람: 「네가 닫았어? 네가? [shout]대답을 해, 이 개자식아![/shout]」 오다는 변명하지 않습니다. 집에 들어가 등불을 끄고, 작은 보퉁이 하나만 들고 나옵니다. 사람들이 갈라져 길을 내주지만, 울음소리는 큰길까지 오다를 따라갑니다. | — |
| [cover](../04_Dialogue_Database/db_oda.md#node-cover) | `truth` 3번; `refuse` 2번 | 「…고맙다고는 안 할게요.」 오다가 신발장에서 장화 한 켤레와 돈주머니를 꺼내 당신 앞에 놓습니다. 「[sad]둑지기가 신던 거예요. …[slow]내가 신던 거요.[/slow][/sad]」 그날 밤에도 마을 사람들은 여느 때처럼 쉰둘을 셉니다. | — |
| [quiet](../04_Dialogue_Database/db_oda.md#node-quiet) | 시작 | 종이 멎은 뒤로 오다는 둑에 올라가지 않습니다. 이제는 그럴 일이 없어진 모양입니다. 「[tired]조용하네요. 종이 울 때는 [slow]그 소리만 들으면 됐는데.[/slow][/tired]」 | `truth` |
| [bye](../04_Dialogue_Database/db_oda.md#node-bye) | `greet` 5번; `again` 4번; `ask` 1번; `thief` 2번; `truth` 4번; `refuse` 3번 | 오다는 다시 물 쪽으로 돌아섭니다. 소리는 나지 않지만 입술이 움직입니다. 수를 세고 있는 것 같습니다. | 끝 |
| [tl_hero](../04_Dialogue_Database/db_oda.md#node-tl_hero) | `greet` 6번 | 당신의 말에 오다의 손이 멎습니다. 「[sad]…네. 해마다 그날이면 문 앞에 빵을 두고 가요. 덕분에 살았다고. [tremble]한 번도 못 먹었어요.[/tremble] 새들이 먹었지.[/sad]」 | `hands` |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_drowned_bells_11` | `db_hagen_done` · 종골 | 촌장 오다 벨름: 조용하구나.<br>그물 깁는 사람: 그러게요. 잠이 안 와요. |

## 이름의 책에 적히는 줄(죽으면)

> 쉰둘을 세었다. 이제 쉰셋이다.

`data/content/name_lines.json:45`

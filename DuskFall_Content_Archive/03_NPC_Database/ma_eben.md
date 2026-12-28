# 기록관 에벤 (ma_eben)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 기록관 에벤 |
| 영어 이름 | Eben the Chronicler |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ma_book` |
| 맵 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ma_eben`](../10_World_State_and_Flags/flags_def.md#dead_ma_eben)이(가) 켜진다. |
| 관련 퀘스트 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md)(퀘스트 단계 left (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 met, 퀘스트 단계 wrote (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 왕이 이긴 싸움들 | 27,33 | `ma_eben` | 중립 | (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`) | [ma_eben](../04_Dialogue_Database/ma_eben.md) | `data/maps/memory_arena.json:155` |

겉모습: 인형 설정 `{"accent": "#7a6a4a", "accent2": "#3a342c", "beard": "beard_long", "body_type": "body_m", "hair": "#b8b0a0", "hair_style": "hair_short", "outfit_parts": ["scarf"], "skin": "#d0b8a0", "tunic": "#4a4238", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ma_eben`](../10_World_State_and_Flags/flags_def.md#dead_ma_eben) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 lost (실패) |

## 상황별 대사 전문

### 대화 ma_eben

전체 분기: [ma_eben](../04_Dialogue_Database/ma_eben.md) · 기획 메모: 기억의 투기장 — 책 『왕이 이긴 싸움들』을 쓴 기록관. 글로 남아 있다. 싸울 장을 읽어 주고, 이기면 책에 안 쓴 사람의 이름을 들려준다.

- 언제: 기억의 투기장의 기록관 에벤에게 말 걸기(칸 27,33) — (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ma_left_blank`이면 → `writing`
- 말머리: `ma_eben_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ma_eben.md#node-greet) | 시작 | 노인이 모래 위에 앉아 책을 읽고 있습니다. 당신을 보더니 책장과 당신을 번갈아 봅니다. 「이상하네. [surprise]자네는 여기 안 나오는데.[/surprise]」 | `leave`, `where`, `who` |
| [who](../04_Dialogue_Database/ma_eben.md#node-who) | `greet` 2번 | 「에벤. 이 책을 썼어. 정확히는, [slow]이 책을 쓴 사람을 내가 썼지.[/slow]」 노인이 제 손등을 봅니다. 가까이 보면 주름이 전부 글자입니다. 「진짜는 죽었을 거야. 책은 [drop]안 알려 줘.[/drop]」 | `real`, `where` |
| [real](../04_Dialogue_Database/ma_eben.md#node-real) | `who` 2번 | 「그 말은 책에 [smile]없는 말[/smile]이군.」 에벤이 여백에 뭔가를 적습니다. | `where` |
| [where](../04_Dialogue_Database/ma_eben.md#node-where) | `greet` 1번; `who` 1번; `real` 1번 | 「『왕이 이긴 싸움들』. 여덟 장. 왕이 젊을 때 이긴 것들이야.」 에벤이 책장을 손가락으로 훑습니다. 「읽어 주면 나와. 진짜로. 물리면 아프고, 죽으면 죽어. 이기면 [b]내가 안 적은 것[/b]을 말해 주지.」 | `last`, `leave`, `pick`, `true_balor`, `true_black`, `true_blue`, `true_fire`, `true_green`, `true_pit`, `true_red`, `true_white` |
| [again](../04_Dialogue_Database/ma_eben.md#node-again) | 시작 | 「책갈피는 [slow]그대로야.[/slow]」 에벤이 옆의 모래를 툭툭 텁니다. | `last`, `leave`, `pick`, `true_balor`, `true_black`, `true_blue`, `true_fire`, `true_green`, `true_pit`, `true_red`, `true_white` |
| [pick](../04_Dialogue_Database/ma_eben.md#node-pick) | `where` 10번; `again` 10번; `again2` 10번 | 「무슨 장을 읽어 줄까? 숨은 골랐고?」 이 책 속에서는 하루가 가지 않습니다. 쉬었다 와도 책은 기다립니다. | `leave`, `read_balor`, `read_black`, `read_blue`, `read_fire`, `read_green`, `read_pit`, `read_red`, `read_white` |
| [read_fire](../04_Dialogue_Database/ma_eben.md#node-read_fire) | `pick` 1번 | 에벤이 책장을 넘깁니다. 「'왕은 두 거인 앞에서 한 발도 물러서지 않았다.'」 글자가 모래판으로 [shake]쏟아지고,[/shake] 쏟아진 글자가 [red]무릎부터[/red] 일어섭니다. 둘입니다. | 끝 |
| [read_white](../04_Dialogue_Database/ma_eben.md#node-read_white) | `pick` 2번 | 「'그해 겨울은 스스로 걸어서 왔다.'」 에벤의 입김이 하얗게 번집니다. 모래 위에 얼음이 앉습니다. | 끝 |
| [read_black](../04_Dialogue_Database/ma_eben.md#node-read_black) | `pick` 3번 | 「'늪은 어머니라고 불렸다. 아무도 돌려보내지 않았으므로.'」 발밑이 꺼지고, 검은 물이 차오릅니다. | 끝 |
| [read_green](../04_Dialogue_Database/ma_eben.md#node-read_green) | `pick` 4번 | 「'숲이 왕에게 말했다. 네 친구들은 벌써 돌아갔다고.'」 풀 냄새가 납니다. 이 모래판에는 [whisper]풀이 없는데도요.[/whisper] | 끝 |
| [read_blue](../04_Dialogue_Database/ma_eben.md#node-read_blue) | `pick` 5번 | 「'왕은 천둥이 사막에서 온다는 것을 그날 알았다.'」 팔의 털이 일어섭니다. | 끝 |
| [read_red](../04_Dialogue_Database/ma_eben.md#node-read_red) | `pick` 6번 | 에벤이 읽기 전에 소매를 걷습니다. 「이 장은 [slow]읽을 때마다 데어.[/slow] '성은 사흘을 탔고, 용은 그 안에서 잤다.'」 모래판 군데군데 [red]불이 붙습니다.[/red] | 끝 |
| [read_balor](../04_Dialogue_Database/ma_eben.md#node-read_balor) | `pick` 7번 | 에벤이 목소리를 낮춥니다. 「'그것은 문을 연 사람의 이름으로 자기를 불렀다.'」 책의 가장자리가 [red]까맣게 말립니다.[/red] | 끝 |
| [read_pit](../04_Dialogue_Database/ma_eben.md#node-read_pit) | `pick` 8번 | 「이 장은 짧아.」 에벤이 침을 삼킵니다. 「'왕이 서명하지 않자, [slow]그것이 일어섰다.[/slow]'」 | 끝 |
| [true_fire](../04_Dialogue_Database/ma_eben.md#node-true_fire) | `where` 2번; `again` 2번; `again2` 2번 | 「책에는 왕이 형제를 베었다고 썼지.」 에벤이 모래를 봅니다. 「벤 건 문지기 [gold]하딘[/gold]이야. 왕은 넘어져 있었어. 하딘이 그 앞에 섰고, [drop]한 발도 물러서지 않았지.[/drop]」 | `again2`, `why` |
| [true_white](../04_Dialogue_Database/ma_eben.md#node-true_white) | `where` 3번; `again` 3번; `again2` 3번 | 「용은 배가 고팠을 뿐이야. 마을은 그걸 알고 양을 내놓고 있었고.」 에벤이 손을 비빕니다. 「양치기 [gold]메르[/gold]가 말렸는데, 왕은 젊었어. 메르는 그날 [drop]양을 데리러 갔다가[/drop] 안 왔지.」 | `again2`, `why` |
| [true_black](../04_Dialogue_Database/ma_eben.md#node-true_black) | `where` 4번; `again` 4번; `again2` 4번 | 「그 늪에서 셋이 빠졌는데 왕은 둘을 건졌어.」 에벤이 손가락을 하나 접습니다. 「책에는 '둘을 구했다'고 썼지. 왕이 읽고 고쳐 달랬어. [slow]'셋째의 이름을 써라.'[/slow] [gold]오나[/gold]야. 열아홉.」 | `again2`, `why` |
| [true_green](../04_Dialogue_Database/ma_eben.md#node-true_green) | `where` 5번; `again` 5번; `again2` 5번 | 「용이 한 말은 거짓말이 아니었어.」 에벤이 그 장을 오래 봅니다. 「친구들은 정말로 돌아갔거든. 무서워서. 끝까지 남은 건 마부 [gold]티엘[/gold] 하나였고, [drop]티엘만 죽었지.[/drop] 왕은 그 뒤로 친구 이야기를 안 해.」 | `again2`, `why` |
| [true_blue](../04_Dialogue_Database/ma_eben.md#node-true_blue) | `where` 6번; `again` 6번; `again2` 6번 | 「이긴 날 왕이 잔치를 열었어. 자리가 하나 비었는데 아무도 말을 안 했지. 왕이 물었어. [slow]'저기 누구 자리냐.'[/slow]」 에벤이 웃지 않습니다. 「[gold]로웰.[/gold] 이름을 그때 처음 들었다더군. 그해부터 왕이 이름을 읽기 시작했어.」 | `again2`, `why` |
| [true_red](../04_Dialogue_Database/ma_eben.md#node-true_red) | `where` 7번; `again` 7번; `again2` 7번 | 「성에 [gold]리세아[/gold]가 있었어.」 에벤이 덴 손을 쥡니다. 「왕비가 되기 전에. 왕이 불 속으로 들어가서 업고 나왔지. 이 책에서 [smile]아무도 안 죽은 장은 여기뿐이야.[/smile] 왕이 제일 좋아했어. [slow]나중에는 못 읽게 했고.[/slow]」 | `again2`, `why` |
| [true_balor](../04_Dialogue_Database/ma_eben.md#node-true_balor) | `where` 8번; `again` 8번; `again2` 8번 | 「문을 연 건 왕의 스승이었어. 그 사람은 [slow]죽은 아이를 한 번 더 보고 싶어 했지.[/slow]」 에벤이 까맣게 말린 종이를 폅니다. 「왕이 스승을 벴어. 책에는 악마를 벴다고 썼고. 둘 다 [drop]맞는 말이야.[/drop]」 | `again2`, `why` |
| [true_pit](../04_Dialogue_Database/ma_eben.md#node-true_pit) | `where` 9번; `again` 9번; `again2` 9번 | 「계약은 이거였어. '더는 아무도 죽지 않게 해 주마.'」 에벤이 책을 무릎에 내려놓습니다. 「그때 왕은 [b]안 된다고 했어.[/b] 끝이 없으면 이긴 것도 없다고. [slow]내가 받아 적었지. 내 손으로.[/slow]」 | `again2`, `why` |
| [why](../04_Dialogue_Database/ma_eben.md#node-why) | `true_fire` 2번; `true_white` 2번; `true_black` 2번; `true_green` 2번; `true_blue` 2번; `true_red` 2번 | 「왕이 이긴 싸움을 쓰라고 했으니까.」 에벤은 한참 뒤에 덧붙입니다. 「이긴 싸움마다 [slow]이름이 하나씩 있었어.[/slow] 그 이름들은 왕이 따로 적었지. 그 책은 자네도 봤을 거야. 위층에 있어.」 | `again2` |
| [again2](../04_Dialogue_Database/ma_eben.md#node-again2) | `true_fire` 1번; `true_white` 1번; `true_black` 1번; `true_green` 1번; `true_blue` 1번; `true_red` 1번 | 에벤은 다음 장에 손가락을 끼웁니다. 책 사이에 끼어 있던 [gold]금화[/gold]가 모래로 떨어집니다. 「상금이야. 왕이 [smile]인색하진 않았거든.[/smile]」 | `last`, `leave`, `pick`, `true_balor`, `true_black`, `true_blue`, `true_fire`, `true_green`, `true_pit`, `true_red`, `true_white` |
| [last](../04_Dialogue_Database/ma_eben.md#node-last) | `where` 1번; `again` 1번; `again2` 1번 | 마지막 장은 비어 있습니다. 「여기는 [slow]진 싸움[/slow]이 들어갈 자리야.」 에벤이 펜을 당신에게 내밉니다. 「왕은 저녁한테 졌어. 매일. 누구나 그렇듯이. 그런데 그걸 [drop]못 견뎠지.[/drop] 나는 차마 못 썼고.」 | `blank`, `leave`, `wrote` |
| [wrote](../04_Dialogue_Database/ma_eben.md#node-wrote) | `last` 1번 | 글씨가 마르자 투기장에 처음으로 그늘이 집니다. 관중석이 한 줄씩 비어 갑니다. 에벤이 하늘을 봅니다. 「[tired]이제 덮을 수 있겠군.[/tired]」 그의 손등에서 글자가 하나씩, [fade]편안하게 지워집니다.[/fade] | 끝 |
| [blank](../04_Dialogue_Database/ma_eben.md#node-blank) | `last` 2번 | 「안 끝난 책이라.」 에벤이 빈 장을 쓰다듬습니다. 「기록관한테는 [grin]최악의 말[/grin]인데, 등장인물한테는 [slow]나쁘지 않네.[/slow]」 그가 펜촉을 닦습니다. 「그럼 자네 이야기를 해 봐. 처음부터.」 | 끝 |
| [writing](../04_Dialogue_Database/ma_eben.md#node-writing) | 시작 | 「'그리고 그들은 용 앞에서 [slow]잠깐 도망칠까 생각했다.'[/slow] 이렇게 쓰면 되나?」 에벤이 [smile]즐겁게[/smile] 묻습니다. | 끝 |
| [leave](../04_Dialogue_Database/ma_eben.md#node-leave) | `greet` 3번; `where` 11번; `again` 11번; `pick` 9번; `again2` 11번; `last` 3번 | 에벤은 책으로 눈을 돌립니다. 입술이 소리 없이 움직입니다. | 끝 |

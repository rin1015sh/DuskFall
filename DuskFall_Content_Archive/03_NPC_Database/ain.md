# 항해사 아인 (ain)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 항해사 아인 |
| 영어 이름 | Ain the Navigator |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 항해사](../05_Quest_Database/sq_navigator.md)(퀘스트 단계 ashore (완료), 퀘스트 단계 dead_ain (실패), 퀘스트 단계 iren, 퀘스트 단계 isern (완료), 퀘스트 단계 line (완료), 퀘스트 단계 word) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 돌아오는 사람**: 항해사 **아인** — 3막 옥상 전투 앞에서 별빛 닻줄로 돕는다(살렸을 때). `docs/content_expansion/DESIGN.md:54`
- · 13 · 마지막 항해사 `sq_navigator` · 별배 · 도덕적 선택 · 반쯤 굳은 아인 · 신호를 보냄 / 끔 / 이세른에게 줌 · 3막 별빛 닻줄 · 항해사의 외투 / 별심장 조각 · `docs/content_expansion/DESIGN.md:78`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 기운 갑판 > 기운 갑판 | 169,33 | `ain` | 중립 | `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`) | [sw_ain](../04_Dialogue_Database/sw_ain.md) | `data/maps/starwreck.json:83` |
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 벼랑 야영지 | 37,41 | `ain_camp` | 중립 | `sw_ain_ashore` 그리고 꺼짐(`dead_ain`) | [sw_ain_camp](../04_Dialogue_Database/sw_ain_camp.md) | `data/maps/starwreck.json:107` |

겉모습: 인형 설정 `{"accent": "#8aa8d8", "accent2": "#c8c0e0", "armor": "sunwarmed_robe", "body_type": "body_f", "hair": "#e8e0f0", "hair_style": "hair_long", "outfit_parts": ["cape_collar", "sash", "coat"], "skin": "#9ab0a8", "tunic": "#2e3a5e", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain) | [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 dead_ain (실패)<br>이름의 책 `ain` — 이름의 책에 적힘 |
| [`spared_ain`](../10_World_State_and_Flags/flags_stuv.md#spared_ain) | 이름의 책 `ain` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 sw_ain

전체 분기: [sw_ain](../04_Dialogue_Database/sw_ain.md) · 기획 메모: 되풀이가 풀린 뒤 깨어난 항해사. 신호·내려오기·이세른.

- 언제: 별배 무덤의 항해사 아인에게 말 걸기(칸 169,33) — `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `sw_line_lit`이면 → `hold`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sw_ain.md#node-greet) | 시작 | 키를 잡고 있던 사람이 천천히 손가락을 폅니다. 스무 해 동안 한 번도 펴지 못한 손가락입니다. 「[surprise]…[slow]돌렸나요.[/slow] 마을 쪽이었어요. [tremble]돌렸는데.[/tremble][/surprise]」 | `safe`, `years` |
| [safe](../04_Dialogue_Database/sw_ain.md#node-safe) | `greet` 1번 | 아인이 웃으며 갑판을 돌아봅니다. 갑판에는 아무도 없습니다. 웃음이 천천히 얼굴에서 내려옵니다. 「[surprise]…[tremble]다들 어디 있죠?[/tremble][/surprise]」 | `crew` |
| [years](../04_Dialogue_Database/sw_ain.md#node-years) | `greet` 2번 | 아인은 그 말을 별자리 이름이라도 되는 것처럼 되풀이합니다. 「[slow]스무 해.[/slow] 그럼 베크도, 리사도, 이렌도. 다 스무 살을 더 먹었겠네요. [fade]아니면….[/fade]」 | `crew`, `tl_chart` |
| [crew](../04_Dialogue_Database/sw_ain.md#node-crew) | `safe` 1번; `years` 1번; `years` 2번; `tl_chart` 1번 | 아인은 말없이 키에 이마를 댑니다. 얼마나 세게 눌렀는지, 고개를 들었을 때는 이마에 자국이 나 있습니다. 「…우리는 하늘이 비틀려서 온 거예요. [gold]누가 해를 잡아당기고 있었어요.[/gold] 막으려고 왔는데, 별판이 해가 움직인다고 믿었죠. 해는 지금 어떤가요?」 | `choice`, `iren` |
| [iren](../04_Dialogue_Database/sw_ain.md#node-iren) | `crew` 2번 | 아인이 손을 뻗어 이렌의 얼굴을 만집니다. 「[smile]늙었네. 하사.[/smile]」 이렌은 소리 없이 웃습니다. 이렌: 「[smile]대위였어. 마지막엔.[/smile]」 「[smile]거짓말.[/smile]」 이렌: 「[smile][whisper]응. 거짓말이야.[/whisper][/smile]」 차갑던 그 손이 따뜻해질 때까지, 이렌은 얼굴을 떼지 않습니다. | `choice` |
| [choice](../04_Dialogue_Database/sw_ain.md#node-choice) | `crew` 1번; `iren` 1번; `word` 1번 | 아인이 자기 두 손을 내려다봅니다. 「심장은 한 번 더 쓸 수 있어요. 별계에 [gold]줄[/gold]을 던질 수 있죠. 그 줄은 비틀린 하늘을 반대쪽에서 당겨요. 해를 쥔 손이 힘을 잃을 거예요. 대신 누가 키를 잡고 있어야 해요. 끝날 때까지. [slow]저는 잡는 건 잘해요.[/slow]」 | `ashore`, `isern`, `signal`, `word` |
| [word](../04_Dialogue_Database/sw_ain.md#node-word) | `choice` 4번 | 「아, 그 애. 암호가 있어요. [gold]'하늘이 부르면, 우리가 간다.'[/gold] 배 이름이 '대답하는 이'거든요. 상냥하게 말해 주세요. 스무 해를 혼자 서 있었으니까.」 | `choice` |
| [signal](../04_Dialogue_Database/sw_ain.md#node-signal) | `choice` 1번 | 아인이 키를 돌리자 배 밑에서 심장이 한 번 [b]쿵[/b] 하고 뜁니다. 빛 한 가닥이 하늘로 올라가더니, 멈춘 해 옆을 지나 보이지 않는 곳까지 뻗어 갑니다. 키를 쥔 손등에 힘줄이 섭니다. 「[drop]걸렸어요.[/drop] 가세요. 저는 여기 있을게요.」 그러면서 당신에게 외투를 벗어 던져 줍니다. 「[smile]키를 잡을 땐 거추장스러워서요.[/smile]」 | — |
| [ashore](../04_Dialogue_Database/sw_ain.md#node-ashore) | `choice` 2번 | 아인은 혼자서는 키에서 손을 떼지 못합니다. 당신이 손가락을 하나씩 떼어 주어야 합니다. 열 번째 손가락이 떨어지자 [fade]빛이 꺼지고,[/fade] 배는 그냥 부서진 배가 됩니다. 아인이 빈손을 들여다봅니다. 「[sad]…[whisper]가볍네요.[/whisper][/sad]」 | — |
| [isern](../04_Dialogue_Database/sw_ain.md#node-isern) | `choice` 3번 | 아인이 이세른의 얼굴을 살핍니다. 「그쪽 식에도 사람이 죽었군요.」 이세른: 「일곱. 정확히는, [slow]아직 일곱.[/slow]」 아인은 별판에서 얇은 결정판을 뽑아 이세른에게 건넵니다. 「그럼 이번에는 해가 안 움직인다고 놓고 푸세요.」 결정판이 빠진 배에서 [fade]빛이 천천히 꺼집니다.[/fade] | — |
| [hold](../04_Dialogue_Database/sw_ain.md#node-hold) | 시작 | 아인은 뒤를 돌아보지 않습니다. 두 손 사이에서 빛 한 가닥이 팽팽하게 떨리고 있습니다. 「[tired]아직 잡고 있어요. 얼른 다녀오세요. [tremble]팔이 저리네요.[/tremble][/tired]」 | — |
| [tl_chart](../04_Dialogue_Database/sw_ain.md#node-tl_chart) | `years` 3번 | 아인이 손끝으로 별판의 눈금을 한 칸씩 더듬어 갑니다. 끝까지 다 짚고 나서야 굳어 있던 어깨가 내려갑니다. 「[sad]…[slow]맞았다고요.[/slow] [tremble]나는 내가 틀려서 다들 죽은 줄 알았어요.[/tremble][/sad]」 | `crew` |

### 대화 sw_ain_camp

전체 분기: [sw_ain_camp](../04_Dialogue_Database/sw_ain_camp.md) · 기획 메모: 내려온 아인. 이렌의 쪽지 → 외투.

- 언제: 별배 무덤의 항해사 아인에게 말 걸기(칸 37,41) — `sw_ain_ashore` 그리고 꺼짐(`dead_ain`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sw_ain_camp.md#node-greet) | 시작 | 아인이 불가에 앉아 두 손으로 그릇을 감싸고 있습니다. 옆에서 유그가 뭐라고 투덜거리면서도 한 국자를 더 퍼 줍니다. 「여기 하늘은 안 움직이네요. 항해사한테는 쉬운 하늘이에요. 재미는 없고요.」 | `note`, `where` |
| [where](../04_Dialogue_Database/sw_ain_camp.md#node-where) | `greet` 1번 | 아인의 손이 습관처럼 나침반이 있던 자리를 더듬습니다. 「북쪽 굴에요. 돌무더기에 이름을 새로 새겨야 해요. 피오 자리가 비었거든요. 그다음은 [gold]해가 지면[/gold] 정할래요. 밤하늘을 보고 정하는 게 버릇이라.」 | — |
| [note](../04_Dialogue_Database/sw_ain_camp.md#node-note) | `greet` 2번 | 아인은 쪽지를 두 번 읽고 접었다가, 도로 펴서 한 번 더 읽습니다. 「[smile][whisper]글씨는 여전히 못 쓰네.[/whisper][/smile]」 그러고는 외투를 벗어 당신의 어깨에 걸쳐 줍니다. 「심부름 값이에요. 저는 이제 불이 있으니까요.」 | — |

## 이름의 책에 적히는 줄(죽으면)

> 별을 셀 줄 알았다. 우리가 몇 번째인지는 세지 않았다.

`data/content/name_lines.json:5`

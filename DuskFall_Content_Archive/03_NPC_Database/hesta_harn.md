# 헤스타 하른 (hesta_harn)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 헤스타 하른 |
| 영어 이름 | Hesta Harn |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `eaves` — 공동체 처마 밑 |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_hesta_harn`](../10_World_State_and_Flags/flags_def.md#dead_hesta_harn)이(가) 켜진다. |
| 관련 퀘스트 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md)(퀘스트 단계 dead_hesta (실패), 퀘스트 단계 lied (완료), 퀘스트 단계 reunited (완료), 퀘스트 단계 told_truth (완료), 퀘스트 단계 yol, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 헤스타·다리야·유스·시에나·유니(해요체 젊은이) · 헤스타 = 화가 나 있음, 다리야 = 갚을 목록, 유스 = 느려서 단어가 빠짐, 시에나 = 노래 박자, 유니 = 배운 말 흉내 · `docs/story/VOICE_GUIDE.md:351`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 순례자 처마 | 45,66 | `hesta` | 중립 | 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`) | [nh_hesta](../04_Dialogue_Database/nh_hesta.md) | `data/maps/noonhold.json:26` |

겉모습: 인형 설정 `{"accent": "#a8864a", "hair": "#4a3020", "hair_style": "hair_bun", "outfit_parts": ["scarf"], "skin": "#c09070", "tunic": "#6a5a48"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_hesta_harn`](../10_World_State_and_Flags/flags_def.md#dead_hesta_harn) | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 dead_hesta (실패)<br>이름의 책 `hesta_harn` — 이름의 책에 적힘 |
| [`spared_hesta_harn`](../10_World_State_and_Flags/flags_stuv.md#spared_hesta_harn) | 이름의 책 `hesta_harn` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 nh_hesta

전체 분기: [nh_hesta](../04_Dialogue_Database/nh_hesta.md) · 기획 메모: 순례 수사의 의뢰인. 욜이 돌아오거나, 타 버린 사실을 말하거나 속인다.

- 언제: 한낮 수도원의 헤스타 하른에게 말 걸기(칸 45,66) — 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nh_hesta_reunited`이면 → `after`
- 말머리: `nh_hesta_truth`이면 → `after_truth`
- 말머리: `nh_yol_free`이면 → `home`
- 말머리: `nh_yol_burned`이면 → `ash`
- 말머리: `nh_hesta_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_hesta.md#node-greet) | 시작 | 젊은 여자가 샌들을 깁고 있습니다. 한 켤레는 다 됐고, 다른 한 켤레에는 아직 끈이 없습니다. 「올라가요? 그럼 사람 하나만 찾아 줘요. [b]욜 하른.[/b] 엿새 전에 올라갔어요. 손등에 그 해가 있는데, 정오에 태우면 없어진대서. [shake]태우면요.[/shake] 그걸 또 믿고.」 바늘이 가죽을 푹 뚫습니다. 아무래도 가죽에 화풀이를 하는 것 같습니다. | `bye`, `down`, `mark`, `tl_strap` |
| [down](../04_Dialogue_Database/nh_hesta.md#node-down) | `greet` 1번; `tl_strap` 1번 | 헤스타의 바늘이 멎습니다. 「노나 할머니는 다들 산 너머로 내려간대요. 나은 사람은 좋은 데로 간다고. 좋은 데 가는데 신발은 왜 두고 가요? [shake]말이 돼요, 그게?[/shake]」 | `bye` |
| [mark](../04_Dialogue_Database/nh_hesta.md#node-mark) | `greet` 2번 | 헤스타가 당신의 손을 덥석 잡고 엄지로 표식을 문질러 봅니다. 물론 지워지지 않습니다. 「[sad]욜은 밤마다 이걸 씻었어요. 피가 나도록요. 나는 있어도 된다고, 입이 닳게 말했어요. 자기가 안 된대요. [shake]누구 맘대로.[/shake][/sad]」 | `bye` |
| [again](../04_Dialogue_Database/nh_hesta.md#node-again) | 시작 | 끈 없는 샌들은 아직 그대로 놓여 있습니다. 헤스타가 당신을 올려다봅니다. 「[wary]…[tremble]있어요?[/tremble][/wary]」 | `alive`, `bye` |
| [alive](../04_Dialogue_Database/nh_hesta.md#node-alive) | `again` 1번 | 헤스타가 벌떡 일어섰다가 도로 주저앉습니다. 「[sad]됐어요. [tremble]살았으면 됐어.[/tremble] …나는 못 올라가요. 내가 가면 데리러 온 줄 알고 더 안 내려와요. 그런 인간이에요. 그러니까 그쪽이 가요. 내가 화났다고 해요.[/sad]」 | `bye` |
| [home](../04_Dialogue_Database/nh_hesta.md#node-home) | 시작 | 욜과 헤스타가 한 뼘쯤 사이를 두고 나란히 앉아 있습니다. 헤스타가 욜의 손을 끌어다 제 무릎에 올리는데, 하필 표식이 있는 쪽입니다. 「[smile]이거 가져가요. 이이 주려고 지었는데, 발이 퉁퉁 부어서 안 들어가요. 맨발로 좀 걸어 보라죠.[/smile]」 | — |
| [ash](../04_Dialogue_Database/nh_hesta.md#node-ash) | 시작 | 헤스타는 당신의 얼굴부터 살핍니다. 아직 아무것도 묻지 않았는데, 손에 든 샌들을 먼저 내려놓습니다. 「…[tremble]산 너머로 갔어요?[/tremble]」 | `lie`, `seen`, `truth` |
| [truth](../04_Dialogue_Database/nh_hesta.md#node-truth) | `ash` 1번; `seen` 1번 | 헤스타는 대답하지 않고, 끈 없는 샌들에 끈을 꿰기 시작합니다. 너무 세게 당기는 바람에 한 가닥이 끊어지고, 그러면 또 처음부터 다시 뀁니다. 다 꿴 샌들은 앞코를 아래로 돌려 계단 끝에 놓아둡니다. 「[sad]…[tremble]내려오는 길은 알아야 할 거 아니에요.[/tremble][/sad]」 | — |
| [seen](../04_Dialogue_Database/nh_hesta.md#node-seen) | `ash` 2번 실패 | 헤스타가 샌들을 내려놓습니다. 당신 얼굴에서 벌써 다 읽은 모양입니다. 「[stern]그 얼굴로 동쪽이래. 봐주지 마요. 다들 나만 보면 봐줘요. [slow]진짜를 말해요.[/slow] 들을 테니까.[/stern]」 | `truth` |
| [lie](../04_Dialogue_Database/nh_hesta.md#node-lie) | `ash` 2번 성공 | 「[sad]동쪽. …동쪽.[/sad]」 헤스타가 그 말을 몇 번 입에 굴려 보더니 웃습니다. 「[smile]말도 없이. 만나면 가만 안 둬.[/smile]」 헤스타는 그날로 짐을 싸서 샌들 두 켤레를 들고 동쪽 길로 떠납니다. 처마 사람들은 아무 말 없이 빵 굽는 연기만 쳐다봅니다. | — |
| [after](../04_Dialogue_Database/nh_hesta.md#node-after) | 시작 | 헤스타가 고개를 들고 계단 쪽을 봅니다. 「계단이 조용하네요. 이제 신발 치워도 되겠어요.」 | — |
| [after_truth](../04_Dialogue_Database/nh_hesta.md#node-after_truth) | 시작 | 계단 끝에 샌들 한 켤레가 놓여 있습니다. 날마다 헤스타가 털어 주는지, 먼지 하나 앉지 않았습니다. | — |
| [bye](../04_Dialogue_Database/nh_hesta.md#node-bye) | `greet` 3번; `down` 1번; `mark` 1번; `again` 2번; `alive` 1번 | 헤스타는 다시 바늘을 들어 가죽을 꿰매기 시작합니다. | 끝 |
| [tl_strap](../04_Dialogue_Database/nh_hesta.md#node-tl_strap) | `greet` 4번 | 헤스타가 그대로 꿰어 당겨 보니, 정말로 버팁니다. 「[smile]…욜도 꼭 이렇게 했어요. 어디서 배웠냐니까 혼자 알아냈대요. 어쩐지. 잘난 척은.[/smile]」 투덜거리면서도 끈을 당기는 손은 아까보다 느려졌습니다. | `down` |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_noonhold_14` | 꺼짐(`nh_mirrors_dark`) · 한낮 수도원 | 처마지기 노나: 나으러 간 사람 신발이 또 하나 늘었어요.<br>헤스타 하른: 세지 마세요. 세면 많아져요. |
| `gossip_noonhold_15` | `nh_mirrors_dark` · 한낮 수도원 | 헤스타 하른: 그늘이 이렇게 시원했나요?<br>처마지기 노나: 그늘은 그대로예요. 우리가 뜨거웠지. |

## 이름의 책에 적히는 줄(죽으면)

> 하른 집안의 문패에 아직 이름이 있다.

`data/content/name_lines.json:21`

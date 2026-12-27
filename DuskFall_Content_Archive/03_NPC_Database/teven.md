# 테반 루크 (teven)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 테반 루크 |
| 영어 이름 | Teven Luk |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | — |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_teven`](../10_World_State_and_Flags/flags_def.md#dead_teven)이(가) 켜진다. |
| 관련 퀘스트 | [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md)(퀘스트 단계 cut (완료), 퀘스트 단계 end_kept (완료), 퀘스트 단계 end_teven_dead (완료), 퀘스트 단계 why) |
| 실행 확인 | 줄거리 시뮬레이션 x_rite |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 첫째 — 궁정 마법사 테반 루크(서쪽 망루) `docs/story/02_act2.md:223`
- · 테반 루크 · 하게체 · 1 · 장의사 농담 · `docs/story/VOICE_GUIDE.md:340`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 서쪽 망루 꼭대기 > 망루 꼭대기 | 209,78 | `teven` | 중립 | 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) | [first_anchor](../04_Dialogue_Database/first_anchor.md) | `data/maps/calledan.json:1110` |

겉모습: 인형 설정 `{"armor": "sunwarmed_robe", "cloak": "cloak_of_protection", "cloak_color": "#4a5a8a", "hair": "#e0dcd0", "hair_style": "hair_long", "skin": "#c89878", "tunic": "#3e4a72", "weapon": "quarterstaff"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_teven`](../10_World_State_and_Flags/flags_def.md#dead_teven) | 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 end_teven_dead (완료)<br>종 `bell_4` — 종소식 조건(꺼져 있어야 함)<br>이름의 책 `teven` — 이름의 책에 적힘 |
| [`spared_teven`](../10_World_State_and_Flags/flags_stuv.md#spared_teven) | 이름의 책 `teven` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 first_anchor

전체 분기: [first_anchor](../04_Dialogue_Database/first_anchor.md) · 기획 메모: [3-S01] 칼레단 서쪽 망루 — 첫째 닻 테반 루크(궁정 마법사). seventh_anchor_cut이면 이미 무너져 없음. 선택 지역.

- 언제: 왕도 칼레단의 테반 루크에게 말 걸기(칸 209,78) — 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/first_anchor.md#node-greet) | `why` 1번 | 망루 꼭대기에 늙은 마법사가 빛줄기에 묶여 있습니다. 그런 채로도 지팡이는 손에서 놓지 않았습니다. 「[tired]손님이 다 오는군. 15년 만에. 마지막에 오는 손님은 대개 장의사지. …줄자는 가져왔나?[/tired]」 | `cut`, `keep`, `why` |
| [why](../04_Dialogue_Database/first_anchor.md#node-why) | `greet` 2번 | 「왕이 울었거든. 140년 왕 노릇에 처음이었네. 리세아 왕비 기일이었지. 그 늙은이가 코까지 푸는 걸 보니, 이 사람이 다시 안 울 수만 있다면 해 하나쯤이야 싶더군.」 테반이 웃다가 기침을 합니다. 「[smile]틀렸지. [slow]그래도 그땐 맞았네.[/slow][/smile]」 | `greet` |
| [cut](../04_Dialogue_Database/first_anchor.md#node-cut) | `greet` 1번 | 빛줄기가 끊어지고, [gold]종이 웁니다.[/gold] 테반이 지팡이에 몸을 기댄 채 웃습니다. 「[smile]고맙네. 관은 작은 걸로 하게. 서 있는 동안 좀 줄었어. …왕한테 전하게. [fade]울어도 된다고.[/fade][/smile]」 | 끝 |
| [keep](../04_Dialogue_Database/first_anchor.md#node-keep) | `greet` 3번 | 테반이 지팡이를 고쳐 쥡니다. 「그러지. 붙들고 안 놓는 건 늙은이들이 잘하네. 장의사한테는 내일 오라고 하게. 여긴 내일이 없으니까.」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 울어도 된다고 전해 달라고 했다.

`data/content/name_lines.json:58`

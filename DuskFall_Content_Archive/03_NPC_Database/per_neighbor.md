# 이웃 마타 (per_neighbor)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 이웃 마타 |
| 영어 이름 | Mata the Neighbor |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_per_neighbor`](../10_World_State_and_Flags/flags_def.md#dead_per_neighbor)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, talk, x_erase |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 금지**: 소문 전달 같은 이웃 아주머니 말투(지금 `calledan_inn_orel`). `docs/story/VOICE_GUIDE.md:302`
- 등장: 로웨나 마르로우(하플링 평민, friendly, 세력 `house`), 그녀의 '새 가족'(멈춘 평화 속 이웃들), 저녁의 집 수사 1 `docs/story/companions.md:160`
- · 전투 · 증원·전리품·정예 보정, 전설적 행동, 함께 싸우는 이웃, 물러나는 적, 빠져나가기, 도는 그림자·무너지는 바닥 · **버티기**(정해진 라운드를 견디면 끝) → `holds` · `docs/content_expansion/DESIGN.md:11`
- · 3 · 건져 올린 몫 `sq_salvage` · 종골 · 세력 갈등·협상 · 빼앗긴 수문 손잡이 · 몫을 나눔 / 훔침 / 싸움 · 인양꾼이 이웃이 되거나 사라짐 · 인양꾼의 갈고리 · `docs/content_expansion/DESIGN.md:68`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 33,122 | `per_neighbor` | 중립 | `met_rowena` 그리고 꺼짐(`per_in_camp`) | [per_arrives](../04_Dialogue_Database/per_arrives.md) | `data/maps/amber_fields.json:579` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_per_neighbor`](../10_World_State_and_Flags/flags_def.md#dead_per_neighbor) | 이름의 책 `per_neighbor` — 이름의 책에 적힘 |
| [`spared_per_neighbor`](../10_World_State_and_Flags/flags_stuv.md#spared_per_neighbor) | 이름의 책 `per_neighbor` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 per_arrives

전체 분기: [per_arrives](../04_Dialogue_Database/per_arrives.md) · 기획 메모: [2-S04] 티스의 고향이 경계에 삼켜짐 — 이웃 마타가 아버지 페르를 데려옴(3막 [C-티스-3] 준비).

- 언제: 호박 평원의 이웃 마타에게 말 걸기(칸 33,122) — `met_rowena` 그리고 꺼짐(`per_in_camp`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/per_arrives.md#node-greet) | 시작 | 지친 하플링 아주머니가 노인을 등에 업고 서 있습니다. 여기까지 쉬지 않고 걸어온 모양입니다. 「[surprise]티스! 아이고, 티스 여기 있니? [tremble]마을이 먹혔어.[/tremble] 저녁이 그냥 걸어 들어왔어, 대문도 안 두드리고. 너희 아빠는 내가 업고 왔다. 여기 사람들이 길을 알려 줘서.[/surprise]」 | `rest`, `tis` |
| [tis](../04_Dialogue_Database/per_arrives.md#node-tis) | `greet` 1번 | 티스: 「[sad]아빠.[/sad]」 그 소리에 페르가 눈을 뜹니다. 그런데 눈앞의 딸을 지나쳐 다른 사람을 찾습니다. 페르: 「[surprise]로웨나? [tremble]로웨나 어딨어?[/tremble][/surprise]」 티스가 숨을 들이쉽니다. 여기에는 뒤에 숨을 커튼이 없어서, 티스는 아버지의 등 뒤로 돌아갑니다. 그리고 엄마의 목소리를 냅니다. 티스: 「[sad][wave]나 여기 있어, 페르. 자.[/wave][/sad]」 페르는 웃으며 다시 잠이 듭니다. 티스는 아버지 등 뒤에서 나오지 않습니다. | 끝 |
| [rest](../04_Dialogue_Database/per_arrives.md#node-rest) | `greet` 2번 | 「[tired]고마워요. 정말이지, 허리가 두 동강 나는 줄 알았어요.[/tired]」 그때 등에 업힌 노인이 잠꼬대처럼 중얼거립니다. 노인: 「[calm][fade]로웨나…[/fade][/calm]」 마타는 못 들은 척하며 노인을 고쳐 업습니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 담 너머로 국을 건네던 사람.

`data/content/name_lines.json:51`

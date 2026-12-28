# 유스 (yus)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 유스 |
| 영어 이름 | Yus |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_yus`](../10_World_State_and_Flags/flags_def.md#dead_yus)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 헤스타·다리야·유스·시에나·유니(해요체 젊은이) · 헤스타 = 화가 나 있음, 다리야 = 갚을 목록, 유스 = 느려서 단어가 빠짐, 시에나 = 노래 박자, 유니 = 배운 말 흉내 · `docs/story/VOICE_GUIDE.md:356`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | (이름 없는 구역 `debtor_inn`) > 빚꾼 여인숙 | 25,30 | `yus_well` | 중립 | `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`) | [lm_yus](../04_Dialogue_Database/lm_yus.md) | `data/maps/lent_market.json:264` |

겉모습: 인형 설정 `{"accent": "#c8a03a", "hair": "#3a2a1e", "hair_style": "hair_messy", "outfit_parts": ["scarf"], "skin": "#b88860", "tunic": "#5a6a7a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_yus`](../10_World_State_and_Flags/flags_def.md#dead_yus) | [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `yus` — 이름의 책에 적힘 |
| [`spared_yus`](../10_World_State_and_Flags/flags_stuv.md#spared_yus) | 이름의 책 `yus` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lm_yus

전체 분기: [lm_yus](../04_Dialogue_Database/lm_yus.md) · 기획 메모: 다리야의 동생 — 빚이 풀리면 제 빠르기로 돌아온다. 등을 태우면 멈춘다(그림).

- 언제: 하루장터의 유스에게 말 걸기(칸 25,30) — `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_yus.md#node-a) | 시작 | 유스가 말을 하는데, 이제는 말이 제때 끝납니다. 그게 스스로도 놀라운지 눈이 동그래집니다. 「[surprise][b]물.[/b] …맛있다. 이 말 한 달 전부터 하고 싶었어요.[/surprise]」 | `b` |
| [b](../04_Dialogue_Database/lm_yus.md#node-b) | `a` 1번 | 「[smile]다리야가요. 번개처럼 왔다 갔다 했어요. 울다가 웃다가 자다가. 저는 '물' 하나 말하는 동안 다 봤어요.[/smile]」 | — |

## 이름의 책에 적히는 줄(죽으면)

> 누나를 기다렸다.

`data/content/name_lines.json:65`

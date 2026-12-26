# 투기장 주인 베르게 (berge)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 투기장 주인 베르게 |
| 영어 이름 | Berge, Master of the Pit |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_pit` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_berge`](../10_World_State_and_Flags/flags_def.md#dead_berge)이(가) 켜진다. |
| 관련 퀘스트 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md)(퀘스트 단계 won (완료)) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **하루장터** `lent_market` · 2막 6 · 호박 평원 남쪽 끝 · 모래등이 켜진 곳만 제 시간. 꺼진 곳에서는 발이 느리다 · 흥정 + 금고털이 + 투기장 · 빚꾼 여인숙 · `docs/content_expansion/DESIGN.md:22`
- 공간**: 남문 앞 마당 · 장마당 · 저울 회관(2층 + 금고 지하) · 빚꾼 여인숙 · 모래 투기장 · 지붕길 · 뒷골목 · 체질장(숨은 지하) `docs/content_expansion/DESIGN.md:41`
- · 7 · 빌린 하루 `sq_borrowed_day` · 하루장터 · 거래·협상 · 멈춰 가는 동생을 업은 빚꾼 · 갚음 / 계약의 구멍을 찾음 / 장부를 훔침 / 투기장에 걺 · 다리야가 3막에 돌아옴 · 빌린 하루(소모품) · `docs/content_expansion/DESIGN.md:72`
- · 모래 투기장 세 판 · 하루장터 · 투기장 주인 · 판마다 다른 규칙으로 세 번 · 셋 중 하나 고르기 · `docs/content_expansion/DESIGN.md:92`
- · R4 하루장터 `lent_market` · 됨 — 장마당·지붕길·투기장·회관 층 도면·금고·체질장. 호박 평원 남쪽 고요골 샛길에서 · `sq_borrowed_day`·`sq_vault`·`sq_sand_source` · 모래 투기장 세 판 · tests/test_lent_market.gd · 시뮬(보통 살로메 90~100%, 어려움 투기장 셋째 판 50%·살로메 70%) · `docs/content_expansion/DESIGN.md:117`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 모래 투기장 | 26,52 | `berge` | 중립 | 항상 | [lm_berge](../04_Dialogue_Database/lm_berge.md) | `data/maps/lent_market.json:93` |

겉모습: 인형 설정 `{"accent": "#c8a040", "hair": "#2e241c", "hair_style": "hair_short", "outfit_parts": ["tabard"], "skin": "#8a6040", "tunic": "#7a3a2a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_berge`](../10_World_State_and_Flags/flags_def.md#dead_berge) | 이름의 책 `berge` — 이름의 책에 적힘 |
| [`spared_berge`](../10_World_State_and_Flags/flags_stuv.md#spared_berge) | 이름의 책 `berge` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lm_berge

전체 분기: [lm_berge](../04_Dialogue_Database/lm_berge.md) · 기획 메모: 도전 '모래 투기장 세 판'. 판마다 징 하나. 상품 셋 중 하나 — 또는 다리야의 빚(상품을 포기).

- 언제: 하루장터의 투기장 주인 베르게에게 말 걸기(칸 26,52) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lm_pit_champion`이면 → `champ`
- 말머리: `lm_bout3_won`이면 → `prize`
- 말머리: `lm_bout2_won` 그리고 꺼짐(`lm_pit_three`)이면 → `three`
- 말머리: `lm_bout1_won` 그리고 꺼짐(`lm_pit_two`)이면 → `two`
- 말머리: `lm_pit_one`이면 → `wait1`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_berge.md#node-greet) | 시작 | 베르게가 모래를 한 줌 쥐었다가 손가락 사이로 흘려보냅니다. 「세 판이야. 판마다 규칙이 달라. 첫 판은 개, 둘째 판은 시간, 셋째 판은 어둠. 다 이기면 저 궤짝에서 하나 가져가. 아무거나. 진짜로 [b]아무거나[/b]. 지면? 누워 있으면 끌어내 줘. 나는 장사꾼이지 백정이 아니야.」 | `bye`, `one`, `rules` |
| [rules](../04_Dialogue_Database/lm_berge.md#node-rules) | `greet` 2번 | 「개는 유리야. 큰 소리에 깨져. 둘째 판은 안 이겨도 돼. 큰 숨 네 번 쉴 동안만 서 있어. 셋째 판은 내가 등을 다 깨. 모래가 발을 잡지. 하단만 빼고. 그 사람 발은 아무것도 못 잡아.」 | `bye`, `one` |
| [one](../04_Dialogue_Database/lm_berge.md#node-one) | `greet` 1번; `rules` 1번 | 「[grin]좋아. 내려가서 첫째 징을 쳐. 치면 문이 올라간다.[/grin]」 | 끝 |
| [wait1](../04_Dialogue_Database/lm_berge.md#node-wait1) | 시작 | 「징은 저 아래 있어. 내가 대신 쳐 줄 수는 없지.」 | `rules2` |
| [rules2](../04_Dialogue_Database/lm_berge.md#node-rules2) | `wait1` 1번 | 「개는 큰 소리. 시계는 큰 숨 네 번. 어둠은 발밑. 외워 둬.」 | — |
| [two](../04_Dialogue_Database/lm_berge.md#node-two) | 시작 | 베르게가 금화를 세어 당신 손에 쥐여 줍니다. 「오슬로가 개를 안고 울더라. 잘했어. 육십. 둘째 판은 저울 골렘이야. 부수려고 들지 마. 큰 모래시계가 다 떨어질 때까지만 서 있어. 큰 숨 네 번이야, [b]네 번[/b].」 | — |
| [three](../04_Dialogue_Database/lm_berge.md#node-three) | 시작 | 베르게는 당신이 두 발로 서 있는 것을 보고 관중석을 한 번 돌아봅니다. 아무래도 반대쪽에 돈을 건 모양입니다. 「[surprise]…서 있네. 염병, 내기에서 졌어. 백이십. 셋째 판은 하단이야. 이 바닥에서 열다섯 해를 살았는데 안 느려졌어. 왜인지는 나도 몰라. 징을 치면 내가 등을 깬다.[/surprise]」 | — |
| [prize](../04_Dialogue_Database/lm_berge.md#node-prize) | 시작 | 관중석이 조용합니다. 하단은 모래에 칼을 꽂아 둔 채 떠났고, 그 자리에는 아무도 발을 들이려 하지 않습니다. 베르게가 당신 앞에서 궤짝을 엽니다. 「약속은 약속이지. 하나. 유리 곡도, 하단이 신던 장화, 오슬로네 두건. 아니면 다른 거라도. 말했잖아, 아무거나라고.」 | `debt` |
| [debt](../04_Dialogue_Database/lm_berge.md#node-debt) | `prize` 4번 | 베르게가 궤짝 뚜껑을 천천히 닫습니다. 「[tired]아무거나라고 한 내가 바보지.[/tired]」 그러더니 관중석 끝까지 들리도록 크게 웃습니다. 「[grin]들었지? [shout]오늘 상품은 삼천 하루다![/shout] 조합장한테는 내가 간다. 그 사람이 나한테 진 빚이 더 많거든.[/grin]」 | — |
| [champ](../04_Dialogue_Database/lm_berge.md#node-champ) | 시작 | 「[grin]챔피언 오셨네! 저 모래 봐. 아직 아무도 안 쓸었어. 하단이 쓸지 말라더라고.[/grin]」 | `hadan` |
| [hadan](../04_Dialogue_Database/lm_berge.md#node-hadan) | `champ` 1번 | 「갔어. 남쪽으로. 등도 없이. 처음으로 졌으니까 이제 늙어 볼 거래.」 | — |
| [bye](../04_Dialogue_Database/lm_berge.md#node-bye) | `greet` 3번; `rules` 2번 | 「징은 어디 안 가.」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 남의 싸움으로 먹고살았다. 자기 싸움은 한 번뿐이었다.

`data/content/name_lines.json:6`

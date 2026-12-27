# 이름 없는 여자 (nl_marthe)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 마르테, 이름 없는 여자 |
| 영어 이름 | A Woman with No Name |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `nl_folk` |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_nl_marthe`](../10_World_State_and_Flags/flags_def.md#dead_nl_marthe)이(가) 켜진다. |
| 관련 퀘스트 | [이름 대부계](../05_Quest_Database/sq_name_loans.md)(퀘스트 단계 marthe, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 이렌(반투명한 첫 줄 앞에서): "…이분. 제가 처음 데려온 분이에요. 열 살쯤 된 여자아이— 아니, 아니에요. 할머니였어요. 제가 손을 잡았어요. 이렇게 흐렸나요? 이렇게… 비쳐 보였나요?" — (주의: 아이는 저녁의 집이 받지 않았다 — 1막 장부의 '수사가 아이는 받지 않겠다 함'. 이렌의 혼동은 기억이 흐려지는 그 자신의 소모 신호) `docs/story/companions.md:480`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md) | 기다리는 방 > 이름의 서고 | 5,22 | `nl_marthe` | 중립 | 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`) | [nl_marthe](../04_Dialogue_Database/nl_marthe.md) | `data/maps/name_library.json:19` |
| [이름의 서고](../02_World_and_Maps/name_library.md) | 대출대 > 이름의 서고 | 25,35 | `nl_marthe_named` | 중립 | `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`) | [nl_marthe](../04_Dialogue_Database/nl_marthe.md) | `data/maps/name_library.json:20` |

겉모습: 인형 설정 `{"accent": "#6a5a4a", "accent2": "#38322c", "body_type": "body_f", "hair": "#8a8078", "hair_style": "hair_bun", "outfit_parts": ["scarf"], "skin": "#c8a080", "tunic": "#5a5048", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_nl_marthe`](../10_World_State_and_Flags/flags_def.md#dead_nl_marthe) | [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) — 인물·적 등장 조건(꺼져 있어야 함)<br>에필로그 `byroads/nl_supper` — 에필로그 장면(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 nl_marthe

전체 분기: [nl_marthe](../04_Dialogue_Database/nl_marthe.md) · 기획 메모: 이름의 서고 — 아들을 깨워 준다는 약속에 이름을 맡긴 여자. 이름을 돌려받으면 마르테다.

- 언제: 이름의 서고의 이름 없는 여자에게 말 걸기(칸 5,22) — 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`)
- 언제: 이름의 서고의 마르테에게 말 걸기(칸 25,35) — `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nl_marthe_named`이면 → `done`
- 말머리: `nl_names_free`이면 → `named`
- 말머리: `nl_marthe_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nl_marthe.md#node-greet) | 시작 | 여자가 번호표를 두 손으로 쥐고 앉아 있습니다. 「사백열둘 번 부르면 저예요. …이름이 아니라 번호라서 [smile]안 헷갈리고 좋아요.[/smile]」 번호표는 하도 만져서 숫자가 다 지워졌습니다. | `leave`, `name`, `son` |
| [name](../04_Dialogue_Database/nl_marthe.md#node-name) | `greet` 1번 | 여자가 입을 엽니다. 아무 소리도 나오지 않습니다. 입 모양은 분명히 무언가를 말했습니다. 「…[surprise]아.[/surprise] 이건 맡겼지, 참.」 그리고 아무렇지 않게 웃습니다. 「찾으면 알려 드릴게요.」 | `son` |
| [son](../04_Dialogue_Database/nl_marthe.md#node-son) | `greet` 2번; `name` 1번; `again` 1번 | 「아들이 위에 서 있어요. 광장에. 꽃을 들고.」 여자가 손으로 키를 재 보입니다. 「여기 이름을 맡기면, 다음에 해가 뜰 때 깨워 준대요. [slow]그런데 걔 이름이 뭐였더라.[/slow] 그것도 같이 맡겼나 봐요. 한 집이니까.」 | `promise`, `truth` |
| [truth](../04_Dialogue_Database/nl_marthe.md#node-truth) | `son` 1번 | 여자는 한참 번호표를 봅니다. 「…그럼 저는 [drop]뭘 산 거죠?[/drop]」 옆자리의 누군가가 자기 번호표를 뒤집어 봅니다. 그 옆 사람도 뒤집어 봅니다. | `promise` |
| [promise](../04_Dialogue_Database/nl_marthe.md#node-promise) | `son` 2번; `truth` 1번 | 「그럼 하나만 부탁할게요.」 여자가 당신의 소매를 잡습니다. 「찾으면, [slow]저를 한번 불러 줘요.[/slow] 아무도 안 불러 준 지 오래됐거든요.」 | 끝 |
| [again](../04_Dialogue_Database/nl_marthe.md#node-again) | 시작 | 「번호 불렀어요? …아, 아니구나.」 | `leave`, `son` |
| [named](../04_Dialogue_Database/nl_marthe.md#node-named) | 시작 | 여자가 대출대 앞에 서서 천장을 올려다보고 있습니다. 누군가 부른 것처럼요. 「방금 [surprise]들었어요?[/surprise]」 | `called` |
| [called](../04_Dialogue_Database/nl_marthe.md#node-called) | `named` 1번; `named` 2번 | 「[tremble]네.[/tremble]」 마르테가 대답합니다. 그러고는 한 번 더, 이번에는 웃으면서 대답합니다. 「네. 저예요. 그리고 걔는 [gold]요한[/gold]이에요. 요한. 요한아, 저녁 먹어라.」 그 말은 열다섯 해째 문밖에 서 있던 말입니다. | `go` |
| [go](../04_Dialogue_Database/nl_marthe.md#node-go) | `called` 1번 | 「못 들어도 불러야죠. [smile]나중에 들었다고 할 테니까.[/smile]」 마르테가 번호표를 당신에게 줍니다. 뒷면에 동전 몇 닢이 붙어 있습니다. 「이자 내려고 모아 둔 거예요. 이제 안 내도 되죠?」 | 끝 |
| [done](../04_Dialogue_Database/nl_marthe.md#node-done) | 시작 | 마르테가 계단 쪽을 보며 옷매무새를 고칩니다. 「요한이 저를 보고 [slow]늙었다고 하면[/slow] 어떡하죠? 야단쳐야겠죠?」 | 끝 |
| [leave](../04_Dialogue_Database/nl_marthe.md#node-leave) | `greet` 3번; `again` 2번 | 여자는 번호표를 다시 두 손으로 쥡니다. | 끝 |

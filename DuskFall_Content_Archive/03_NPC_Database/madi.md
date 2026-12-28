# 유리 줍는 마디 (madi)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 유리 줍는 마디 |
| 영어 이름 | Madi the Glass-Picker |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [마디의 유리 자루](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_madi`](../10_World_State_and_Flags/flags_def.md#dead_madi)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 장소: `amber_fields` / crater 구역 — 지름 30칸 구덩이. 바닥의 흙이 유리처럼 녹아 호박빛. 조각 몇 개가 아직 빛난다. `docs/story/02_act2.md:109`
- 조사 `fallen_sunshard`: 지혜(지각) DC 14 — 성공 `unlock: ["has_dawn_shard"]`, `items: ["dawn_shard"]` 「유리 같은 흙 속에, 손바닥만 한 조각 하나가 아직 숨 쉬듯 깜빡인다. 집어 들자 손등의 반원이 그것을 알아본다.」 / "In the glassy soil, a palm-sized shard still blinks like breathing. When you pick it up, the half-circle on your hand recognises it." 실패 「조각들은 손대자마자 재가 된다.」(재시도 불가 — 마로크에게서 받을 수 있음) `docs/story/02_act2.md:113`
- 전투: 조우 `af_crater` — 호박 망령×4, Lv5~6. 지형: 구덩이 가장자리 높은 곳, 유리 흙 = 미끄러운 표면(얼음과 같은 규칙), 조각을 깨면(공격 대상 오브젝트 4개) 빛 폭발 — 주변 망령 쓰러짐(환경 해법). 피하는 법: 조각을 먼저 깨 망령을 멈춤, 은신으로 가장자리만 돌아 조사. `docs/story/02_act2.md:115`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 벼랑 야영지 | 29,38 | `madi` | 중립 | 꺼짐(`dead_madi`) | [sw_madi](../04_Dialogue_Database/sw_madi.md) | `data/maps/starwreck.json:60` |

겉모습: 인형 설정 `{"accent": "#7a6a4a", "accent2": "#3a3a4a", "body_type": "body_f", "hair": "#3a2a24", "hair_style": "hair_ponytail", "outfit_parts": ["apron", "rolled_sleeves", "satchel"], "skin": "#a87858", "tunic": "#4a5a6a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_madi`](../10_World_State_and_Flags/flags_def.md#dead_madi) | [별배 무덤](../02_World_and_Maps/starwreck.md)의 [유리 줍는 마디](../03_NPC_Database/madi.md)(`madi`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `madi` — 이름의 책에 적힘 |
| [`spared_madi`](../10_World_State_and_Flags/flags_stuv.md#spared_madi) | 이름의 책 `madi` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 sw_madi

전체 분기: [sw_madi](../04_Dialogue_Database/sw_madi.md) · 기획 메모: 유리 줍는 사람 겸 가게. 별심장을 깨서 팔라는 쪽.

- 언제: 별배 무덤의 유리 줍는 마디에게 말 걸기(칸 29,38) — 꺼짐(`dead_madi`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `sw_madi_offer` 그리고 꺼짐(`sw_shard_sold`)이면 → `waiting`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sw_madi.md#node-greet) | `down` 1번; `waiting` 3번 | 장갑 낀 손이 유리 조각을 햇빛에 비춰 보고 있습니다. 허리에는 자루를 셋이나 찼습니다. 「[wary]밟지 마. 그거 은화 석 닢이야. 살 거야, 팔 거야, 아니면 저 밑에서 죽을 거야?[/wary]」 | `down`, `heart`, `sold` |
| [down](../04_Dialogue_Database/sw_madi.md#node-down) | `greet` 2번 | 「별벌레. 빛을 먹어. 물리면 네 이가 다 빛나. 쇠 인형도 둘 돌아다니는데, 그 망할 것들은 번개를 싫어해. 비 오는 날 하나가 벼락 맞고 반나절 누워 있었거든. 비 오는 날이 있던 시절 얘기야.」 | `greet` |
| [heart](../04_Dialogue_Database/sw_madi.md#node-heart) | `greet` 3번 | 마디가 유리를 내려놓고 당신을 똑바로 봅니다. 「배 밑바닥에 있어. 푸른 거. 그거 한 조각이면 나는 여기를 뜬다. 깨서 가져와. [b]금화 사백.[/b]」 그러면서 자루 끈을 묶었다 풀었다 합니다. 「[wary]깨면 그 비명도 멎을 거야. 둘 다 좋은 일이지. 안 그래?[/wary]」 | `cost` |
| [cost](../04_Dialogue_Database/sw_madi.md#node-cost) | `heart` 2번 | 「이미 떨어진 사람들이야.」 마디가 유리를 자루에 넣자 [whisper]짤그랑[/whisper] 하고 작은 소리가 납니다. 「…젠장, 나도 알아. [shake]한 시간마다 들으니까.[/shake] 그러니까 얼른 뜨고 싶다고.」 | — |
| [sold](../04_Dialogue_Database/sw_madi.md#node-sold) | `greet` 4번; `waiting` 1번 | 마디가 두 손으로 조각을 받자 얼굴이 파랗게 물듭니다. 「[whisper]따뜻하네.[/whisper]」 한동안 들여다보더니 헝겊으로 싸고, 그 위에 한 번 더 쌉니다. 「[sad]…이런 줄 알았으면 이백만 줬을 텐데.[/sad]」 농담을 하려던 것 같은데, 입꼬리가 올라가다 맙니다. | — |
| [waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) | 시작 | 마디가 당신 손부터 봅니다. 「[wary]가져왔어? 자루는 싸 놨어. 네 자루째야. 셋이면 될 줄 알았는데 짐이 자꾸 늘어.[/wary]」 | `greet`, `sold` |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_starwreck_16` | 항상 · 별배 무덤 | 시계지기 유그: 시계가 맞았어.<br>유리 줍는 마디: 언제?<br>시계지기 유그: 방금. 이제 또 틀려. |

## 이름의 책에 적히는 줄(죽으면)

> 주머니에 별 조각이 들어 있었다.

`data/content/name_lines.json:36`

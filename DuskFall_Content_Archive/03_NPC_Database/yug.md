# 시계지기 유그 (yug)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 시계지기 유그 |
| 영어 이름 | Yug the Timekeeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_yug`](../10_World_State_and_Flags/flags_def.md#dead_yug)이(가) 켜진다. |
| 관련 퀘스트 | [스무 해째 추락](../05_Quest_Database/sq_long_fall.md)(퀘스트 단계 yug) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 하게체 · 나이 든 사람이 대접하며 낮춤 · 테반, 유그, 바스크, 마로크(동맹 뒤) · `docs/story/VOICE_GUIDE.md:130`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 벼랑 야영지 | 35,39 | `yug` | 중립 | 꺼짐(`dead_yug`) | [sw_yug](../04_Dialogue_Database/sw_yug.md) | `data/maps/starwreck.json:24` |

겉모습: 인형 설정 `{"accent": "#8a4a3a", "accent2": "#4a3a2a", "beard": "beard_full", "body_type": "body_m", "hair": "#c8c4bc", "hair_style": "hair_short_curly", "outfit_parts": ["scarf", "satchel", "belt"], "skin": "#c89878", "tunic": "#6a5a48", "weapon": "quarterstaff"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_yug`](../10_World_State_and_Flags/flags_def.md#dead_yug) | [별배 무덤](../02_World_and_Maps/starwreck.md)의 [시계지기 유그](../03_NPC_Database/yug.md)(`yug`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `yug` — 이름의 책에 적힘 |
| [`spared_yug`](../10_World_State_and_Flags/flags_stuv.md#spared_yug) | 이름의 책 `yug` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 sw_yug

전체 분기: [sw_yug](../04_Dialogue_Database/sw_yug.md) · 기획 메모: 벼랑 야영지. 추락으로 시간을 재는 노인.

- 언제: 별배 무덤의 시계지기 유그에게 말 걸기(칸 35,39) — 꺼짐(`dead_yug`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `sw_yug_thanked`이면 → `later`
- 말머리: `sw_loop_broken`이면 → `quiet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sw_yug.md#node-greet) | `time` 2번 | 멀리서 [drop]쾅[/drop] 하는 소리가 들립니다. 노인은 놀라지도 않고 지팡이로 땅에 금을 하나 긋습니다. 「열둘. 점심때군.」 그러고는 솥을 불에 올립니다. 당신이 보기에 해는 아까 그 자리 그대로입니다. | `ship`, `time`, `way` |
| [time](../04_Dialogue_Database/sw_yug.md#node-time) | `greet` 1번 | 「해가 안 움직이는데 달리 뭘로 재나. 저 배는 한 시간에 한 번 떨어지네. 하루 스물네 번. 이 경계 안에서 제시간 지키는 건 저거 하나야. 고요골 빵집도 내 금을 보고 불을 넣지.」 | `greet`, `stop` |
| [stop](../04_Dialogue_Database/sw_yug.md#node-stop) | `time` 1번 | 유그는 당신을 보지 않고 솥만 젓습니다. 「[sad]여기 온 첫해에는 밤마다 들었네. 비명을. 한 시간에 한 번. [wave]똑같은 비명을.[/wave] …[slow]멈춰 주게.[/slow] 빵이야 냄새로 구우면 돼.[/sad]」 | `way` |
| [ship](../04_Dialogue_Database/sw_yug.md#node-ship) | `greet` 2번; `way` 2번 | 「별에서 왔다더군. 해가 멈추기 다섯 해 전이야. 하늘이 한 번 접힌 것처럼 보이더니 저게 떨어졌네. 마을로 오다가 마지막에 홱 꺾었지. 누가 꺾었는지는 몰라도, 밥 한 그릇은 빚졌어.」 | `alive`, `way` |
| [alive](../04_Dialogue_Database/sw_yug.md#node-alive) | `ship` 1번 | 「[calm]몇은 걸어 나왔네. 북쪽 굴에서 한 달쯤 지내다 흩어졌지. 그중 하나가 유난히 젊었는데, 마지막까지 배에 대고 이름을 불렀어. [fade]아인, 아인, 하고.[/fade][/calm]」 | `way` |
| [way](../04_Dialogue_Database/sw_yug.md#node-way) | `greet` 3번; `stop` 1번; `ship` 2번; `alive` 1번 | 「셋이야. 동쪽 돌계단이 제일 무난해. 야영지 옆에 밧줄이 있고. 서쪽에 떠 있는 파편은 말리고 싶군. 밟을 수는 있는데 중간이 비었거든. 뛸 자신 있으면 갑판까지 바로야.」 | `ship` |
| [quiet](../04_Dialogue_Database/sw_yug.md#node-quiet) | 시작 | 유그가 지팡이를 든 채 서서 귀를 기울이고 있습니다. 땅에 그은 금은 열아홉에서 멈췄습니다. 「[surprise]안 떨어지더군. …[slow]조용해.[/slow] [whisper]이게 조용한 거였구나.[/whisper][/surprise]」 | `bread` |
| [bread](../04_Dialogue_Database/sw_yug.md#node-bread) | `quiet` 1번 | 유그가 솥에서 한 그릇을 떠서 당신에게 내밉니다. 「[smile]배고프면 점심이지. 이건 자네들 몫이야. 스무 해 치 금값이라 생각하게.[/smile]」 | — |
| [later](../04_Dialogue_Database/sw_yug.md#node-later) | 시작 | 유그가 느긋하게 솥을 젓고 있습니다. 이제는 땅에 금을 긋지 않습니다. 「배가 고프니 점심이군.」 | — |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_starwreck_16` | 항상 · 별배 무덤 | 시계지기 유그: 시계가 맞았어.<br>유리 줍는 마디: 언제?<br>시계지기 유그: 방금. 이제 또 틀려. |

## 이름의 책에 적히는 줄(죽으면)

> 멈춘 시계를 매일 감았다.

`data/content/name_lines.json:64`

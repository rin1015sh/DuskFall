# 쓰러진 상인 하몬 (hamon)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 산적 |
| 영어 이름 | Hamon, Fallen Merchant |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | — |
| 맵 | [무너진 초소](../02_World_and_Maps/fallen_watch.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [산적](../08_Combat_and_Character_Database/monsters.md#bandit) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_hamon`](../10_World_State_and_Flags/flags_def.md#dead_hamon)이(가) 켜진다. |
| 관련 퀘스트 | [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 healer_hint); [잿개울의 치유사](../05_Quest_Database/mq_healer.md)(퀘스트 단계 go, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 등장: 쓰러진 상인 하몬(인간·평민, friendly, 세력 없음 — 대화 후 죽음 처리: 대화 끝나면 쓰러진 상태로 남음) `docs/story/01_act1.md:65`
- 3) 하몬이 말을 건다 → `dying_merchant`. `docs/story/01_act1.md:70`
- 놓치면: 대화를 건너뛰어도 마차 위 쪽지(읽을거리 `hamon_note`)로 같은 정보 — 「잿개울 사당 사제에게 약값 외상 남음 — 하몬」 → 이 쪽지는 조사로 `heard_ashbrook_healer` 대신 퀘스트 `mq_healer`를 `{"map":"ashbrook_vale"}`로 시작시킴. `docs/story/01_act1.md:77`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [무너진 초소](../02_World_and_Maps/fallen_watch.md) | 남쪽 오솔길 | 4,25 | `hamon` | 중립 | 항상 | [dying_merchant](../04_Dialogue_Database/dying_merchant.md) | `data/maps/fallen_watch.json:315` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_hamon`](../10_World_State_and_Flags/flags_def.md#dead_hamon) | 이름의 책 `hamon` — 이름의 책에 적힘 |
| [`spared_hamon`](../10_World_State_and_Flags/flags_stuv.md#spared_hamon) | 이름의 책 `hamon` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 dying_merchant

전체 분기: [dying_merchant](../04_Dialogue_Database/dying_merchant.md) · 기획 메모: [1-01] 습격당한 행렬의 상인. 첫 목표(치유사)를 주는 짧은 대화.

- 언제: 무너진 초소의 산적에게 말 걸기(칸 4,25) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/dying_merchant.md#node-greet) | 시작 | 마차 바퀴에 기대앉은 남자가 자기 손등을 움켜쥐고 있습니다. 손가락 사이로 잿빛 반원이 보입니다. 당신 손등에 있는 것과 똑같습니다. 「…너도냐. 너도 그거 생겼냐. 하늘이… [tremble]시발, 하늘이 꿀렁했어.[/tremble] 하늘이. 그러더니 다들 손을 쥐고 [fade]픽픽…[/fade]」 | `goblins`, `mark`, `tl_stay`, `wound` |
| [wound](../04_Dialogue_Database/dying_merchant.md#node-wound) | `greet` 1번; `mark` 1번; `goblins` 1번; `tl_stay` 1번 | 손을 치우자 배에 난 [red]깊은 상처[/red]가 보입니다. 이미 손쓸 수 있는 때는 지났습니다. 「[tired]됐어, 됐어. [slow]장사꾼은 손해 보는 셈은 할 줄 알아.[/slow] …잿개울. 골짜기 지나 길가 사당에, 사제가 있댔어. 사람도 고치고 죽은 것도 눕힌다고. 거기로 가. 그 손 보여 줘.[/tired]」 | 끝 |
| [mark](../04_Dialogue_Database/dying_merchant.md#node-mark) | `greet` 2번 | 「[fear]몰라. 아프지도 않아. 이만큼 생겼으면 아파야 되잖아. 안 아파. 그게 더, 염병… 잿개울 사당에 사제가 있댔어. 거기 가 봐.[/fear]」 | `wound` |
| [goblins](../04_Dialogue_Database/dying_merchant.md#node-goblins) | `greet` 3번 | 「넷, 다섯. 눈이 굶었어. 우리 짐을, 빵부터 뜯더라고. …탑 위에 용병 하나가 버티고 있을 거야. 행렬 호위. 고집이 더럽게 세.」 | `wound` |
| [tl_stay](../04_Dialogue_Database/dying_merchant.md#node-tl_stay) | `greet` 4번 | 당신이 곁에 앉자 남자의 가쁜 숨이 조금 느려집니다. 「하몬. 하몬 텔. …마차 바닥 판자 하나가 들려. 거기 있는 거, [slow]딸 주려고 산 건데.[/slow] 셈이 이상하게 됐네. [fade]네가 가져.[/fade]」 | `wound` |

## 이름의 책에 적히는 줄(죽으면)

> 같은 날 같은 낙인을 받았다. 하루도 못 넘겼다.

`data/content/name_lines.json:19`

# 세 입 (gs_three)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 세 입 |
| 영어 이름 | Threemouth |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `gs_nest` |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [세 입](../08_Combat_and_Character_Database/monsters.md#three_mouths) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_gs_three`](../10_World_State_and_Flags/flags_def.md#dead_gs_three), [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 단](../05_Quest_Database/sq_last_step.md)(퀘스트 단계 rope); [다수결](../05_Quest_Database/sq_three_mouths.md)(퀘스트 단계 dead (완료), 퀘스트 단계 met, 퀘스트 단계 voted (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 세 입의 둥지 | 29,49 | `three_mouths` | 중립 | 꺼짐(`dead_gs_three`) | [gs_chimera](../04_Dialogue_Database/gs_chimera.md) | `data/maps/giant_stair.json:120` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/chimera_wolf.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_gs_three`](../10_World_State_and_Flags/flags_def.md#dead_gs_three) | 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)(`three_mouths`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 단계 voted (완료)(꺼져 있어야 함)<br>퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md) — 퀘스트 단계 dead (완료)<br>에필로그 `byroads/gs_vote` — 에필로그 장면(꺼져 있어야 함) |
| [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) | 대화 [gs_borun/wind](../04_Dialogue_Database/gs_borun.md#node-wind) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/golem](../04_Dialogue_Database/gs_borun.md#node-golem) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/pushed](../04_Dialogue_Database/gs_borun.md#node-pushed) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/knew](../04_Dialogue_Database/gs_borun.md#node-knew) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/stopped](../04_Dialogue_Database/gs_borun.md#node-stopped) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/who](../04_Dialogue_Database/gs_wida.md#node-who) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/sums](../04_Dialogue_Database/gs_wida.md#node-sums) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/tell](../04_Dialogue_Database/gs_wida.md#node-tell) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/kind](../04_Dialogue_Database/gs_wida.md#node-kind) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건<br>대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 지름길 `42.0,22.0-40.0,18.0` — 지름길 열림<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 rope |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [gs_chimera/war](../04_Dialogue_Database/gs_chimera.md#node-war) | **전투 시작/적대**: 세 입와 그 세력 |

## 상황별 대사 전문

### 대화 gs_chimera

전체 분기: [gs_chimera](../04_Dialogue_Database/gs_chimera.md) · 기획 메모: 거인의 돌계단 — 머리 셋이 다수결로 정하는 키메라. 둘을 설득하면 지나간다. 염소가 물고 있는 줄이 위다의 측량 줄이다.

- 언제: 거인의 돌계단의 세 입에게 말 걸기(칸 29,49) — 꺼짐(`dead_gs_three`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `gs_nest_ok`이면 → `ok`
- 말머리: `gs_three_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gs_chimera.md#node-greet) | 시작 | 「[stern]침입자다.[/stern]」 사자 머리가 말합니다. 「손님이야.」 염소 머리가 줄을 씹으며 말합니다. 「[whisper]수입원이지.[/whisper]」 용 머리가 말합니다. 세 머리가 서로를 노려봅니다. 「[stern]표결하자. 먹는다, 찬성?[/stern]」 | `floor`, `leave`, `war` |
| [floor](../04_Dialogue_Database/gs_chimera.md#node-floor) | `greet` 1번 | 세 머리가 동시에 눈을 깜박입니다. 「…그런 게 있어?」 염소가 묻습니다. 「[proud]있다.[/proud]」 사자가 우깁니다. 「발언을 허가한다. 둘이 찬성하면 보내 준다.」 | `dragon`, `goat`, `leave`, `lion`, `pass`, `war` |
| [again](../04_Dialogue_Database/gs_chimera.md#node-again) | `lion` 3번; `goat` 5번; `dragon` 3번 | 「회의를 [stern]다시 연다.[/stern]」 사자가 말합니다. 「닫은 적 없어.」 염소가 말합니다. | `dragon`, `goat`, `leave`, `lion`, `pass`, `war` |
| [lion](../04_Dialogue_Database/gs_chimera.md#node-lion) | `floor` 1번; `again` 1번; `lion_y` 1번; `lion_n` 1번; `goat_y` 1번; `goat_n` 1번 | 「말해라. [stern]짧게. 그리고 우러러보면서.[/stern]」 사자가 갈기를 텁니다. 갈기에 새 둥지가 하나 있습니다. | `again`, `lion_n`, `lion_y` |
| [lion_y](../04_Dialogue_Database/gs_chimera.md#node-lion_y) | `lion` 1번 성공; `lion` 2번 성공 | 「[proud]…'폐하'라고 했다.[/proud] 다들 들었지.」 「너 그 말 하려고 여기 사는 거잖아.」 염소가 말합니다. 사자가 앞발을 듭니다. 「찬성.」 | `dragon`, `goat`, `leave`, `lion`, `pass`, `war` |
| [lion_n](../04_Dialogue_Database/gs_chimera.md#node-lion_n) | `lion` 1번 실패; `lion` 2번 실패 | 「[stern]반대.[/stern] 우러러보는 각도가 틀렸다.」 | `dragon`, `goat`, `leave`, `lion`, `pass`, `war` |
| [goat](../04_Dialogue_Database/gs_chimera.md#node-goat) | `floor` 2번; `again` 2번; `lion_y` 2번; `lion_n` 2번; `goat_y` 2번; `goat_n` 2번 | 「응?」 염소는 계속 줄을 씹고 있습니다. 눈금이 하나씩 사라집니다. 「난 원래 아무도 안 먹는데. 쟤네가 시끄러워서 반대하는 거야.」 | `again`, `goat_n`, `goat_y` |
| [goat_y](../04_Dialogue_Database/gs_chimera.md#node-goat_y) | `goat` 1번; `goat` 2번; `goat` 3번 성공; `goat` 4번 성공 | 「[smile]아, 거기.[/smile]」 염소의 눈이 가늘어집니다. 「얘네는 열다섯 해 동안 내 의견을 [slow]한 번도[/slow] 안 물어봤어. 찬성. 그 줄도 가져가. 배추가 낫더라.」 「[stern]배추가 아니라 줄이었나![/stern]」 | `dragon`, `goat`, `leave`, `lion`, `pass`, `war` |
| [goat_n](../04_Dialogue_Database/gs_chimera.md#node-goat_n) | `goat` 3번 실패; `goat` 4번 실패 | 「거긴 [slow]쟤 귀야.[/slow]」 염소가 옆의 사자를 턱으로 가리킵니다. 「난 기권. 기권은 반대로 친대. 쟤네가 정했어.」 | `dragon`, `goat`, `leave`, `lion`, `pass`, `war` |
| [dragon](../04_Dialogue_Database/gs_chimera.md#node-dragon) | `floor` 3번; `again` 3번; `lion_y` 3번; `lion_n` 3번; `goat_y` 3번; `goat_n` 3번 | 「[whisper]통행료는 이백.[/whisper]」 용이 속삭입니다. 「쟤네한테는 백이라고 해.」 | `again`, `dragon_n`, `dragon_y` |
| [dragon_y](../04_Dialogue_Database/gs_chimera.md#node-dragon_y) | `dragon` 1번; `dragon` 2번 성공 | 「[grin]찬성.[/grin] 역시 표결은 좋은 거야.」 용이 꼬리로 무언가를 슬쩍 깔고 앉습니다. 「뭐 깔고 앉았어?」 「[whisper]아무것도.[/whisper]」 | `dragon`, `goat`, `leave`, `lion`, `pass`, `war` |
| [dragon_n](../04_Dialogue_Database/gs_chimera.md#node-dragon_n) | `dragon` 2번 실패 | 「[stern]반대.[/stern] 요즘 신용이 없어서.」 | `dragon`, `goat`, `leave`, `lion`, `pass`, `war` |
| [pass](../04_Dialogue_Database/gs_chimera.md#node-pass) | `floor` 4번; `floor` 5번; `floor` 6번; `again` 4번; `again` 5번; `again` 6번 | 「[stern]두 표. 가결.[/stern]」 사자가 앞발로 바닥을 칩니다. 셋이 저마다 다른 쪽으로 비키려다 다리가 꼬입니다. 두 번째에는 같은 쪽으로 비켜섭니다. 「지나가. 줄은 저기 걸려 있어. 벼랑 못에다가.」 염소가 말합니다. 「[whisper]내가 걸었어. 심심해서.[/whisper]」 | 끝 |
| [ok](../04_Dialogue_Database/gs_chimera.md#node-ok) | 시작 | 「[stern]통행 허가.[/stern]」 「안녕.」 「[whisper]다음 달 치 잊지 마.[/whisper]」 | 끝 |
| [war](../04_Dialogue_Database/gs_chimera.md#node-war) | `greet` 2번; `floor` 7번; `again` 7번; `lion_y` 7번; `lion_n` 7번; `goat_y` 7번 | 「[stern]먹는다, 찬성?[/stern]」 「…찬성.」 「[grin]찬성![/grin]」 만장일치입니다. | 끝 |
| [leave](../04_Dialogue_Database/gs_chimera.md#node-leave) | `greet` 3번; `floor` 8번; `again` 8번; `lion_y` 8번; `lion_n` 8번; `goat_y` 8번 | 등 뒤에서 회의가 계속됩니다. | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「세 입 — 만장일치」 | 찬성! 찬성! ……찬성. | `data/monsters/three_mouths.json:1` |

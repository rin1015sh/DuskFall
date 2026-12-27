# 측량사 위다 (gs_wida)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 측량사 위다 |
| 영어 이름 | Wida the Surveyor |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `gs_folk` |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_gs_wida`](../10_World_State_and_Flags/flags_def.md#dead_gs_wida)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 단](../05_Quest_Database/sq_last_step.md)(퀘스트 시작); [다수결](../05_Quest_Database/sq_three_mouths.md)(퀘스트 단계 rope, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 계단 발치 | 33,71 | `wida` | 중립 | 꺼짐(`dead_gs_wida`) | [gs_wida](../04_Dialogue_Database/gs_wida.md) | `data/maps/giant_stair.json:26` |

겉모습: 인형 설정 `{"accent": "#c09a4a", "accent2": "#3a3630", "body_type": "body_f", "hair": "#5a4030", "hair_style": "hair_bun", "outfit_parts": ["belt", "rolled_sleeves", "satchel"], "skin": "#b07a58", "tunic": "#6a6a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_gs_wida`](../10_World_State_and_Flags/flags_def.md#dead_gs_wida) | [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [측량사 위다](../03_NPC_Database/gs_wida.md)(`wida`) — 인물·적 등장 조건(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 gs_wida

전체 분기: [gs_wida](../04_Dialogue_Database/gs_wida.md) · 기획 메모: 거인의 돌계단 — 계단이 해에 닿기까지 사천백 년이 걸린다는 것을 알지만 말하지 못하는 측량사.

- 언제: 거인의 돌계단의 측량사 위다에게 말 걸기(칸 33,71) — 꺼짐(`dead_gs_wida`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `dead_gs_borun`이면 → `dead`
- 말머리: `gs_met` 그리고 `dead_gs_vesna`이면 → `alone`
- 말머리: `gs_met`이면 → `met`
- 말머리: `gs_stopped`이면 → `stopped`
- 말머리: `gs_wida_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gs_wida.md#node-greet) | 시작 | 한 사람이 눈금 막대를 계단에 대고 있습니다. 「삼백마흔둘. 어제도 삼백마흔둘. [tired]그제도 삼백마흔둘.[/tired]」 측량사가 당신을 봅니다. 「올라가시게요? 끝까지는 못 가요. 끝이 매일 떨어지거든요.」 | `job`, `leave`, `who` |
| [who](../04_Dialogue_Database/gs_wida.md#node-who) | `greet` 1번; `job` 2번 | 「보룬이요. 바위 거인. 해까지 쌓겠대요.」 위다가 손을 이마에 대고 위를 봅니다. 「[slow]진심이에요.[/slow] 저도 처음엔 웃었어요. 하루 웃고, 그다음 날부터는 못 웃겠더라고요.」 | `rope`, `sums` |
| [job](../04_Dialogue_Database/gs_wida.md#node-job) | `greet` 2번 | 「길드가 보냈어요. '저게 뭐냐, 세금을 매길 수 있냐.' 그게 삼 년 전이에요. 답은 첫 주에 썼는데… [whisper]아직 안 부쳤어요.[/whisper]」 | `sums`, `who` |
| [sums](../04_Dialogue_Database/gs_wida.md#node-sums) | `who` 1번; `job` 1번; `again` 4번 | 「[drop]사천백 년.[/drop] 하루도 안 쉬고, 하나도 안 무너지면요.」 위다가 종이를 접습니다. 「그 사람은 저한테 매일 물어요. '얼마나 남았소.' 저는 매일 그래요. '어제보다 가까워요.'」 | `kind`, `rope`, `tell` |
| [tell](../04_Dialogue_Database/gs_wida.md#node-tell) | `sums` 1번 | 「알아요. 내일 말할 거예요.」 위다가 막대를 다시 댑니다. 「[tired]삼 년째 내일이에요.[/tired]」 | `leave`, `rope` |
| [kind](../04_Dialogue_Database/gs_wida.md#node-kind) | `sums` 2번 | 「거짓말은 아니에요. [slow]어제보다는 가깝잖아요.[/slow] 한 뼘이라도.」 위다가 잠깐 웃습니다. 「그런 날도 있어요. 안 무너지는 날이요.」 | `leave`, `rope` |
| [rope](../04_Dialogue_Database/gs_wida.md#node-rope) | `who` 2번; `sums` 3번; `tell` 1번; `kind` 1번; `again` 3번 | 「동쪽 벼랑에 제가 못을 박아 뒀어요. 줄만 걸면 돼요.」 위다가 빈 얼레를 들어 보입니다. 「근데 둘째 단에 사는 애가 줄을 물고 갔어요. 머리가 셋이거든요. [grin]셋이 싸우는 동안 도망쳤죠.[/grin]」 | `leave`, `vote` |
| [vote](../04_Dialogue_Database/gs_wida.md#node-vote) | `rope` 2번 | 「저를 먹을지 말지요. 둘이 찬성해야 한대요. 사자는 찬성, 염소는 반대. 용은 [whisper]'얼마 있냐'고 물었어요.[/whisper]」 | 끝 |
| [again](../04_Dialogue_Database/gs_wida.md#node-again) | 시작 | 「삼백마흔둘.」 위다가 막대를 내려놓습니다. 「뭐 달라진 거 있어요?」 | `got`, `leave`, `pushed`, `rope`, `sums` |
| [got](../04_Dialogue_Database/gs_wida.md#node-got) | `again` 1번 | 「염소 침이 묻었네요. [grin]한 서른 자는 먹었고요.[/grin]」 위다가 줄을 손으로 재어 보더니 당신에게 작은 병을 건넵니다. 「둘째 단 밑에서 주웠어요. 저보다는 쓸 데가 있겠죠.」 | 끝 |
| [pushed](../04_Dialogue_Database/gs_wida.md#node-pushed) | `again` 2번 | 위다는 오래 위를 봅니다. 「…그럼 안 무너진 날은, [slow]그분이 봐준 날이네요.[/slow]」 측량사가 셈을 적은 종이를 한 장 뒤집어, 빈 쪽에 무언가를 적습니다. 숫자가 아닙니다. | 끝 |
| [met](../04_Dialogue_Database/gs_wida.md#node-met) | 시작 | 「답을 부쳤어요. '저게 뭐냐'에는 '[slow]의자[/slow]'라고 썼고요.」 위다가 눈금 막대를 접습니다. 「'세금을 매길 수 있냐'에는 '둘이 앉아 있으니 나중에 물어보시라'고요.」 | 끝 |
| [alone](../04_Dialogue_Database/gs_wida.md#node-alone) | 시작 | 「올라갔어요, 결국. 그 사람이.」 위다가 종이를 한 장씩 접습니다. 「오늘은 안 묻더라고요. [drop]얼마나 남았는지.[/drop]」 | 끝 |
| [stopped](../04_Dialogue_Database/gs_wida.md#node-stopped) | 시작 | 「삼백마흔둘. 이제 진짜로 삼백마흔둘이에요.」 위다가 막대에 못으로 금을 긋습니다. 「[slow]끝이 있는 숫자는 오랜만이네요.[/slow]」 | 끝 |
| [dead](../04_Dialogue_Database/gs_wida.md#node-dead) | 시작 | 「얼마나 남았냐고 묻는 사람이 없어요.」 위다는 막대를 들고 서 있습니다. 재지는 않습니다. 「[drop]사천백 년이요. 그 말을 해 줄걸.[/drop]」 | 끝 |
| [leave](../04_Dialogue_Database/gs_wida.md#node-leave) | `greet` 3번; `tell` 2번; `kind` 2번; `rope` 1번; `again` 5번 | 위다는 다시 눈금 막대를 댑니다. 「삼백마흔…둘.」 | 끝 |

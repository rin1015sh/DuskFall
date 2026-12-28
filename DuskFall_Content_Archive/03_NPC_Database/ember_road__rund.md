# 다친 전령 (ember_road.rund)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 다친 전령 |
| 영어 이름 | An Injured Courier |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `courier` |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md)(퀘스트 단계 ask, 퀘스트 단계 taken, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- [3-05] 마지막 야영 `camp_sayra_act3`(마로크가 죽었으면 `letter_left` — 부관들이 그의 품에서 찾은 같은 명령, 사이라가 "단장님을 죽인 사람 옆에서 이걸 읽고 있네"): 마로크의 전령 편지 — "꼭대기에서 누군가 해에 손을 뻗으면 — 그게 누구든 — 쏘아라." 지키기 `sayra_took_oath` / 편지와 재 망토를 태우기 `sayra_cast_cloak`. `docs/story/companions.md:551`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md) | — | 18,68 | `rund` | 중립 | 항상 | [sq_rund](../04_Dialogue_Database/sq_rund.md) | `data/maps/ember_road.json:554` |

겉모습: 인형 설정 `{"hair": "#5a3a24", "skin": "#d8b090", "tunic": "#3e5a7a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_rund

전체 분기: [sq_rund](../04_Dialogue_Database/sq_rund.md) · 기획 메모: 작은 퀘스트 '열어 보지 마시오' 1단 — 다리가 부러진 전령. 봉한 상자(sealed_box)를 하루장터의 오데트에게.

- 언제: 언덕길의 다친 전령에게 말 걸기(칸 18,68) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `ask`
- 말머리: `bx_taken`이면 → `after`
- 말머리: `bx_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [ask](../04_Dialogue_Database/sq_rund.md#node-ask) | 시작 | 사당 옆에 젊은 전령이 다리를 뻗고 앉아 있습니다. 한쪽 정강이가 있어서는 안 될 자리에서 꺾여 있군요. 무릎 위에는 봉한 상자 하나가 놓여 있습니다. 「[tired]하루장터 가는 길이면… 이것 좀. [b]오데트[/b]라는 분한테요. 값은 다 받았어요.[/tired]」 | `fee`, `leg`, `leg_no`, `no`, `potion`, `take`, `what` |
| [again](../04_Dialogue_Database/sq_rund.md#node-again) | 시작 | 전령이 상자를 끌어안고 졸다가 눈을 뜹니다. 「[tired]아… 다시 오셨네요.[/tired]」 | `no`, `take`, `what` |
| [what](../04_Dialogue_Database/sq_rund.md#node-what) | `ask` 1번; `again` 2번 | 「몰라요. 전령은 안 물어봐요.」 뚜껑에는 큼직하게 '[b]열어 보지 마시오[/b]'라고 적혀 있습니다. 「[whisper]근데 밤에 귀를 대 보면요. 소리가 나요.[/whisper] 동료 녀석이 그랬어요. 열어 보자고. 그 녀석은 재망토한테 걸렸고, 저는 뛰다가 이 꼴이고요.」 | `hear`, `no`, `nohear`, `take` |
| [hear](../04_Dialogue_Database/sq_rund.md#node-hear) | `what` 1번 성공 | 안에서 나는 것은 똑딱거리는 소리가 아닙니다. 새소리입니다. 아침에만 우는 새들이 스무 마리쯤, 아주 멀리서 웁니다. 이 상자에는 누군가의 [b]아침[/b]이 들어 있습니다. | `no`, `take` |
| [nohear](../04_Dialogue_Database/sq_rund.md#node-nohear) | `what` 1번 실패 | 무언가 사각거리는 소리가 나는 것도 같고, 당신의 귀에서 피가 도는 소리 같기도 합니다. 상자는 크기에 비해 이상할 만큼 가볍습니다. | `no`, `take` |
| [leg](../04_Dialogue_Database/sq_rund.md#node-leg) | `ask` 2번 성공 | 당신이 숨을 셋 셀 때까지 참으라고 하고는 [b]둘[/b]에 당깁니다. 뚝 소리가 나고, 전령이 욕을 하다가, 웃기 시작합니다. 「[grin]셋이라면서요![/grin] 아, 발가락이 움직여요. 이거 보세요.」 | `take` |
| [leg_no](../04_Dialogue_Database/sq_rund.md#node-leg_no) | `ask` 2번 실패 | 당신이 손을 대자 전령의 얼굴이 하얘집니다. 「[tremble]그, 그만. 그냥 둘래요. 숯쟁이 아저씨가 부목을 만들어 준댔어요.[/tremble]」 | `no`, `take` |
| [potion](../04_Dialogue_Database/sq_rund.md#node-potion) | `ask` 3번 | 전령이 물약을 단숨에 비웁니다. 정강이가 제자리를 찾아 가는 소리가 듣기 좋지는 않군요. 「[surprise]이거 비싼 거잖아요![/surprise] 저 한 달 벌이인데.」 | `take` |
| [fee](../04_Dialogue_Database/sq_rund.md#node-fee) | `ask` 5번 | 전령이 주머니를 뒤집어 보입니다. 동전 여섯 닢과 단추 하나가 나옵니다. 「이게 다예요. 단추는… 그것도 드릴까요?」 | `take` |
| [take](../04_Dialogue_Database/sq_rund.md#node-take) | `ask` 4번; `again` 1번; `what` 2번; `hear` 1번; `nohear` 1번; `leg` 1번 | 전령이 상자를 두 손으로 건넵니다. 「[b]똑바로 들고 가세요.[/b] 그리고 정말로, 열지 마시고요. 저도 궁금해 죽겠어요. 나중에 알게 되면… 아니다, 안 들을래요.」 | 끝 |
| [no](../04_Dialogue_Database/sq_rund.md#node-no) | `ask` 6번; `again` 3번; `what` 3번; `hear` 2번; `nohear` 2번; `leg_no` 2번 | 「[tired]네… 다들 바쁘죠. 해도 안 지는데.[/tired]」 전령은 상자의 먼지를 소매로 닦습니다. | 끝 |
| [after](../04_Dialogue_Database/sq_rund.md#node-after) | 시작 | 전령이 부목을 댄 다리를 두드려 보입니다. 「오데트 씨가 좋아하던가요? 아, 안 들을래요. [grin]아니, 들을래요.[/grin] 아니에요.」 | 끝 |

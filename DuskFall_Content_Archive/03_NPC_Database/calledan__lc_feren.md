# 페렌 (calledan.lc_feren)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 페렌 |
| 영어 이름 | Feren |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md)(퀘스트 단계 done (완료)); [마지막 손님](../05_Quest_Database/sq_last_cup.md)(퀘스트 단계 b) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 술집 '마지막 잔' > 술집 '마지막 잔' | 44,107 | `lc_feren` | 중립 | 항상 | [sq_feren](../04_Dialogue_Database/sq_feren.md) | `data/maps/calledan.json:639` |

겉모습: 인형 설정 `{"hair": "#2a1e16", "skin": "#d0a080", "tunic": "#2e4a6a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_feren

전체 분기: [sq_feren](../04_Dialogue_Database/sq_feren.md) · 기획 메모: 마지막 손님 ② 새신랑 — 오데트를 기다린다. 봉한 상자·반지·들은 이야기.

- 언제: 왕도 칼레단의 페렌에게 말 걸기(칸 44,107) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lc_b`이면 → `done`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_feren.md#node-greet) | 시작 | 젊은 남자가 문을 보고 앉아 있습니다. 머리에는 기름을 발랐고, 주머니 위에 손을 얹고 있군요. 「늦네요. 원래 [b]늦는 사람이 아닌데.[/b] 내가 늘 늦었지.」 | `box`, `leave`, `ring`, `who` |
| [who](../04_Dialogue_Database/sq_feren.md#node-who) | `greet` 3번 | 「오데트요. 내일 결혼해요. 반지를 찾아서 여기서 만나기로 했어요.」 그가 주머니에서 반지를 꺼내 보입니다. 촛불에 비춰 보고 다시 넣습니다. 「[slow]오면 무슨 말부터 할지 다 정해 놨어요.[/slow]」 | `leave`, `say`, `years` |
| [say](../04_Dialogue_Database/sq_feren.md#node-say) | `who` 1번 | 「'늦었네.'」 그가 웃습니다. 「그 사람이 맨날 나한테 하던 말이에요. 한 번은 [grin]내가 해 보고 싶어서.[/grin]」 | `leave2`, `practice`, `same`, `years` |
| [same](../04_Dialogue_Database/sq_feren.md#node-same) | `say` 1번; `ring` 3번 | 페렌이 웃음을 터뜨렸다가, 그대로 울기 시작합니다. 「[sad]그 말은 내가 하려고 했는데.[/sad] …아직 화를 낸다는 거죠. 그럼 아직 [b]나를[/b] 기억한다는 거고.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [years](../04_Dialogue_Database/sq_feren.md#node-years) | `who` 2번; `say` 2번 | 「[slow]…알아요.[/slow]」 그가 문에서 눈을 떼지 않고 말합니다. 「초가 안 줄잖아요. 바보가 아니면 알죠. 그래도 문을 안 보고 있으면, 그 사람이 올 때 [b]내가 딴 데를 보고 있던 게[/b] 되니까.」 | `cost`, `leave`, `leave2`, `watch` |
| [cost](../04_Dialogue_Database/sq_feren.md#node-cost) | `years` 1번 | 「[tremble]…뭘 팔았다고요?[/tremble]」 당신이 이야기를 하는 동안 그는 한 번도 말을 끊지 않습니다. 다 듣고 나서 기름 바른 머리를 두 손으로 헝클어 버립니다. 「그럼 나는 [slow]늦은 게 아니라 비싼 거네.[/slow] 가면 평생 갚아야겠다.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [watch](../04_Dialogue_Database/sq_feren.md#node-watch) | `years` 2번 성공 | 그가 당신을 보고, 문을 보고, 다시 당신을 봅니다. 그러고는 열다섯 해 만에 등받이에 기댑니다. 눈을 감자마자 잠이 듭니다. 잔에 [gold]호박빛 술[/gold]이 차오릅니다. 당신은 약속대로 문을 지켜봅니다. 문은 열리지 않지만, 그가 깰 때까지 당신이 보고 있었습니다. | 끝 |
| [practice](../04_Dialogue_Database/sq_feren.md#node-practice) | `say` 3번 성공 | 「지금요?」 그가 목을 가다듬고, 빈 의자를 보고 앉습니다. 「[slow]…늦었네.[/slow]」 말하고 나서 스스로 놀란 얼굴이 됩니다. 「[b]보고 싶었어.[/b] 이게 먼저였네. 순서를 잘못 정했어요.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [box](../04_Dialogue_Database/sq_feren.md#node-box) | `greet` 1번 | 페렌이 봉인을 뜯자 술집 안에 [gold]아침[/gold]이 듭니다. 덧문은 닫혀 있는데 식탁마다 흰 빛이 놓이고, 새 한 마리가 셀마의 어깨에 앉습니다. 셀마가 닦던 잔을 떨어뜨립니다. 셀마: 「[surprise]…보여.[/surprise] 빛이, 밝은 게 보여요.」 페렌은 쪽지를 읽고 또 읽습니다. 「못 산 아침 가운데 하나. [slow]그럼 나머지도 있다는 거죠.[/slow]」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [ring](../04_Dialogue_Database/sq_feren.md#node-ring) | `greet` 2번 | 페렌이 자기 주머니에서 반지를 꺼내 나란히 놓습니다. 하나는 새것이고, 하나는 닳아서 가늘어졌습니다. 「…열다섯 해를 끼고 있었구나.」 | `dont`, `same`, `story` |
| [story](../04_Dialogue_Database/sq_feren.md#node-story) | `ring` 1번 | 당신은 그 아침을 처음부터 끝까지 이야기합니다. 이슬과 빵 냄새와 새 스무 마리까지. 페렌은 눈을 감고 듣습니다. 어느새 다른 손님들도 듣고 있군요. 「[slow]고마워요. 나도 거기 있었던 것 같아요.[/slow]」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [dont](../04_Dialogue_Database/sq_feren.md#node-dont) | `ring` 2번 | 「[slow]기다리지 말라고.[/slow]」 그가 두 반지를 겹쳐 봅니다. 가는 것이 새것 안에 쏙 들어갑니다. 「그럼 안 기다릴게요. [b]내가 갈게요.[/b] 원래 늦은 쪽이 뛰어가는 거니까.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [leave2](../04_Dialogue_Database/sq_feren.md#node-leave2) | `say` 3번 실패; `years` 2번 실패 | 「…다음에요.」 그의 눈은 다시 문으로 돌아가 있습니다. | 끝 |
| [done](../04_Dialogue_Database/sq_feren.md#node-done) | 시작 | 페렌은 이제 문을 등지고 앉아 있습니다. 머리는 엉망입니다. 「[smile]해 지면 제일 먼저 뛰어나갈 거예요.[/smile]」 | 끝 |
| [leave](../04_Dialogue_Database/sq_feren.md#node-leave) | `greet` 4번; `who` 3번; `years` 3번 | 문 쪽에서 바람 소리가 나자 그가 고개를 듭니다. 바람이었습니다. | 끝 |

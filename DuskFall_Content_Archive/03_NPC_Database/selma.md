# 눈먼 셀마 (selma)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 눈먼 셀마 |
| 영어 이름 | Blind Selma |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_selma`](../10_World_State_and_Flags/flags_def.md#dead_selma)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 손님](../05_Quest_Database/sq_last_cup.md)(퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 met, 퀘스트 단계 quest, 퀘스트 시작) |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 술집 '마지막 잔' > 술집 '마지막 잔' | 46,102 | `lc_selma` | 중립 | 항상 | [sq_selma](../04_Dialogue_Database/sq_selma.md) | `data/maps/calledan.json:617` |

겉모습: 인형 설정 `{"hair": "#b8b0a4", "skin": "#c8a080", "tunic": "#6a3a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_selma`](../10_World_State_and_Flags/flags_def.md#dead_selma) | 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 lost (실패) |

## 상황별 대사 전문

### 대화 sq_selma

전체 분기: [sq_selma](../04_Dialogue_Database/sq_selma.md) · 기획 메모: 작은 퀘스트 '마지막 손님' — 해가 멈춘 날 덧문을 닫아 둔 술집 '마지막 잔'. 손님 넷(하슬로·페렌·코빈·문지기)의 잔을 채운다.

- 언제: 왕도 칼레단의 눈먼 셀마에게 말 걸기(칸 46,102) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lc_done`이면 → `closed`
- 말머리: `lc_a` 그리고 `lc_b` 그리고 `lc_c` 그리고 `lc_d`이면 → `last`
- 말머리: `lc_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_selma.md#node-greet) | 시작 | 덧문이 모두 닫힌 술집에 촛불이 켜져 있습니다. 바 뒤의 여자는 눈을 감은 채 잔을 닦다가, 당신이 [b]문을 닫는 소리[/b]를 듣고서야 고개를 듭니다. 「[smile]문 닫아 줘서 고마워요.[/smile] 빛이 들어오면 큰일이거든. 발소리를 들으니… 처음 오는 손님이네. 열다섯 해 만에.」 | `drink`, `guests`, `why` |
| [why](../04_Dialogue_Database/sq_selma.md#node-why) | `greet` 1번 | 「그날 오후에 술 취한 양반 하나가 눈부시다고 난리를 쳐서, 덧문을 다 닫았어요. [slow]그랬더니 밖이 조용해지더라고.[/slow] 그 뒤로 나간 사람은 다 문 앞에 서 있어요. 만져 보면 따뜻하고 딱딱해. 그래서 이제 아무도 안 나가요.」 | `cask`, `guests` |
| [cask](../04_Dialogue_Database/sq_selma.md#node-cask) | `why` 2번 | 셀마가 술통을 두드립니다. 텅 빈 소리가 납니다. 「[b]진작에[/b] 떨어졌지. 잔이 비면 채울 게 없어요. 그런데 이상하지. 누가 [slow]가슴에 얹힌 얘기를 다 하고 나면[/slow], 그 사람 잔이 차 있어요. 나도 몰라. 눈이 안 보이니 소리로만 알아요.」 | `guests` |
| [guests](../04_Dialogue_Database/sq_selma.md#node-guests) | `greet` 2번; `why` 1번; `cask` 1번; `drink` 2번; `again` 2번 | 「넷이에요. [b]간판장이[/b]는 창가에서 손톱의 페인트를 파고, [b]새신랑[/b]은 문만 봐요. [b]노래하던 이[/b]는 노래를 안 하고, 구석의 [b]문지기[/b]는 이름도 안 가르쳐 줘요.」 셀마가 잔 네 개를 나란히 놓습니다. 「네 잔이 다 차면 나도 문을 닫을 거예요. 열다섯 해 동안 [slow]마감[/slow]을 못 했거든.」 | `drink`, `ok` |
| [ok](../04_Dialogue_Database/sq_selma.md#node-ok) | `guests` 1번; `gate` 1번 | 「[smile]앉아서 들어요.[/smile] 서서 들으면 다들 금방 끝내려고 하니까.」 | 끝 |
| [drink](../04_Dialogue_Database/sq_selma.md#node-drink) | `greet` 3번; `guests` 2번 | 셀마가 빈 잔을 당신 앞에 놓습니다. 「[grin]보다시피. 아니, 난 안 보이지만.[/grin] 술 대신 주사위라면 있어요. 심심하면 말해요.」 | `dice`, `guests`, `ok2` |
| [ok2](../04_Dialogue_Database/sq_selma.md#node-ok2) | `drink` 3번; `again` 4번; `closed` 2번 | 「그래요. 여기는 늘 [b]지금[/b]이니까.」 | 끝 |
| [dice](../04_Dialogue_Database/sq_selma.md#node-dice) | `drink` 1번; `again` 1번; `closed` 1번 | 셀마가 주사위 셋을 바 위에 굴립니다. 구르는 소리에 귀를 기울이는 얼굴이 즐거워 보입니다. | 끝 |
| [again](../04_Dialogue_Database/sq_selma.md#node-again) | 시작 | 「[smile]어서 와요. 문 닫고.[/smile]」 셀마가 닦던 잔을 내려놓습니다. | `dice`, `gate`, `guests`, `ok2` |
| [gate](../04_Dialogue_Database/sq_selma.md#node-gate) | `again` 3번 | 「[whisper]그날 성문을 닫은 사람이거든.[/whisper] 밖에서 사람들이 두드리는데 명령이라서 닫았대요. 나는 이름을 물었고, 그 사람은 '[slow]그런 놈은 이름이 없어도 된다[/slow]'고 했어요. 저기 여관 숙박부에는 이름 모를 병사를 부르겠다고 적은 손님도 있었다던데.」 | `ok` |
| [last](../04_Dialogue_Database/sq_selma.md#node-last) | 시작 | 술집이 달라졌습니다. 네 사람의 잔에서 [gold]호박빛 술[/gold]이 찰랑이고, 누군가 낮게 노래를 흥얼거립니다. 셀마가 술통을 두드리자 이번에는 묵직한 소리가 납니다. 「[surprise]…찼네.[/surprise] 들었어요? [slow]찼어요.[/slow]」 셀마는 다섯 번째 잔을 꺼내 당신 앞에 놓습니다. 「마지막 손님 거예요.」 | `selma`, `toast` |
| [selma](../04_Dialogue_Database/sq_selma.md#node-selma) | `last` 2번 | 셀마가 잔을 닦던 손을 멈춥니다. 「나? 나는 그날 [b]일찍[/b] 닫으려고 했어요. 여동생이 애를 낳는다고 해서. 그런데 취한 양반이 한 잔만 더 달래서.」 셀마가 웃습니다. 「[slow]그 한 잔이 열다섯 해가 됐네.[/slow] 조카가 이제 술 마실 나이겠어요.」 다섯 번째 잔 옆에, 셀마의 잔에도 술이 차 있습니다. | `toast` |
| [toast](../04_Dialogue_Database/sq_selma.md#node-toast) | `last` 1번; `selma` 1번 | 여섯 개의 잔이 부딪칩니다. 술에서는 늦은 여름 저녁의 맛이 납니다. 셀마가 바 밑에서 먼지 쌓인 병 둘을 꺼내 당신에게 밀어 줍니다. 「외상값 대신이에요. 받아요.」 그러고는 열다섯 해 만에 종을 한 번 울립니다. 「[b]마감합니다![/b] 다들 해 지면 집에 가요.」 아무도 일어나지 않습니다. 몇은 외투를 무릎에 올려놓았습니다. | 끝 |
| [closed](../04_Dialogue_Database/sq_selma.md#node-closed) | 시작 | 의자가 식탁 위에 올라가 있습니다. 네 손님은 외투를 입은 채 앉아 있고, 셀마는 열쇠를 손가락에 걸고 돌립니다. 「[smile]영업 끝났어요. 해 지면 나갈 거예요.[/smile] 그러니까 당신들이 [b]잘[/b] 좀 해 봐요.」 | `dice`, `ok2` |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [sq_feren/box](../04_Dialogue_Database/sq_feren.md#node-box) | — | 「[surprise]…보여.[/surprise] 빛이, 밝은 게 보여요.」 |

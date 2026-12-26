# 미오의 어머니 (mio_mother)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 미오의 어머니 |
| 영어 이름 | Mio's Mother |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_mio_mother`](../10_World_State_and_Flags/flags_def.md#dead_mio_mother)이(가) 켜진다. |
| 관련 퀘스트 | [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md)(퀘스트 단계 answered, 퀘스트 단계 refused) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 장소: `vartan_march` 캠프 / 미오의 천막 `docs/story/companions.md:304`
- 계기: 미오의 어머니 클릭 `docs/story/companions.md:305`
- 등장: 미오(인간 아이, 열병), 미오의 어머니(friendly) `docs/story/companions.md:307`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 22,114 | `mio_mother` | 중립 | `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) | [af_mio](../04_Dialogue_Database/af_mio.md) | `data/maps/amber_fields.json:652` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 62,87 | `mio_mother` | 중립 | 항상 | [bruna_mio](../04_Dialogue_Database/bruna_mio.md) | `data/maps/vartan_march.json:319` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_mio_mother`](../10_World_State_and_Flags/flags_def.md#dead_mio_mother) | 이름의 책 `mio_mother` — 이름의 책에 적힘 |
| [`spared_mio_mother`](../10_World_State_and_Flags/flags_stuv.md#spared_mio_mother) | 이름의 책 `mio_mother` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 af_mio

전체 분기: [af_mio](../04_Dialogue_Database/af_mio.md) · 기획 메모: 종 3 뒤 방앗간의 미오와 어머니 — 열이 내린 아이가 브루나를 찾아 경계를 넘었다. mio_keeps_bell → 브루나 결말 한 장

- 언제: 호박 평원의 미오의 어머니에게 말 걸기(칸 22,114) — `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)
- 언제: 호박 평원의 미오에게 말 걸기(칸 23,114) — `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/af_mio.md#node-greet) | `why` 1번; `bruna` 1번 | 아이는 열이 다 내렸는데도 이마에 젖은 천을 두르고 있습니다. 턱을 치켜든 걸 보니 이제는 훈장인 모양입니다. 「[proud]나 이제 안 뜨거워요. 만져 봐도 돼요. 엄마가 아무나 만지게 하지 말랬는데, 당신은 아무나 아니래요.[/proud]」 | `bell`, `bruna`, `bye`, `why` |
| [why](../04_Dialogue_Database/af_mio.md#node-why) | `greet` 2번 | 「열이 안 내릴 때 옆에 있던 사람이 여기로 갔대서요. 엄마는 고맙다고 하러 왔고, 나는 그 종 보러 왔어요. 허리에 달린 거. 소리 안 내던데. 고장 났어요?」 | `greet` |
| [bruna](../04_Dialogue_Database/af_mio.md#node-bruna) | `greet` 1번 | 브루나가 이마에서 손등을 떼는 동안, 아이는 벌써 브루나의 허리에 달린 종을 만지작거립니다. 브루나: 「[smile]식었네요. 진짜로. …이거 고장 난 거 아니에요. 차례를 기다리는 거예요. 누가 다 끝냈을 때, 잘 끝냈을 때 치는 거라서.[/smile]」 「못 끝내면요?」 그 말에 종을 쥔 브루나의 손이 멈춥니다. 브루나: 「그때도 쳐요. [slow]그때는 더 크게요.[/slow]」 | `greet` |
| [bell](../04_Dialogue_Database/af_mio.md#node-bell) | `greet` 3번 | 「[proud]브루나 아저씨가 가르쳐 줬어요. 세게 치는 게 아니래요. 치고 나서 손을 안 떼는 거래요. 끝날 때까지.[/proud]」 옆에 있던 어머니가 아이의 머리를 쓸어 넘겨 줍니다. 미오의 어머니: 「[smile]방앗간에 작은 사당을 하나 놓기로 했어요. 누가 돌볼지는 아직인데… 애가 자꾸 자기래요.[/smile]」 | `grown`, `keeper` |
| [keeper](../04_Dialogue_Database/af_mio.md#node-keeper) | `bell` 1번 | 어머니가 어쩔까 하고 아이를 봅니다. 아이는 벌써 종을 달라고 손을 내밀고 있습니다. 미오의 어머니: 「[smile]그럼 어른 될 때까지는 내가 옆에 있을게요. …종은 하나 더 만들어야겠네요. 작은 걸로.[/smile]」 | 끝 |
| [grown](../04_Dialogue_Database/af_mio.md#node-grown) | `bell` 2번 | 아이가 입을 삐죽 내밀자 어머니가 웃음을 터뜨립니다. 미오의 어머니: 「[smile]그래요. 애는 애 일을 해야죠. 뛰고, 넘어지고. 내가 할게요. 나도 사흘 밤 손을 안 뗐으니까.[/smile]」 | 끝 |
| [bye](../04_Dialogue_Database/af_mio.md#node-bye) | `greet` 4번 | 아이는 이마의 천을 풀었다가 더 단단히 고쳐 묶습니다. 「[proud]이건 안 벗을 거예요. 이겨서 받은 거니까.[/proud]」 | 끝 |

### 대화 bruna_mio

전체 분기: [bruna_mio](../04_Dialogue_Database/bruna_mio.md) · 기획 메모: [C-브루나-1] 바르탄 캠프, 열병에 걸린 아이 미오. 브루나도 못 고침. 브루나에게만 들리는 '상냥한 목소리'. 어느 갈래든 아이는 산다.

- 언제: 바르탄 영지의 미오의 어머니에게 말 걸기(칸 62,87) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`bruna_voice_answered` 또는 `bruna_voice_refused`)이면 → `mended`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bruna_mio.md#node-greet) | 시작 | 천막 안에는 다섯 살쯤 된 아이가 땀에 흠뻑 젖어 누워 있습니다. 젖은 천을 짜던 어머니가 당신을 보고 벌떡 일어섭니다. 「사제님 오신 거죠? [tremble]제발요.[/tremble] 사흘째 열이 안 내려요. 물도 자꾸 게워 내고요.」 | `bruna`, `leave`, `med_fail`, `med_ok` |
| [bruna](../04_Dialogue_Database/bruna_mio.md#node-bruna) | `greet` 1번 | 브루나가 아이의 이마에 손을 얹고 기도합니다. 끝나면 처음부터 다시 하는데, 세 번째가 되어도 아이의 숨은 그대로 가쁩니다. 브루나: 「[surprise]잠깐만요, 제가 한 줄 빼먹었나 봐요. …안 들으시네. 이런 염— 아니, 죄송해요, 어머니.[/surprise]」 그러다 브루나의 고개가 천막의 빈 구석으로 돌아갑니다. 브루나: 「저기서 누가 대답을 해요. 자기를 부르래요. 그럼 애가 안 아플 거래요. [whisper]목소리가, 참 다정해요.[/whisper]」 | `answered`, `refused` |
| [answered](../04_Dialogue_Database/bruna_mio.md#node-answered) | `bruna` 1번 | 브루나가 눈을 감고 소리 없이 누군가를 부릅니다. 그러자 손이 호박빛으로 달아오르고, 아이가 깊은 숨을 쉬더니 열이 그 자리에서 내립니다. 어머니는 아이를 끌어안고 웁니다. 브루나는 낯선 물건이라도 보듯 제 손을 뒤집어 봅니다. 브루나: 「…고맙다고 해야 하는데요, 이거. 누구 앞으로 해야 할지를 모르겠네.」 | 끝 |
| [refused](../04_Dialogue_Database/bruna_mio.md#node-refused) | `bruna` 2번 | 브루나는 빈 구석에서 겨우 눈을 뗍니다. 소매를 걷는 손이 떨리는 걸 보면, 쉬운 일이 아니었던 모양입니다. 브루나: 「그래요. 그래야죠. 자, 물 더 가져와요. 우물 제일 밑에 있는 걸로, 차가운 거. 밤새 갈아 줄 거니까.」 | `refused_long`, `refused_ok` |
| [refused_ok](../04_Dialogue_Database/bruna_mio.md#node-refused_ok) | `refused` 1번 성공 | 당신과 브루나는 밤새 번갈아 천을 갈아 줍니다. 천막 밖은 똑같은 저녁빛이지만 이쯤을 새벽이라 부르기로 했을 때, 열이 조금씩 내리기 시작합니다. 브루나는 물통에 걸터앉아 젖은 양말을 벗어 짭니다. 브루나: 「[smile]봐요. 신 없이도 되네. 발이 좀 젖을 뿐이지.[/smile]」 | 끝 |
| [refused_long](../04_Dialogue_Database/bruna_mio.md#node-refused_long) | `refused` 1번 실패 | 열은 사흘을 더 갑니다. 브루나는 그동안 자리에 눕지 않고 앉은 채로만 좁니다. 사흘째 되는 날, 아이가 눈을 뜨고 물을 달라고 합니다. 어머니가 알려 주려고 돌아보니, 브루나는 젖은 천을 손에 쥔 채 잠들어 있습니다. | 끝 |
| [med_ok](../04_Dialogue_Database/bruna_mio.md#node-med_ok) | `greet` 2번 성공 | 당신은 아이의 겉옷을 벗기고 목과 겨드랑이에 찬 천을 대 줍니다. 열은 그대로지만 가쁘던 숨이 고르게 잦아듭니다. 어머니도 곁에서 그 숨을 하나하나 세고 있습니다. 「[smile]숨소리가 달라졌어요. 고마워요. …사제님이 오시면, 그때는 열도 내릴까요?[/smile]」 | 끝 |
| [med_fail](../04_Dialogue_Database/bruna_mio.md#node-med_fail) | `greet` 2번 실패 | 아이의 이마가 불덩이 같습니다. 그런데 상처도 물린 자국도 없어서, 당신의 손은 어디를 짚어야 할지 모르고 멈춥니다. 어머니가 그 손을 보고 있습니다. 「[sad]…괜찮아요. 다들 거기서 멈추더라고요. 사제님을 찾아봐야겠어요.[/sad]」 | 끝 |
| [leave](../04_Dialogue_Database/bruna_mio.md#node-leave) | `greet` 3번 | 「[sad]…네.[/sad]」 어머니는 당신을 돌아보지 않습니다. 다 짜서 물도 안 나오는 천을 또 짜고 있습니다. | 끝 |
| [mended](../04_Dialogue_Database/bruna_mio.md#node-mended) | 시작 | 아이는 곤히 자고 있고, 이마도 다 식었습니다. 어머니는 아이가 깰까 봐 입 모양으로만 고맙다고 말합니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 아무나 만지게 하지 말라고 했었다.

`data/content/name_lines.json:40`

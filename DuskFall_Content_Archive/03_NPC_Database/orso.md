# 오르소 케인 (orso)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 오르소 케인 |
| 영어 이름 | Orso Kane |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | — |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 파티 합류 가능 |
| 전투 능력 | 동료 클래스 바드, 배경·종족 {"species": "half_orc"} |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [입장료](../05_Quest_Database/cq_orso.md)(퀘스트 단계 end_unvisited (완료), 퀘스트 단계 left, 퀘스트 단계 mother, 퀘스트 단계 returned, 퀘스트 단계 ring (완료), 퀘스트 단계 sang (완료), 퀘스트 단계 took, 퀘스트 단계 trade, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 black |
| 좋아하고 싫어하는 것 | 자유 +1, 자비 +1, 정직 +1, 잔혹 -1, 질서 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 경계 안 굳은 사람들의 물건을 파는 가수 — 매년 조금씩 수도로, 어머니가 서 있는 거리로 가까워지며. `docs/story/companions.md:574`
- 원하는 것:** 돈, 그리고 어머니를 보러 가는 '여비'. **필요한 것:** 멈춘 사람도 사람이라는 걸 인정하고, 15년 늦은 노래를 부르기. `docs/story/companions.md:575`
- 버릇:** 농담이 빨라질수록 겁먹은 것. 류트 한 줄이 늘 반음 낮다(고치지 않는다). 모든 걸 '거래'라고 부른다. 굳은 사람을 '손님'이라고 부른다. `docs/story/companions.md:576`
- 끝나지 못한 것:** 큰 해넘이제 날 아침, 칼레단. 어머니는 그가 올루네 성가대에서 노래하길 바랐고 그는 술집을 원했다. 싸우고 집을 나왔고, 그날 저녁 해가 멈췄다. 어머니는 축제 거리에서 흰 꽃을 든 채 굳어 있다. `docs/story/companions.md:577`
- 표식:** 부스러기 낙인(게임 시작 밤, 경계 근처에서 '수집' 중). `docs/story/companions.md:578`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp.json:318` |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp_amber.json:323` |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp_ash.json:317` |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp_cave.json:309` |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp_city.json:284` |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp_crag.json:337` |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp_march.json:337` |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp_marsh.json:312` |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md) | — | 17,26 | `orso` | 동료 | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `data/maps/camp_snow.json:318` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 장원 본채 > 바르탄 장원 | 60,23 | `orso` | 동료 | `act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) 그리고 꺼짐(`orso_came`) | [recruit_orso](../04_Dialogue_Database/recruit_orso.md) | `data/maps/vartan_march.json:212` |

겉모습: 몬스터·클래스 기본 인형

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_orso_camp/honest](../04_Dialogue_Database/recruit_orso_camp.md#node-honest) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [recruit_orso_camp/join](../04_Dialogue_Database/recruit_orso_camp.md#node-join) | 동료 영입: 오르소 케인 |
| [clash_orso_iren/goes](../04_Dialogue_Database/clash_orso_iren.md#node-goes) | 파티 이탈: 오르소 케인 |

## 상황별 대사 전문

### 대화 recruit_orso_camp

전체 분기: [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) · 기획 메모: [1-S06 뒤] 풀려난 오르소가 그날 밤 야영지로 찾아온다(유물을 어떻게 했는지에 따라 첫마디가 다르다). '얼마면 나를 팔 거야?' — 마음이 상했으면(cool) 하룻밤 신발을 신고 잔다(wait_orso).

- 언제: 숲속 캠프의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 언제: 밀밭 가 캠프의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 언제: 재 들판 캠프의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 언제: 바위 밑 캠프의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 언제: 성문 밖 여인숙 마당의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 언제: 옛 단 위의 캠프의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 언제: 무너진 담 밑 캠프의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 언제: 갈대섬 캠프의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 언제: 눈막이 캠프의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `wait_orso`이면 → `sleeping`
- 말머리: `orso_slept`이면 → `morning`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_orso_camp.md#node-greet) | 시작 | 모닥불 앞 제일 좋은 자리에 오르소가 앉아 있습니다. 당신 냄비에서 당신 숟가락으로 스튜를 먹는 중입니다. 「[grin][shout]오, 주인장![/shout] 문이 열려 있길래. 아, 문이 없구나, 여긴. 더 좋네.[/grin]」<br>— `orso_returned_relics`일 때: 모닥불 앞 제일 좋은 자리에 오르소가 앉아 있습니다. 당신 냄비를 안고 있는데 먹지는 않습니다. 「[grin]오, 주인장![/grin] 상자를 다 돌렸어. 한 집에 하나씩. …박수를 치는 사람이 없더라고. [slow]다들 손에 뭘 쥐고 있어서.[/slow] 그런 객석은 처음이라, 어디 말할 데가 있어야지.」<br>— `orso_took_loot`일 때: 모닥불 앞 제일 좋은 자리에 오르소가 앉아 있습니다. 당신 냄비에서 당신 숟가락으로 스튜를 먹는 중입니다. 「[grin]오, 동업자! 정산하러 왔지. 250을 혼자 다 들고 가는 건 어느 업계 관행이야?[/grin]」 농담인데, 눈은 당신 짐을 보고 있습니다. 「…편지 상자. 그거 설마 태웠어?」 | `how`, `leave`, `sold` |
| [how](../04_Dialogue_Database/recruit_orso_camp.md#node-how) | `greet` 1번 | 「[grin]연기, 냄새, 그리고 코 고는 소리. 특히 코. B플랫이야.[/grin]」 오르소가 숟가락으로 박자를 맞추다가 멈춥니다. 「[tired]…영주네 개들이 길에 나와 있더라. 낙인자는 비싸다며. 혼자 걷는 낙인자는 더 싸게 잡히고.[/tired]」 | `leave`, `sold` |
| [sold](../04_Dialogue_Database/recruit_orso_camp.md#node-sold) | `greet` 2번; `how` 1번 | 오르소가 냄비를 내려놓습니다. 웃고 있지 않습니다. 「하나만 묻자. 농담 빼고. 저녁의 집에서 나를 얼마에 사겠다고 하면, [slow]너희는 얼마부터 생각해 볼 거야?[/slow]」 | `heard`, `honest`, `join`, `joke` |
| [heard](../04_Dialogue_Database/recruit_orso_camp.md#node-heard) | `sold` 2번 | 「[wary]대사는 좋은데, 네 다른 공연 얘기를 좀 들었거든. 거기선 팔더라, 사람을.[/wary]」 오르소가 불을 한참 봅니다. 「…오늘 밤만 잘게. 신발 신고. 아침에 내가 여기 그대로 있으면, 그럼 믿어 볼게.」 | 끝 |
| [joke](../04_Dialogue_Database/recruit_orso_camp.md#node-joke) | `sold` 4번 | 「[grin]와, 상처![/grin]」 오르소가 가슴을 움켜쥐고 쓰러지는 시늉을 합니다. 그러고는 정말로 웃습니다. 「[smile]그래, 그 대답이 제일 낫네. 값을 안 부르잖아.[/smile]」 | `join`, `leave` |
| [honest](../04_Dialogue_Database/recruit_orso_camp.md#node-honest) | `sold` 3번 | 오르소가 눈을 껌뻑입니다. 「[surprise]…보통은 거기서 거짓말을 하는데.[/surprise] 이상하네. '안 팔아'보다 덜 무서워.」 그가 숟가락을 당신에게 돌려줍니다. 「그럼 약속 하나만. 들어 본 다음에, [b]나한테 먼저 말해.[/b]」 | `join`, `leave` |
| [sleeping](../04_Dialogue_Database/recruit_orso_camp.md#node-sleeping) | 시작 | 오르소가 신발을 신은 채 누워 있습니다. 눈은 감았는데, 콧노래가 너무 정확합니다. 「[whisper]자는 중이야.[/whisper]」 | 끝 |
| [morning](../04_Dialogue_Database/recruit_orso_camp.md#node-morning) | 시작 | 오르소가 앉아서 자기 두 손을 뒤집어 봅니다. 「[surprise]있네. 나 그대로 있네. 신발도 있고.[/surprise]」 그러고는 신발을 벗어 불가에 나란히 놓습니다. 「[grin]좋아. 이 극장, 마음에 들어.[/grin]」 | `join`, `leave` |
| [join](../04_Dialogue_Database/recruit_orso_camp.md#node-join) | `sold` 1번; `joke` 1번; `honest` 1번; `morning` 1번 | 「[grin]거래! 아니, 거래 말고. 뭐라고 하지, 이런 건? 아무튼 그거![/grin] 나는 목청을 대고, 너희는 불을 대고. 앞자리는 늘 내 거야.」 오르소는 벌써 류트 줄을 고르고 있습니다. 한 줄이 반음 낮습니다. | 끝 |
| [leave](../04_Dialogue_Database/recruit_orso_camp.md#node-leave) | `greet` 3번; `how` 2번; `joke` 2번; `honest` 2번; `morning` 2번 | 「[grin]그래, 그래. 난 안 움직여. 이 자리 따뜻하거든.[/grin]」 | 끝 |

### 대화 recruit_orso

전체 분기: [recruit_orso](../04_Dialogue_Database/recruit_orso.md) · 기획 메모: [1-S06] 기회주의 루트 전용 — 오드릭을 협박해 얻은 서고 열쇠(act1_odric_blackmailed)로 장원 지하실을 연다. 갇힌 도굴꾼 오르소. 문을 열어 줘도 합류하지 않는다(orso_freed) — 유물 창고까지만 동업(orso_relics), 그날 밤 캠프로 찾아온다(recruit_orso_camp).

- 언제: 바르탄 영지의 오르소 케인에게 말 걸기(칸 60,23) — `act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) 그리고 꺼짐(`orso_came`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `orso_freed`이면 → `freed`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_orso.md#node-greet) | `who` 1번; `relics` 1번; `mark` 1번; `scared` 1번 | 지하실 철창 안에서 짧은 엄니가 솟은 회녹색 하프오크가 콧노래를 부르고 있습니다. 손목에는 사슬이 감겼고, 손등에는 [gold]반쪽 해[/gold]가 있습니다. 「[grin][shout]오, 손님![/shout] 열쇠 소리 좋네. 영주님 서고 열쇠는 금고 열쇠보다 반음 높거든. 이런 귀를 여기다 가둬 두다니, 음악계의 손실이야.[/grin]」<br>— 자동 판정 `orso_scared`: 사내는 잠시도 쉬지 않고 떠드는데, 눈은 당신 허리에 달린 빵 주머니에서 떨어지지 않습니다. | `free`, `leave`, `mark`, `relics`, `scared`, `who` |
| [who](../04_Dialogue_Database/recruit_orso.md#node-who) | `greet` 1번 | 「[grin]오르소 케인! 가수, 수집가, 법적으로는 도둑. 영주님 유물 창고에서 '수집'을 좀 하다가 앙코르 도중에 잡혔지. 관객 매너가 형편없더라고.[/grin]」 | `greet` |
| [relics](../04_Dialogue_Database/recruit_orso.md#node-relics) | `greet` 2번 | 「유물 창고. 헌납된 사람들 물건이야. 반지, 편지, 아이 신발. 저녁의 집이 '쉬러 가는 분들은 물건이 필요 없다'면서 영주한테 팔아. 11년 치를. …나? 나도 같은 장사야. 경계 안에서 굳은 손님들 물건을 팔거든. 근데 그걸 남이 하니까, [shake]염병, 화가 나더라고.[/shake]」 | `greet` |
| [mark](../04_Dialogue_Database/recruit_orso.md#node-mark) | `greet` 3번 | 「[grin]해가 흔들린 밤에 생겼어. 경계 근처에서 '수집' 중이었지. 영주가 이걸 보더니 눈이 반짝! 저녁의 집이 낙인자를 비싸게 쳐준대서, 날 진열대에 올릴 생각이었던 거야. 수집가가 수집품이 되다니, 이거 노래로 만들면 팔린다니까.[/grin]」 | `greet` |
| [scared](../04_Dialogue_Database/recruit_orso.md#node-scared) | `greet` 4번 | 콧노래가 뚝 멎습니다. 「[tired][whisper]…들켰네. 사흘째 물만 먹었어.[/whisper] 배고플 때 노래가 더 잘 나온다고들 하지. 그 말 한 새끼는 배불렀을 거야.[/tired]」 | `greet` |
| [free](../04_Dialogue_Database/recruit_orso.md#node-free) | `greet` 5번 | 철창이 열리자 오르소는 손목을 문지르고, 당신을 위아래로 훑어보고, 두 걸음 물러섭니다. 「[grin]고마워, 손님! 근데 '대신'은 빼자. 나 방금 '대신'에 팔릴 뻔했거든.[/grin] 영주 목을 쥐고 열쇠를 딴 사람들이잖아, 너희. [wary]솜씨는 박수 칠 만한데, 나는 객석에서 치고 싶어.[/wary]」 | `vault` |
| [vault](../04_Dialogue_Database/recruit_orso.md#node-vault) | `free` 1번; `free` 2번 | 「바로 저기 [b]유물 창고[/b]. 앙코르를 하다 말았거든.」 오르소가 벽 너머를 턱으로 가리킵니다. 「열쇠는 너희 거고, 상자 순서는 내가 알아. 거기까지만 동업이야. [smile]거기까지만.[/smile]」 | 끝 |
| [freed](../04_Dialogue_Database/recruit_orso.md#node-freed) | 시작 | 「[grin]아직 안 갔어? 창고는 저쪽이야. 이름표 붙은 상자가 줄줄이 있는 방.[/grin]」 오르소는 벽에 걸려 있던 제 류트를 내려 먼지를 붑니다. 「난 한숨 돌리고. 사흘 만에 펴는 허리라 음이 안 맞아.」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_orso.md#node-leave) | `greet` 6번 | 「[tired]열쇠는 두고 가면 안 될까? 빵은? …그래, 뭐. 공연은 매일 저녁이야. 저녁밖에 없으니까.[/tired]」 | 끝 |

### 대화 bond_orso_1

전체 분기: [bond_orso_1](../04_Dialogue_Database/bond_orso_1.md) · 기획 메모: 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다.

- 언제: 긴 휴식 · 필요한 인물 `orso` · 우선순위 8 — [favor: orso_15] 그리고 꺼짐(`bond_orso_1`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 60 — [favor: orso_15] 그리고 꺼짐(`bond_orso_1`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_orso_1.md#node-greet) | 시작 | 오르소가 류트를 안고 빈 솥을 관객 삼아 앉아 있습니다. 「[grin]어서 와! 오늘 공연은 손님 한 분 한정, 입장료는… 뭐, 네 얼굴로 받을게. 앉아, 앉아.[/grin]」 | `ask`, `off`, `pal`, `spark` |
| [ask](../04_Dialogue_Database/bond_orso_1.md#node-ask) | `greet` 1번 | 「받지! 한 곡에 금화 둘, 슬픈 건 셋. 슬픈 게 품이 더 들거든.」 그가 줄을 고르다 멈춥니다. 「…요즘 곡 하나를 못 끝내고 있어. [whisper]너한테서 자꾸 끊겨.[/whisper] 아니, 네 얘기에서. 가사가.」 | `off`, `pal`, `spark` |
| [spark](../04_Dialogue_Database/bond_orso_1.md#node-spark) | `greet` 2번; `ask` 1번 | 농담이 나올 차례인데 나오지 않습니다. 오르소가 류트를 고쳐 안고 아주 작게, 네 마디를 칩니다. 다섯째 마디는 없습니다. 「[surprise]…여기까지. 다음은, 음, 다음 공연에. 와야 돼. [whisper]외상이니까.[/whisper][/surprise]」 | 끝 |
| [pal](../04_Dialogue_Database/bond_orso_1.md#node-pal) | `greet` 3번; `ask` 2번 | 당신의 박수는 엉뚱한 데서 터집니다. 오르소는 그때마다 노래를 멈추고 일어나 절을 합니다. 한 곡이 끝나는 데 한 시간이 걸립니다. | 끝 |
| [off](../04_Dialogue_Database/bond_orso_1.md#node-off) | `greet` 4번; `ask` 3번 | 「[grin]그것도 신청곡이지. 제목, '정적'.[/grin]」 오르소가 줄 위에 손바닥을 얹습니다. 그리고 놀랍게도 정말로 조용히 있어 줍니다. | 끝 |

### 대화 bond_orso_2

전체 분기: [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) · 기획 메모: 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다.

- 언제: 긴 휴식 · 필요한 인물 `orso` · 우선순위 8 — [favor: orso_30] 그리고 `bond_orso_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_orso_2`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 60 — [favor: orso_30] 그리고 `bond_orso_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_orso_2`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `spark_orso`이면 → `heart`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_orso_2.md#node-greet) | 시작 | 오르소가 장부를 펴 놓고 있습니다. 「너한테 받을 게 얼마인지 셈해 봤어. 물 두 모금, 목숨 세 번, 웃긴 얘기 하나. 근데 내가 줄 게 더 많네? [grin]이런 거래는 처음이라 기분이 더러워.[/grin]」 | `heart`, `pal` |
| [heart](../04_Dialogue_Database/bond_orso_2.md#node-heart) | `greet` 1번 | 오르소가 농담을 하나 시작합니다. 끝내지 못합니다. 하나 더 시작합니다. 점점 빨라지다가, 뚝 멎습니다. 「…야. 나 지금 겁먹었어. 티 나지?」 그가 장부를 덮습니다. 「[drop]거래 아니야.[/drop] 값 안 붙어. 나 너 좋아해. [whisper]아, 이거 노래로 하면 쉬운데.[/whisper]」 | `no`, `taken`, `yes` |
| [yes](../04_Dialogue_Database/bond_orso_2.md#node-yes) | `heart` 1번 | 반음 낮은 줄로, 이번에는 다섯째 마디까지 있습니다. 가사는 당신의 이름 하나뿐입니다. 후렴도 그것입니다. 「[smile]…가사가 좀 단순하지? 거장의 후기작이라 그래.[/smile]」 | `dark`, `held` |
| [dark](../04_Dialogue_Database/bond_orso_2.md#node-dark) | `yes` 1번 | 「[whisper]앙코르는 없는데.[/whisper]」 「있을걸요.」 [fade]그날 밤 솥은 관객 노릇을 그만두었습니다.[/fade] 아침에 일어나니 장부에 새 줄이 있습니다. '받을 것: 없음. 줄 것: 전부.' | 끝 |
| [held](../04_Dialogue_Database/bond_orso_2.md#node-held) | `yes` 2번 | 오르소는 당신이 깰까 봐 마지막 음을 치지 못합니다. 손가락을 줄 위에 얹은 채로 아침까지 앉아 있었다고, 그가 두고두고 생색을 냅니다. | 끝 |
| [no](../04_Dialogue_Database/bond_orso_2.md#node-no) | `heart` 3번 | 「동업자! 그럼 지분은 반반.」 오르소가 손을 내밀어 악수합니다. 조금 오래 잡고 있습니다. 「[smile]…좋은 거래야. 진짜로.[/smile]」 그날 밤 류트 소리는 늦게까지 들립니다. | 끝 |
| [taken](../04_Dialogue_Database/bond_orso_2.md#node-taken) | `heart` 2번 | 「[grin]매진이야? 이런. 입석은?[/grin]」 그가 웃다가, 웃음을 내려놓습니다. 「…괜찮아. 팔리지도 않을 걸 들고 있었는데, 말하니까 짐이 줄었네. 노래는 남았고.」 | 끝 |
| [pal](../04_Dialogue_Database/bond_orso_2.md#node-pal) | `greet` 2번 | 오르소가 0을 한참 들여다봅니다. 「…이거 무한정 외상이라는 뜻이야, 공짜라는 뜻이야?」 둘 다라고 하자 그가 장부를 가슴에 안습니다. 「[smile]제일 비싼 0이네.[/smile]」 | 끝 |

### 대화 bond_orso_3

전체 분기: [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) · 기획 메모: 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로.

- 언제: 긴 휴식 · 필요한 인물 `orso` · 우선순위 8 — `bond_orso_2` 그리고 (`orso_told_mother` 또는 `orso_confessed` 또는 `orso_lied` 또는 `orso_paid_off` 또는 `orso_took_loot` 또는 `orso_returned_relics`) 그리고 꺼짐(`bond_orso_3`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 60 — `bond_orso_2` 그리고 (`orso_told_mother` 또는 `orso_confessed` 또는 `orso_lied` 또는 `orso_paid_off` 또는 `orso_took_loot` 또는 `orso_returned_relics`) 그리고 꺼짐(`bond_orso_3`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [love: orso]이면 → `love`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_orso_3.md#node-greet) | 시작 | 오르소가 노래를 부르지 않고 가사만 읽고 있습니다. 「엄마한테 부를 거야. 열다섯 해 늦었으니까, 첫 줄은 사과로 해야겠지? 근데 [sad]사과는 운이 안 맞아.[/sad]」 | `off`, `pal` |
| [pal](../04_Dialogue_Database/bond_orso_3.md#node-pal) | `greet` 1번 | 「[smile]맨 앞줄은 박수 부대 자리가 아닌데. …특별히 허락한다.[/smile]」 오르소가 종이 귀퉁이에 의자를 하나 그립니다. 거기에 당신의 이름을 적습니다. | 끝 |
| [off](../04_Dialogue_Database/bond_orso_3.md#node-off) | `greet` 2번 | 반음 낮은 줄만은 손대지 말라고, 오르소가 고개도 들지 않고 말합니다. 당신은 이미 알고 있었습니다. | 끝 |
| [love](../04_Dialogue_Database/bond_orso_3.md#node-love) | 시작 | 오르소가 가방을 열어 보입니다. 굳은 사람들에게서 가져온 것들입니다. 이름표가 붙은 것도, 없는 것도 있습니다. 「내가 이런 놈이야. 농담으로 덮어도 여기 다 들어 있어.」 말이 느립니다. 겁먹으면 빨라지는 사람인데. 「[slow]…보고도 있을 거야?[/slow]」 | `good`, `over` |
| [good](../04_Dialogue_Database/bond_orso_3.md#node-good) | `love` 1번 | 오르소가 물건을 하나씩 짚으며 이야기합니다. 장터의 아주머니. 피리 부는 꼬마. 이름은 몰라도 자리는 다 기억하고 있습니다. 「[tremble]…평생 걸리겠는데.[/tremble]」 그렇게 하자고 하자, 그가 류트보다 먼저 당신을 [smile]안습니다.[/smile] | 끝 |
| [over](../04_Dialogue_Database/bond_orso_3.md#node-over) | `love` 2번 | 「[grin]그렇지? 나라도 그래.[/grin]」 농담이 이어질 줄 알았는데 이어지지 않습니다. 오르소가 가방을 닫습니다. 「[sad]솔직해서 좋다. 넌 늘 그게 좋았어.[/sad]」 | 끝 |

### 대화 camp_orso_act1

전체 분기: [camp_orso_act1](../04_Dialogue_Database/camp_orso_act1.md) · 기획 메모: 1막 캠프 대화(오르소).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_orso_act1.md#node-greet) | `origin` 1번; `trade` 1번; `bruna` 1번; `returned` 1번; `daily` 1번 | 오르소가 류트 줄을 고르고 있는데, 한 줄은 아무리 고쳐도 늘 반음이 낮습니다. 당신을 보자 얼굴부터 무대에 올라갑니다. 「[grin][shout]자, 손님![/shout] 앉는 건 공짜, 듣는 건 외상, 박수는 선불.[/grin]」 | `bruna`, `close`, `daily`, `leave`, `origin`, `returned`, `trade` |
| [origin](../04_Dialogue_Database/camp_orso_act1.md#node-origin) | `greet` 2번 | 「[grin]칼레단! 큰 해넘이제 날 아침에 엄마랑 대판 싸우고 나왔지. 엄마는 나를 올루네 성가대에 세우고 싶었고, 나는 술집 탁자에 서고 싶었거든. [gold]그날 저녁에 해가 멈췄어.[/gold][/grin]」 신나게 떠들며 줄을 고르던 손이 거기서 멎습니다. 「그 거리 어디에 서 있을 거야, 꽃 들고. 매년 '수집'하면서 조금씩 그쪽으로 가는데, [fade]15년째 도착을 못 했네.[/fade]」 | `greet` |
| [trade](../04_Dialogue_Database/camp_orso_act1.md#node-trade) | `greet` 3번 | 「[grin]죽은 게 아니라 멈춘 거고, 멈춘 손님은 반지를 안 껴. 양쪽 다 손해 없는 거래지![/grin]」 오르소가 두 팔을 활짝 벌리고 박수를 기다립니다. 물론 박수는 나오지 않습니다. 「[tired]…백 번쯤 한 대사인데 객석이 늘 이래. 하긴, 내 귀에도 별로야.[/tired]」 | `greet` |
| [bruna](../04_Dialogue_Database/camp_orso_act1.md#node-bruna) | `greet` 4번 | 브루나가 아까부터 오르소의 손을 노려보다가 기어이 한마디 합니다. 브루나: 「[angry]그 손으로 무덤 파 본 적은 있어요?[/angry]」 오르소: 「[grin]무덤엔 손님이 없어. 다들 서 있잖아.[/grin]」 브루나: 「그게 더 나쁜 거잖아요, [shake]이런 염—[/shake] 아니, 됐어요.」 | `greet` |
| [returned](../04_Dialogue_Database/camp_orso_act1.md#node-returned) | `greet` 5번 | 「[smile]받더니 울더라. 돈 받을 때보다 기분이 이상한데, 좋은 쪽으로 이상해. 이거 어디 적어 둬. 오르소 케인, 물건을 공짜로 돌려줌. 초연이야.[/smile]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_orso_act1.md#node-daily) | `greet` 6번 | 「[grin]유료야! 첫 곡은 외상, 둘째 곡부터는 이자. 장례식 노래만 빼고 다 돼. 그건 내 손님들이 싫어하셔.[/grin]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_orso_act1.md#node-leave) | `greet` 7번 | 「[grin]잘 자, 동업자. 내 짐은 뒤지지 말고. 아무것도 없어. 정말 없다니까?[/grin]」 | 끝 |
| [close](../04_Dialogue_Database/camp_orso_act1.md#node-close) | `greet` 1번 | 오르소가 류트로 당신의 발소리를 흉내 냅니다. 「[grin]네 등장 음악이야. 저작권은 우리 둘 거.[/grin]」 그가 마지막 음을 치는 대신 당신을 끌어당깁니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_orso_act1.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_orso_act1.md#node-close_end) | `close` 2번 | 오르소는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_orso_act2

전체 분기: [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) · 기획 메모: 2막 캠프 대화(오르소). '그 밤' = [C-오르소-2] 직후.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 20 — `act2_started` 그리고 꺼짐(`act3_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) | `confessed` 1번; `lied` 1번; `paid` 1번; `took` 1번; `daily` 1번 | 오르소가 류트를 무릎에 올려놓고도 치지 않습니다. 이 사람이 이렇게 조용한 것은 드문 일입니다. | `close`, `confessed`, `daily`, `leave`, `lied`, `paid`, `took` |
| [confessed](../04_Dialogue_Database/camp_orso_act2.md#node-confessed) | `greet` 2번 | 「[smile]열여섯 살 생일에 엄마가 달아 준 거야. 노래하는 놈은 목에 방울 하나쯤 있어야 한다고, 성가대 종 대신이라고. 15년 동안 별걸 다 팔았는데 그거 하나는 안 팔았거든.[/smile]」 오르소의 손이 목으로 올라가지만, 만져 볼 방울이 이제 거기 없습니다. 「[sad][slow]…가볍네.[/slow] 이상하게.[/sad]」 | `greet` |
| [lied](../04_Dialogue_Database/camp_orso_act2.md#node-lied) | `greet` 3번 | 「[grin]그럼, 본업인데! 표정 좋고, 박자 좋고.[/grin]」 오르소가 웃으며 류트 줄 하나를 눌렀다 놓는데, 소리가 가라앉도록 다음 농담이 나오지 않습니다. 「…그 사람이 '노래는 좋았다'고 전해 달라잖아. 내 거짓말은 벌써 잊었는데 [fade]그 말이 안 잊혀.[/fade]」 | `greet` |
| [paid](../04_Dialogue_Database/camp_orso_act2.md#node-paid) | `greet` 4번 | 「[proud]끝내긴. 돈은 외상을 미루는 거야. 장사꾼이 그걸 모를까 봐? 그 여자는 금화를 쥐고 몇 년을 더 서 있을 거고, 이자는 나한테 붙겠지.[/proud]」 | `greet` |
| [took](../04_Dialogue_Database/camp_orso_act2.md#node-took) | `greet` 5번 | 「[wary]반은 팔았고 반은 가방에 있어. 값이 안 맞아서 그래, 값이.[/wary]」 오르소가 가방을 발로 슬쩍 밀어 놓습니다. 곁에 두기 싫은 눈치입니다. 「털실 모자는 내 손으로 도로 놓고 왔잖아. 장사꾼이 왜 그랬을까.」 | `greet` |
| [daily](../04_Dialogue_Database/camp_orso_act2.md#node-daily) | `greet` 6번 | 「[grin]그러게! 매년 찔끔찔끔 가던 길을 이번엔 한 번에 가네. 뭐라고 하지? '나 왔어'? 15년 늦었으니까 꽃이라도… 아니다, [fade]꽃은 엄마가 들고 있지.[/fade][/grin]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_orso_act2.md#node-leave) | `greet` 7번 | 「잘 자, 동업자.」 | 끝 |
| [close](../04_Dialogue_Database/camp_orso_act2.md#node-close) | `greet` 1번 | 오르소가 류트로 당신의 발소리를 흉내 냅니다. 「[grin]네 등장 음악이야. 저작권은 우리 둘 거.[/grin]」 그가 마지막 음을 치는 대신 당신을 끌어당깁니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_orso_act2.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_orso_act2.md#node-close_end) | `close` 2번 | 오르소는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_orso_act3

전체 분기: [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md) · 기획 메모: 3막 캠프 대화(오르소).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 30 — `act3_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_orso_act3.md#node-greet) | `sang` 1번; `ring` 1번; `daily` 1번 | 오르소가 류트를 퉁기고 있습니다. 그런데 곡이 아니라, 반음 낮은 그 줄 하나만 자꾸 되풀이합니다. | `close`, `daily`, `leave`, `ring`, `sang` |
| [sang](../04_Dialogue_Database/camp_orso_act3.md#node-sang) | `greet` 2번 | 「[smile]성가대 저녁 노래. 엄마가 부르라고, 부르라고 하던 거. 신청곡을 15년 늦게 받았네. 해 지고 엄마가 깨면 그다음은 술집 노래야. 한 곡씩 주고받아야 공평하지.[/smile]」 | `greet` |
| [ring](../04_Dialogue_Database/camp_orso_act3.md#node-ring) | `greet` 3번 | 「주머니에.」 오르소는 주머니에 손을 얹기만 하고 꺼내 보이지는 않습니다. 「[sad][slow]무거워.[/slow] 수백 개를 팔았는데, 이렇게 무거운 건 없었어.[/sad]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_orso_act3.md#node-daily) | `greet` 4번 | 「[grin]술집 차릴 거야! 간판은 크게, 외상은 없이, 이 줄은 반음 낮은 그대로. 손님이 고치라고 하면 원래 그런 노래라고 우기고.[/grin]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_orso_act3.md#node-leave) | `greet` 5번 | 「잘 자.」 | 끝 |
| [close](../04_Dialogue_Database/camp_orso_act3.md#node-close) | `greet` 1번 | 오르소가 류트로 당신의 발소리를 흉내 냅니다. 「[grin]네 등장 음악이야. 저작권은 우리 둘 거.[/grin]」 그가 마지막 음을 치는 대신 당신을 끌어당깁니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_orso_act3.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_orso_act3.md#node-close_end) | `close` 2번 | 오르소는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 clash_orso_iren

전체 분기: [clash_orso_iren](../04_Dialogue_Database/clash_orso_iren.md) · 기획 메모: 동료의 갈등(w9_clash.py) — orso_iren

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 40 — [동행: orso] 그리고 [동행: iren] 그리고 꺼짐(`clash_orso_iren_ok`) 그리고 꺼짐(`wait_clash_orso_iren`) 그리고 `act2_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `clash_orso_iren_2`이면 → `last`
- 말머리: `clash_orso_iren_1`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/clash_orso_iren.md#node-greet) | 시작 | 오르소가 줄을 퉁기는데 셋째 줄이 오늘따라 더 낮게 울립니다. 오르소: 「어이, 흰 천 손님. 우리 엄마는 열다섯 해째 길 한복판에 서 계셔. 너희 집에선 그걸 '쉰다'고 부르더라? [shake]그럼 두고 온 놈은 뭐라고 불러 주나?[/shake]」 이렌은 바로 대답하지 못하고 숨부터 고릅니다. 이렌: 「[sad]…저희는 떠나는 분만 적었어요. 남은 분을 적는 칸은, 없었어요.[/sad]」 | `calmed`, `ignored`, `with_leaver`, `with_other` |
| [with_leaver](../04_Dialogue_Database/clash_orso_iren.md#node-with_leaver) | `greet` 1번 | 이렌이 조심스럽게 입을 엽니다. 이렌: 「[wary]…어머님 성함을, 여쭤봐도 될까요?[/wary]」 오르소는 대답 대신 줄만 퉁깁니다. 그런데 듣고 있자니, 그 소리가 어느새 노래가 되어 있습니다. | 끝 |
| [with_other](../04_Dialogue_Database/clash_orso_iren.md#node-with_other) | `greet` 2번 | 오르소가 활짝 웃습니다. 손님한테 물건 팔 때 짓는 웃음입니다. 오르소: 「[grin]그럼, 그럼! 다들 몰랐대. 나도 상자에 뭐가 들었는지 몰랐고. 몰랐다는 놈들끼리 합창이나 할까?[/grin]」 | 끝 |
| [ignored](../04_Dialogue_Database/clash_orso_iren.md#node-ignored) | `greet` 3번 실패; `greet` 4번 | 오르소는 말없이 류트를 자루에 넣습니다. 끈 묶는 소리가 유난히 큽니다. 이렌은 숨을 멈춘 채 그 끈만 보고 있습니다. | 끝 |
| [calmed](../04_Dialogue_Database/clash_orso_iren.md#node-calmed) | `greet` 3번 성공 | 이렌이 종이를 펴고 펜을 쥡니다. 그러고는 재촉하지 않고 기다립니다. 오르소: 「…성은 케인. 이름은 내가 부를 테니까 쓰지 말고 들어. 공짜야, 오늘은.」 오르소가 어머니의 이름을 노래로 부릅니다. 늘 낮던 셋째 줄이 이번에는 맞습니다. | 끝 |
| [again](../04_Dialogue_Database/clash_orso_iren.md#node-again) | 시작 | 오르소가 오늘은 불가에 와서 앉지 않습니다. 오르소: 「[stern]저 천 쓴 친구 옆에선 노래가 안 나와. 나 도망 잘 치는 거 알지? 이번엔 특별히 예고편까지 해 주는 거야. 다음엔 자리가 비어 있을 거다.[/stern]」 | `calmed2`, `warned` |
| [calmed2](../04_Dialogue_Database/clash_orso_iren.md#node-calmed2) | `again` 1번 | 오르소가 갈까 말까 하다가 엉거주춤 앉습니다. 오르소: 「…그거 긴데. 노래로 하면 짧고. 어느 쪽?」 결국 당신은 그날 밤 이야기도 듣고 노래도 듣습니다. | 끝 |
| [warned](../04_Dialogue_Database/clash_orso_iren.md#node-warned) | `again` 2번; `again` 3번 | 오르소: 「[tired]그래, 그럴 줄 알았어.[/tired]」 오르소는 손님에게 보여 주는 그 웃음조차 꺼내지 않습니다. | 끝 |
| [last](../04_Dialogue_Database/clash_orso_iren.md#node-last) | 시작 | 오르소의 자리가 비어 있고 류트 자루만 남아 있습니다. 그때 덤불 뒤에서 목소리가 들립니다. 오르소: 「[surprise]…빌어먹을, 류트를 두고 갈 수가 있어야지. 못 본 걸로 해, 응?[/surprise]」 | `goes`, `stays` |
| [stays](../04_Dialogue_Database/clash_orso_iren.md#node-stays) | `last` 1번 성공; `last` 2번 성공 | 덤불 속에서 셋째 줄이 한 번 울립니다. 정말로 음이 맞습니다. 그러고는 덤불이 조용해집니다. 오르소: 「…누가 고쳐 놓으면 도망간다고 했는데.」 잠시 뒤 오르소가 머리에 잎을 붙인 채 걸어 나옵니다. 오르소: 「[smile]늙었나 봐.[/smile]」 | 끝 |
| [goes](../04_Dialogue_Database/clash_orso_iren.md#node-goes) | `last` 1번 실패; `last` 2번 실패; `last` 3번 | 류트는 어느새 오르소의 품에 안겨 있습니다. 그런데 줄은 한 번도 퉁기지 않습니다. 오르소: 「[sad]거 봐, 진짜로 간다고 했지.[/sad]」 어둠 속으로 노래가 멀어집니다. [fade]끝까지 반음이 낮습니다.[/fade] | 끝 |

### 대화 orso_mother

전체 분기: [orso_mother](../04_Dialogue_Database/orso_mother.md) · 기획 메모: [C-오르소-3] 칼레단 축제 거리. 굳은 어머니 — 흰 꽃을 던지려는 손, 다른 손에 쪽지. 반지를 가져가기(orso_took_ring) / 노래를 불러 주기(orso_sang_for_mother).

- 언제: 구역 진입: 왕도 칼레단 구역 「orso_mother_spot」(`orso_mother_spot`) — [동행: orso]
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/orso_mother.md#node-greet) | 시작 | 축제 거리 끝에서 오르소가 걸음을 멈춥니다. 앞에는 늙은 하프오크 여인이 굳은 채 서 있습니다. 흰 꽃을 던지려고 한 손을 들었고, 입은 누군가의 이름을 부르다 말았습니다. 「[sad]…엄마. 집 나와서 여기까지 15년 걸렸네. 빨리 온 편이지?[/sad]」 | `note` |
| [note](../04_Dialogue_Database/orso_mother.md#node-note) | `greet` 1번 | 쪽지에는 이렇게 적혀 있습니다. '오르소. 올해 이름 읽기 끝나면 술집에 가 볼게. 네 노래 들으러. 성가대 얘기는 안 할게. — 엄마' 오르소가 어머니의 굳은 입 모양을 천천히 따라 해 봅니다. 「[sad][slow]오. 르. 소.[/slow][/sad]」 | `ring`, `sing` |
| [ring](../04_Dialogue_Database/orso_mother.md#node-ring) | `note` 1번 | 오르소가 어머니 손가락의 반지를 잡습니다. 수백 번은 해 본 일일 텐데, 손이 자꾸 미끄러집니다. 「[sad]…왜 이렇게 안 빠져. [shake]시발.[/shake][/sad]」 그러다 반지가 빠집니다. 「[sad]기념품이야. 수집가는 늘 하나쯤 남기거든.[/sad]」 농담인데 웃는 사람이 없습니다. 반지가 있던 자리에는 눌린 자국이 하얗게 남았습니다. | 끝 |
| [sing](../04_Dialogue_Database/orso_mother.md#node-sing) | `note` 2번 | 오르소가 노래를 부릅니다. 술집 노래가 아니라 [wave]올루네 성가대의 저녁 노래[/wave], 15년 동안 부르지 않은 노래입니다. 악기 줄 하나가 반음 낮은데도 고치지 않고 끝까지 갑니다. 노래가 끝나고도 반지에는 손을 대지 않습니다. 「[sad]술집 노래는 술집에 와서 들어, 엄마. 온다며. 오늘은 엄마 노래야.[/sad]」 | 끝 |

### 대화 orso_relics

전체 분기: [orso_relics](../04_Dialogue_Database/orso_relics.md) · 기획 메모: [C-오르소-1] 바르탄 장원 유물 창고. 헌납된 이들의 물건 11년 치. 챙기기(orso_took_loot) / 피난민 캠프에 돌려주기(orso_returned_relics) / 두기(orso_left_relics).

- 언제: 구역 진입: 바르탄 영지 구역 「relic_vault」(`relic_vault`) · 필요한 인물 `orso` — ([동행: orso] 또는 `orso_freed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/orso_relics.md#node-greet) | `tis` 1번 | 창고 선반마다 이름표가 붙은 상자가 빼곡합니다. 상자 안에는 반지와 편지, 털실 모자 같은 것이 들어 있습니다. 오르소가 휘파람을 붑니다. 「[grin]이야, 11년 치! 영주님 금고 이자보다 낫겠는데. 자, 동업자, 어떻게 나눌까? 반반? 아니면 내가 감정 수수료 얹어서 6할?[/grin]」 | `left`, `returned`, `tis`, `took` |
| [tis](../04_Dialogue_Database/orso_relics.md#node-tis) | `greet` 1번 | 상자 하나를 집어 든 티스가 이름표를 보고 그대로 굳어 버립니다. 티스: 「[surprise][tremble]…'바렌'.[/tremble] 이다 아줌마 남편이야. 이 반지.[/surprise]」 오르소도 휘파람을 그칩니다. 「아는 사람이야? 그럼 이건 빼 줄게. 나도 그 정도 예의는 있어.」 | `greet` |
| [took](../04_Dialogue_Database/orso_relics.md#node-took) | `greet` 2번 | 「[grin]역시 동업자, 말이 통하네. 이름표야 떼면 그만이고, 편지는 불쏘시개, [fade]반지는—[/fade][/grin]」 신이 나서 상자를 열던 오르소의 손이 멎습니다. 안에 든 것은 아주 작은 털실 모자입니다. 오르소는 그것만 선반에 도로 올려놓습니다. 「…이건 안 팔려. 가자.」 | 끝 |
| [returned](../04_Dialogue_Database/orso_relics.md#node-returned) | `greet` 3번 | 「[surprise][b]돌려준다고? 이걸? 공짜로?[/b][/surprise]」 오르소가 펄쩍 뛰더니, 이름표를 하나씩 뒤집어 보면서 말이 느려집니다. 「…하긴, 이름 붙은 물건은 잘 안 팔려. 그래, 그래, 돌려주자고. 대신 내가 들고 간다. 박수는 나한테 오게.」 | 끝 |
| [left](../04_Dialogue_Database/orso_relics.md#node-left) | `greet` 4번 | 「[tired]아깝다. 아까워 죽겠는데… 이상하게 손이 안 가긴 하네. 남이 턴 집을 또 터는 건, 뭐랄까, 앙코르도 없는데 다시 나가는 거지. 품위가 없어.[/tired]」 | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [camp_last_night/orso](../04_Dialogue_Database/camp_last_night.md#node-orso) | — | 「[grin]끝나면 술 한잔! 내가 산다. 외상도 아니고, 거래도 아니고, 그냥 산다고.[/grin]」 |
| 대화 [camp_last_night/orso](../04_Dialogue_Database/camp_last_night.md#node-orso) | [동료가 가장 많이 본 표식: orso_freedom] | 「[grin]너 때문에 손님들이 다 깨어나면 난 뭘 파냐? [shout]폐업이야, 폐업![/shout] …축하해. 나 이런 축하 잘 안 해.[/grin]」 |
| 대화 [camp_last_night/orso](../04_Dialogue_Database/camp_last_night.md#node-orso) | [동료가 가장 많이 본 표식: orso_mercy] | 「[smile]넌 사람 값은 안 깎더라. 나 같은 놈이 제일 곤란해하는 손님이야.[/smile]」 |
| 대화 [camp_last_night/orso](../04_Dialogue_Database/camp_last_night.md#node-orso) | [동료가 가장 많이 본 표식: orso_cruelty] | 「농담 하나 할까? …아니다. 네 앞에서는 요즘 농담이 빨라져. 그게 무슨 뜻인지는 [whisper]나만 알고 있을게.[/whisper]」 |
| 대화 [camp_last_night/orso_1](../04_Dialogue_Database/camp_last_night.md#node-orso_1) | — | 「[grin]선금은? …됐다. 외상으로 해 줄게. 평생 외상 준 적 없는데. 네 박자에 들어갈 테니까, 틀리지나 마.[/grin]」 |
| 대화 [camp_last_night/orso_2](../04_Dialogue_Database/camp_last_night.md#node-orso_2) | — | 「[grin][b]있지![/b] 한 줄이 반음 낮은 걸로. 왕이 조율해 달라고 하면 어떡하지? 왕한테도 출장비 받아도 되나?[/grin]」 |
| 대화 [camp_last_night/orso_3](../04_Dialogue_Database/camp_last_night.md#node-orso_3) | — | 「[smile]고치면 누가 난 줄 알아. 엄마는 이 소리로 날 찾거든. [whisper]부엌에서도.[/whisper][/smile]」 |
| 대화 [camp_last_night/orso_love](../04_Dialogue_Database/camp_last_night.md#node-orso_love) | — | 「거의. 끝 소절만 비워 놨어.」 |
| 대화 [debt_collector/give_orso](../04_Dialogue_Database/debt_collector.md#node-give_orso) | — | 「[surprise]…뭐? 하. 그래, 거래지. 나라도 그랬을 거야. [fade]아마.[/fade][/surprise]」 |
| 대화 [debt_collector/give_orso](../04_Dialogue_Database/debt_collector.md#node-give_orso) | — | 「[sad]이건 팔지 마. [slow]반음 낮은 줄 하나는 원래 그런 거야.[/slow][/sad]」 |
| 대화 [night_anchor/orso](../04_Dialogue_Database/night_anchor.md#node-orso) | — | 「이상해. 반음이 아니라 [slow]반의반음[/slow]이야. 세상이 줄을 조금 감은 거 같아.」 |
| 대화 [night_anchor/orso](../04_Dialogue_Database/night_anchor.md#node-orso) | [love: orso] | 「새 노래 제목 정했어. '손가락 한 마디'. 해가 움직인 거리이면서…」 |
| 대화 [night_anchor/orso](../04_Dialogue_Database/night_anchor.md#node-orso) | 꺼짐([favor: orso_0]) | 「[grin]영웅담 한 곡 써 줄까? 이름은 비워 둘게. 누가 살지 모르니까.[/grin]」 |
| 대화 [night_border/orso](../04_Dialogue_Database/night_border.md#node-orso) | — | 「[grin]경계 안 제일 큰 장점이 뭔 줄 알아? 해 질 때까지만 공연한다고 계약하면 평생직장이야.[/grin]」 |
| 대화 [night_border/orso](../04_Dialogue_Database/night_border.md#node-orso) | [love: orso] | 「[whisper]저거 조명 담당이야. 우리 둘 비추라고 내가 매수했어.[/whisper]」 |
| 대화 [night_border/orso](../04_Dialogue_Database/night_border.md#node-orso) | 꺼짐([favor: orso_0]) | 「여기선 내 물건 내가 챙겨야 해서. 누구 얘긴 아니고.」 |
| 대화 [night_tithe/orso](../04_Dialogue_Database/night_tithe.md#node-orso) | — | 「오늘은 북이야. 줄은 뜯기 싫어서.」 |
| 대화 [night_tithe/orso](../04_Dialogue_Database/night_tithe.md#node-orso) | [love: orso] | 「농담 하나 할까? 없어. [slow]하나도 없네.[/slow]」 |
| 대화 [night_tithe/orso](../04_Dialogue_Database/night_tithe.md#node-orso) | 꺼짐([favor: orso_0]) | 「[grin]오, 손님! 오늘은 정기 휴업인데.[/grin]」 |
| 대화 [orso_toll/orso](../04_Dialogue_Database/orso_toll.md#node-orso) | — | 「[sad][whisper]…입장료였어. 내가 그렇게 불렀지. 노래 한 곡에 반지 하나.[/whisper][/sad]」 |
| 대화 [orso_toll/confessed](../04_Dialogue_Database/orso_toll.md#node-confessed) | — | 「[sad][drop]내가 가져갔어.[/drop] 칼레단 갈 여비로 팔아서, 이제 없어.[/sad]」 |
| 대화 [orso_toll/confessed](../04_Dialogue_Database/orso_toll.md#node-confessed) | — | 「[sad]이건 우리 엄마가 준 거야. 반지값은 못 돼. 그래도 받아.[/sad]」 |

## 대화가 끝난 뒤의 한마디

| 대화 | 조건 | 원문 |
|---|---|---|
| [calledan_arrival](../04_Dialogue_Database/calledan_arrival.md) | 조건 없음(항상) | …우리 엄마가 저 거리 어딘가에 있어. 흰 꽃을 들고. |
| [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) | `db_bell_sold` | 파는 건 그렇다 쳐, 거래는 거래니까. 근데 동업자, 애가 끝까지 보고 있었잖아. 나는 그런 객석 앞에서는 못 팔아. |
| [lg_taul](../04_Dialogue_Database/lg_taul.md) | 조건 없음(항상) | 서른한 명 이름을 다 외우고 있더라. 나도 굳은 손님들 이름, 받아 적어 둘걸. 몇이나 되더라, 내가 아는 건. |
| [lm_after](../04_Dialogue_Database/lm_after.md) | `lm_sand_burned` | 이야, 등불 장사 망했네! 밧줄 하나면 다들 저렇게 걷는데, 여태 그걸 돈 받고 팔았단 말이지. |
| [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | 조건 없음(항상) | 하루 빌려주고 창 두 자루라! 이야, 이런 이자면 나도 그 집하고 동업하지. |
| [nh_gert](../04_Dialogue_Database/nh_gert.md) | `nh_wyvern_left` | 미안하면 미안하다고 하면 되는데, 저 사람은 활을 내려놓네. |
| [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) | `nh_wyvern_left` | 들었어? 껍데기 안에서 대답을 하더라니까! 이야, 아직 나오지도 않은 녀석이 무대 체질이야. |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `banter_silver_bell` | `orso_confessed` | 브루나 오스케: 은방울, 줬다면서요.<br>오르소 케인: 장례 사제한테 칭찬받으니까 이상하네.<br>브루나 오스케: 칭찬 아니에요. …조금은 맞고. |
| `banter_price_on_me` | 항상 | 오르소 케인: 아가씨 아버지가 날 팔려고 했어.<br>레오닉 바르탄: …압니다. 장부에 있었습니다. 값이 꽤 나가더군요.<br>오르소 케인: 그건 좀 기분 좋네. |
| `banter_partners` | 항상 | 오르소 케인: 목소리 흉내로 돈 번다며. 동업할까? 내가 물건, 네가 사연.<br>티스 마르로우: …난 그만뒀어요.<br>오르소 케인: 나도 그 말 백 번 했어. |
| `banter_flat_string` | 항상 | 이세른 몰라스: 셋째 줄이 반음 낮아요.<br>오르소 케인: 알아.<br>이세른 몰라스: 고쳐 줄까요?<br>오르소 케인: 누가 고치면 도망갈 거야. 진짜로. |
| `banter_customers` | 항상 | 토르방 하르크: 그 사람들을 손님이라고 부르지 마라.<br>오르소 케인: 그럼 뭐라고 불러. 이름을 모르는데.<br>토르방 하르크: 그럼 물어봐.<br>오르소 케인: …대답을 못 하잖아.<br>토르방 하르크: 그래도. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| 마지막 전투의 약속 발동(상대 vesperon) | 네 박자에 들어간다. 하나, 둘— | `data/content/vows.json:103` |

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `orso_walked` | 깃발 `orso_walked_out` | 오르소는 류트를 들고 떠났습니다. 셋째 줄은 끝내 고치지 않았습니다. 그래야 누가 고쳐 주겠다며 [slow]말을 걸어올 테니까요.[/slow] |
| `orso_1` | (깃발 `orso_given_to_house` 그리고 깃발 `world_sun_set`) | 쉼터의 줄 끝에서 오르소가 깨어났습니다. 첫마디는 이랬습니다. 오르소: 「류트 어딨어?」 반음 낮은 줄은 그대로 반음 낮았습니다. |
| `orso_2` | 깃발 `orso_given_to_house` | 오르소는 류트도 없이 쉼터의 줄 끝에 서 있습니다. 입은 [fade]노래하던 모양 그대로입니다.[/fade] |
| `orso_3` | (깃발 `orso_sang_for_mother` 그리고 깃발 `world_sun_set`) | 축제 거리의 늙은 여인이 깨어나 들고 있던 흰 꽃을 던졌습니다. 그날 밤 칼레단의 한 술집에는, 맨 앞자리에 앉아 말없이 노래를 듣는 손님이 있었습니다. 성가대 이야기는 [slow]꺼내지 않았습니다.[/slow] |
| `orso_4` | (깃발 `orso_took_ring` 그리고 깃발 `world_sun_set`) | 어머니는 깨어나 손가락의 빈자리를 오래 만졌습니다. 오르소는 끝내 반지를 돌려주러 가지 못했습니다. 주머니 속의 그 반지는 [slow]해마다 무거워집니다.[/slow] |
| `orso_5` | (깃발 `orso_confessed` 그리고 깃발 `world_sun_set`) | 페란의 아내가 깨어나 보니, 남편 목에 작은 은방울 목걸이가 걸려 있었습니다. 그것이 누구 것이었는지, 아내는 [slow]끝내 알지 못했습니다.[/slow] |
| `orso_6` | 깃발 `world_endless` | 오르소는 칼레단의 축제 거리에서 매일 노래합니다. 손님은 모두 굳어 있습니다. 오르소는 지금까지 만난 관객 중에 제일 좋다고 말합니다. 반음 낮은 줄은 [slow]고치지 않았습니다.[/slow] |
| `orso_7` | 항상(앞의 것이 모두 안 맞을 때) | 오르소는 다시 '수집'을 시작했습니다. 다만 [b]이름표[/b]가 붙은 물건은 팔지 않습니다. 동업자들은 그걸 이상하게 여깁니다. |
| `love_orso_sun` | 깃발 `world_sun_set` | 오르소의 노래는 끝 소절이 매번 다릅니다. 완성된 걸 들려 달라고 하면, 그는 아직 멀었다고 합니다. [smile]평생 걸릴 거라고, 아주 기쁘게 말합니다.[/smile] |
| `love_orso_endless` | 깃발 `world_endless` | 굳은 관객들 사이에 움직이는 사람이 하나 있습니다. 맨 앞줄에 앉아 엉뚱한 데서 박수를 칩니다. 오르소는 그때마다 [smile]일어나 절을 합니다.[/smile] |

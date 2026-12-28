# 길 잃은 아이 (ashbrook_vale.winny)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 길 잃은 아이 |
| 영어 이름 | A Lost Child |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `red_door` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md)(퀘스트 단계 alone (실패), 퀘스트 단계 lost, 퀘스트 단계 walk, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 15년간 · 황혼 경계가 해마다 몇 리씩 밖으로 밀려남. 경계 안 땅을 잃은 **회색귀 고블린**·짐승들이 변경으로 밀려남 · `docs/story/00_overview.md:59`
- └→ 고블린은 굶주린 피난민이다 (진실 3 — 땅을 잃은 자들) `docs/story/00_overview.md:165`
- 놓치면: 2막을 넘기면 고요골은 3막 시점에 '빛을 다 잃은 마을'(로웨나 포함) — 티스는 3막 첫 캠프에서 그 소식을 표식의 목소리로 '듣는다'(가장 아픈 갈래 — 플래그 없음). `docs/story/companions.md:173`
- · 3 센 욕 · 이성을 잃은 순간, 입이 험한 사람 · 시발 · fuck · `docs/story/VOICE_GUIDE.md:94`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | — | 66,88 | `winny` | 중립 | 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`) | [sq_winny](../04_Dialogue_Database/sq_winny.md) | `data/maps/ashbrook_vale.json:682` |

겉모습: 인형 설정 `{"body_mul": {"head_r": 1.16}, "hair": "#a05a2a", "skin": "#e0b898", "template": "small", "tunic": "#c86a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_winny

전체 분기: [sq_winny](../04_Dialogue_Database/sq_winny.md) · 기획 메모: 작은 퀘스트 '집이 어느 쪽이야' — 길 잃은 아이. 안아서·손잡고·개를 앞세워·혼자 보내기. wn_walk가 켜지면 아이는 집 앞에 가 있다.

- 언제: 잿개울 골짜기의 길 잃은 아이에게 말 걸기(칸 66,88) — 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `wn_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_winny.md#node-greet) | 시작 | 길가 돌 위에 여섯 살쯤 된 아이가 앉아 있습니다. 신발은 양쪽을 바꿔 신었고, 뺨에는 울다 만 자국이 있습니다. 「[wary]…우리 집이 어느 쪽이야?[/wary]」 | `busy`, `how`, `look` |
| [again](../04_Dialogue_Database/sq_winny.md#node-again) | 시작 | 아이가 아직 그 돌 위에 앉아 있습니다. 이번에는 신발을 제대로 신었습니다. 「[wary]우리 집 찾았어?[/wary]」 | `alone`, `busy`, `carry`, `dog`, `hand`, `look` |
| [look](../04_Dialogue_Database/sq_winny.md#node-look) | `greet` 1번; `again` 4번; `how` 1번; `how` 2번 | 아이가 손가락을 하나씩 꼽습니다. 「문이 [b]빨개[/b]. 할아버지가 칠했어. 나 태어나기 전에. 그리고 콩이가 짖어. 콩이는 우리 개야. 그리고… 물소리 나.」 꼽을 손가락이 떨어지자 아이는 주먹을 쥡니다. | `alone`, `busy`, `carry`, `dog`, `hand` |
| [how](../04_Dialogue_Database/sq_winny.md#node-how) | `greet` 2번 | 「엄마가 [whisper]뛰어[/whisper] 했어. 그래서 뛰었어. 뒤를 봤는데 엄마가 없었어.」 아이는 발끝으로 돌을 콩콩 찹니다. 「[sad]내가 너무 빨리 뛰었나 봐.[/sad]」 | `look` |
| [carry](../04_Dialogue_Database/sq_winny.md#node-carry) | `again` 1번; `look` 1번 | 아이는 생각보다 가볍습니다. 처음에는 뻣뻣하게 굳어 있더니, 몇 걸음 만에 당신의 어깨에 턱을 올려놓습니다. 「[smile]와, 높다. 물 보여![/smile]」 아이가 가리키는 쪽은 다리 서쪽의 개울가입니다. | 끝 |
| [hand](../04_Dialogue_Database/sq_winny.md#node-hand) | `again` 2번; `look` 2번 | 아이가 당신의 손가락 두 개를 꽉 쥐고 걷기 시작합니다. 갈림길마다 멈춰 서서 코를 킁킁거립니다. 「여기 아니야. …여기도 아니야. [smile]여기다![/smile] 물 냄새!」 아이가 끄는 쪽은 다리 서쪽의 개울가입니다. | 끝 |
| [dog](../04_Dialogue_Database/sq_winny.md#node-dog) | `again` 3번; `look` 3번 | 아이가 벌떡 일어섭니다. 「[surprise]콩이 봤어?![/surprise]」 멀리서 개 한 마리가 짖자, 아이가 두 손을 모아 소리칩니다. 「[shout]콩이야아![/shout]」 짖는 소리가 두 배로 커집니다. 다리 서쪽, 개울가입니다. | 끝 |
| [alone](../04_Dialogue_Database/sq_winny.md#node-alone) | `again` 5번; `look` 4번 | 아이는 당신의 얼굴을 한참 보다가 돌에서 내려옵니다. 「…응.」 그러고는 길을 따라 걸어갑니다. 갈림길에서 한 번 멈추고, 당신이 아는 한 틀린 쪽으로 갑니다. | 끝 |
| [busy](../04_Dialogue_Database/sq_winny.md#node-busy) | `greet` 3번; `again` 6번; `look` 5번 | 「응. 나 [b]여기[/b] 있을게.」 아이가 돌을 손바닥으로 탁탁 두드립니다. 당신이 잊어버릴까 봐 그러는 것 같습니다. | 끝 |

# 점등인 카일렌 모르 (lamplighter)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 점등인 카일렌 모르 |
| 영어 이름 | Kailen Mor, the Lamplighter |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `gate_lamp` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [점등인 카일렌 모르](../08_Combat_and_Character_Database/monsters.md#lamplighter) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lamplighter`](../10_World_State_and_Flags/flags_def.md#dead_lamplighter), [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open)이(가) 켜진다. |
| 관련 퀘스트 | [등불 값](../05_Quest_Database/cq_leonic.md)(퀘스트 단계 broken, 퀘스트 단계 lamp_out (완료), 퀘스트 단계 lord (완료), 퀘스트 단계 paid, 퀘스트 단계 renegotiated, 퀘스트 단계 son (완료)); [해시계탑](../05_Quest_Database/mq_gnomon.md)(퀘스트 단계 lamp); [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 bells, 퀘스트 단계 wick); [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md)(퀘스트 단계 bells, 퀘스트 단계 wick, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 레오닉 — 점등인 = 거두는 '손', 옛 신하 · **받아들임** · 점등인 **카일렌 모르**: 칼레단 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람이 이제 저녁에 사람을 거둔다. 3막 해시계탑 문지기(새 몬스터, CR 9). 레오닉의 눈을 빌린 이유는 경계 밖을 보기 위해 — 헌납할 마을을 고르려고 · `docs/story/00_overview.md:297`
- 새 몬스터(개념만):** 호박 망령(굳은 사람이 그림자가 길어질 때 움직임 — 바탕 좀비/와이트, CR 1~4), 늘어진 그림자(바탕 구울+은신, CR 1/2~2), 황혼 물든 마법사(바탕 priest/cultist_fanatic, CR 3~7), 재망토 기사(바탕 bandit_captain+팔라딘 주문, CR 3~5), 점등인 카일렌(바탕 와이트+마법, CR 9), 해시계 수호자(바탕 쇠 골렘, CR 10), 베스페론(새, CR 12 — 전투는 피할 수 있음). `docs/story/00_overview.md:343`
- 도운 자: 이세른(계산), 점등인 카일렌 모르(옛 궁정 점등관 — 사람을 거두는 '손'), 세레이 담(목소리의 사제), 마렌 등 닻으로 자원한 충신들. `docs/story/00_overview.md:80`
- 6. 캠프지기 이름(우르사), 재망토 기사단장(마로크 엘스), 저녁의 집 원장(세레이 담), 점등인(카일렌 모르), 수도(칼레단) 같은 새 고유명. `docs/story/00_overview.md:393`
- 등장: 점등인 카일렌 모르(환영 — 전투 불가) `docs/story/02_act2.md:251`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 133,64 | `lamplighter` | 중립 | 항상 | [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) | `data/maps/calledan.json:1466` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lamplighter`](../10_World_State_and_Flags/flags_def.md#dead_lamplighter) | 이름의 책 `lamplighter` — 이름의 책에 적힘<br>코드 `brand` — 맡긴 눈을 돌려받는 조건 |
| [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open) | 대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) — 시작 노드 갈림(settled)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#calledangate_shade_0)(`gate_shade_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#calledangate_shade_0)(`gate_shade_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#calledangate_shade_0)(`gate_shade_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#calledangate_shade_0)(`gate_shade_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 이동 → 해시계탑 — 맵 이동 칸 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood13` — 빛과 색이 바뀜<br>컷신 `calledan_gate`([왕도 칼레단](../02_World_and_Maps/calledan.md)) — 컷신 조건(꺼져 있어야 함) |
| [`spared_lamplighter`](../10_World_State_and_Flags/flags_stuv.md#spared_lamplighter) | 이름의 책 `lamplighter` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [gnomon_gate/kept](../04_Dialogue_Database/gnomon_gate.md#node-kept) | 평화: 점등인 카일렌 모르이(가) 중립이 됨 |
| [gnomon_gate/house_door](../04_Dialogue_Database/gnomon_gate.md#node-house_door) | 평화: 점등인 카일렌 모르이(가) 중립이 됨 |
| [gnomon_gate/lamp_down](../04_Dialogue_Database/gnomon_gate.md#node-lamp_down) | 평화: 점등인 카일렌 모르이(가) 중립이 됨 |
| [gnomon_gate/fight](../04_Dialogue_Database/gnomon_gate.md#node-fight) | **전투 시작/적대**: 점등인 카일렌 모르와 그 세력 |
| [gnomon_gate/night_paid](../04_Dialogue_Database/gnomon_gate.md#node-night_paid) | 평화: 점등인 카일렌 모르이(가) 중립이 됨 |
| [lamplighter_bells/cleanse_ally](../04_Dialogue_Database/lamplighter_bells.md#node-cleanse_ally) | 동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [lamplighter_bells/cleanse_self](../04_Dialogue_Database/lamplighter_bells.md#node-cleanse_self) | 동료 관계(본 일의 표식): 희생(`sacrifice`) |
| [lamplighter_bells/debt](../04_Dialogue_Database/lamplighter_bells.md#node-debt) | 동료 관계(본 일의 표식): 희생(`sacrifice`) |

## 상황별 대사 전문

### 대화 gnomon_gate

전체 분기: [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) · 기획 메모: [3-06]·[C-레오닉-3] 해시계탑 정문 광장. 점등인 카일렌 모르(문지기 보스)와 오드릭 바르탄. 레오닉의 마지막 선택.

- 언제: 왕도 칼레단의 점등인 카일렌 모르에게 말 걸기(칸 133,64) — 조건 없음(항상)
- 언제: 구역 진입: 왕도 칼레단 구역 「lamp_front」(`lamp_front`) · 필요한 인물 `lamplighter` · 조건이 맞는 동안 되풀이 — 꺼짐(`gate_open`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `gate_open`이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) | `leonic` 6번; `opened` 1번; `lamps` 1번; `price` 2번; `names_alone` 1번 | 정문 앞 가장 큰 등 아래에 점등인이 서 있습니다. 그 곁에는 오드릭 바르탄과 저녁의 집 수사 둘, 그리고 사슬에 묶인 바르탄 사람 열 명이 있습니다. 땅이 먹혀 가는 영주가 왕에게 마지막 헌납을 하러 온 것입니다. 「기다렸습니다, 반쪽 해의 손님들. 이 문은 해 질 녘에만 열립니다. 그런데 해가 지지를 않는군요.」<br>— (`leonic_opened_land` 또는 `odric_freed_ten`)일 때: 정문 앞 가장 큰 등 아래에 점등인이 서 있습니다. 바닥에는 빈 사슬이 늘어져 있고, 풀려난 열 사람은 성벽 쪽에 모여 서로의 손목을 문질러 주고 있습니다. 「헌납은 물리셨군요. 그래도 문은 문입니다. 해 질 녘에만 열립니다.」 | `fight`, `house_door`, `lamp_down`, `lamps`, `leonic`, `names_alone`, `not_yet`, `price`, `tunnel` |
| [leonic](../04_Dialogue_Database/gnomon_gate.md#node-leonic) | `greet` 3번 | 오드릭 바르탄: 「[stern]레오닉. 네가 저자와 맺은 계약 이야기는 들었다. 그사이에도 영지는 먹히고 있다. 이천이 사는 땅이.[/stern]」 레오닉은 모자챙을 꽉 쥐고 있습니다. 레오닉: 「[sad]…압니다, 아버지. [slow]그래서 왔습니다.[/slow][/sad]」 | `greet`, `kept`, `lamp_out`, `names`, `odric_refuses`, `opened` |
| [odric_refuses](../04_Dialogue_Database/gnomon_gate.md#node-odric_refuses) | `leonic` 2번 실패; `leonic` 3번 실패 | 오드릭 바르탄: 「[stern]셈도 할 줄 모르는 아이에게 이천 명을 맡기라는 말인가.[/stern]」 그 말에 레오닉이 한 걸음 나섭니다. 레오닉: 「[stern]송구합니다만 아버지, 셈은 제가 더 잘합니다. [b]이천 명을 다 살리는[/b] 셈을요.[/stern]」 오드릭은 대꾸할 말을 찾습니다. 하지만 찾지 못한 모양입니다. | `fight`, `opened` |
| [opened](../04_Dialogue_Database/gnomon_gate.md#node-opened) | `leonic` 2번 성공; `leonic` 3번 성공; `odric_refuses` 1번 성공; `names` 1번 | 오드릭이 딸에게 사슬 열쇠를 건넵니다. 손이 떨리는지 열쇠끼리 부딪쳐 소리가 납니다. 오드릭 바르탄: 「[sad][slow]…네 땅이다.[/slow] 네 셈대로 해라.[/sad]」 레오닉은 모자를 벗어 아버지 손에 쥐여 줍니다. 레오닉: 「[smile]예의상이 아니라, 진심으로 드리는 말씀입니다. 들어가 계십시오, 아버지. [b]이건 제 일입니다.[/b][/smile]」 | `greet` |
| [kept](../04_Dialogue_Database/gnomon_gate.md#node-kept) | `leonic` 4번 | 레오닉이 모자를 고쳐 씁니다. 레오닉: 「[stern]아버지, 열은 적습니다. [slow]이번에는 제가 고르겠습니다.[/slow][/stern]」 굳어 있던 오드릭의 입가가 풀립니다. 오드릭 바르탄: 「[smile]그래. 그래야 내 딸이지.[/smile]」 묶인 사람 하나가 울기 시작합니다. 점등인이 레오닉에게 고개를 숙이자, 레오닉보다 레오닉의 그림자가 먼저 답례합니다. | 끝 |
| [lamp_out](../04_Dialogue_Database/gnomon_gate.md#node-lamp_out) | `leonic` 5번 | 레오닉이 가장 큰 등으로 걸어가 맨손으로 불꽃을 움켜쥡니다. 레오닉: 「[stern]열두 살 때 켜 주신 불이죠. [drop]이제 끄겠습니다.[/drop][/stern]」 불이 꺼지고, 점등인의 몸이 반쯤 흐려집니다. 그와 함께 레오닉의 무릎도 꺾입니다. 숨이 가쁜 것이 보입니다. 레오닉: 「[tired][tremble]…예의상, 괜찮다고 하겠습니다.[/tremble][/tired]」 | `fight` |
| [house_door](../04_Dialogue_Database/gnomon_gate.md#node-house_door) | `greet` 5번 | 수사들이 정문의 빗장을 풉니다. 점등인은 말리지 않고 지켜보다가 들고 있던 등불을 내립니다. 「…저녁의 집이 여신다면, 열린 것입니다. 올라가십시오. 꼭대기에서 왕께서 기다리십니다.」 | 끝 |
| [lamp_down](../04_Dialogue_Database/gnomon_gate.md#node-lamp_down) | `greet` 6번 성공; `greet` 7번 성공 | 점등인의 손에서 등이 흔들립니다. 「[sad]…해 질 녘마다. 예, 그랬지요. 궁의 등은 서른여덟, 아니요, 서른일곱 개였습니다. 마지막 해넘이 날 서른여섯 개를 켰는데— 하나를 못 켰습니다. 해가 지지 않아서요.[/sad]」 그는 15년 동안 들고 있던 등을 바닥에 내려놓고, 옆으로 비켜섭니다. | 끝 |
| [tunnel](../04_Dialogue_Database/gnomon_gate.md#node-tunnel) | `greet` 8번 | 당신은 그루샥이 그려 준 지도를 폅니다. 광장 남쪽 물 관리청의 지하에서 탑 아래까지 굵은 선이 이어져 있습니다. 버섯을 그려 놓은 옆에는 '이쪽, 먹지 마'라고 적혀 있습니다. | 끝 |
| [fight](../04_Dialogue_Database/gnomon_gate.md#node-fight) | `greet` 6번 실패; `greet` 7번 실패; `greet` 10번; `odric_refuses` 1번 실패; `lamp_out` 1번 | 점등인이 등을 들어 올립니다. 그러자 광장의 그림자가 모두 당신들 쪽으로 눕습니다. 「말씀은 여기까지 듣겠습니다. 앞에 계신 분부터 켜 드리지요.」 | 끝 |
| [not_yet](../04_Dialogue_Database/gnomon_gate.md#node-not_yet) | `greet` 1번 | 점등인이 등불을 조금 낮춥니다. 「다녀오십시오. 문은 여기 있습니다. 종도 하룻밤은 참아 주겠지요. …마지막 밤은 길게 보내시기를 권합니다. 짧게 보낸 분들이 제게 그 이야기를 많이 하셨습니다.」 | 끝 |
| [lamps](../04_Dialogue_Database/gnomon_gate.md#node-lamps) | `greet` 9번 | 점등인의 눈이 당신을 따라 꺼진 등으로 옮겨 갑니다. 등을 들지 않은 손이 저도 모르게 심지를 돋우는 시늉을 합니다. 「[wary]…손대지 마십시오. 순서가 있습니다. 해가 지면, 서른부터. 해가 지면.[/wary]」 | `greet` |
| [settled](../04_Dialogue_Database/gnomon_gate.md#node-settled) | 시작 | 점등인은 옆으로 비켜선 채 꺼진 등들을 바라보고 있습니다. 「…문은 열려 있습니다.」 | 끝 |
| [price](../04_Dialogue_Database/gnomon_gate.md#node-price) | `greet` 4번 | 점등인은 인사도 없이 값부터 말합니다. 「하룻밤입니다. 아껴 두신 쉼을 제게 주십시오. 짧은 쉼은 지금 전부, 다음 긴 밤은 반만. 그러면 싸우지 않고 문을 열어 드립니다. 위에서 후회하시겠지만, 그건 문값에 들어 있지 않습니다.」 | `greet`, `night_paid` |
| [night_paid](../04_Dialogue_Database/gnomon_gate.md#node-night_paid) | `price` 1번 | 갑자기 하품이 나옵니다. 당신만이 아니라 일행 모두가 한꺼번에 하품을 합니다. 점등인의 등불이 그만큼 밝아집니다. 「[tired]…열다섯 해 만에 졸리는군요. 올라가십시오. 눈은 감지 마시고요.[/tired]」 | 끝 |
| [names](../04_Dialogue_Database/gnomon_gate.md#node-names) | `leonic` 1번 | 오드릭이 종이를 꺼냅니다. 앞면에는 헌납이, 뒷면에는 이름 열 개가 적혀 있습니다. 그는 레오닉에게 뒷면이 보이게 내밉니다. 오드릭 바르탄: 「[slow]이쪽이 앞이다.[/slow] 네 어머니 셈으로는.」 레오닉이 열 줄을 다 읽을 때까지 광장에서 입을 여는 사람이 없습니다. | `opened` |
| [names_alone](../04_Dialogue_Database/gnomon_gate.md#node-names_alone) | `greet` 2번 | 수사들이 사슬을 당기자 오드릭이 그 앞을 막아섭니다. 오드릭 바르탄: 「[stern]읽어 줄까.[/stern]」 그는 열 사람의 이름을 소리 내어 읽으면서, 이름 하나마다 고리 하나를 풉니다. 말리려고 손을 뻗던 수사도 다음 이름이 들리자 손을 거둡니다. 오드릭 바르탄: 「[tired]…셈이 끝났다. [drop]영이다.[/drop][/tired]」 | `greet` |

### 대화 lamplighter_bells

전체 분기: [lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md) · 기획 메모: [2-19] 2막 끝 — 왕도 끝 언덕. 점등인 카일렌 모르. 일곱 번의 종(시한)·주인공 낙인의 심지(진실 11).

- 언제: 구역 진입: 호박 평원 구역 「점등인의 언덕」(`hill`) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lamplighter_bells.md#node-greet) | `bells` 1번; `failing` 1번; `who` 1번; `leonic` 1번; `wick` 1번; `deal` 6번 | 칼레단 성벽이 보이는 언덕입니다. 줄지어 선 꺼진 가로등 끝에서 등 하나가 켜지더니, 그 아래에 그림자처럼 길쭉한 남자가 서 있는 것이 보입니다. 멀리서 종이 울리자 당신이 디딘 땅이 흔들립니다. 「기다렸습니다, 반쪽 해의 손님들. 들으셨습니까. 해시계탑의 종입니다. 닻 하나가 버티지 못할 때마다 울고, 일곱 번 울리면 해가 집니다.」 | `bells`, `deal`, `failing`, `leave`, `leonic`, `who`, `wick` |
| [bells](../04_Dialogue_Database/lamplighter_bells.md#node-bells) | `greet` 1번 | 「닻이 하나 버티지 못할 때마다 한 번입니다. 일곱 번째에 마지막 해넘이가 오고, 왕께서 그때 해를 잡으십니다. 몇 번 울렸는지는 손님께서 직접 세어 보시지요. 손님들이 끊으신 것까지 넣어서요.」 | `greet` |
| [failing](../04_Dialogue_Database/lamplighter_bells.md#node-failing) | `greet` 2번 | 「열다섯 해입니다. 사람이 그렇게 오래 해를 붙들지는 못합니다. 끊지 않으셔도 무너지고, 끊으시면 빨리 무너집니다. 심지가 타는 것과 같습니다. 어느 쪽이든 종은 웁니다.」 | `greet` |
| [who](../04_Dialogue_Database/lamplighter_bells.md#node-who) | `greet` 3번 | 「궁정 점등관이었습니다. 해 질 녘마다 궁의 등을 켰지요. 이제는 해가 지지 않으니 사람을 켭니다. 거두어서, 저녁 안에.」 바람도 없는데 등불이 흔들립니다. 「칼레단 해시계탑 문 앞에서 다시 뵙겠습니다. 그 문을 제가 지킵니다.」 | `greet` |
| [leonic](../04_Dialogue_Database/lamplighter_bells.md#node-leonic) | `greet` 4번 | 당신들에게는 깍듯하던 점등인이 레오닉에게는 고개를 숙이지 않습니다. 「[stern]오래간만이구나, 내 눈. 값은 치렀느냐.[/stern]」 레오닉은 입을 열었다가 도로 다뭅니다. 그 대신 발밑의 그림자가 고개를 숙입니다.<br>— (`leonic_pact_broken` 또는 `leonic_lamp_out`)일 때: 당신들에게는 깍듯하던 점등인이 레오닉에게는 고개를 숙이지 않습니다. 「[stern]오래간만이구나, 내 눈. 값은 치렀느냐.[/stern]」 레오닉은 대답하지 않습니다. 이번에는 레오닉의 그림자도 움직이지 않습니다. | `greet` |
| [wick](../04_Dialogue_Database/lamplighter_bells.md#node-wick) | `greet` 5번 | 「심지입니다. 끊어진 셋째 닻에서 곧장 튄, 해의 가운데지요. 다른 분들 손등의 것은 해 부스러기고, 손님 것은 해의 심입니다. 왕께서 해를 잡을 손이 하나 필요하시다면 그건 손님 손입니다. 꼭 왕의 손이 아니어도 좋다고 하셨으니까요. 기억해 두십시오.」 | `greet` |
| [leave](../04_Dialogue_Database/lamplighter_bells.md#node-leave) | `greet` 7번 | 「칼레단에서 뵙겠습니다.」 점등인이 길을 비켜 주다가 멈춥니다. 「…손등의 그 점 말씀입니다만. 다른 분들 것은 해 부스러기고, 손님 것은 해의 심지입니다. 왕께서 손님을 기다리시는 까닭이지요. 등을 켜 두겠습니다.」 | 끝 |
| [deal](../04_Dialogue_Database/lamplighter_bells.md#node-deal) | `greet` 6번; `how` 1번 | 점등인이 등을 들어 당신의 얼굴을 비춥니다. 「합니다. 왕께서는 공짜라고 하시지만, 저는 값부터 말씀드립니다. 궁정에서 그렇게 배웠습니다. 값은 눈입니다. 내주신 분은 어둠을 보지 못합니다. 돌려받는 길은 하나 있고, 물으시면 알려 드립니다.」 | `cleanse_ally`, `cleanse_self`, `debt`, `greet`, `how`, `name` |
| [cleanse_ally](../04_Dialogue_Database/lamplighter_bells.md#node-cleanse_ally) | `deal` 1번 | 당신은 일행 중 한 사람을 가리킵니다. 등불이 그쪽으로 기울었다가 바로 섭니다. 그 사람은 한쪽 눈을 천천히 깜박이다가, 당신의 손가락이 자기를 가리키고 있는 것을 봅니다. 「받았습니다. 손님 손은 이제 깨끗합니다. 손은요.」 | `greet` |
| [cleanse_self](../04_Dialogue_Database/lamplighter_bells.md#node-cleanse_self) | `deal` 2번 | 등불이 당신의 두 눈에 비치다가, 한쪽에서 꺼집니다. 아프지는 않습니다. 손등의 호박빛도 그만큼 옅어졌습니다. 「[smile]받았습니다. …자기 것을 내시는 분은 오랜만입니다.[/smile]」 | `greet` |
| [debt](../04_Dialogue_Database/lamplighter_bells.md#node-debt) | `deal` 3번 | 등불에서 작은 빛 하나가 나와 원래 주인에게 돌아갑니다. 다음은 당신이 내줄 차례입니다. 레오닉은 모자를 벗더니, 다시 쓰지 않고 손에 들고 있습니다. 점등인이 장부를 한 장 넘깁니다. 「…이름을 옮겨 적겠습니다. 레오닉 바르탄. 빚 없음.」 | `greet` |
| [name](../04_Dialogue_Database/lamplighter_bells.md#node-name) | `deal` 4번 | 「한 분, 한 번입니다. 대신 왕의 책에서 다른 이름 하나를 지웁니다. 누구 이름인지는 저도 손님도 모르게 됩니다. 그분을 아는 이가 세상에 하나도 남지 않습니다. 돌아가시는 것과는 다릅니다.」 | `name_no`, `name_yes` |
| [name_yes](../04_Dialogue_Database/lamplighter_bells.md#node-name_yes) | `name` 1번 | 등불이 한 번 어두워졌다가 밝아지고, 쓰러졌던 사람이 숨을 들이쉽니다. 그 대신 당신은 무언가를 잊었습니다. 무엇을 잊었는지도 잊었습니다. 「받았습니다.」 | `greet` |
| [name_no](../04_Dialogue_Database/lamplighter_bells.md#node-name_no) | `name` 2번 | 점등인이 고개를 끄덕입니다. 「…예. 열다섯 해 동안 그렇게 대답하신 분이 두 분입니다. 한 분은 성함을 잊었습니다.」 거기까지 말하고, 등불이 한 번 깜박입니다. 「[smile]농담입니다. 점등인도 농담을 합니다.[/smile]」 | `greet` |
| [how](../04_Dialogue_Database/lamplighter_bells.md#node-how) | `deal` 5번 | 「칼레단 탑 앞에 꺼진 등이 일곱 있습니다. 서른부터 서른여섯, 제가 마지막으로 켰던 것들입니다. 순서대로 켜시면 저는 제가 누구였는지 떠올릴 테고, 그 사람은 남의 눈을 들고 있을 사람이 아닙니다. …저를 끄셔도 돌아갑니다. 빠르기는 그쪽이 빠릅니다.」 | `deal` |

### 대화 lamplighter_bill

전체 분기: [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) · 기획 메모: [C-레오닉-2] 꺼진 가로등 길 끝 — 점등인(환영)이 계약의 값을 청구. 깨기·재협상·값 치르기(악).

- 언제: 긴 휴식 · 우선순위 30 — [동행: leonic] 그리고 `act2_started` 그리고 꺼짐(`leonic_pact_broken`) 그리고 꺼짐(`leonic_pact_renegotiated`) 그리고 꺼짐(`leonic_paid_with_ally`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lamplighter_bill.md#node-greet) | 시작 | 줄지어 선 꺼진 가로등 끝에서, 등 하나가 레오닉 쪽을 비춥니다. 「[proud]열한 해 동안 네 눈으로 저녁 밖을 보았다, 내 눈. 덕분에 고를 수 있었지. 어느 마을이 다음인지.[/proud]」 그러고 나서 점등인은 나머지 일행에게 고개를 숙입니다. 「값을 받으러 왔습니다. 반쪽 해를 지닌 눈 하나. 영원히.」 | `leonic`, `whose` |
| [whose](../04_Dialogue_Database/lamplighter_bill.md#node-whose) | `greet` 2번 | 「표식을 지니신 분이면 어느 분이든 상관없습니다. 고르는 것은 저 아이 몫이고요.」 등불이 레오닉 쪽으로 기웁니다. 「그렇지, 내 눈.」 | `gone`, `leonic` |
| [gone](../04_Dialogue_Database/lamplighter_bill.md#node-gone) | `whose` 2번 | 등불이 꺼지고, 어둠 속에 목소리만 남습니다. 「한 번 푹 주무시고 오십시오. 다시 켜 두겠습니다.」 | 끝 |
| [leonic](../04_Dialogue_Database/lamplighter_bill.md#node-leonic) | `greet` 1번; `whose` 1번 | 레오닉: 「[sad]…제 눈으로 고르셨다고요. 다음 마을을. 그러면 아버지 장부의 일흔 명은, 제가, [tremble]제가 인사를 드리고 지나온 분들이었습니까.[/tremble][/sad]」 레오닉은 고개를 들지 못하는데, 레오닉의 그림자가 먼저 고개를 듭니다. | `broken`, `insist`, `paid`, `reneg` |
| [insist](../04_Dialogue_Database/lamplighter_bill.md#node-insist) | `leonic` 2번 실패; `leonic` 3번 실패 | 「말씀이 유창하실수록 눈이 등을 피하시는군요. 눈 하나, 영원히. 그 밖의 것은 받지 않습니다.」 | `broken`, `paid` |
| [broken](../04_Dialogue_Database/lamplighter_bill.md#node-broken) | `leonic` 1번; `insist` 1번 | 레오닉이 모자를 벗고 자기 그림자를 밟습니다. 천이 찢어지는 것 같은 소리가 납니다. 레오닉: 「[stern][drop]계약은 끝났습니다.[/drop] 예의상 드리는 말씀이 아닙니다.[/stern]」 등불이 흔들립니다. 「[stern]그럼 네 아버지 땅도 끝났다, 내 눈.[/stern]」 멀리 경계 쪽에서 빛의 벽이 한 걸음 내딛는 것이 보입니다. | 끝 |
| [reneg](../04_Dialogue_Database/lamplighter_bill.md#node-reneg) | `leonic` 2번 성공; `leonic` 3번 성공 | 레오닉이 허리를 곧게 폅니다. 레오닉: 「[stern]그림자 하나의 눈을 드리겠습니다. 반쪽 해를 지닌 자의 그림자, [b]제 것입니다.[/b][/stern]」 점등인이 소리 없이 웃습니다. 「[smile]영리해졌구나. 받으마.[/smile]」 그러자 그림자가 땅에 납작하게 붙습니다. 레오닉이 걸음을 옮겨도 그림자의 모양은 바뀌지 않습니다. | 끝 |
| [paid](../04_Dialogue_Database/lamplighter_bill.md#node-paid) | `leonic` 4번; `insist` 2번 | 레오닉이 모자를 깊이 눌러쓰고 일행을 둘러봅니다. 입술이 조금씩 움직입니다. 아무래도 사람을 세고 있는 것 같습니다. 레오닉: 「[sad][slow]…하나와 이천.[/slow][/sad]」 레오닉의 손이 한 사람을 가리킵니다. 손은 떨리지 않습니다. 등불이 그쪽으로 기웁니다. | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 55% — 「카일렌 — 서른일곱 번째 등」 | 하나만 더 켜면 다 켜집니다. 여러분이 그 하나예요. | `data/monsters/lamplighter.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 서른여섯 개를 켰다. 서른일곱째는 우리가 껐다.

`data/content/name_lines.json:25`

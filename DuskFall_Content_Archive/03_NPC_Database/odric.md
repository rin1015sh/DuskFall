# 오드릭 바르탄 (odric)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 오드릭 바르탄 |
| 영어 이름 | Odric Vartan |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `vartan_gate`, `vartan` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [오드릭 바르탄](../08_Combat_and_Character_Database/monsters.md#odric_vartan) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric)이(가) 켜진다. |
| 관련 퀘스트 | [등불 값](../05_Quest_Database/cq_leonic.md)(퀘스트 단계 defied, 퀘스트 단계 stood); [점 찍힌 이름](../05_Quest_Database/leonic_roll.md)(퀘스트 단계 told); [경계를 넘어](../05_Quest_Database/mq_crossing.md)(퀘스트 시작); [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md)(퀘스트 단계 blackmail (완료), 퀘스트 단계 given (완료), 퀘스트 단계 saved (완료)); [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md)(퀘스트 시작); [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md)(퀘스트 단계 lost (실패), 퀘스트 단계 returned (완료)) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **바르탄 가문** (변경 영주) · 영지를 지킨다. 무슨 수를 쓰든 · 오드릭 바르탄(인간 귀족), 레오닉 · 1막 헌납 돕기·협박 · 헌납을 막음(오드릭만 — 레오닉은 반대로 합류) · `docs/story/00_overview.md:204`
- 전투: 조우 `vm_tithe` — 오드릭×1, 경비×5, 이렌×1(1막판 — 팔라딘 Lv4 상당), 수사×2(치유), 권장 Lv4~5. **보스급 — 해법 셋 이상:** ① 정면 ② 환경: 횃불 행렬 기름통(동문 옆 3개) → 불 표면으로 경비 분리, 묶인 사람들 사이로는 불 금지(맞으면 피난민 사망 — 엔진에 '중립 피해' 있으면 바크 반응) ③ 잠입: 전투 전에 밧줄 끊기(묶인 줄 조사 3곳, 손재주 DC 12 — 끊을 때마다 경비 하나가 그쪽으로 감 → 분산) ④ 이렌 따로: 이렌에게 먼저 말 걸면 companions.md `iren_tithe` 대화([설득 16] "몇이 원했나") 성공 시 이렌·수사 물러남(`iren_withdrew`) → 전투가 오드릭·경비만. `docs/story/01_act1.md:434`
- 선(`act1_refugees_saved`): 피난민이 남음. 오드릭은 어느 갈래든 살아 있다 — 말로 풀면 "일 년" 유예, 전투로 이기면 HP가 바닥날 때 무릎 꿇고 항복해 장원으로 물러난다(항복 바크: "…그만. 데려가라. 일 년이다. 일 년 뒤엔 너희 몫이다." — 엔진: 쓰러지면 퇴장 M3, 없으면 기절 처리). **오드릭은 3막 [3-06]까지 반드시 살아 있다**(레오닉의 마지막 장면이 그를 필요로 하므로). 토르방·브루나 바크 긍정. `docs/story/01_act1.md:437`
- 셈은 셋에게만 남긴다.** 지금은 거의 모두가 수를 세며 감정을 말한다. 핌·살로메·다리야의 버릇으로 한정하면 개성이 되고, 나머지는 다른 방법을 찾는다. 본편에서는 오드릭과 레오닉이 가진다. `docs/story/VOICE_GUIDE.md:360`
- · 11년 전 · 경계가 바르탄 영지 코앞까지 옴. 열두 살 레오닉이 점등인과 계약. 오드릭 바르탄이 처음으로 피난민을 저녁의 집에 넘김 — 경계가 멈춤 · `docs/story/00_overview.md:60`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 139,63 | `odric` | 중립 | 꺼짐(`dead_odric`) | [calledan_odric](../04_Dialogue_Database/calledan_odric.md) | `data/maps/calledan.json:3549` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 108,94 | `odric` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [tithe_night](../04_Dialogue_Database/tithe_night.md) | `data/maps/vartan_march.json:737` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 lost (실패)<br>이름의 책 `odric` — 이름의 책에 적힘 |
| [`spared_odric`](../10_World_State_and_Flags/flags_stuv.md#spared_odric) | 이름의 책 `odric` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [tithe_night/leonic_defy](../04_Dialogue_Database/tithe_night.md#node-leonic_defy) | 평화: 오드릭 바르탄이(가) 중립이 됨 |
| [tithe_night/told_shadow](../04_Dialogue_Database/tithe_night.md#node-told_shadow) | 동료 관계(본 일의 표식): 기만(`deceit`) |
| [tithe_night/given](../04_Dialogue_Database/tithe_night.md#node-given) | 평화: 오드릭 바르탄이(가) 중립이 됨 |
| [tithe_night/stand_down](../04_Dialogue_Database/tithe_night.md#node-stand_down) | 평화: 오드릭 바르탄이(가) 중립이 됨 |
| [tithe_night/blackmail](../04_Dialogue_Database/tithe_night.md#node-blackmail) | 평화: 오드릭 바르탄이(가) 중립이 됨 |
| [tithe_night/fight](../04_Dialogue_Database/tithe_night.md#node-fight) | **전투 시작/적대**: 오드릭 바르탄와 그 세력 |

## 상황별 대사 전문

### 대화 calledan_odric

전체 분기: [calledan_odric](../04_Dialogue_Database/calledan_odric.md) · 기획 메모: [3-06] 정문 광장의 오드릭 바르탄 — 점등인과 이야기하기 전·뒤.

- 언제: 왕도 칼레단의 오드릭 바르탄에게 말 걸기(칸 139,63) — 꺼짐(`dead_odric`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `leonic_opened_land`이면 → `greet`
- 말머리: `odric_met_3`이면 → `greet`
- 말머리: `bell_5`이면 → `lost`
- 말머리: `act1_odric_blackmailed`이면 → `ledger`
- 말머리: `act1_refugees_given`이면 → `thanks`
- 말머리: `act1_refugees_saved`이면 → `seventy`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_odric.md#node-greet) | `lost` 3번; `people` 1번; `nothing` 1번; `ledger` 1번; `ledger` 2번; `thanks` 2번 | 「[stern]이제 차릴 체면도 없으니 말은 놓겠다. 땅은 하루에 한 마지기씩 사라지고, 그 위에 이천 명이 산다. 열을 주면 이천이 산다는 셈을 나는 15년 동안 해 왔다. 틀렸다고 말하려거든 다른 셈을 가져와라.[/stern]」<br>— `leonic_opened_land`일 때: 오드릭의 손에 빈 사슬이 들려 있습니다. 어디에 내려놓아야 할지 찾지 못한 사람 같습니다. 「[tired]내 셈은 끝났다. 땅은 그 아이가 맡았고, 나는 이제 더할 것도 뺄 것도 없다. 할 말이 남았나.[/tired]」<br>— `odric_freed_ten`일 때: 풀린 사슬이 바닥에 놓여 있고, 오드릭은 그 옆에 종이를 들고 서 있습니다. 헌납이 아니라 이름이 적힌 쪽을 앞으로 하고 있습니다. 「열은 셈에서 뺐다. 이제 이천을 살릴 셈이 없다. …이상하군. [slow]숨은 더 잘 쉬어진다.[/slow]」<br>— `odric_wrote_names`일 때: 오드릭은 이름 적은 종이를 외투 안주머니에 넣었다가 도로 꺼내기를 되풀이합니다. 「[sad]열을 주면 이천이 산다. 그 셈은 아직 틀리지 않았다. 틀리지 않았는데… 이름을 알고 나니 입으로 못 하겠군.[/sad]」 | `bye`, `opened`, `page`, `ten` |
| [opened](../04_Dialogue_Database/calledan_odric.md#node-opened) | `greet` 2번 | 오드릭이 손에 든 빈 사슬을 내려다봅니다. 「[tired]그래. 그 아이는 [b]이천 열 명[/b]을 다 세더군. 나는 늘 열을 빼 놓고 나서 세기 시작했는데.[/tired]」 | 끝 |
| [ten](../04_Dialogue_Database/calledan_odric.md#node-ten) | `greet` 3번 | 사슬 고리를 하나씩 넘기던 오드릭의 엄지가 세 번째 고리에서 멎습니다. 「이 여자 이름이 '하나'다. 딸이 둘이고. 묻지는 않았다. 물었으면 데려오지 못했을 테니까.」 | 끝 |
| [bye](../04_Dialogue_Database/calledan_odric.md#node-bye) | `greet` 4번 | 「[stern]문이 열리거든 비켜서 있어라. 치를 것은 내가 치른다.[/stern]」 | 끝 |
| [lost](../04_Dialogue_Database/calledan_odric.md#node-lost) | 시작 | 오드릭의 외투에 흙이 잔뜩 묻어 있습니다. 「[tired]어젯밤 종에 장원이 넘어갔다. 집사가 마지막까지 등을 들고 있었다더군. 땅이 없으면 영주도 없어야 셈이 맞는데, 나는 여기 이렇게 서 있다. 남는 수다. [slow]어디에도 못 적는.[/slow][/tired]」 | `greet`, `nothing`, `people` |
| [people](../04_Dialogue_Database/calledan_odric.md#node-people) | `lost` 1번 | 「[sad]…할다라는 여자가 빈 자루를 들고 지나가면서 나한테 고개를 숙였다. 내가 저 문으로 보내려던 여자다. 내가 답례를 했을 때는 벌써 모퉁이를 돌고 없더군.[/sad]」 이야기하던 오드릭의 고개가 그때처럼 반쯤 숙여지다가 맙니다. | `greet` |
| [nothing](../04_Dialogue_Database/calledan_odric.md#node-nothing) | `lost` 2번 | 「하나 있다. [b]셈하는 버릇.[/b] 땅이 넘어갈 때 그것도 같이 넘어갔으면 했는데, 남더군.」 오드릭은 사슬 끝을 쥔 자기 손을 바라봅니다. | `greet` |
| [ledger](../04_Dialogue_Database/calledan_odric.md#node-ledger) | 시작 | 「[stern]장부로 나를 쥐었던 사람들이군. 올해는 한 명도 안 보냈다. 약속은 지켰지. 그랬더니 경계가 석 달 치 땅을 하루에 먹었다. 너희가 가져간 그 장부에, 그 줄도 적어 두었나.[/stern]」 | `greet` |
| [thanks](../04_Dialogue_Database/calledan_odric.md#node-thanks) | 시작 | 「그날 밤 일은 고맙게 생각한다. 일흔으로 칠백을 샀으니 잘된 거래였지. …이번에는 열이다. 같이 서 주겠나. 한 번 해 본 사람이면 두 번째는 싸게 먹힐 거다.」 | `greet`, `hard` |
| [hard](../04_Dialogue_Database/calledan_odric.md#node-hard) | `thanks` 1번 | 눈을 먼저 피한 쪽은 오드릭입니다. 「[sad]…그런가. 다들 멀쩡히 돌아가길래, 셈을 하고 나서 잠을 못 자는 건 나뿐인 줄 알았는데.[/sad]」 | `greet` |
| [seventy](../04_Dialogue_Database/calledan_odric.md#node-seventy) | 시작 | 「[stern]일흔을 데려간 사람들이군. 다른 길을 찾아 준다고 했지. 일 년을 주기로 했는데 경계가 먼저 왔다. 그래서, 찾았나.[/stern]」 | `greet`, `up` |
| [up](../04_Dialogue_Database/calledan_odric.md#node-up) | `seventy` 1번 | 오드릭은 코웃음을 치려다가 그만둡니다. 「[tired]…그럼 이 열은 네가 내려올 때까지 세지 않고 있으마. 다만 오래는 못 버틴다. 내가 세지 않아도 땅은 줄어드니까.[/tired]」 | `greet` |
| [page](../04_Dialogue_Database/calledan_odric.md#node-page) | `greet` 1번 | 오드릭은 종이를 받지 않습니다. 하지만 눈은 벌써 자기 글씨를 알아본 것 같습니다. 「[surprise]…거기까지 다시 갔나. [fade]그럼 엠릭은.[/fade][/surprise]」 | `page_lit`, `page_rest` |
| [page_rest](../04_Dialogue_Database/calledan_odric.md#node-page_rest) | `page` 1번 | 「[sad]…내가 앉으라고 해도 안 앉던 사람이다. [slow]삼십 년을.[/slow][/sad]」 오드릭이 이제야 종이를 받습니다. 접어 넣으려고 하지만 접지 못하고, 펼친 채로 그냥 들고 있습니다. | `page_ten`, `page_wife` |
| [page_lit](../04_Dialogue_Database/calledan_odric.md#node-page_lit) | `page` 2번 | 오드릭이 눈을 감습니다. 「[sad]'다 나갔다'고 말해 주지 않고 나왔다. 말해 주는 데 숨 한 번이면 됐는데, [slow]나는 그것도 아꼈군.[/slow][/sad]」 | `page_ten`, `page_wife` |
| [page_wife](../04_Dialogue_Database/calledan_odric.md#node-page_wife) | `page_rest` 1번; `page_lit` 1번 | 늘 셈만 하던 목소리가 갈라집니다. 「[sad]첫 줄을 지우려고 했다, 칼로. 종이가 안 지워져서 그림을 그었지. …그 사람이 [tremble]하나부터 세라고 했나.[/tremble] 그래. 그 사람 셈은 늘 그랬다. 나는 뒤에서부터 셌고.[/sad]」 | `page_ten` |
| [page_ten](../04_Dialogue_Database/calledan_odric.md#node-page_ten) | `page_rest` 2번; `page_lit` 2번; `page_wife` 1번 | 오드릭이 묶인 열 사람을 돌아봅니다. 「[slow]…이름이 뭔가.[/slow]」 맨 앞사람부터 한 명씩 열 번을 묻고, 종이 뒷면에 하나하나 받아 적습니다. 열 명을 다 적었는데도 펜을 놓지 못합니다. 「[sad]이렇게 적어 놓으니… 못 보내겠군.[/sad]」 | `greet` |

### 대화 tithe_night

전체 분기: [tithe_night](../04_Dialogue_Database/tithe_night.md) · 기획 메모: [1-18] 헌납의 밤 — 1막 큰 갈림길(B1-1). 오드릭 바르탄. 구함(act1_refugees_saved)·넘김(act1_refugees_given)·협박(act1_odric_blackmailed). 레오닉 동행 시 평화 해결 갈래. 동행하지 않아도 레오닉이 스스로 나온다(leonic_comes). 그림자를 말하면 줄은 풀리지만 마음을 잃는다(leonic_secret_told).

- 언제: 바르탄 영지의 오드릭 바르탄에게 말 걸기(칸 108,94) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)
- 언제: 구역 진입: 바르탄 영지 구역 「tithe_gate」(`tithe_gate`) · 필요한 인물 `odric` · 우선순위 5 — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tithe_night.md#node-greet) | 시작 | 「아, 손님들. 마침 잘 왔소. 오늘 밤은 이 영지의 한 해가 걸린 밤이니 소란은 삼가 주시오. 이 사람들은 저녁의 집으로 가오. [slow]아프지 않은 곳으로.[/slow]」<br>— 자동 판정 `odric_lying`: 줄 선 사람들은 기침 소리 하나 내지 않습니다. 다들 소매를 길게 내려 놓았는데, 걸을 때마다 그 밑으로 [red]손목을 묶은 끈[/red]이 보입니다. | `bound`, `fight`, `help`, `ledger`, `leonic`, `leonic_comes`, `want` |
| [want](../04_Dialogue_Database/tithe_night.md#node-want) | `greet` 1번 | 「물을 것 없소. [slow]원하는 사람은 없소.[/slow] 하지만 경계가 오면 이 사람들은 어차피 삼켜지고, 그때는 내 영지 사람 이천도 함께 삼켜지오. 일흔을 보내면 일 년을 버오. 나는 셈을 할 줄 아는 영주요.」 | `decide` |
| [bound](../04_Dialogue_Database/tithe_night.md#node-bound) | `greet` 2번 | 오드릭이 별일 아니라는 듯 어깨를 으쓱합니다. 「묶지 않으면 도망을 치니 묶은 거요. 하나가 달아나면 처음부터 다시 세어야 하오. 아이가 쓴 약을 싫어한다고 약을 안 먹이지는 않지 않소.」 | `decide` |
| [ledger](../04_Dialogue_Database/tithe_night.md#node-ledger) | `greet` 3번 | 오드릭의 목소리가 뚝 낮아집니다. 「[angry]…훔쳐 봤군. 숫자가 정확한 걸 보니 다 읽었고. 사람들 앞에서도 읽겠소? 그러면 내 영지는 내일 불타오. [slow]불타고 나면, 저녁이 오고.[/slow][/angry]」 | `decide` |
| [leonic](../04_Dialogue_Database/tithe_night.md#node-leonic) | `greet` 4번 | 레오닉이 줄과 영주 사이로 나섭니다. 레오닉: 「[sad]아버지. 해마다 이분들을, [tremble]아버지께서 보내신 것이었습니까.[/tremble][/sad]」 오드릭은 딸 쪽을 보지도 않습니다. 「[stern]들어가 있어라, 레오닉. 어른의 일이다.[/stern]」 레오닉: 「[stern]저는 스물셋입니다, 아버지.[/stern]」 | `decide`, `leonic_defy`, `leonic_stays` |
| [leonic_comes](../04_Dialogue_Database/tithe_night.md#node-leonic_comes) | `greet` 5번 | 레오닉입니다. 명단을 손에 쥔 채 줄 옆을 걸어오며, 한 사람 한 사람의 얼굴을 봅니다. 레오닉: 「[sad]점이 찍힌 분들이, 모두 여기 계시는군요. 아버지. 해마다 이분들을, [tremble]아버지께서 보내신 것이었습니까.[/tremble][/sad]」 오드릭은 딸 쪽을 보지도 않습니다. 「[stern]들어가 있어라, 레오닉. 어른의 일이다.[/stern]」 레오닉: 「[stern]저는 스물셋입니다, 아버지.[/stern]」 | `decide`, `leonic_defy`, `leonic_stays` |
| [leonic_defy](../04_Dialogue_Database/tithe_night.md#node-leonic_defy) | `leonic` 1번 성공; `leonic` 3번; `leonic_comes` 1번 성공 | 레오닉이 모자를 벗습니다. 숨겨 온 뿔이 드러나자 경비병 몇이 눈을 피합니다. 레오닉: 「[stern]경비대. [drop]줄을 푸십시오.[/drop][/stern]」 늘 붙이던 완곡한 말이 이번에는 하나도 없습니다. 오드릭의 손이 허공에서 멎습니다. 「[surprise]…네가. [shake]네가 나를.[/shake] …풀어 줘라. 일 년 안에 경계가 오면, 그건 네 몫으로 적겠다, 레오닉.[/surprise]」 | 끝 |
| [leonic_stays](../04_Dialogue_Database/tithe_night.md#node-leonic_stays) | `leonic` 2번; `leonic_comes` 2번 | 레오닉: 「…예. 그렇겠지요. [fade]아버지는 영지를 지켜 내신 분이니까요.[/fade]」 레오닉이 모자를 더 깊이 눌러씁니다. 저렇게 챙을 내리면 줄 선 사람들은 보이지 않을 겁니다. | `decide` |
| [decide](../04_Dialogue_Database/tithe_night.md#node-decide) | `want` 1번; `bound` 1번; `ledger` 1번; `leonic` 1번 실패; `leonic_comes` 1번 실패; `leonic_stays` 1번 | 「그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하고, 손을 보태면 값을 치르겠소. 그 밖의 칸은 내 장부에 없소.」 | `blackmail`, `fight`, `help`, `stand_down`, `tl_names`, `tl_signed`, `tl_sum`, `told_shadow` |
| [told_shadow](../04_Dialogue_Database/tithe_night.md#node-told_shadow) | `decide` 4번 | 오드릭의 손에서 장갑 한 짝이 떨어집니다. 줍지 않습니다. 「[fear]…그 이야기는 하지 마시오.[/fear]」 목소리가 갈라집니다. 경비병들이 서로를 봅니다. 몇은 이미 들었습니다. 「[slow]그 애 이야기는. …원하는 것이 이 줄이오? 이 줄이면 되오?[/slow]」 | `decide`, `stand_down` |
| [help](../04_Dialogue_Database/tithe_night.md#node-help) | `greet` 6번; `decide` 3번; `decide` 6번 실패; `decide` 8번 실패 | 「이름은 이렌 경이 알고, 셈은 내가 하오. 당신들에게 사려는 건 발이오. 호송대와 함께 경계까지 가 주면 금화 이백, 그리고 이 영지의 친구라는 이름을 드리겠소.」 | `decide`, `given` |
| [given](../04_Dialogue_Database/tithe_night.md#node-given) | `help` 1번 | 줄이 움직이기 시작합니다. 한 여자가 지나가면서 당신의 얼굴을 빤히 봅니다. 외워 두려는 것 같습니다. 그러고는 앞을 봅니다. | 끝 |
| [stand_down](../04_Dialogue_Database/tithe_night.md#node-stand_down) | `decide` 1번 성공; `decide` 9번; `told_shadow` 1번; `tl_names` 1번; `tl_sum` 1번 | 오드릭은 줄 선 사람들을 입속으로 세어 나가다가 그만둡니다. 「[stern]…일 년이오. 일 년 안에 다른 길을 가져오시오. 못 가져오면, 그때는 [drop]당신들이 이 줄 맨 앞에 서는 거요.[/drop][/stern]」 | 끝 |
| [blackmail](../04_Dialogue_Database/tithe_night.md#node-blackmail) | `decide` 2번 성공 | 오드릭의 얼굴이 하얗게 질립니다. 「…[tremble]무엇을 원하시오.[/tremble]」 당신의 요구를 다 듣고 나서야 그는 다시 셈을 하기 시작합니다. 「[tired]좋소. 올해 헌납은 없소. 금화 삼백과 서고 열쇠를 드리겠소. 대신 당신은 그 장부를 잊으시오. 일 년이오. 그 뒤의 일은 나도 모르오.[/tired]」 | 끝 |
| [fight](../04_Dialogue_Database/tithe_night.md#node-fight) | `greet` 7번; `decide` 1번 실패; `decide` 2번 실패; `decide` 5번 | 「[stern]일 년 치를 여기서 잃을 수는 없소. [b]경비대![/b][/stern]」 오드릭이 뒤로 물러서며 덧붙입니다. 「줄은 다치지 않게 하시오. 일흔에서 하나라도 축나면 셈이 어긋나오.」 | 끝 |
| [tl_names](../04_Dialogue_Database/tithe_night.md#node-tl_names) | `decide` 6번 성공 | 오드릭은 입을 열었다가, 한마디도 못 하고 다뭅니다. 그때 줄 끝에서 한 여자가 제 이름을 말합니다. 그 옆 사람도 제 이름을 말합니다. 이름이 줄을 따라 하나씩 앞으로 올라오는 동안, 영주는 한 번도 말을 끊지 못합니다. | `stand_down` |
| [tl_signed](../04_Dialogue_Database/tithe_night.md#node-tl_signed) | `decide` 7번 | 오드릭의 눈이 서고 창문 쪽으로 갑니다. 「[fear]…뒷면. '[red]저녁이 땅을 비켜 가는 해마다 하나씩 더한다.[/red]' 그러면 내년은 열하나. 그다음은 열둘.[/fear]」 그는 줄을 처음부터 다시 셉니다. 그런데 이번에는 끝까지 세지 못합니다. | `decide` |
| [tl_sum](../04_Dialogue_Database/tithe_night.md#node-tl_sum) | `decide` 8번 성공 | 오드릭이 손가락으로 허공에 숫자를 적습니다. 지우고, 다시 적어 봅니다. 「[surprise]…마흔한 해요. [slow]내 딸이 예순넷이 되는 해.[/slow][/surprise]」 그러고도 믿기지 않는지, 지운 자리를 한 번 더 문지릅니다. | `stand_down` |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 25% 이하에서 물러날 때(바르탄 영지) | …그만. 데려가라. 일 년이다. 일 년 뒤엔 너희 몫이다. | `data/maps/vartan_march.json:737` |

## 이름의 책에 적히는 줄(죽으면)

> 셈을 하던 사람. 답은 못 냈다.

`data/content/name_lines.json:46`

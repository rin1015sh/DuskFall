# 보룬 (gs_borun)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 보룬 |
| 영어 이름 | Borun |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `gs_giants` |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [바위 거인](../08_Combat_and_Character_Database/monsters.md#stone_giant) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 단](../05_Quest_Database/sq_last_step.md)(퀘스트 단계 alone (완료), 퀘스트 단계 borun, 퀘스트 단계 lost (실패), 퀘스트 단계 met (완료), 퀘스트 단계 rope, 퀘스트 단계 stopped (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 거인의 일터 | 31,31 | `borun` | 중립 | 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`) | [gs_borun](../04_Dialogue_Database/gs_borun.md) | `data/maps/giant_stair.json:51` |
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 마지막 단 | 27,13 | `borun_top` | 중립 | `gs_met` 그리고 꺼짐(`dead_gs_borun`) | [gs_borun](../04_Dialogue_Database/gs_borun.md) | `data/maps/giant_stair.json:63` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ancient_stone_giant.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun) | 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(dead)<br>대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(dead)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 lost (실패)<br>에필로그 `byroads/gs_sunrise` — 에필로그 장면(꺼져 있어야 함)<br>에필로그 `byroads/gs_empty_seat` — 에필로그 장면(꺼져 있어야 함)<br>에필로그 `byroads/gs_rested` — 에필로그 장면(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 gs_borun

전체 분기: [gs_borun](../04_Dialogue_Database/gs_borun.md) · 기획 메모: 거인의 돌계단 — 해를 밀어 다시 뜨게 하려는 바위 거인. 손 하나가 이미 탔다. 베스나를 위해서지만 그 말은 물어봐야 한다.

- 언제: 거인의 돌계단의 보룬에게 말 걸기(칸 31,31) — 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`)
- 언제: 거인의 돌계단의 보룬에게 말 걸기(칸 27,13) — `gs_met` 그리고 꺼짐(`dead_gs_borun`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `gs_met` 그리고 `dead_gs_vesna`이면 → `top_alone`
- 말머리: `gs_met`이면 → `top`
- 말머리: `gs_laid` 그리고 `dead_gs_vesna`이면 → `up_alone`
- 말머리: `gs_laid`이면 → `ready`
- 말머리: `gs_stopped`이면 → `stopped`
- 말머리: `gs_borun_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gs_borun.md#node-greet) | 시작 | 거인이 단에 무릎을 꿇고 끌을 두드리고 있습니다. 한 번 두드리고, 먼지를 불고, 손바닥으로 쓸어 봅니다. 「[slow]발밑을 보시오. 어제 놓은 단이오.[/slow] 아직 서로 낯설어하고 있소.」 | `leave`, `why`, `wind` |
| [why](../04_Dialogue_Database/gs_borun.md#node-why) | `greet` 1번; `wind` 4번; `again` 1번 | 「해가 걸렸소. 걸린 것은 밀면 되오.」 거인이 그쪽을 가리킵니다. 가리키는 손의 바닥이 [b]까맣게 갈라져 있습니다.[/b] 「내려가면 밤이 오고, 밤이 지나면 뜨겠지. 뜨는 것이 보고 싶은 이가 있소.」 | `hand`, `whom`, `wind` |
| [hand](../04_Dialogue_Database/gs_borun.md#node-hand) | `why` 1번 | 「달군 돌로 [slow]연습했소.[/slow] 해는 뜨거울 테니까. 처음에는 셋을 셀 때까지 버텼는데, 요즘은 열도 세오.」 거인은 그것이 [proud]자랑스러운[/proud] 얼굴입니다. | `die`, `whom` |
| [die](../04_Dialogue_Database/gs_borun.md#node-die) | `hand` 2번 | 「그럴 수도 있겠소. [slow]뜨는 것을 보고 나서면 좋겠는데.[/slow]」 끌이 다시 돌에 닿습니다. | `whom` |
| [whom](../04_Dialogue_Database/gs_borun.md#node-whom) | `why` 2번; `hand` 1번; `die` 1번 | 「베스나. 폭풍의 딸이오. 해가 서던 날에 그러더군. '한 번만 더 뜨는 걸 봤으면.' 그러고 어디론가 가 버렸소.」 거인이 돌가루를 붑니다. 「[whisper]다 쌓으면 멀리서도 보이겠지. 그러면 오겠지.[/whisper]」 | `truth`, `wind` |
| [wind](../04_Dialogue_Database/gs_borun.md#node-wind) | `greet` 2번; `why` 3번; `whom` 1번; `again` 2번 | 「바람이오. 위에는 바람이 세오. 쌓으면 넘어뜨리고, 쌓으면 넘어뜨리고.」 거인은 화를 내지 않습니다. 「[slow]바람도 심심한 게지.[/slow] 하나 더가 다시 올려 줄 거요.」 | `belt`, `golem`, `pushed`, `why` |
| [golem](../04_Dialogue_Database/gs_borun.md#node-golem) | `wind` 1번 | 「내 일꾼이오. 셋째 단에 있소. 착한데, [b]들은 말을 그대로만[/b] 하오.」 거인이 한숨을 쉽니다. 「전에 '손 좀 빌려 달라'고 했다가, [slow]다시 붙이는 데 한나절이 걸렸소.[/slow]」 | `belt`, `graves`, `leave` |
| [graves](../04_Dialogue_Database/gs_borun.md#node-graves) | `golem` 2번; `again` 4번 | 끌이 멎습니다. 「…글씨가 있는 돌이었소? 나는 작은 글씨를 못 읽소.」 거인은 손바닥으로 그 단을 쓸어 봅니다. 아주 조심스럽게. 「누구였소. 이름을 읽어 주시오. [b]하나도 빼지 말고.[/b]」 | `graves2` |
| [graves2](../04_Dialogue_Database/gs_borun.md#node-graves2) | `graves` 1번 | 거인은 이름마다 고개를 숙입니다. 다 듣고 나서, 단의 옆면에 큰 글씨로 다시 새기기 시작합니다. 「돌려보내겠소. 오늘 밤에. [slow]…밤이 없으니, 지금.[/slow]」 그가 허리에서 작은 자루를 풀어 줍니다. 「읽어 준 값이오.」 | `leave` |
| [belt](../04_Dialogue_Database/gs_borun.md#node-belt) | `wind` 3번; `golem` 1번; `pushed` 1번; `knew` 1번; `stopped` 2번 | 「내 허리띠를 쓰시오. 사람한테는 줄일 거요.」 거인이 허리띠를 풀어 벼랑 위로 휙 던집니다. 못에 [b]한 번에[/b] 걸립니다. 거인은 한 손으로 바지춤을 잡습니다. 「[whisper]너무 오래 걸리지는 마시오.[/whisper]」 | 끝 |
| [pushed](../04_Dialogue_Database/gs_borun.md#node-pushed) | `wind` 2번 | 거인이 당신을 봅니다. 그리고 위를 봅니다. 「바람이 [slow]손이 있소?[/slow]」 그는 떨어진 돌에 자기 손을 대어 봅니다. 손자국이 조금 작습니다. 「…[drop]바람이라고 해 두겠소.[/drop]」 | `belt`, `knew` |
| [knew](../04_Dialogue_Database/gs_borun.md#node-knew) | `pushed` 2번 | 「삼 년 전에 한 번, 비가 왔소. 해가 선 뒤로 처음으로.」 거인이 손바닥을 위로 폅니다. 「[slow]맨 위에만 왔소.[/slow] 가서 물어보면 가 버릴까 봐, 묻지 않았소.」 | `belt`, `leave` |
| [again](../04_Dialogue_Database/gs_borun.md#node-again) | 시작 | 거인이 끌질을 멈추고 옆으로 비켜 앉습니다. 산이 비켜 앉는 것 같습니다. 「[slow]쉬었다 가시오.[/slow]」 | `graves`, `leave`, `needle`, `truth`, `why`, `wind`, `years` |
| [years](../04_Dialogue_Database/gs_borun.md#node-years) | `again` 5번 | 「알고 있소. 나도 세오. 돌장이가 수를 못 셀 것 같소?」 거인이 [smile]웃습니다.[/smile] 돌 굴러가는 소리가 납니다. 「위다한테는 말하지 마시오. [slow]날마다 '가까워졌다'고 해 주는데, 그 말이 좋소.[/slow]」 | `anyway`, `leave` |
| [anyway](../04_Dialogue_Database/gs_borun.md#node-anyway) | `years` 1번 | 「앉아 있으면 [slow]기다리는 것[/slow]이고, 쌓고 있으면 [slow]가는 것[/slow]이오.」 끌이 다시 울립니다. | `leave` |
| [needle](../04_Dialogue_Database/gs_borun.md#node-needle) | `again` 6번 | 거인이 손을 눈 위에 얹고 오래 봅니다. 「…그렇구나.」 그가 자기가 쌓은 계단을 내려다봅니다. 삼백마흔두 자를. 「[drop]그럼 옆으로 놓았어야 했소.[/drop]」 | `leave`, `stop` |
| [stop](../04_Dialogue_Database/gs_borun.md#node-stop) | `needle` 1번 | 「그러면 나는 [slow]여기까지.[/slow]」 거인이 끌을 단 위에 내려놓습니다. 아주 가만히, 잠든 것을 내려놓듯이. 「당신들이 놓아주면, 뜨는 건 여기서도 보이겠소. [whisper]누가 옆에 있으면 더 좋겠고.[/whisper]」 | `stop2`, `truth` |
| [stop2](../04_Dialogue_Database/gs_borun.md#node-stop2) | `stop` 2번 | 거인은 자기 허리께에서 망치 하나를 꺼내 당신 쪽으로 밀어 놓습니다. 「던지면 돌아오는 놈이오. [slow]나는 이제 던질 데가 없소.[/slow]」 | 끝 |
| [truth](../04_Dialogue_Database/gs_borun.md#node-truth) | `whom` 2번; `again` 3번; `stop` 1번; `stopped` 1번 | 끌이 돌 위에서 미끄러집니다. 열다섯 해 만에 처음 빗나간 끌질입니다. 「[tremble]…내 손을 보았소?[/tremble]」 거인이 탄 손바닥을 허벅지에 문지릅니다. 「이걸 걱정한 거로군. 그래서 밀었군. [slow]혼자, 저 위에서.[/slow]」 | `truth2` |
| [truth2](../04_Dialogue_Database/gs_borun.md#node-truth2) | `truth` 1번; `truth` 2번 | 「해는 두겠소. [slow]갈 데가 바뀌었으니.[/slow]」 거인이 떨어진 돌을 하나씩 들여다봅니다. 「하나 더한테는 말을 잘 골라야 하오. [b]아래부터, 빈자리부터.[/b] 나는 늘 '하나 더'라고만 해서… 그게 제 이름인 줄 아오.」 | 끝 |
| [ready](../04_Dialogue_Database/gs_borun.md#node-ready) | 시작 | 거인이 세 단 앞에 서 있습니다. 올라가지는 않습니다. 「[whisper]먼지가 묻었소?[/whisper]」 그가 수염도 없는 턱을 쓸어내립니다. 「열다섯 해요. 뭐라고 하면 좋겠소?」 | `up`, `up2` |
| [up2](../04_Dialogue_Database/gs_borun.md#node-up2) | `ready` 2번 | 거인의 어깨가 흔들립니다. 산사태 같은 [grin]웃음[/grin]입니다. 「그거 좋소. 그걸로 하겠소.」 | `up` |
| [up](../04_Dialogue_Database/gs_borun.md#node-up) | `ready` 1번; `ready` 3번; `up2` 1번 | 거인이 첫 단에 발을 올립니다. 둘째 단. 셋째 단에서 한참 멈춥니다. 그리고 위에서, 비가 오기 시작합니다. 맨 위에만. | 끝 |
| [up_alone](../04_Dialogue_Database/gs_borun.md#node-up_alone) | 시작 | 거인이 세 단을 오릅니다. 꼭대기에서 그는 오래 서 있습니다. 바닥에 그을린 자국이 있고, 말라 가는 물이 있습니다. 거인은 자기 손을 그 물에 가만히 대어 봅니다. | 끝 |
| [top](../04_Dialogue_Database/gs_borun.md#node-top) | 시작 | 두 거인이 단 끝에 걸터앉아 발을 늘어뜨리고 있습니다. 「[smile]해는 그대로요.[/smile]」 보룬이 말합니다. 탄 손은 베스나의 두 손 사이에 있습니다. 거기에만 이슬비가 내립니다. | `hammer`, `leave2` |
| [hammer](../04_Dialogue_Database/gs_borun.md#node-hammer) | `top` 1번 | 「이거.」 거인이 망치를 건넵니다. 「던지면 돌아오는 놈이오. [slow]가 버린 것이 돌아오면 좋겠다 싶을 때 만들었소.[/slow] 이제 나는 됐소.」 | 끝 |
| [leave2](../04_Dialogue_Database/gs_borun.md#node-leave2) | `top` 2번 | 등 뒤에서 거인 하나가 말합니다. 「바람이 세군.」 다른 하나가 [grin]웃음을 터뜨립니다.[/grin] | 끝 |
| [top_alone](../04_Dialogue_Database/gs_borun.md#node-top_alone) | 시작 | 거인은 빈 꼭대기에 앉아 있습니다. 옆자리를 하나 비워 두었습니다. 「[drop]비가 그쳤소.[/drop]」 | `leave3`, `top_alone2` |
| [top_alone2](../04_Dialogue_Database/gs_borun.md#node-top_alone2) | `top_alone` 1번 | 거인은 화를 내지 않습니다. 그게 더 무겁습니다. 「내려가시오. 발밑을 보고. [drop]그 단은 어제 놓았소.[/drop]」 | 끝 |
| [leave3](../04_Dialogue_Database/gs_borun.md#node-leave3) | `top_alone` 2번 | 거인도 더 말하지 않습니다. | 끝 |
| [stopped](../04_Dialogue_Database/gs_borun.md#node-stopped) | 시작 | 끌은 단 위에 놓인 그대로입니다. 거인이 해를 보고 있습니다. 「서두르지는 마시오. [smile]나는 이제 기다리는 것도 할 줄 아오.[/smile]」 | `belt`, `leave`, `truth` |
| [leave](../04_Dialogue_Database/gs_borun.md#node-leave) | `greet` 3번; `golem` 3번; `graves2` 1번; `knew` 2번; `again` 7번; `years` 2번 | 망치 소리가 다시 시작됩니다. 한 번, 그리고 먼지를 부는 숨 한 번. | 끝 |

# 토르방 하르크 (torvan)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 토르방 하르크 |
| 영어 이름 | Torvan Hark |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | `hark` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 파티 합류 가능 |
| 전투 능력 | 동료 클래스 파이터 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_torvan`](../10_World_State_and_Flags/flags_def.md#dead_torvan)이(가) 켜진다. |
| 관련 퀘스트 | [일곱째 관문](../05_Quest_Database/cq_torvan.md)(퀘스트 단계 accepts, 퀘스트 단계 end_torvan_left (완료), 퀘스트 단계 held (완료), 퀘스트 단계 horse, 퀘스트 단계 knows, 퀘스트 단계 left, 퀘스트 단계 rine, 퀘스트 단계 stayed (완료), 퀘스트 단계 waiting, 퀘스트 단계 woken, 퀘스트 시작); [새벽 조각](../05_Quest_Database/sq_dawn_shard.md)(퀘스트 단계 used (완료)); [열셋](../05_Quest_Database/torvan_thirteen.md)(퀘스트 단계 asked, 퀘스트 단계 cargo, 퀘스트 단계 graves, 퀘스트 단계 joined (완료), 퀘스트 단계 unsure, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 좋아하고 싫어하는 것 | 자비 +1, 정직 +1, 희생 +1, 잔혹 -1, 기만 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 명령대로 관문을 닫아 다섯 살 딸을 황혼 안에 두고 나온 경비병. 서른일곱인데 쉰처럼 산다. `docs/story/companions.md:39`
- 원하는 것:** 관문을 열고 딸을 데리고 나오기. **필요한 것:** 그날의 자신을 용서하고, 딸에게도 자기 삶이 있다는 걸 받아들이기. `docs/story/companions.md:40`
- 버릇:** 갑옷 끈을 두 번 확인한다. 칼을 갈면서 말한다. 아이 앞에서만 말끝이 부드럽다. 우르사 스튜가 짜다고 생각하지만 말 안 한다. `docs/story/companions.md:41`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 골짜기 남쪽 길목 | 79,125 | `torvan` | 동료 | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`) | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) | `data/maps/ashbrook_vale.json:701` |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | (이름 없는 구역 `rine_spot`) > 일곱째 관문 광장 | 41,58 | `torvan_waiting` | 동료 | `torvan_left` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`seventh_anchor_cut`) | [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md) | `data/maps/seventh_gate.json:871` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 86,105 | `torvan` | 동료 | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`dead_torvan`) | [recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md) | `data/maps/vartan_march.json:159` |

**이야기에 따라 옮겨 서는 자리**(파티가 보지 않을 때 옮긴다)

| 맵 | 칸 | 배치 id | 옮기는 조건 | 대화 |
|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 85,104 | `torvan` | `torvan_met` | [torvan_graves](../04_Dialogue_Database/torvan_graves.md) |

겉모습: 몬스터·클래스 기본 인형

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_torvan`](../10_World_State_and_Flags/flags_def.md#dead_torvan) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_torvan/fight](../04_Dialogue_Database/recruit_torvan.md#node-fight) | **전투 시작/적대**: 세력 `road_goblins` |
| [recruit_torvan/cargo_hard](../04_Dialogue_Database/recruit_torvan.md#node-cargo_hard) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [recruit_torvan/freed](../04_Dialogue_Database/recruit_torvan.md#node-freed) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [recruit_torvan/leg](../04_Dialogue_Database/recruit_torvan.md#node-leg) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [recruit_torvan/horse](../04_Dialogue_Database/recruit_torvan.md#node-horse) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [recruit_torvan/scoff](../04_Dialogue_Database/recruit_torvan.md#node-scoff) | 동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [torvan_graves/dig](../04_Dialogue_Database/torvan_graves.md#node-dig) | 동료 관계(본 일의 표식): 희생(`sacrifice`) |
| [torvan_graves/join](../04_Dialogue_Database/torvan_graves.md#node-join) | 동료 영입: 토르방 하르크 |
| [torvan_graves/join_honest](../04_Dialogue_Database/torvan_graves.md#node-join_honest) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [torvan_graves/join_honest](../04_Dialogue_Database/torvan_graves.md#node-join_honest) | 동료 영입: 토르방 하르크 |
| [torvan_graves/freed](../04_Dialogue_Database/torvan_graves.md#node-freed) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [torvan_graves/horse](../04_Dialogue_Database/torvan_graves.md#node-horse) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [torvan_graves/leg](../04_Dialogue_Database/torvan_graves.md#node-leg) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [torvan_graves/forced](../04_Dialogue_Database/torvan_graves.md#node-forced) | 동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [torvan_graves/forced](../04_Dialogue_Database/torvan_graves.md#node-forced) | 동료 영입: 토르방 하르크 |
| [torvan_graves/forced_no](../04_Dialogue_Database/torvan_graves.md#node-forced_no) | 동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [recruit_torvan_march/join](../04_Dialogue_Database/recruit_torvan_march.md#node-join) | 동료 영입: 토르방 하르크 |
| [recruit_torvan_march/join_cold](../04_Dialogue_Database/recruit_torvan_march.md#node-join_cold) | 동료 영입: 토르방 하르크 |
| [camp_torvan_act1/gone](../04_Dialogue_Database/camp_torvan_act1.md#node-gone) | 파티 이탈: 토르방 하르크 |
| [camp_torvan_act2/leave_seized](../04_Dialogue_Database/camp_torvan_act2.md#node-leave_seized) | 파티 이탈: 토르방 하르크 |
| [clash_torvan_tis/goes](../04_Dialogue_Database/clash_torvan_tis.md#node-goes) | 파티 이탈: 토르방 하르크 |
| [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) | 파티 이탈: 토르방 하르크 |
| [torvan_gate/held_sorry](../04_Dialogue_Database/torvan_gate.md#node-held_sorry) | 파티 이탈: 토르방 하르크 |

## 상황별 대사 전문

### 대화 recruit_torvan

전체 분기: [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) · 기획 메모: [1-04] 남쪽 길, 습격당한 행렬 앞의 토르방. 고블린과 대치 중 → 같이 싸우거나 말로 푼 뒤 첫 대화. 여기서는 무엇을 해도 합류하지 않는다(만나면 torvan_met — 그 뒤로 당신이 한 일을 마음에 둔다). 다음 자리는 사당 옆 무덤(torvan_graves).

- 언제: 잿개울 골짜기의 토르방 하르크에게 말 걸기(칸 79,125) — 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `torvan_met`이면 → `talk`
- 말머리: 꺼짐(`goblin_toll_passed`) 그리고 꺼짐(`dead_grushak`) 그리고 꺼짐(`grushak_ran`)이면 → `standoff`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [standoff](../04_Dialogue_Database/recruit_torvan.md#node-standoff) | 시작 | 부서진 마차 앞에 남자 하나가 칼을 짚고 서 있습니다. 고블린 쪽에서 눈을 떼지 않은 채 당신에게 말합니다. 「[wary][b]멈춰.[/b] …고블린 아니군. 됐다. 뒤로 돌아가. 이 앞은 내가 본다.[/wary]」 | `fight`, `leave0`, `let_talk` |
| [fight](../04_Dialogue_Database/recruit_torvan.md#node-fight) | `standoff` 1번 | 남자가 당신을 곁눈질합니다. 「왼쪽을 맡아라. [stern]내 앞으로는 나오지 말고.[/stern]」 | 끝 |
| [let_talk](../04_Dialogue_Database/recruit_torvan.md#node-let_talk) | `standoff` 2번 | 「말.」 남자는 그 낱말을 처음 들어 본 사람처럼 되풀이합니다. 「해 봐라. 안 되면 옆으로 비켜. 칼 길이만큼.」 | 끝 |
| [leave0](../04_Dialogue_Database/recruit_torvan.md#node-leave0) | `standoff` 3번 | 「그래. 가.」 남자는 끝까지 돌아보지 않습니다. | 끝 |
| [greet](../04_Dialogue_Database/recruit_torvan.md#node-greet) | 시작 | 고블린이 물러난 길을 남자가 한참 더 노려봅니다. 그제야 칼을 내리는데, 칼이 아니라 지팡이처럼 짚습니다. 「…끝났군. 토르방이다. 이 행렬 호위였다. [slow]였다.[/slow]」<br>— 자동 판정 `torvan_leg_hurt`: 왼쪽 다리에 감은 천이 [red]검붉게[/red] 젖어 있습니다. 벽에서 등을 떼지 못합니다.<br>— 자동 판정 `torvan_sees_mark`: 남자의 눈이 당신 손등의 [gold]낙인[/gold]에 꽂혔다가, 들킬까 봐 그러는지 얼른 비켜 갑니다. | `caravan`, `talk` |
| [talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) | `greet` 2번; `caravan` 1번; `cargo_kind` 1번; `cargo_hard` 1번; `freed` 1번; `leg` 1번 | 토르방이 다친 다리에서 무게를 옮깁니다. 「뭐. 더 있나.」 | `caravan`, `cargo`, `freed`, `horse`, `later`, `leg`, `leg_no`, `mark`, `refuse`, `scoff` |
| [caravan](../04_Dialogue_Database/recruit_torvan.md#node-caravan) | `greet` 1번; `talk` 1번 | 「열넷이었다. 지금은 나 하나. 하늘이 꿀렁했고, 다들 손을 쥐고 쓰러졌다. 그다음이 고블린. 서 있던 건 나뿐이었다. 호위는 나였고.」 | `talk` |
| [cargo](../04_Dialogue_Database/recruit_torvan.md#node-cargo) | `talk` 2번 | 토르방이 당신 얼굴을 똑바로 봅니다. 「밀가루라고 했다.」 칼자루의 가죽끈을 풀었다가 다시 감습니다. 「…열일곱 자루. 가벼웠다. 한 번 물었다. [sad]한 번만 물었다.[/sad]」 | `cargo_hard`, `cargo_kind` |
| [cargo_kind](../04_Dialogue_Database/recruit_torvan.md#node-cargo_kind) | `cargo` 1번 | 「[stern]그 말은 하지 마라.[/stern]」 화난 목소리는 아닙니다. 「편해진다. 편해지면 또 안 묻는다.」 | `talk` |
| [cargo_hard](../04_Dialogue_Database/recruit_torvan.md#node-cargo_hard) | `cargo` 2번 | 「그래.」 토르방이 고개를 끄덕입니다. 변명을 기다렸다면 듣지 못할 겁니다. 「[b]그래야 했다.[/b]」 | `talk` |
| [freed](../04_Dialogue_Database/recruit_torvan.md#node-freed) | `talk` 3번 | 「…둘.」 토르방이 손가락 두 개를 폈다가, 그 손을 어디에 둘지 몰라 칼자루에 도로 얹습니다. 「그 무너지는 데서. 내가 실어 나른 걸 네가 꺼냈군.」 | `talk` |
| [leg](../04_Dialogue_Database/recruit_torvan.md#node-leg) | `talk` 4번 성공 | 토르방은 이를 악물 뿐 막지는 않습니다. 새로 감은 천을 내려다보고, 발을 한 번 디뎌 봅니다. 「…낫군. 고맙단 말은 살아서 내려간 다음에 하지.」 | `talk` |
| [leg_no](../04_Dialogue_Database/recruit_torvan.md#node-leg_no) | `talk` 4번 실패 | 당신이 천에 손을 대자 토르방이 그 손을 밀어냅니다. 「[stern]놔라. 그렇게 감으면 더 샌다.[/stern]」 | `talk` |
| [mark](../04_Dialogue_Database/recruit_torvan.md#node-mark) | `talk` 5번 | 「…있다. 왼손. [gold]해 반쪽.[/gold]」 토르방이 그 손을 쥐었다가 펴 보입니다. 「안 아파. 칼도 쥐어진다. 이상한 건 그거다.」 | `mark2`, `talk` |
| [mark2](../04_Dialogue_Database/recruit_torvan.md#node-mark2) | `mark` 1번 | 「글쎄. 생긴 날 꿈을 꿨다. [slow]문이 하나 있는데…[/slow]」 토르방은 거기서 말을 끊고 다리에 감은 끈을 당겨 맵니다. 「됐다.」 | `talk` |
| [horse](../04_Dialogue_Database/recruit_torvan.md#node-horse) | `talk` 6번 | 「[surprise]…그거.[/surprise]」 말보다 손이 먼저 나옵니다. 「다리 하나 덜 깎았다. 뭐 하러 주워 왔어.」 토르방은 나무 말을 받아 주머니에 넣습니다. 그런데 넣은 손이 주머니에서 나오지 않습니다. 「…고맙다.」 | `talk` |
| [refuse](../04_Dialogue_Database/recruit_torvan.md#node-refuse) | `talk` 7번 | 「안 간다.」 생각해 보지도 않은 대답입니다. 「묻을 사람이 열셋이다. 그거 하고, 그다음은 그다음에.」<br>— `torvan_knows_cargo`일 때: 「안 간다.」 토르방은 창살 달린 마차를 턱으로 가리킵니다. 「저걸 지킨 놈이다, 나는. 그런 놈한테 등을 맡기겠다고? …정신 차려라. 묻을 사람도 열셋이다.」 | `refuse2`, `talk` |
| [refuse2](../04_Dialogue_Database/recruit_torvan.md#node-refuse2) | `refuse` 1번 | 「네가 죽인 사람들 아니다.」 토르방이 돌아섭니다. 「사당에 땅이 있다더군. 거기 묻는다. 너는 네 길 가라.」 | `talk` |
| [scoff](../04_Dialogue_Database/recruit_torvan.md#node-scoff) | `talk` 8번 성공; `talk` 8번 실패 | 「이 칼?」 토르방은 칼을 뽑지도 않고 손만 얹어 둡니다. 「[angry]와서 가져가 봐. …못 하겠으면 꺼져.[/angry]」 | 끝 |
| [later](../04_Dialogue_Database/recruit_torvan.md#node-later) | `talk` 9번 | 「그래. 가. …길 가운데로는 걷지 마라.」 | 끝 |

### 대화 torvan_graves

전체 분기: [torvan_graves](../04_Dialogue_Database/torvan_graves.md) · 기획 메모: [1-04b] 사당 동쪽에서 행렬 사람 열셋을 묻는 토르방(torvan_met 뒤 옮겨 온다). 마지막 무덤을 같이 파고(torvan_graves_done) 마음이 기울었으면(warm:torvan) 제 조건을 내걸고 합류. 아니면 따로 길을 가서 바르탄 영지에서 한 번 더(recruit_torvan_march). 위협하면 일찍 오지만 torvan_coerced.

- 언제: 잿개울 골짜기의 토르방 하르크에게 말 걸기(칸 85,104) — 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`) 그리고 `torvan_met`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/torvan_graves.md#node-greet) | `dig` 1번; `ask` 1번; `cargo` 1번; `freed` 1번; `horse` 1번; `leg` 1번 | 토르방이 삽을 땅에 꽂습니다. 흙더미가 나란히 늘어섰는데, 맨 끝 구덩이는 아직 비어 있습니다. 「열둘. 하나 남았다. …따라왔나.」<br>— `torvan_graves_done`일 때: 흙더미 열셋 앞에 토르방이 서 있습니다. 삽은 내려놓았는데, 떠나지는 않았습니다. 「…뭐.」 | `ask`, `ask_cold`, `ask_warm`, `cargo`, `dig`, `forced`, `forced_no`, `freed`, `horse`, `leave`, `leg` |
| [dig](../04_Dialogue_Database/torvan_graves.md#node-dig) | `greet` 1번 | 둘이서 파니 금방입니다. 마지막 사람을 내리고 흙을 덮을 때까지 토르방은 한마디도 하지 않습니다. 삽을 털면서야 입을 엽니다. 「하몬 자리도 파 뒀다. 며칠 못 갈 거다. …너, 삽질은 못하는군.」 | `greet` |
| [ask](../04_Dialogue_Database/torvan_graves.md#node-ask) | `greet` 2번 | 「아직 하나 남았다고 했다.」 토르방이 다시 삽을 듭니다. 「이걸 두고 가면, 나는 두 번 두고 간 놈이 된다.」 | `greet`, `leave` |
| [ask_cold](../04_Dialogue_Database/torvan_graves.md#node-ask_cold) | `greet` 4번; `ask_warm` 3번 | 「[stern]너를 모르겠다.[/stern]」 나쁜 말은 아닙니다. 정말로 모르겠다는 얼굴입니다. 「나는 한 번 안 묻고 따라갔다가 저 꼴을 봤다. 이번엔 보고 정한다. …바르탄 영지까지는 같은 길이다. 따로 간다.」 | 끝 |
| [ask_warm](../04_Dialogue_Database/torvan_graves.md#node-ask_warm) | `greet` 3번 | 토르방은 대답하기 전에 당신을 한참 봅니다. 길에서 만난 뒤로 당신이 한 일을 하나씩 되짚는 눈입니다. 그러고는 삽을 흙더미 옆에 눕히고 칼을 집습니다. 「조건이 있다. 무슨 짐인지 모르고는 안 나른다. 누굴 치는지 모르고는 안 친다. [b]묻는 말엔 대답해라.[/b]」 | `ask_cold`, `join`, `join_honest` |
| [join](../04_Dialogue_Database/torvan_graves.md#node-join) | `ask_warm` 1번 | 「[smile]…세어 보겠다.[/smile]」 토르방이 절뚝이며 당신 왼쪽에 섭니다. 「왼쪽은 비워 둬라. 내 자리다.」 | 끝 |
| [join_honest](../04_Dialogue_Database/torvan_graves.md#node-join_honest) | `ask_warm` 2번 | 「그게 낫군.」 토르방이 절뚝이며 당신 왼쪽에 섭니다. 「뭐든 대답한다는 놈이 밀가루라고 했었다.」 | 끝 |
| [cargo](../04_Dialogue_Database/torvan_graves.md#node-cargo) | `greet` 5번 | 토르방의 삽이 멈춥니다. 「밀가루라고 했다.」 한참 뒤에 덧붙입니다. 「…열일곱 자루. 한 번 물었다. [sad]한 번만 물었다.[/sad]」 | `greet` |
| [freed](../04_Dialogue_Database/torvan_graves.md#node-freed) | `greet` 6번 | 「…둘.」 토르방이 흙더미를 세던 눈으로 당신을 봅니다. 「그럼 열다섯이 아니라 열셋이군. 여기 온 게.」 | `greet` |
| [horse](../04_Dialogue_Database/torvan_graves.md#node-horse) | `greet` 7번 | 「[surprise]…그거.[/surprise]」 말보다 손이 먼저 나옵니다. 「다리 하나 덜 깎았다. 뭐 하러 주워 왔어.」 토르방은 나무 말을 받아 주머니에 넣습니다. 그런데 넣은 손이 주머니에서 나오지 않습니다. 「…고맙다.」 | `greet` |
| [leg](../04_Dialogue_Database/torvan_graves.md#node-leg) | `greet` 8번 | 토르방이 삽에 기대서 다리를 내밉니다. 이제는 고집부릴 기운도 없나 봅니다. 「…빨리 해라. 해 지기 전에 끝내야 한다.」 말해 놓고 하늘을 올려다봅니다. 「하긴. 안 지지.」 | `greet` |
| [forced](../04_Dialogue_Database/torvan_graves.md#node-forced) | `greet` 9번 성공 | 토르방이 빈 구덩이를 봅니다. 그다음 당신을 봅니다. 「[grin]하. 말 한번 더럽게 하는군. 틀린 말은 아니고.[/grin]」 삽이 구덩이 안으로 떨어집니다. 「가자. 너희가 앞에 서라. [b]내 뒤엔 서지 마.[/b]」 | 끝 |
| [forced_no](../04_Dialogue_Database/torvan_graves.md#node-forced_no) | `greet` 9번 실패 | 「어디 안 가지.」 토르방이 삽을 고쳐 쥡니다. 「[angry]그러니까 내가 여기 있는 거다. 꺼져.[/angry]」 | 끝 |
| [leave](../04_Dialogue_Database/torvan_graves.md#node-leave) | `greet` 10번; `ask` 2번 | 「그래.」 등 뒤에서 다시 삽질 소리가 들립니다. | 끝 |

### 대화 torvan_rine_alone

전체 분기: [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md) · 기획 메모: [C-토르방-2] 떠난 토르방(torvan_left): 관문 광장에 먼저 와 리네 앞에 앉아 있다. 다시 합류하지 않는다. 새벽 조각으로 깨우면 리네를 데리고 피난처로 간다.

- 언제: 일곱째 관문의 토르방 하르크에게 말 걸기(칸 41,58) — `torvan_left` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`seventh_anchor_cut`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/torvan_rine_alone.md#node-greet) | `no` 1번 | 토르방이 굳은 아이 앞에 앉아 있습니다. 당신이 온 것을 알 텐데도 돌아보지 않습니다. 「늦었군. 아니, 내가 일찍 온 거지. [slow]15년 늦게.[/slow]」 | `leave`, `no`, `shard` |
| [no](../04_Dialogue_Database/torvan_rine_alone.md#node-no) | `greet` 2번 | 「난 한 번 문을 닫았다. 두 번은 안 한다고 했지. [b]너희는 했고.[/b]」 토르방은 그 말만 하고 다시 아이를 봅니다. 「[stern]가라.[/stern]」 | `greet` |
| [shard](../04_Dialogue_Database/torvan_rine_alone.md#node-shard) | `greet` 1번 | [gold]새벽 조각[/gold]이 당신 손안에서 부서집니다. 거기서 나온 빛이 물처럼 흘러, 아이의 뻗은 손끝에서 팔로, 팔에서 뺨으로 번져 갑니다. 당신 손바닥에 남은 것은 재뿐입니다. | `woken` |
| [woken](../04_Dialogue_Database/torvan_rine_alone.md#node-woken) | `shard` 1번 | 리네가 숨을 몰아쉬더니 앞에 있는 낯선 남자를 올려다봅니다. 리네: 「[wary]…아저씨 누구야?[/wary]」 토르방은 대답하지 않고 다리가 셋인 나무 말을 내밉니다. 아이가 그것을 받아 들자, 그제야 당신 쪽을 봅니다. 「…고맙다는 말은 안 하겠다. [b]너희한텐.[/b]」 | 끝 |
| [leave](../04_Dialogue_Database/torvan_rine_alone.md#node-leave) | `greet` 3번 | 토르방은 끝내 돌아보지 않습니다. 당신이 떠날 때 보니, 아이의 뻗은 손 옆에 제 손을 나란히 내밀고 있습니다. | 끝 |

### 대화 recruit_torvan_march

전체 분기: [recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md) · 기획 메모: [1-14] 바르탄 캠프의 토르방 — 1막의 마지막 기회. 만난 적 있으면 greet(마음이 상했으면 변명하지 않아야 받아 준다), 처음이면 stranger.

- 언제: 바르탄 영지의 토르방 하르크에게 말 걸기(칸 86,105) — 꺼짐(`torvan_recruited`) 그리고 꺼짐(`dead_torvan`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: 꺼짐(`torvan_met`)이면 → `stranger`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_torvan_march.md#node-greet) | 시작 | 토르방이 천막 말뚝에 기대서서 영지 경비들이 짐을 내리는 것을 지켜보고 있습니다. 「저 자루. [b]무슨 짐이냐고[/b] 물었다. 세 번. 세 번 다 밀가루라더군.」<br>— 자동 판정 `torvan_sees_mark`: 남자의 눈이 당신 손등의 [gold]낙인[/gold]에 꽂혔다가, 들킬까 봐 그러는지 얼른 비켜 갑니다. | `cold`, `cold2`, `join`, `leave` |
| [stranger](../04_Dialogue_Database/recruit_torvan_march.md#node-stranger) | 시작 | 절뚝이는 용병 하나가 경비들이 짐을 내리는 것을 지켜보고 있습니다. 당신 손등을 보더니 시선이 멈춥니다. 「토르방. 행렬 호위였다. 밀가루를 지키는 줄 알았다. …사람이었다. 열일곱.」 | `followed`, `leave`, `one_of` |
| [one_of](../04_Dialogue_Database/recruit_torvan_march.md#node-one_of) | `stranger` 1번 | 토르방이 입을 열었다가 닫습니다. 사과는 하지 않습니다. 사과로 될 일이 아니라는 것을 아는 얼굴입니다. 「…뭘 하면 되나.」 | `join`, `leave` |
| [followed](../04_Dialogue_Database/recruit_torvan_march.md#node-followed) | `stranger` 2번 | 「한 번 안 물은 값이다.」 토르방이 다친 다리를 고쳐 딛습니다. 「혼자 들어갔다간 못 나온다. 그 정도는 안다.」 | `join`, `leave` |
| [cold](../04_Dialogue_Database/recruit_torvan_march.md#node-cold) | `greet` 2번; `cold2` 1번 | 「들었다.」 토르방은 당신을 보지 않습니다. 「변명했으면 갔을 거다.」 말뚝에서 등을 떼는 데 한참이 걸립니다. 「한 번. [b]한 번만 본다.[/b] 두 번째는 말 안 하고 간다.」 | `join_cold`, `leave` |
| [cold2](../04_Dialogue_Database/recruit_torvan_march.md#node-cold2) | `greet` 3번 | 「대답을 듣고 싶은 게 아니다. 이미 들었다. 네가 한 일을.」 | `cold`, `leave` |
| [join](../04_Dialogue_Database/recruit_torvan_march.md#node-join) | `greet` 1번; `one_of` 1번; `followed` 1번 | 「그래.」 토르방이 말뚝에서 등을 떼고 당신 왼쪽에 섭니다. 「왼쪽은 비워 둬라. 내 자리다.」 | 끝 |
| [join_cold](../04_Dialogue_Database/recruit_torvan_march.md#node-join_cold) | `cold` 1번 | 토르방이 따라옵니다. 당신 왼쪽도, 오른쪽도 아닌 세 걸음 뒤입니다. | 끝 |
| [leave](../04_Dialogue_Database/recruit_torvan_march.md#node-leave) | `greet` 4번; `stranger` 3번; `one_of` 2번; `followed` 2번; `cold` 2번; `cold2` 2번 | 「…그래.」 | 끝 |

### 대화 bond_torvan_1

전체 분기: [bond_torvan_1](../04_Dialogue_Database/bond_torvan_1.md) · 기획 메모: 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다.

- 언제: 긴 휴식 · 필요한 인물 `torvan` · 우선순위 8 — [favor: torvan_20] 그리고 꺼짐(`bond_torvan_1`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 60 — [favor: torvan_20] 그리고 꺼짐(`bond_torvan_1`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_torvan_1.md#node-greet) | 시작 | 모두 그릇을 비웠는데 솥 옆에 그릇 하나가 남아 있습니다. 당신 것에만 뚜껑이 덮여 있군요. 토르방은 그쪽을 보지 않고 말합니다. 「먹어라. 식는다.」 | `ask`, `off`, `pal`, `spark` |
| [ask](../04_Dialogue_Database/bond_torvan_1.md#node-ask) | `greet` 1번 | 「넌 늘 늦게 온다. 남들 먹는 거 다 보고 나서.」 토르방이 갑옷 끈을 확인합니다. 한 번, 그리고 또 한 번. 「[whisper]…본 지 좀 됐다.[/whisper]」 | `off`, `pal`, `spark` |
| [spark](../04_Dialogue_Database/bond_torvan_1.md#node-spark) | `greet` 2번; `ask` 1번 | 토르방은 국자를 든 채로 굳습니다. 「…그런 걸 왜 보나.」 귀 끝이 불빛보다 붉습니다. 그는 당신 그릇에 한 국자를 더 붓고, 비어 있던 제 그릇도 가져옵니다. 「[smile]먹자. 같이.[/smile]」 | 끝 |
| [pal](../04_Dialogue_Database/bond_torvan_1.md#node-pal) | `greet` 3번; `ask` 2번 | 「…그래라.」 그 한마디뿐입니다. 그런데 토르방은 당신이 다 먹을 때까지 자리를 뜨지 않고, 빈 그릇을 받아 제 것 밑에 포갭니다. | 끝 |
| [off](../04_Dialogue_Database/bond_torvan_1.md#node-off) | `greet` 4번; `ask` 3번 | 「뚜껑은 돌려놔라.」 등 뒤에서 숫돌 소리가 다시 시작됩니다. | 끝 |

### 대화 bond_torvan_2

전체 분기: [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) · 기획 메모: 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다.

- 언제: 긴 휴식 · 필요한 인물 `torvan` · 우선순위 8 — [favor: torvan_40] 그리고 `bond_torvan_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_torvan_2`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 60 — [favor: torvan_40] 그리고 `bond_torvan_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_torvan_2`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `spark_torvan`이면 → `heart`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_torvan_2.md#node-greet) | 시작 | 토르방이 당신의 갑옷을 무릎에 올려놓고 끈을 갈고 있습니다. 낡은 끈은 벌써 불 속에 있군요. 「해졌더라. 싸움 중에 끊어지면 죽는다.」 | `heart`, `pal` |
| [heart](../04_Dialogue_Database/bond_torvan_2.md#node-heart) | `greet` 1번 | 토르방이 끈을 묶던 손을 멈춥니다. 「말은 잘 못한다. 열다섯 해를 문 쪽으로 누워 잤다. 돌아누운 적이 없다.」 그가 새 끈을 한 번 당겨 봅니다. 「그런데 요 며칠은, [slow]네 쪽으로 돌아눕는다.[/slow] …그 말이다.」 | `no`, `taken`, `yes` |
| [yes](../04_Dialogue_Database/bond_torvan_2.md#node-yes) | `heart` 1번 | 토르방이 당신의 손을 잡습니다. 굳은살 때문에 나무껍질 같은 손입니다. 「[tremble]떨지 마라.[/tremble]」 잠깐 뒤에 그가 고쳐 말합니다. 「[smile]…아니군. 내 손이다. 떠는 건.[/smile]」 | `dark`, `held` |
| [dark](../04_Dialogue_Database/bond_torvan_2.md#node-dark) | `yes` 1번 | 토르방이 보초를 남에게 맡깁니다. 당신은 그런 모습을 처음 봅니다. 두 사람은 모포 하나로 불빛을 가립니다. [fade]그가 끈을 두 번 확인하지 않은 밤이었습니다.[/fade] | 끝 |
| [held](../04_Dialogue_Database/bond_torvan_2.md#node-held) | `yes` 2번 | 두 사람은 문도 없는 들판에 나란히 앉아 있습니다. 토르방은 밤새 손을 놓지 않습니다. 새벽에 보니 그는 앉은 채로 잠들었고, 얼굴은 당신 쪽을 향해 있습니다. | 끝 |
| [no](../04_Dialogue_Database/bond_torvan_2.md#node-no) | `heart` 3번 | 「그래.」 토르방은 갑옷을 당신에게 건넵니다. 「끈은 갈아 놨다. 그건 그거고 이건 이거다.」 그 뒤로도 당신의 그릇에는 뚜껑이 덮여 있습니다. | 끝 |
| [taken](../04_Dialogue_Database/bond_torvan_2.md#node-taken) | `heart` 2번 | 「안다. 눈은 있다.」 토르방이 끈의 매듭을 마저 조입니다. 「그래도 말은 해 두려고 했다. 닫아 놓고 사는 건 그만하려고. …됐다. 입어 봐라.」 | 끝 |
| [pal](../04_Dialogue_Database/bond_torvan_2.md#node-pal) | `greet` 2번 | 「나도 처음이다.」 토르방이 매듭을 한 번 더 당겨 봅니다. 「남의 끈을 묶어 준 거. 늘 묶으라고 소리만 질렀지.」 그가 어깨를 툭 칩니다. 꽤 아픕니다. | 끝 |

### 대화 bond_torvan_3

전체 분기: [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) · 기획 메모: 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로.

- 언제: 긴 휴식 · 필요한 인물 `torvan` · 우선순위 8 — `bond_torvan_2` 그리고 (`torvan_daughter_woken` 또는 `torvan_daughter_left`) 그리고 꺼짐(`bond_torvan_3`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 60 — `bond_torvan_2` 그리고 (`torvan_daughter_woken` 또는 `torvan_daughter_left`) 그리고 꺼짐(`bond_torvan_3`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [love: torvan]이면 → `love`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_torvan_3.md#node-greet) | 시작 | 토르방이 나무 말을 불빛에 비춰 보고 있습니다. 「애를 찾으면 끝날 줄 알았다. 다 끝나고 드러누울 줄 알았지.」 그가 말의 등을 엄지로 문지릅니다. 「거기서부터더군.」 | `off`, `pal` |
| [pal](../04_Dialogue_Database/bond_torvan_3.md#node-pal) | `greet` 1번 | 「…안다. 그래서 너한테 말하는 거다.」 토르방이 옆에 놓인 그릇의 뚜껑을 엽니다. 당신 것과 그의 것, 두 개입니다. 「[smile]늦게 오는 놈이 하나 더 있으니 낫다.[/smile]」 | 끝 |
| [off](../04_Dialogue_Database/bond_torvan_3.md#node-off) | `greet` 2번 | 토르방도 고개를 끄덕입니다. 말이 많지 않아서 좋다는 뜻인 것 같습니다. | 끝 |
| [love](../04_Dialogue_Database/bond_torvan_3.md#node-love) | 시작 | 토르방이 나무 말을 무릎에 놓고 있습니다. 「나한텐 애가 있다. 멈춰 있든 뛰어다니든, 그 애가 먼저다. 네가 어디로 가든 못 따라갈 수도 있다.」 그가 당신을 똑바로 봅니다. 「[drop]그래도 되나.[/drop] 대답은 천천히 해라. 난 기다리는 건 잘한다.」 | `good`, `over` |
| [good](../04_Dialogue_Database/bond_torvan_3.md#node-good) | `love` 1번 | 토르방이 주머니에서 깎다 만 나무 하나를 더 꺼냅니다. 말이 아니라 사람입니다. 「말만 있으면 심심할 것 같아서. 애한테 줄 거다.」 그가 헛기침을 합니다. 「[smile][whisper]…닮게는 못 깎는다. 너인 건 알아라.[/whisper][/smile]」 | 끝 |
| [over](../04_Dialogue_Database/bond_torvan_3.md#node-over) | `love` 2번 | 「맞는 말이다. 미안할 거 없다.」 토르방이 자리에서 일어나다가 멈춥니다. 「[sad]돌아눕는 버릇은… 고치는 데 좀 걸릴 거다.[/sad]」 그는 문 쪽으로 가서 앉습니다. | 끝 |

### 대화 camp_torvan_act1

전체 분기: [camp_torvan_act1](../04_Dialogue_Database/camp_torvan_act1.md) · 기획 메모: 1막 캠프 대화(토르방). 긴 휴식 때 토르방 클릭. 상황 플래그로 선택지가 열림. 악 루트 이탈 포함.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) | `rine` 1번; `coerced` 2번; `coerced2` 1번; `vesperon` 1번; `saved` 1번; `daily` 1번 | 토르방이 숫돌에 칼을 갈고 있습니다. 당신이 온 것을 알면서도 고개는 들지 않습니다. 「뭐.」 | `close`, `coerced`, `daily`, `leave`, `leaving`, `rine`, `saved`, `vesperon` |
| [rine](../04_Dialogue_Database/camp_torvan_act1.md#node-rine) | `greet` 3번 | 「[sad]…딸. 리네. [b]다섯 살[/b]이었다.[/sad]」 숫돌 소리가 멎습니다. 「[sad]다리 하나만 더 깎으면 됐는데. 생일에 주려고. 그날 관문 마을에서 나를 보러 오다가—[/sad]」 토르방은 말을 잇지 않고 천으로 칼날을 닦습니다. 이미 닦은 데를 자꾸 또 닦습니다. 「[tired]지금 스물이겠지. 아니. 아직 다섯이겠군. 저 안은 시간이 안 가니까.[/tired]」 | `greet` |
| [coerced](../04_Dialogue_Database/camp_torvan_act1.md#node-coerced) | `greet` 4번 | 「화? 아니. 협박하는 놈들은 많이 봤다. 대개 겁먹은 놈들이지.」 토르방은 그제야 고개를 들고 당신을 똑바로 봅니다. 「넌 뭐가 무섭나?」 | `coerced2`, `greet` |
| [coerced2](../04_Dialogue_Database/camp_torvan_act1.md#node-coerced2) | `coerced` 1번 | 「나도.」 토르방은 그 한마디만 하고 다시 칼을 갑니다. 「그럼 됐다. 겁먹은 놈끼리는 같이 다닐 수 있지.」 | `greet` |
| [vesperon](../04_Dialogue_Database/camp_torvan_act1.md#node-vesperon) | `greet` 5번 | 「이름은 안다. 얼굴은 못 봤고. 변경 경비병이 왕 볼 일이 있나. 관문 위 문장에 [gold]반쪽 해[/gold]가 있었다. 해 뜨는 왕국이라고들 했지.」 토르방이 숫돌에 침을 뱉고 칼을 대려다가, 자기 손등의 표식을 내려다봅니다. 「…[b]지는[/b] 해였군. 이제 보니.」 | `greet` |
| [saved](../04_Dialogue_Database/camp_torvan_act1.md#node-saved) | `greet` 6번 | 「손목 묶인 사람들. 15년 전에 문 뒤에서도 봤다. 그 얼굴들. 이번엔 줄이 끊어졌고.」 토르방이 칼을 내려놓고 잠깐 말을 고릅니다. 「고맙다. 살아서 내려간 다음에 하겠다던 말. 이걸로 하지.」 | `greet` |
| [daily](../04_Dialogue_Database/camp_torvan_act1.md#node-daily) | `greet` 7번 | 「저녁밥. 우르사 스튜는 소금이 너무 많아.」 토르방은 불가에 누가 있는지부터 살피고 나서 목소리를 낮춥니다. 「[stern][whisper]말하진 마라.[/whisper][/stern]」 | `greet` |
| [leaving](../04_Dialogue_Database/camp_torvan_act1.md#node-leaving) | `greet` 2번 | 짐은 벌써 다 꾸려져 있습니다. 「[stern]난 [b]한 번[/b] 문을 닫았다. 두 번은 안 한다.[/stern]」 토르방이 자리에서 일어섭니다. 「[stern]저 줄에 아이는 없었다. 다음엔 있을 거다. …잘 있어라.[/stern]」 | `gone`, `stays_bitter` |
| [stays_bitter](../04_Dialogue_Database/camp_torvan_act1.md#node-stays_bitter) | `leaving` 1번 성공 | 토르방이 꾸려 둔 짐을 내려다봅니다. 떠나지는 않지만, 짐의 끈을 풀지도 않습니다. 「[stern]…딸 때문이다. 너희 때문이 아니라. 그걸 잊지 마.[/stern]」 | 끝 |
| [gone](../04_Dialogue_Database/camp_torvan_act1.md#node-gone) | `leaving` 1번 실패; `leaving` 2번 | 「[stern]딸은 내가 찾는다.[/stern]」 토르방이 짐을 집니다. 그러고는 피난민 천막들 사이를 지나 바르탄 캠프 쪽으로 걸어갑니다. 당신이 지켜보는 동안 한 번도 돌아보지 않습니다. | 끝 |
| [leave](../04_Dialogue_Database/camp_torvan_act1.md#node-leave) | `greet` 8번 | 「그래.」 | 끝 |
| [close](../04_Dialogue_Database/camp_torvan_act1.md#node-close) | `greet` 1번 | 토르방이 주위를 둘러보고, 아무도 없는 것을 두 번 확인합니다. 그러고 나서야 당신을 끌어안습니다. 갑옷이 배겨서 조금 아픕니다. 「[smile]…벗고 안을 걸 그랬군.[/smile]」 | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_torvan_act1.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_torvan_act1.md#node-close_end) | `close` 2번 | 토르방은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_torvan_act2

전체 분기: [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md) · 기획 메모: 2막 캠프 대화(토르방). '그 밤' = [C-토르방-2] 직후. 저녁의 집을 차지하면 리네 때문에 떠남.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 20 — `act2_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) | `woken2` 1번; `woken3` 1번; `left` 1번; `marok` 1번; `bitter` 1번; `daily` 1번 | 토르방이 칼끝으로 나무를 깎고 있습니다. 가만 보니 말 다리 하나가 조금씩 모양을 갖춰 갑니다. 「뭐.」 | `bitter`, `close`, `daily`, `leave`, `leave_seized`, `left`, `marok`, `woken` |
| [woken](../04_Dialogue_Database/camp_torvan_act2.md#node-woken) | `greet` 2번 | 「'아저씨.'」 그 말을 하면서 토르방의 칼이 멈춥니다. 「[sad]…괜찮다. 아저씨면 됐다. 살아만 있으면.[/sad]」 | `woken2`, `woken3` |
| [woken2](../04_Dialogue_Database/camp_torvan_act2.md#node-woken2) | `woken` 1번 성공 | 「[sad]…[b]안[/b] 괜찮다.[/sad]」 토르방은 무릎에 쌓인 나무 부스러기를 털어 냅니다. 「그래도 신발은 사 줘야 한다. 발이 시리더라. 아저씨가 사 줘도 신발은 신발이지.」 | `greet` |
| [woken3](../04_Dialogue_Database/camp_torvan_act2.md#node-woken3) | `woken` 1번 실패 | 「괜찮다고 했다.」 | `greet` |
| [left](../04_Dialogue_Database/camp_torvan_act2.md#node-left) | `greet` 3번 | 「15년째. 누가 잡아 주길.」 토르방은 말하면서도 칼을 놓지 않습니다. 한마디 할 때마다 나무가 한 겹씩 벗겨집니다. 「내가 잡으면 서른일곱 살 먹은 놈이랑 살아야 한다. 기다리면 언젠가 해가 지고, 아빠를 만난다. [slow]늙은 아빠를.[/slow] 그때까지 이건 다 깎는다.」 | `greet` |
| [marok](../04_Dialogue_Database/camp_torvan_act2.md#node-marok) | `greet` 4번 | 「늙었더군. 15년 동안 그 서명만 봤다. 글씨가 크고 반듯해서 덩치 큰 놈일 줄 알았지.」 토르방이 모아 둔 나무 부스러기를 불에 던져 넣습니다. 「…끈을 [b]두 번[/b] 확인하더라. 나처럼.」 | `greet` |
| [leave_seized](../04_Dialogue_Database/camp_torvan_act2.md#node-leave_seized) | `greet` 5번 | 「[stern]이 집은 사람을 닳게 한다. 그걸 너희가 차지했다. 애를 여기 못 둔다.[/stern]」 토르방이 리네의 손을 잡습니다. 당신이 붙잡을 틈은 없어 보입니다. 「[stern]피난처로 간다. 잘 있어라.[/stern]」 | 끝 |
| [bitter](../04_Dialogue_Database/camp_torvan_act2.md#node-bitter) | `greet` 6번 | 「[stern]딸 때문에 있다. 그 얘긴 끝났다.[/stern]」 토르방은 당신과 말하면서도 칼을 쉬지 않습니다. | `greet` |
| [daily](../04_Dialogue_Database/camp_torvan_act2.md#node-daily) | `greet` 7번 | 「애들 입맛은 모르겠다. 그 짠 걸.」 토르방이 리네가 비운 그릇을 제 그릇 밑에 포개 놓습니다. 툴툴대기는 해도 싫지 않은 눈치입니다. 「[smile]…맛있다더라.[/smile]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_torvan_act2.md#node-leave) | `greet` 8번 | 「그래.」 | 끝 |
| [close](../04_Dialogue_Database/camp_torvan_act2.md#node-close) | `greet` 1번 | 토르방이 주위를 둘러보고, 아무도 없는 것을 두 번 확인합니다. 그러고 나서야 당신을 끌어안습니다. 갑옷이 배겨서 조금 아픕니다. 「[smile]…벗고 안을 걸 그랬군.[/smile]」 | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_torvan_act2.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_torvan_act2.md#node-close_end) | `close` 2번 | 토르방은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 clash_torvan_tis

전체 분기: [clash_torvan_tis](../04_Dialogue_Database/clash_torvan_tis.md) · 기획 메모: 동료의 갈등(w9_clash.py) — torvan_tis

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 40 — [동행: torvan] 그리고 [동행: tis] 그리고 꺼짐(`clash_torvan_tis_ok`) 그리고 꺼짐(`wait_clash_torvan_tis`) 그리고 [동료가 세 번 이상 본 표식: torvan_deceit]
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `clash_torvan_tis_2`이면 → `last`
- 말머리: `clash_torvan_tis_1`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/clash_torvan_tis.md#node-greet) | 시작 | 토르방이 솥을 쾅 소리가 나게 내려놓습니다. 아무래도 단단히 화가 난 것 같습니다. 토르방: 「[angry]어제 그 사람한테 한 말. [b]거짓말[/b]이었지.[/angry]」 티스는 대수롭지 않다는 듯 동전을 튕깁니다. 티스: 「[grin]그 거짓말 덕에 아무도 안 죽었잖아요, 아저씨. 남는 장사 아니에요?[/grin]」 토르방은 웃지 않습니다. 토르방: 「[stern]나도 그런 말 들으면서 문을 닫았다. 열다섯 해 전에.[/stern]」 | `calmed`, `ignored`, `with_leaver`, `with_other` |
| [with_leaver](../04_Dialogue_Database/clash_torvan_tis.md#node-with_leaver) | `greet` 1번 | 토르방: 「…그래.」 토르방이 솥을 다시 불에 겁니다. 이번에는 큰 소리가 나지 않습니다. 토르방: 「짜면 말해라. 그것도 거짓말하지 말고.」 | 끝 |
| [with_other](../04_Dialogue_Database/clash_torvan_tis.md#node-with_other) | `greet` 2번 | 토르방: 「[sad]…알았다.[/sad]」 토르방이 국자를 당신 쪽에 놓고 물러납니다. 티스는 동전을 손에 쥔 채 튕기지 않습니다. 편을 들어 줬는데도 이긴 사람의 얼굴이 아닙니다. | 끝 |
| [ignored](../04_Dialogue_Database/clash_torvan_tis.md#node-ignored) | `greet` 3번 실패; `greet` 4번 | 토르방: 「걱정은 걱정이고. 거짓말은 거짓말이다.」 토르방이 먼저 일어나고, 티스는 어깨를 으쓱하더니 제 그릇을 챙깁니다. 결국 둘은 불의 양쪽 끝으로 가서 따로 앉습니다. | 끝 |
| [calmed](../04_Dialogue_Database/clash_torvan_tis.md#node-calmed) | `greet` 3번 성공 | 먼저 그릇을 내민 쪽은 티스입니다. 티스: 「[smile]…아저씨 거짓말 못 하는 거, 그거 재능이에요. 비싼 재능. 부러워서 그래요, 됐죠?[/smile]」 토르방이 말없이 그 그릇에 국을 떠 줍니다. 토르방: 「[smile]…네 거짓말도 쓸 데가 있더라. 세 번에 한 번쯤.[/smile]」 | 끝 |
| [again](../04_Dialogue_Database/clash_torvan_tis.md#node-again) | 시작 | 토르방: 「[angry]또다.[/angry]」 토르방은 이번에는 솥을 살살 내려놓고 목소리도 높이지 않습니다. 저번보다 더 화가 난 것이 분명합니다. 토르방: 「[stern]두 번은 참는다. 문지기는 두 번까지 부르거든. 누구냐, 하고. [slow]세 번째는 안 부른다.[/slow][/stern]」 | `calmed2`, `warned` |
| [calmed2](../04_Dialogue_Database/clash_torvan_tis.md#node-calmed2) | `again` 1번 | 토르방: 「[sad]편하지. 문 닫는 것도 편했다.[/sad]」 토르방이 당신의 어깨를 툭 한 번 칩니다. 토르방: 「됐다. 말했으면 됐어.」 | 끝 |
| [warned](../04_Dialogue_Database/clash_torvan_tis.md#node-warned) | `again` 2번; `again` 3번 | 토르방은 짐의 끈을 확인하고, 같은 끈을 한 번 더 확인합니다. 토르방: 「[b]두 번[/b]이다.」 | 끝 |
| [last](../04_Dialogue_Database/clash_torvan_tis.md#node-last) | 시작 | 토르방의 짐이 벌써 싸여 있습니다. 솥은 깨끗이 닦아서 엎어 놓았습니다. 토르방: 「[stern]셋째는 안 부른다고 했지.[/stern]」 불가에 있던 티스가 일어섭니다. 이번에는 티스도 웃지 않습니다. | `goes`, `stays` |
| [stays](../04_Dialogue_Database/clash_torvan_tis.md#node-stays) | `last` 1번 성공; `last` 2번 성공 | 토르방이 짐을 진 채로 가만히 서 있습니다. 토르방: 「…끈이 풀렸군.」 당신이 보기에 끈은 멀쩡합니다. 그래도 토르방은 짐을 내려놓고, 티스는 조용히 솥을 다시 겁니다. | 끝 |
| [goes](../04_Dialogue_Database/clash_torvan_tis.md#node-goes) | `last` 1번 실패; `last` 2번 실패; `last` 3번 | 토르방: 「[sad]스튜는 소금 반만 넣어라.[/sad]」 여기에는 문이 없습니다. 그런데도 토르방은 나가면서 뒤로 손을 뻗어 문을 닫는 시늉을 합니다. | 끝 |

### 대화 torvan_faces

전체 분기: [torvan_faces](../04_Dialogue_Database/torvan_faces.md) · 기획 메모: [2-11] 관문 마을 들머리에서 토르방의 한마디 — 때리지 말라는 부탁과 빛 해법.

- 언제: 구역 진입: 일곱째 관문 구역 「village_lane」(`village_lane`) · 필요한 인물 `torvan` — [동행: torvan] 그리고 꺼짐(`seventh_anchor_cut`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/torvan_faces.md#node-greet) | 시작 | 토르방이 갑자기 걸음을 멈춥니다. 골목 끝의 긴 그림자 속에서 무언가가 이쪽으로 고개를 돌리고 있습니다. 「[sad][b]때리지 마라.[/b] 저 사람들… 내가 아는 얼굴이다. 저건 빵집 헨. 저건 야경꾼 둘째.[/sad]」 | `lamps`, `must` |
| [lamps](../04_Dialogue_Database/torvan_faces.md#node-lamps) | `greet` 1번 | 「광장에 등잔이 셋 있다. 내가 저녁마다 켰지. 빛이 닿으면 멈춘다. 그림자 밖으로 다니면 못 본 척해 줄 거고.」 | `day` |
| [must](../04_Dialogue_Database/torvan_faces.md#node-must) | `greet` 2번 | 「[sad]…알아.[/sad]」 토르방이 칼자루를 쥐었다가 도로 놓습니다. 「광장 등잔을 켜면 멈춘다. 켤 수 있으면 켜라. [slow]부탁이다.[/slow]」 | `day` |
| [day](../04_Dialogue_Database/torvan_faces.md#node-day) | `lamps` 1번; `must` 1번 | 토르방이 계단 아래를 봅니다. 여기서는 성벽 윗줄만 보입니다. 「[tired]…여섯을 세겠다고 했다. 그 기사가. 여섯이면 몇 명인지 아나.[/tired]」 | `quiet` |
| [quiet](../04_Dialogue_Database/torvan_faces.md#node-quiet) | `day` 2번 | 토르방이 갑옷 끈을 당겨 봅니다. 두 번 당깁니다. 「됐다. …됐다. 내려가지.」 | 끝 |

### 대화 torvan_gate

전체 분기: [torvan_gate](../04_Dialogue_Database/torvan_gate.md) · 기획 메모: [C-토르방-3] 마지막 야영. 토르방이 관문을 지키러 가겠다 함. 보내기(torvan_held_gate) / 붙잡기(torvan_stayed_with_rine).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 50 — `last_night_seen` 그리고 꺼짐(`torvan_held_gate`) 그리고 꺼짐(`torvan_stayed_with_rine`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/torvan_gate.md#node-greet) | `bargain` 1번 | 토르방이 갑옷 끈을 확인합니다. 늘 두 번이면 끝내던 사람이 오늘은 세 번째로 확인합니다. 「[stern]해가 지면 저 안 사람들이 다 한꺼번에 깬다. 관문으로 몰려들겠지. 15년 전처럼. …이번엔 문 앞에 누가 있어야 한다. [b]열어 두고[/b] 지키는 놈이.[/stern]」 | `bargain`, `held`, `held_sorry`, `stayed`, `stayed_party` |
| [bargain](../04_Dialogue_Database/torvan_gate.md#node-bargain) | `greet` 1번 | 「[sad]…다섯 살 그대로. 아프지 않고. [wave]영원히.[/wave][/sad]」 토르방이 칼을 꽉 쥡니다. 「[sad]밤마다 그 말을 듣는다. 깨면 싫다고 한다. 애는 [b]커야[/b] 한다. 이도 빠지고. 내가 늙는 것도 보고.[/sad]」 | `greet` |
| [held](../04_Dialogue_Database/torvan_gate.md#node-held) | `greet` 2번 | 「고맙다는 말은 살아서 돌아온 다음에 하지.」 토르방이 당신 손에 나무 말을 쥐여 줍니다. 「[smile]다리 네 개. [b]다 깎았다.[/b][/smile]」<br>— `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`)일 때: 「고맙다는 말은 살아서 돌아온 다음에 하지.」 토르방이 빈 주머니를 두드립니다. 나무 말을 넣고 다니던 자리입니다. 「[sad]다리 하나 남았다. 돌아와서 깎는다. …먼저 깨면 말해 줘라. [slow]문 앞에 있다고.[/slow][/sad]」<br>— `torvan_daughter_woken`일 때: 「고맙다는 말은 살아서 돌아온 다음에 하지.」 토르방이 리네의 손에 나무 말을 쥐여 줍니다. 「[smile]다리 네 개. [b]다 깎았다.[/b][/smile]」 | 끝 |
| [held_sorry](../04_Dialogue_Database/torvan_gate.md#node-held_sorry) | `greet` 3번 실패; `greet` 4번 실패; `greet` 5번 실패 | 「[stern]…맞는 말이다. 그래도 간다. 이번엔 [b]내가[/b] 정한다.[/stern]」 토르방이 끈을 당겨 보고, 같은 끈을 한 번 더 당겨 봅니다. 그러고는 자리에서 일어섭니다. 「됐다. …됐다. 고맙다는 말은 살아서 돌아온 다음에.」 | 끝 |
| [stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) | `greet` 3번 성공; `greet` 4번 성공 | 토르방이 갑옷 끈을 하나 풀고, 또 하나를 풉니다. 손에는 나무 말이 들려 있습니다. 「[tired]…그래. 15년을 문만 지켰다. 하루쯤 안 지켜도 되겠지.[/tired]」<br>— `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`)일 때: 토르방이 가만히 불을 봅니다. 손은 비어 있습니다. 나무 말은 관문 마을에 있는 리네가 쥐고 있으니까요. 「…그래. 15년을 문만 지켰다. 하루쯤은 애 곁에 있어도 되겠지.」<br>— `torvan_daughter_woken`일 때: 갑옷 끈을 풀던 토르방의 손이 멈춥니다. 리네가 그의 무릎에 기대 잠들어 있습니다. 「…그래. 15년을 문만 지켰다. 하루쯤은 애 곁에 있어도 되겠지. [whisper]깨우지 마라.[/whisper]」 | 끝 |
| [stayed_party](../04_Dialogue_Database/torvan_gate.md#node-stayed_party) | `greet` 5번 성공 | 「…그래. 그 애 곁에 있으려면 꼭대기에 가야지.」 관문 쪽만 보고 있던 토르방이 당신 쪽으로 몸을 돌립니다. 「가자. [b]칼 들고.[/b]」 | 끝 |

### 대화 torvan_gate_day

전체 분기: [torvan_gate_day](../04_Dialogue_Database/torvan_gate_day.md) · 기획 메모: 문을 닫은 날이 끝난 뒤(gate_day.gd finish가 연다). gate_day_tried면 한 발 뗀 이야기부터.

- 언제: 「문을 닫은 날」을 마친 뒤 — `gate_day_done`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `still`
- 말머리: `gate_day_tried`이면 → `tried`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [tried](../04_Dialogue_Database/torvan_gate_day.md#node-tried) | 시작 | 토르방은 아직 계단 아래를 보고 있습니다. 「한 발 뗐다. …한 발. 어깨에 손이 올라왔고, 나는 돌아섰다. 뿌리칠 수 있는 손이었어.」 | `stand`, `where` |
| [still](../04_Dialogue_Database/torvan_gate_day.md#node-still) | 시작 | 토르방은 아직 계단 아래를 보고 있습니다. 「뛰어 내려오는 건 봤다. 문도 보고 있었고. …둘 다 봤어.」 | `stand`, `where` |
| [where](../04_Dialogue_Database/torvan_gate_day.md#node-where) | `tried` 1번; `still` 1번 | 「모른다. 칼레단으로 간다는 놈도 있었고, 장터로 간다는 놈도 있었다. 찾아본 적은 없다.」 토르방이 손바닥을 바지에 문지릅니다. 「만나면 뭐라고 하겠나. 잘 지냈냐고?」 | `below`, `stand` |
| [below](../04_Dialogue_Database/torvan_gate_day.md#node-below) | `where` 2번 | 「있지. 선 자리까지 안다.」 토르방이 먼저 계단을 내려갑니다. | 끝 |
| [stand](../04_Dialogue_Database/torvan_gate_day.md#node-stand) | `tried` 2번; `still` 2번; `where` 1번 | 토르방이 갑옷 끈을 두 번 확인합니다. 「…됐다. 됐어. 내려가자.」 | 끝 |

### 대화 torvan_rine

전체 분기: [torvan_rine](../04_Dialogue_Database/torvan_rine.md) · 기획 메모: [C-토르방-2] 일곱째 관문 광장. 굳은 리네. 새벽 조각으로 깨우기(조각은 사라진다 — torvan_daughter_woken) / 끝까지 기다리기(torvan_daughter_left). 닻을 끊었으면 마을 전체가 깨어나 greet_cut에서 시작([2-13] 4) — 기다리기로 했던 뒤에도 한 번 더 열린다.

- 언제: 구역 진입: 일곱째 관문 구역 「일곱째 관문 광장」(`square`) · 필요한 인물 `torvan` · 조건이 맞는 동안 되풀이 · 우선순위 5 — [동행: torvan] 그리고 `act2_started` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`torvan_daughter_left`)
- 언제: 구역 진입: 일곱째 관문 구역 「일곱째 관문 광장」(`square`) · 필요한 인물 `torvan` · 조건이 맞는 동안 되풀이 · 우선순위 6 — [동행: torvan] 그리고 `seventh_anchor_cut` 그리고 꺼짐(`torvan_daughter_woken`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `seventh_anchor_cut`이면 → `greet_cut`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/torvan_rine.md#node-greet) | `torvan_decides` 1번 | 관문 안쪽에 다섯 살쯤 된 아이가 서 있습니다. 문을 향해 손을 뻗은 채 [gold]호박빛[/gold]으로 굳었고, 바람에 날리던 머리끈도 그대로 멈춰 있습니다. 토르방이 그 앞에 무릎을 꿇습니다. 「[sad]…문이 닫히는 게 보였을 거다. 내가 보였을 거고. [slow]아빠가 문을 닫는 게.[/slow][/sad]」 | `left`, `shard`, `torvan_decides` |
| [greet_cut](../04_Dialogue_Database/torvan_rine.md#node-greet_cut) | 시작 | 광장 전체가 다시 숨을 쉬기 시작합니다. 누군가는 울고, 누군가는 그 자리에 주저앉습니다. 관문 앞의 아이는 15년 전에 내딛던 걸음을 마저 내딛다가 휘청거립니다. 당신이 돌아보니 토르방은 벌써 뛰고 있습니다. | `woken` |
| [shard](../04_Dialogue_Database/torvan_rine.md#node-shard) | `greet` 1번 | [gold]새벽 조각[/gold]이 당신 손안에서 부서집니다. 거기서 나온 빛이 물처럼 흘러, 아이의 뻗은 손끝에서 팔로, 팔에서 뺨으로 번져 갑니다. 당신 손바닥에 남은 것은 재뿐입니다. | `woken` |
| [torvan_decides](../04_Dialogue_Database/torvan_rine.md#node-torvan_decides) | `greet` 3번 | 「[sad]…못 정하겠다. 깨우면 그 애는 서른일곱 살 먹은 낯선 놈이랑 산다. 기다리면 언젠가 해가 지고, 늙은 아빠를 만난다.[/sad]」 토르방이 손을 폈다가 쥡니다. 그래도 손은 계속 떨립니다. 「[sad]네가 정해라. [tremble]이번 한 번만.[/tremble][/sad]」 | `greet` |
| [woken](../04_Dialogue_Database/torvan_rine.md#node-woken) | `greet_cut` 1번; `shard` 1번 | 리네가 숨을 몰아쉬면서 뻗다 만 손을 마저 뻗습니다. 문은 이미 열려 있습니다. 그리고 리네는 앞에 있는 낯선 남자를 올려다봅니다. 리네: 「…아저씨 누구야? [tremble]우리 아빠는?[/tremble] 우리 아빠 수염 없어.」 | `friend`, `rine_hides`, `rine_knows` |
| [rine_knows](../04_Dialogue_Database/torvan_rine.md#node-rine_knows) | `woken` 1번 성공 | 리네가 남자의 수염을 보다가, 손을 보고, 그 손에 들린 나무 말을 봅니다. 리네: 「[sad]…그거 내 거야. [tremble]다리 하나 없어.[/tremble][/sad]」 리네는 울음을 터뜨립니다. 그러면서도 토르방의 소매는 놓지 않습니다. | 끝 |
| [rine_hides](../04_Dialogue_Database/torvan_rine.md#node-rine_hides) | `woken` 1번 실패 | 리네: 「[fear]아니야. 우리 아빠 수염 없어.[/fear]」 리네가 겁을 먹고 뒤로 물러섭니다. 토르방은 내밀던 손을 거둡니다. 「[sad]…괜찮다. [slow]괜찮아.[/slow] 아저씨가 아빠한테 데려다주마.[/sad]」 | 끝 |
| [friend](../04_Dialogue_Database/torvan_rine.md#node-friend) | `woken` 2번 | 토르방이 입을 열었다가 그냥 닫고, 손으로 수염을 문지릅니다. 「…아빠 [slow]친구다.[/slow] 아빠한테 데려다주마.」 그 말을 믿었는지, 리네가 그 손을 잡습니다. | 끝 |
| [left](../04_Dialogue_Database/torvan_rine.md#node-left) | `greet` 2번 | 토르방이 리네의 뻗은 손에 나무 말을 쥐여 줍니다. 굳은 손가락이 꼭 말을 쥐고 있는 것처럼 보입니다. 「다리 하나는 아직이다. …끝나면 마저 깎아 주마.」 토르방이 일어섭니다. 걸어 나가는 동안 한 번도 돌아보지 않습니다. | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [ashcloak_ambush/torvan](../04_Dialogue_Database/ashcloak_ambush.md#node-torvan) | — | 「[stern]일곱째 관문. 그날 명령 들고 온 놈들. [b]그 망토였다.[/b][/stern]」 |
| 대화 [border_threshold/torvan](../04_Dialogue_Database/border_threshold.md#node-torvan) | — | 「15년 만이군. 이 빛을 등지고 섰던 게. 가자. 이번엔 [b]안쪽[/b]이다.」 |
| 대화 [camp_last_night/torvan](../04_Dialogue_Database/camp_last_night.md#node-torvan) | — | 「고맙다는 말은 내려가서 한다.」 |
| 대화 [camp_last_night/torvan](../04_Dialogue_Database/camp_last_night.md#node-torvan) | [동료가 가장 많이 본 표식: torvan_mercy] | 「칼 뽑기 전에 한 번씩 멈추더군. 답답했다. …난 그때 [b]안 멈췄다.[/b] 명령이라서.」 |
| 대화 [camp_last_night/torvan](../04_Dialogue_Database/camp_last_night.md#node-torvan) | [동료가 가장 많이 본 표식: torvan_sacrifice] | 「너는 늘 문 쪽에 선다. 닫히는 쪽에. …그 자리, [b]내가 안다.[/b]」 |
| 대화 [camp_last_night/torvan](../04_Dialogue_Database/camp_last_night.md#node-torvan) | [동료가 가장 많이 본 표식: torvan_cruelty] | 「15년 전 내 상관이 너 같았다. 틀린 말을 안 했다. …그래서 [b]따랐다.[/b]」 |
| 대화 [camp_last_night/torvan_1](../04_Dialogue_Database/camp_last_night.md#node-torvan_1) | — | 「…둘이면 안 닫힐 수도 있다.」 |
| 대화 [camp_last_night/torvan_1](../04_Dialogue_Database/camp_last_night.md#node-torvan_1) | — | 「[stern]됐다. 네 앞엔 [b]내가 선다.[/b] 명령 아니다.[/stern]」 |
| 대화 [camp_last_night/torvan_2](../04_Dialogue_Database/camp_last_night.md#node-torvan_2) | — | 「다리 하나 남았다. 남겨 뒀다. 할 일이 있어야 돌아온다.」 |
| 대화 [camp_last_night/torvan_3](../04_Dialogue_Database/camp_last_night.md#node-torvan_3) | — | 「[b]무섭다.[/b] 무서운 놈이 보초를 잘 선다. 안 무서운 놈은 잔다.」 |
| 대화 [camp_last_night/torvan_love](../04_Dialogue_Database/camp_last_night.md#node-torvan_love) | — | 「내일 말할까 했는데, 내일은 바쁠 거다.」 |
| 대화 [gd_dell/torvan](../04_Dialogue_Database/gd_dell.md#node-torvan) | — | 「안 놨잖아.」 |
| 대화 [gd_dell/torvan2](../04_Dialogue_Database/gd_dell.md#node-torvan2) | — | 「…빵집 헨. 외상값 얘기겠군.」 |
| 대화 [gd_jon/torvan](../04_Dialogue_Database/gd_jon.md#node-torvan) | — | 「그래.」 |
| 대화 [gd_jon/torvan2](../04_Dialogue_Database/gd_jon.md#node-torvan2) | — | 「잘못 골랐다.」 |
| 대화 [gd_jon/torvan3](../04_Dialogue_Database/gd_jon.md#node-torvan3) | — | 「나는 알았어야 했다. 문지기니까.」 |
| 대화 [gd_mira/torvan](../04_Dialogue_Database/gd_mira.md#node-torvan) | — | 「몇 살이냐.」 |
| 대화 [gd_mira/torvan2](../04_Dialogue_Database/gd_mira.md#node-torvan2) | — | 「…신발 끈은 네가 묶어라. 다 컸다.」 |
| 대화 [gd_nella/torvan](../04_Dialogue_Database/gd_nella.md#node-torvan) | — | 「뭐가.」 |
| 대화 [gd_osk/torvan](../04_Dialogue_Database/gd_osk.md#node-torvan) | — | 「앞에 있었다.」 |
| 대화 [gd_osk/torvan2](../04_Dialogue_Database/gd_osk.md#node-torvan2) | — | 「지팡이를 떨어뜨렸다. 줍지 말라고 했는데 줍더군.」 |
| 대화 [gd_ruo/torvan](../04_Dialogue_Database/gd_ruo.md#node-torvan) | — | 「…알았다고 했지.」 |
| 대화 [gd_ruo/torvan2](../04_Dialogue_Database/gd_ruo.md#node-torvan2) | — | 「회색. 알았다.」 |
| 대화 [gd_ruo/torvan2](../04_Dialogue_Database/gd_ruo.md#node-torvan2) | — | 「회색 숄.」 |
| 대화 [gd_teo/torvan](../04_Dialogue_Database/gd_teo.md#node-torvan) | — | 「테오.」 |
| 대화 [gd_teo/torvan](../04_Dialogue_Database/gd_teo.md#node-torvan) | — | 「팔았다. 밥 사 먹었다.」 |
| 대화 [marok_camp/torvan](../04_Dialogue_Database/marok_camp.md#node-torvan) | — | 「[stern]명령서. 당신 서명이었다.[/stern]」 |
| 대화 [marok_camp/torvan](../04_Dialogue_Database/marok_camp.md#node-torvan) | — | 「[sad][b]딸이 있었다.[/b][/sad]」 |
| 대화 [marok_camp/torvan](../04_Dialogue_Database/marok_camp.md#node-torvan) | — | 「[stern]닫았다. 명령대로.[/stern]」 |
| 대화 [night_anchor/torvan](../04_Dialogue_Database/night_anchor.md#node-torvan) | — | 「[slow]이만큼.[/slow] 열다섯 해에 이만큼이다.」 |
| 대화 [night_anchor/torvan](../04_Dialogue_Database/night_anchor.md#node-torvan) | [love: torvan] | 「딱 손 하나 들어간다.」 |
| 대화 [night_anchor/torvan](../04_Dialogue_Database/night_anchor.md#node-torvan) | 꺼짐([favor: torvan_0]) | 「잘 끊었다. 그건 인정한다.」 |
| 대화 [night_border/torvan](../04_Dialogue_Database/night_border.md#node-torvan) | — | 「15년 동안 밖에서만 봤다. 안에서 보면 다를 줄 알았지.」 |
| 대화 [night_border/torvan](../04_Dialogue_Database/night_border.md#node-torvan) | [love: torvan] | 「자라. 해는 내가 막는다.」 |
| 대화 [night_border/torvan](../04_Dialogue_Database/night_border.md#node-torvan) | 꺼짐([favor: torvan_0]) | 「여기서부터는 등 뒤를 믿을 수 있는 놈이 필요하다.」 |
| 대화 [night_tithe/torvan](../04_Dialogue_Database/night_tithe.md#node-torvan) | — | 「문 앞에 서 있던 놈들 얼굴을 봤다. 다 젊더라. 나도 그랬다.」 |
| 대화 [night_tithe/torvan](../04_Dialogue_Database/night_tithe.md#node-torvan) | [love: torvan] | 「오늘은 내가 먼저 말 못 한다. [slow]그냥 있어라.[/slow]」 |
| 대화 [night_tithe/torvan](../04_Dialogue_Database/night_tithe.md#node-torvan) | 꺼짐([favor: torvan_0]) | 「할 말 있으면 해라. 없으면 가고.」 |
| 대화 [sayra_gate/torvan](../04_Dialogue_Database/sayra_gate.md#node-torvan) | — | 「[stern]그 틈. 내가 닫던 문이다. [b]그 애는 내 딸이다.[/b][/stern]」 |
| 대화 [sayra_gate/forgive](../04_Dialogue_Database/sayra_gate.md#node-forgive) | — | 「손을 놓은 건 네가 아니다. [b]문을 닫은 건 나다.[/b] 열네 살짜리가 문보다 무거운 걸 들 순 없지.」 |
| 대화 [sayra_gate/forgive](../04_Dialogue_Database/sayra_gate.md#node-forgive) | — | 「[stern]일어서라.[/stern]」 |
| 대화 [sayra_gate/cold](../04_Dialogue_Database/sayra_gate.md#node-cold) | — | 「[stern]…문은 내가 닫았다. 그건 안다. [slow]지금은 그 말밖에 못 하겠다.[/slow][/stern]」 |
| 대화 [torvan_bors/torvan](../04_Dialogue_Database/torvan_bors.md#node-torvan) | — | 「[surprise]…대장.[/surprise]」 |
| 대화 [torvan_bors/choice](../04_Dialogue_Database/torvan_bors.md#node-choice) | — | 「[shake]…시발.[/shake] 그 애 얘기는 하지 마라.」 |
| 대화 [torvan_bors/spared](../04_Dialogue_Database/torvan_bors.md#node-spared) | — | 「…술 끊어, 대장. 끊고 오래 살아. [b]봐주는 거 아니다.[/b]」 |
| 대화 [torvan_bors/spared_cold](../04_Dialogue_Database/torvan_bors.md#node-spared_cold) | — | 「[stern]도구는 입이 없다. 이 사람은 [b]입으로[/b] 시켰다.[/stern]」 |
| 대화 [torvan_bors/given](../04_Dialogue_Database/torvan_bors.md#node-given) | — | 「…가서 아프지 마쇼, 대장. 거기 가면 누굴 보게 될지 모르니까.」 |

## 대화가 끝난 뒤의 한마디

| 대화 | 조건 | 원문 |
|---|---|---|
| [calledan_arrival](../04_Dialogue_Database/calledan_arrival.md) | 조건 없음(항상) | 문이 닫혔군. 이번엔 우리가 안쪽이다. |
| [db_arrive](../04_Dialogue_Database/db_arrive.md) | 조건 없음(항상) | 쉰둘. 점호하는 말투다. 누가 빠졌는지 아는 거다. |
| [db_hagen](../04_Dialogue_Database/db_hagen.md) | `db_hagen_rests` | 하던 일이 안 끝나서 못 앉은 거다. 이제 앉았다. 됐다. |
| [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | `bargain_for_torvan` | …대답 안 했다. 대답 안 한 거다. |
| [lg_after](../04_Dialogue_Database/lg_after.md) | `lg_vera_stayed` | 줄 잡고 있던 사람. 베라다. 잊지 마라. |
| [lg_bask](../04_Dialogue_Database/lg_bask.md) | `lg_bask_turned` | 명을 어기는 데 스무 밤이 걸렸군. 난 더 걸렸다. |
| [lg_well](../04_Dialogue_Database/lg_well.md) | 조건 없음(항상) | 저건 전장에서 치는 거다. 생존자 있음. 내려간다. |
| [lm_salome](../04_Dialogue_Database/lm_salome.md) | `lm_share` | 셈은 맞겠지. 관문 닫던 날도 맞았다. |
| [nh_harun](../04_Dialogue_Database/nh_harun.md) | `nh_harun_kept` | 값은 받았다. 은화에서 탄내가 난다. 씻어도 날 거다. |
| [sd_wake](../04_Dialogue_Database/sd_wake.md) | 조건 없음(항상) | 내 장갑에 나뭇조각이 박혀 있다. 떡갈나무. 문짝이야. |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `banter_hat_off` | `leonic_defied_father` | 토르방 하르크: 모자 벗은 거. 잘했다.<br>레오닉 바르탄: …예의상 감사합니다.<br>토르방 하르크: 예의상 말고.<br>레오닉 바르탄: …감사합니다. |
| `banter_did_you_ask` | `act2_started` | 토르방 하르크: 그 안에 있는 사람들. 물어봤나. 가고 싶은지.<br>이렌 콜: 당신 딸은 물어봤나요?<br>토르방 하르크: …아니.<br>이렌 콜: 저도요. |
| `banter_mister` | `torvan_daughter_woken` | 토르방 하르크: 그 애가 날 아저씨라고 부른다.<br>티스 마르로우: 아저씨 맞잖아요.<br>토르방 하르크: …그렇지.<br>티스 마르로우: 나중에 바꿔 부르면, 그때 울어요. 지금 말고. |
| `banter_still_reaching` | `torvan_daughter_left` | 브루나 오스케: 그 애 손이요. 안 차가웠어요.<br>토르방 하르크: 만져 봤나.<br>브루나 오스케: 사제잖아요. 차가운 손은 제가 제일 잘 알아요. 그건 아니었어요.<br>토르방 하르크: …고맙다. |
| `banter_seen_you` | 항상 | 토르방 하르크: 뭐.<br>사이라 벨: …아니야. 아는 얼굴이랑 닮아서.<br>토르방 하르크: 수염 때문에 다들 그래. |
| `banter_angry_voice` | 항상 | 티스 마르로우: '뭐.'<br>토르방 하르크: …<br>티스 마르로우: 아저씨 목소리, 우리 아빠랑 비슷해요. 화난 척하는 거.<br>토르방 하르크: 화난 척 아니다.<br>티스 마르로우: 그것도 똑같아. |
| `banter_law_of_dusk` | 항상 | 토르방 하르크: 법칙이면 뭐가 달라지나.<br>이세른 몰라스: 이름을 붙일 수 있어요. 이름을 붙이면 덜 무섭죠.<br>토르방 하르크: 그럼 저건 뭐라고 부르지.<br>이세른 몰라스: …아직이요. |
| `banter_two_straps` | 항상 | 레오닉 바르탄: 끈은 왜 두 번 확인하십니까.<br>토르방 하르크: 한 번은 갑옷이고.<br>레오닉 바르탄: 두 번째는요?<br>토르방 하르크: 손이 떨리나 보는 거다. |
| `banter_stew` | 항상 | 토르방 하르크: 스튜 말이다.<br>브루나 오스케: 짜죠.<br>토르방 하르크: …말하지 마라.<br>브루나 오스케: 장례 사제가 비밀 하나는 잘 지켜요. |
| `banter_snoring` | 항상 | 이세른 몰라스: 어젯밤에 백열두 번 골았어요.<br>토르방 하르크: 안 골았다.<br>이세른 몰라스: 백십삼 번째는 화를 내면서 골더군요. |
| `banter_bell_counts` | `act2_started` | 브루나 오스케: 종이 또 치네.<br>토르방 하르크: 몇 번째지.<br>브루나 오스케: 세지 마요. 종은 세라고 치는 게 아니에요.<br>토르방 하르크: 그럼?<br>브루나 오스케: 오늘은 여기까지. 그 말이에요. |
| `banter_old_road` | 항상 | 토르방 하르크: 이 길, 행군으로 걸어 봤다.<br>레오닉 바르탄: 그때는 어떤 길이었습니까?<br>토르방 하르크: 길었다.<br>레오닉 바르탄: 지금은요?<br>토르방 하르크: 말동무가 있군. |
| `banter_calledan_shadow` | `act3_started` · 맵 왕도 칼레단, 해시계탑 | 이세른 몰라스: 15년 전에 이 성문의 그림자를 쟀어요.<br>토르방 하르크: 몇이었나.<br>이세른 몰라스: 지금하고 같아요. 그게 문제죠. |
| `banter_watch` | 항상 | 토르방 하르크: 잠은 자나.<br>사이라 벨: 원래 잠이 없어.<br>토르방 하르크: 보초 선 놈들이 다 그렇게 말했지. 셋째 날에 쓰러졌고.<br>사이라 벨: …그럼 둘째 날에 깨울게. |
| `banter_customers` | 항상 | 토르방 하르크: 그 사람들을 손님이라고 부르지 마라.<br>오르소 케인: 그럼 뭐라고 불러. 이름을 모르는데.<br>토르방 하르크: 그럼 물어봐.<br>오르소 케인: …대답을 못 하잖아.<br>토르방 하르크: 그래도. |
| `banter_den_wolves` | `den_wolves_spared` | 티스 마르로우: 굴 지나올 때 숨 참았죠.<br>토르방 하르크: 새끼가 자고 있었다.<br>티스 마르로우: 늑대는 코로 깨요. 숨이 아니라.<br>토르방 하르크: …다음엔 씻고 가지. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| 마지막 전투의 약속 발동(상대 vesperon) | 뒤에 서라. 이번엔 안 닫는다. | `data/content/vows.json:5` |

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `torvan_walked` | 깃발 `torvan_walked_out` | 토르방은 [b]셋째[/b]를 부르지 않았습니다. 지금은 남쪽 어느 마을의 문 옆에 솥을 걸고 삽니다. 그 문은 늘 열려 있고, 스튜는 늘 짭니다. |
| `torvan_1` | (깃발 `torvan_left` 그리고 깃발 `world_sun_set`) | 토르방은 바르탄 피난민들과 함께 남쪽으로 갔습니다. 그해 겨울, 한 소녀가 그 남쪽 마을에 찾아왔습니다. [slow]수염 없는 남자를 찾는다고 했습니다.[/slow] |
| `torvan_2` | 깃발 `torvan_left` | 토르방은 바르탄 피난민들과 함께 남쪽으로 갔습니다. 저녁이 남쪽까지 오는 데는 몇 해가 걸렸습니다. 그동안 토르방은 [slow]끝까지 사람들 앞에서 걸었습니다.[/slow] |
| `torvan_3` | (깃발 `torvan_held_gate` 그리고 깃발 `act3_rite_rewritten`) | 관문에서는 아무런 혼란도 없었습니다. 그날의 저녁은 다정했습니다. 토르방은 문 앞에서 리네와 그 저녁을 보냈고, [slow]살아서 늙었습니다.[/slow] |
| `torvan_4` | (깃발 `torvan_held_gate` 그리고 깃발 `world_sun_set`) | 토르방은 열린 관문을 지키다가 쓰러졌습니다. 그날 밤 그 문으로 나온 사람이 [b]사백 명[/b]입니다. 리네는 자라서 문 옆에 그의 이름을 새겼습니다. 그 아래에는 나무 말이 놓여 있습니다. [slow]다리는 네 개입니다.[/slow] |
| `torvan_5` | (깃발 `torvan_held_gate` 그리고 깃발 `world_endless`) | 토르방은 관문을 열어 놓고 기다렸습니다. 그런데 해는 지지 않았습니다. 문을 붙들고 선 그를 저녁이 그대로 붙잡았습니다. 그 문은 [slow]지금도 열려 있습니다.[/slow] |
| `torvan_6` | (깃발 `torvan_stayed_with_rine` 그리고 깃발 `torvan_daughter_left` 그리고 깃발 `act3_gnomon_shattered`) | 리네는 15년을 한꺼번에 받고도 살아남았습니다. 스무 살이 되어서요. 토르방은 처음 보는 어른이 된 딸 앞에 다리가 네 개인 나무 말을 내밀었습니다. 리네가 웃었습니다. 리네: 「늦었네, 아빠.」 |
| `torvan_7` | (깃발 `torvan_stayed_with_rine` 그리고 깃발 `world_sun_set`) | 해가 졌고, 리네는 자랐습니다. 토르방은 딸이 크는 것을 지켜보며 늙어 갔습니다. 그 나무 말은 나중에 리네가 자기 딸에게 물려주었습니다. |
| `torvan_8` | 깃발 `world_endless` | 토르방은 경계 안으로 걸어 들어갔습니다. 그리고 멈춰 있는 리네 곁에 앉아 같이 멈췄습니다. [fade]행복해 보였습니다.[/fade] |
| `torvan_9` | 항상(앞의 것이 모두 안 맞을 때) | 토르방은 문지기로 관문 마을에 남았습니다. 그가 지키는 문은 늘 열려 있습니다. |
| `love_torvan_sun` | 깃발 `world_sun_set` | 관문 옆 집에는 그릇이 셋 걸려 있습니다. 당신이 늦게 오는 날이면 하나에 뚜껑이 덮여 있습니다. 토르방은 이제 문이 아니라 [slow]당신 쪽을 보고 잠듭니다.[/slow] |
| `love_torvan_endless` | 깃발 `world_endless` | 해는 지지 않습니다. 토르방은 매일 저녁 방패를 세워 당신의 얼굴에 그늘을 만들어 줍니다. [slow]저녁은 늘 있으니, 매일이라고 해도 됩니다.[/slow] |

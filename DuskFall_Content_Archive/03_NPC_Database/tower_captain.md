# 두목 하르트 벤 (tower_captain)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 산적 두목 |
| 영어 이름 | Captain Hart Venn |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `tower_bandits` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 적 |
| 전투 능력 | [산적 두목](../08_Combat_and_Character_Database/monsters.md#bandit_captain) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_tower_captain`](../10_World_State_and_Flags/flags_def.md#dead_tower_captain)이(가) 켜진다. |
| 관련 퀘스트 | [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md)(퀘스트 단계 tower_dismissed, 퀘스트 단계 tower_paid, 퀘스트 단계 tower_ran) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **회색귀 고블린** (밀려난 자들) · 먹고 살 땅. 언젠가 옛 굴로 돌아가기 · 두목 그루샥(기존 goblin_boss 재해석), 늙은 이야기꾼 니브 · 1막 감시탑에서 통행세·식량으로 화해 → 잿개울 움푹 땅 무리 설득(`goblins_resettled`) · 감시탑·움푹 땅에서 몰살(`goblins_slain`), 바르탄에 노역으로 팔면(`goblins_sold`) · `docs/story/00_overview.md:205`
- · 3 · 1막 초 · 고블린들은 굶주린 피난민이다 — 그들 땅이 저녁에 삼켜졌다 · 고블린 두목·포로 고블린·흔적(옛 굴의 지도) · [1-05], [1-S02] · `docs/story/00_overview.md:144`
- 잿개울 산적 = 순수 지역 이야기(황혼과 무관 — 북쪽 탑 두목은 그냥 무서운 사람). 티스가 숨어 있다. 짐승들(ashbrook_beasts) = 경계에서 밀려난 짐승 — 숲(grove)에 황혼에 물든 늑대 한 마리가 섞여 있다(작은 떡밥). `docs/story/00_overview.md:210`
- 등장: 산적 두목 칼린 녹스(bandit_captain, hostile, 세력 `bandits`) — 기존 배치에 이름만 `docs/story/01_act1.md:289`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 무너진 감시탑 | 82,21 | `tower_captain` | 적 | 항상 | [tower_captain](../04_Dialogue_Database/tower_captain.md) | `data/maps/ashbrook_vale.json:731` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_tower_captain`](../10_World_State_and_Flags/flags_def.md#dead_tower_captain) | 이름의 책 `tower_captain` — 이름의 책에 적힘 |
| [`spared_tower_captain`](../10_World_State_and_Flags/flags_stuv.md#spared_tower_captain) | 이름의 책 `tower_captain` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [tower_captain/stand_down](../04_Dialogue_Database/tower_captain.md#node-stand_down) | 평화: 두목 하르트 벤이(가) 중립이 됨 |
| [tower_captain/paid](../04_Dialogue_Database/tower_captain.md#node-paid) | 평화: 두목 하르트 벤이(가) 중립이 됨 |
| [tower_captain/leave_cold](../04_Dialogue_Database/tower_captain.md#node-leave_cold) | 평화: 두목 하르트 벤이(가) 중립이 됨 |
| [tower_captain/fight](../04_Dialogue_Database/tower_captain.md#node-fight) | **전투 시작/적대**: 두목 하르트 벤와 그 세력 |

## 상황별 대사 전문

### 대화 tower_captain

전체 분기: [tower_captain](../04_Dialogue_Database/tower_captain.md) · 기획 메모: 잿개울 고원 탑의 산적 두목 하르트 벤. 옛 국경 수비대 하사. 말로 끝내면 싸움에서 나올 검을 제 손으로 준다(두 번 주지 않는다).

- 언제: 잿개울 골짜기의 산적 두목에게 말 걸기(칸 82,21) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tower_captain.md#node-greet) | `bluffed` 2번; `why` 4번; `no_rule` 1번; `money` 3번; `song` 2번 | 탑 그늘에 사내 하나가 앉아 칼날을 갈고 있습니다. 당신들을 보고도 일어서지는 않습니다. 「[wary]다리에서 막혔어야 할 놈들이군. 우리 새끼들이 졸았거나, 너희 주둥이가 좋거나.[/wary]」 | `bluffed`, `fight`, `leave_cold`, `song`, `why` |
| [bluffed](../04_Dialogue_Database/tower_captain.md#node-bluffed) | `greet` 1번 | 「[grin]내가?[/grin]」 칼을 갈던 사내가 웃음을 터뜨립니다. 「[grin]그 말에 비켜섰다고. 석 달을 가르쳤는데, 염병. …배짱은 마음에 든다. 앉아. 칼은 손 닿는 데 둬. 나도 그럴 거니까.[/grin]」 | `greet`, `why` |
| [why](../04_Dialogue_Database/tower_captain.md#node-why) | `greet` 3번; `bluffed` 1번 | 「여기가 내 초소였다. 스무 해. 저 석상 보이나? 머리는 내가 떼었어. 해가 멈춘 이듬해에 봉급이 끊기고, 그다음 해엔 명령이 끊겼다. 해산하란 말도 없었어. 그 새끼들은 그냥, [shake]우릴 잊어 먹은 거야.[/shake]」 | `greet`, `money`, `no_rule`, `stand_down` |
| [no_rule](../04_Dialogue_Database/tower_captain.md#node-no_rule) | `why` 2번 실패 | 「그런 규정 없어. 규정집은 내가 다 외웠다.」 그는 다시 칼을 갈기 시작합니다. 그래도 화가 난 것 같지는 않습니다. 「[smile]…그래도 지어 준 놈은 네가 처음이군.[/smile]」 | `greet` |
| [money](../04_Dialogue_Database/tower_captain.md#node-money) | `why` 3번 | 「밀린 봉급. 여섯 사람분. 셋은 뒈졌으니까 그 집에 보내야지. …계산은 정확해. 이자는 안 붙였어.」 | `fight`, `greet`, `paid`, `stand_down` |
| [song](../04_Dialogue_Database/tower_captain.md#node-song) | `greet` 2번 | 칼 가는 소리가 뚝 멎습니다. 그가 쉰 목소리로 둘째 줄을 이어 부르고, 탑 위의 부하가 셋째 줄을 받습니다. 음은 하나도 맞지 않습니다. 「[sad][wave]…저녁이 오면 문을 닫고. 종이 울리면.[/wave][/sad]」 노래는 거기서 끊깁니다. 아직 [b]끝줄[/b]이 남았는데, 아무래도 당신이 부르기를 기다리는 것 같습니다. | `greet`, `stand_down` |
| [stand_down](../04_Dialogue_Database/tower_captain.md#node-stand_down) | `why` 1번; `why` 2번 성공; `money` 2번 성공; `song` 1번 | 그가 일어서서 옷깃을 여밉니다. 단추가 두 개 떨어지고 없습니다. 「[stern]일곱째 초소, [drop]해산.[/drop][/stern]」 그런데 누구도 움직이지 않습니다. 「[sad]…해산이라니까, 이 새끼들아. [tremble]집에 가라고.[/tremble][/sad]」 갈라진 목소리로 그렇게 말하고, 그는 검을 칼집째 당신에게 내밉니다. 「관물이다. 반납할 데가 없으니 네가 받아.」 | 끝 |
| [paid](../04_Dialogue_Database/tower_captain.md#node-paid) | `money` 1번 | 그는 돈을 세지도 않고 자루 하나에 쓸어 넣어 묶습니다. 「여섯 집에 열 닢씩. 됐군. …탑은 비울 테니 석상이나 잘 봐 줘. 머리는 [b]우물[/b]에 있다.」 | 끝 |
| [leave_cold](../04_Dialogue_Database/tower_captain.md#node-leave_cold) | `greet` 4번 성공; `greet` 6번 | 그가 부하들을 돌아봅니다. 하나는 많아야 열아홉쯤 되어 보입니다. 「[tired]…셈은 됐다. 너희가 이겼어. 이 새끼들 등은 찌르지 마라. [slow]아직 수염도 안 난 놈이야.[/slow][/tired]」 그들은 북쪽 비탈로 내려갑니다. 맨 뒤에 가던 그가 숫돌을 풀숲에 던져 버립니다. | 끝 |
| [fight](../04_Dialogue_Database/tower_captain.md#node-fight) | `greet` 4번 실패; `greet` 5번; `money` 2번 실패 | 「[stern]그래. 말은 다 했다.[/stern]」 그가 숫돌을 내려놓습니다. 이상할 만큼 조심스러운 손길입니다. 「스무 해 지킨 자리야, 시발. 내주고 싶으면 진작 내줬지. …[shout]다들 일어나! 근무다![/shout]」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 망루에서 우리를 먼저 보았다. 내려오지 않았어도 됐다.

`data/content/name_lines.json:59`

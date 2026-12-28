# 사이라 벨 (sayra)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 사이라 벨, 재망토 부관 사이라 |
| 영어 이름 | Sayra Bell |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | `ashcloak`, `top_sayra` — 공동체 잿빛 망토 |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [언덕길](../02_World_and_Maps/ember_road.md), [해시계탑](../02_World_and_Maps/gnomon.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 처음 태도 | 적, 파티 합류 가능 |
| 전투 능력 | [재망토 부관 사이라](../08_Combat_and_Character_Database/monsters.md#sayra_bell), [사이라 벨](../08_Combat_and_Character_Database/monsters.md#sayra_foe) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_sayra`](../10_World_State_and_Flags/flags_def.md#dead_sayra)이(가) 켜진다. |
| 관련 퀘스트 | [놓은 손](../05_Quest_Database/cq_sayra.md)(퀘스트 단계 cloak (완료), 퀘스트 단계 end_oath_endless (완료), 퀘스트 단계 end_oath_set (완료), 퀘스트 단계 face, 퀘스트 단계 forgiven, 퀘스트 단계 fought (완료), 퀘스트 단계 joined, 퀘스트 단계 kept_rine, 퀘스트 단계 let_go, 퀘스트 단계 lowered (완료), 퀘스트 단계 oath, 퀘스트 단계 origin, 퀘스트 단계 secret, 퀘스트 단계 told_me, 퀘스트 단계 told_torvan, 퀘스트 단계 will_tell, 퀘스트 시작); [재 망토](../05_Quest_Database/mq_ashcloak.md)(퀘스트 단계 ambush, 퀘스트 단계 fled, 퀘스트 단계 slain, 퀘스트 단계 truce, 퀘스트 시작); [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 name) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 좋아하고 싫어하는 것 | 자유 +1, 정직 +1, 희생 +1, 질서 -1, 욕심 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 낙인자를 쏘는 무리의 부관인데, 자기 손등에도 반쪽 해가 있다. `docs/story/companions.md:527`
- 원하는 것:** 단장 마로크에게 버림받지 않기, 그리고 쏘아야 할 때 쏠 수 있는 사람이기. **필요한 것:** 15년 전 놓은 손을 말하고, 이번엔 활 대신 손을 잡기. `docs/story/companions.md:528`
- 버릇:** 왼손 장갑을 자꾸 고쳐 낀다. 말이 막히면 활을 닦는다. 보초를 자청한다("원래 잠이 없어"). 말이 짧고 반말. `docs/story/companions.md:529`
- 끝나지 못한 것:** 일곱째 관문이 닫히던 저녁. 열네 살 사이라는 다섯 살 리네(토르방의 딸 — 옆집 아이)의 손을 잡고 뛰다가, 한 사람 겨우 빠질 틈 앞에서 손을 놓았다. 그녀는 밖으로, 리네는 안에 남았다. 문을 닫던 경비병이 토르방이다(그때 그는 수염이 없었다). 부랑아로 떠돌던 그녀를 마로크가 거둬 재망토로 키웠다. `docs/story/companions.md:530`
- 표식:** 부스러기 낙인(게임 시작 밤, 언덕길 근처). [1-12]에서 재망토가 망설이던 이유(`ashcloak_reluctant`)의 한 갈래가 그녀다 — 주인공의 손등을 보고 자기 손이 화끈거렸다. `docs/story/companions.md:531`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp.json:316` |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp_amber.json:321` |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp_ash.json:315` |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp_cave.json:307` |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp_city.json:282` |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp_crag.json:335` |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp_march.json:335` |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp_marsh.json:310` |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md) | — | 36,20 | `sayra` | 동료 | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `data/maps/camp_snow.json:316` |
| [언덕길](../02_World_and_Maps/ember_road.md) | 바위 협로 | 40,29 | `sayra` | 적 | 항상 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) | `data/maps/ember_road.json:571` |
| [해시계탑](../02_World_and_Maps/gnomon.md) | (이름 없는 구역 `gnomon_top`) > 꼭대기 — 해시계 바늘 끝 | 185,43 | `sayra_foe` | 적 | `sayra_fought_last` | — | `data/maps/gnomon.json:1257` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`, `res://assets/actors/monsters/raider_archer.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_sayra/join](../04_Dialogue_Database/recruit_sayra.md#node-join) | 동료 영입: 사이라 벨 |
| [ashcloak_ambush/truce](../04_Dialogue_Database/ashcloak_ambush.md#node-truce) | 평화: 사이라 벨이(가) 중립이 됨 |
| [ashcloak_ambush/withdraw](../04_Dialogue_Database/ashcloak_ambush.md#node-withdraw) | 평화: 사이라 벨이(가) 중립이 됨 |
| [ashcloak_ambush/fight](../04_Dialogue_Database/ashcloak_ambush.md#node-fight) | **전투 시작/적대**: 사이라 벨와 그 세력 |
| [clash_sayra_bruna/goes](../04_Dialogue_Database/clash_sayra_bruna.md#node-goes) | 파티 이탈: 사이라 벨 |
| [sayra_last/fight](../04_Dialogue_Database/sayra_last.md#node-fight) | 파티 이탈: 사이라 벨 |
| [sayra_last/fight](../04_Dialogue_Database/sayra_last.md#node-fight) | **전투 시작/적대**: 세력 `top_sayra` |

## 상황별 대사 전문

### 대화 recruit_sayra

전체 분기: [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) · 기획 메모: [1-19] 선 루트 전용 영입 — 헌납을 막은 밤(act1_refugees_saved) + 재망토와 휴전(ashcloak_truce)이면 사이라가 캠프에 찾아옴(엔진: 플래그 스폰). 첫날은 거절하고 열 걸음 밖에서 하룻밤 지켜본다(wait_sayra — 긴 휴식에 지워짐). 이튿날 합류.

- 언제: 숲속 캠프의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 언제: 밀밭 가 캠프의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 언제: 재 들판 캠프의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 언제: 바위 밑 캠프의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 언제: 성문 밖 여인숙 마당의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 언제: 옛 단 위의 캠프의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 언제: 무너진 담 밑 캠프의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 언제: 갈대섬 캠프의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 언제: 눈막이 캠프의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `wait_sayra`이면 → `watching`
- 말머리: `sayra_asked`이면 → `morning`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_sayra.md#node-greet) | `why` 2번 | 모닥불 가장자리에 재로 물들인 망토를 두른 궁수가 서 있습니다. 활은 등에 메고 있습니다. 「[wary]헌납 막았다며. 바르탄 영주한테서 일흔 명을. …우린 그런 거 안 해. 막는 쪽이 아니라, 쏘는 쪽이라.[/wary]」<br>— 자동 판정 `sayra_glove`: 사이라가 왼손 장갑을 자꾸 고쳐 낍니다. 당신은 언덕길에서도 똑같은 모습을 봤습니다. | `hint`, `leave`, `mark`, `why` |
| [why](../04_Dialogue_Database/recruit_sayra.md#node-why) | `greet` 1번 | 「[wary]단장님 편지. 전하러. [fade]그리고…[/fade][/wary]」 말은 거기서 끊기고, 사이라의 손이 장갑으로 갑니다. | `greet`, `mark` |
| [hint](../04_Dialogue_Database/recruit_sayra.md#node-hint) | `greet` 3번 | 「너희가 말을 잘해서. …아니, 거짓말. [slow]손이 말을 안 들었어.[/slow] 이유는 있고.」 | `mark` |
| [mark](../04_Dialogue_Database/recruit_sayra.md#node-mark) | `greet` 2번; `why` 1번; `hint` 1번 | 사이라가 장갑을 벗어 손등을 보여 줍니다. 당신의 것과 닮은 [gold]잿빛 반원[/gold]이 있습니다. 「[sad]너희랑 같은 밤에 생겼어. 언덕길에서 너희 손등 보는데 내 손이 화끈거리더라. 재망토는 낙인자를 쏴. 예외 없어. 단장님이 알면… 못 쏘실 거야. 나는. 그럼 단장님이 무너져. [tremble]시발, 차라리 쏘시면 좋겠는데.[/tremble][/sad]」 | `refuse`, `tell_first` |
| [tell_first](../04_Dialogue_Database/recruit_sayra.md#node-tell_first) | `mark` 2번 | 「…언젠가는. 지금은 말고. 일단 데려가 줘. 너희는 막은 사람들이잖아. 낙인자 중에 안 쏴도 되는 사람이 있는지… 가까이서 볼래. 열 걸음 안에서.」 | `refuse` |
| [refuse](../04_Dialogue_Database/recruit_sayra.md#node-refuse) | `mark` 1번; `tell_first` 1번 | 「싫어.」 대답이 화살보다 빠릅니다. 사이라는 장갑을 도로 끼고, 손가락 사이를 하나씩 눌러 맞춥니다. 「편지 전하러 온 거야. 편지 전했고. [slow]…오늘 밤은 저기 있을게. 불에서 열 걸음.[/slow] 너희 자는 거 볼 거야. 번지는지, 안 번지는지. 번지면 쏘고.」 | `if_not`, `settle` |
| [if_not](../04_Dialogue_Database/recruit_sayra.md#node-if_not) | `refuse` 1번 | 사이라가 입을 열었다가 그냥 닫습니다. 그런 경우는 생각해 본 적이 없는 얼굴입니다. 「[fade]…그건, 내일.[/fade]」 | 끝 |
| [settle](../04_Dialogue_Database/recruit_sayra.md#node-settle) | `refuse` 2번 | 사이라는 정말로 불에서 열 걸음을 셉니다. 그리고 거기 앉아, 활을 무릎에 올려놓습니다. 시위는 걸지 않았습니다. | 끝 |
| [watching](../04_Dialogue_Database/recruit_sayra.md#node-watching) | 시작 | 사이라는 열 걸음 밖에서 꼼짝도 않고 앉아 있습니다. 「[wary]자. 깨어 있으면 못 보잖아.[/wary]」 | 끝 |
| [morning](../04_Dialogue_Database/recruit_sayra.md#node-morning) | 시작 | 사이라는 불에서 세 걸음 떨어진 데 앉아 있습니다. 밤사이 일곱 걸음을 옮겨 왔습니다. 눈 밑이 거뭇합니다. 「[tired]안 번졌어. 밤새 봤는데. 너도, [slow]…나도.[/slow] 한 명은 잠꼬대로 빵을 찾더라. 그런 걸 쏘라고 배웠어, 내가.[/tired]」 | `doubt`, `join`, `leave`, `tell_after` |
| [doubt](../04_Dialogue_Database/recruit_sayra.md#node-doubt) | `morning` 2번; `tell_after` 2번 | 「손은 봤어. 안 번져.」 사이라가 당신을 봅니다. 활을 겨눌 때의 눈입니다. 「근데 너희가 한 일도 들었거든. 낙인 때문이 아니라 그냥 그런 놈들이면, 그건 내가 뭘 봐야 알아?」 | `join`, `leave` |
| [tell_after](../04_Dialogue_Database/recruit_sayra.md#node-tell_after) | `morning` 3번 | 「[sad]…못 해. 아직은.[/sad]」 사이라가 장갑 낀 손을 겨드랑이에 끼웁니다. 「한 명으로는 안 믿으셔. 하룻밤으로도. 더 오래 보고, 그다음에. [slow]그때까지는 가까이 있어야 돼.[/slow]」 | `doubt`, `join`, `leave` |
| [join](../04_Dialogue_Database/recruit_sayra.md#node-join) | `morning` 1번; `doubt` 1번; `tell_after` 1번 | 「좋아. 활은 내가 들게. 뭐가 됐든… 쏠 때 쏘는 사람 하나는 있어야 하니까.」 사이라가 일어나 불가로 옵니다. 세 걸음, 두 걸음. 그러고는 불을 쬐는 법을 잊은 사람처럼 손을 어정쩡하게 내밉니다. | 끝 |
| [leave](../04_Dialogue_Database/recruit_sayra.md#node-leave) | `greet` 4번; `morning` 4번; `doubt` 2번; `tell_after` 3번 | 「[sad]…그래. 맞는 말이네.[/sad]」 사이라가 장갑을 고쳐 끼고 어둠 속으로 물러납니다. | 끝 |

### 대화 ashcloak_ambush

전체 분기: [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) · 기획 메모: [1-12] 언덕길 매복. 재망토 부관 사이라 벨. 베스페론의 이름이 처음 나옴(knows_vesperon_name). B1-3: 휴전·물러남·전투.

- 언제: 언덕길의 재망토 부관 사이라에게 말 걸기(칸 40,29) — 조건 없음(항상)
- 언제: 구역 진입: 언덕길 구역 「바위 협로」(`ambush`) · 필요한 인물 `sayra` — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`ashcloak_truce` 또는 `ashcloak_fled`)이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ashcloak_ambush.md#node-greet) | 시작 | 「[stern]거기 서. 소매 걷어. 손등.[/stern]」 바위 위에서 활시위 당기는 소리가 들립니다. 당신의 손등을 본 궁수가 짧게 숨을 내쉽니다. 「[tired]…역시. 반쪽 해네. 미안한데, 너희는 여기까지야.[/tired]」<br>— 자동 판정 `ashcloak_reluctant`: 시위는 팽팽한데 목소리는 몹시 지쳐 있습니다. 미안하다고 할 때마다 활끝이 조금씩 처지는 것도 보입니다.<br>— 자동 판정 `ashcloak_heraldry`: 당신은 재로 물들인 저 망토를 알아봅니다. 사라진 왕국 에셀모어의 기사들이 입는 상복입니다. | `fight`, `heraldry`, `mera`, `torvan`, `why`, `withdraw` |
| [heraldry](../04_Dialogue_Database/ashcloak_ambush.md#node-heraldry) | `greet` 3번 | 「[tired]응. 상복이야. 15년째 장례 중이거든. 끝나질 않아서… 아직 못 벗었어.[/tired]」 | `why` |
| [torvan](../04_Dialogue_Database/ashcloak_ambush.md#node-torvan) | `greet` 4번 | 토르방이 당신 앞으로 나섭니다. 토르방: 「[stern]일곱째 관문. 그날 명령 들고 온 놈들. [b]그 망토였다.[/b][/stern]」 겨누고 있던 사이라의 활끝이 흔들립니다. 「[surprise]…관문 경비병? 살아 있었어? 그럼 너는 알겠네. 우리가 왜 이러는지.[/surprise]」 | `why` |
| [why](../04_Dialogue_Database/ashcloak_ambush.md#node-why) | `greet` 2번; `heraldry` 1번; `torvan` 1번; `mera` 2번 | 「[stern]몰라? 그게 제일 위험해. 15년 전에도 그랬어. 일곱이 그걸 지녔는데 뭔지는 하나도 몰랐고, 그날 해가 멈췄어. [gold]베스페론[/gold] 왕이 고른 일곱이었어. 그 왕이 지금 또 고르고 있어. …[drop]너희를.[/drop][/stern]」 | `decide`, `vesperon` |
| [vesperon](../04_Dialogue_Database/ashcloak_ambush.md#node-vesperon) | `why` 1번 | 「[angry]미친 왕. 에셀모어의 마지막 왕. 해를 지평선에 못 박은 놈.[/angry]」 당신의 얼굴을 살피던 사이라가 활을 조금 내립니다. 「[surprise]…진짜 처음 듣는 얼굴이네. 하, 젠장.[/surprise]」 | `decide`, `isern` |
| [isern](../04_Dialogue_Database/ashcloak_ambush.md#node-isern) | `vesperon` 1번 | 이세른이 허리를 굽혀 펜을 줍는데, 그 손이 떨리고 있습니다. 이세른: 「괜찮아요. 정확히는 손이 미끄러졌을 뿐이고, 저 사람의 이야기와는 아무 관계도 없는 일이에요. …계속하세요.」 | `decide` |
| [decide](../04_Dialogue_Database/ashcloak_ambush.md#node-decide) | `why` 2번; `vesperon` 2번; `isern` 1번; `mera` 1번 실패 | 「[stern]할 말 있으면 지금 해. 없으면… 빨리 끝낼게.[/stern]」 | `fight`, `truce`, `withdraw` |
| [truce](../04_Dialogue_Database/ashcloak_ambush.md#node-truce) | `decide` 1번 성공; `decide` 2번 성공; `decide` 3번 성공; `decide` 6번; `mera` 1번 성공 | 사이라가 제일 먼저 시위를 풉니다. 「[tired]…내려. 다들 내려.[/tired]」 그 말에 바위 위 여기저기서 참았던 숨을 내쉽니다. 「[stern]오늘은 안 쏴. 근데 그게 번지는 거 보이면, 다음엔 말 안 걸어. 단장님한테 너희 얘기 해 둘게. 마로크 엘스. 경계 안에서 만나게 될 거야. 아마.[/stern]」 | 끝 |
| [withdraw](../04_Dialogue_Database/ashcloak_ambush.md#node-withdraw) | `greet` 5번 성공; `decide` 4번 성공 | 기사 하나가 먼저 활을 내립니다. 사이라가 그쪽을 노려보지만 말리지는 않습니다. 「[stern]…내려. 다 내려. 착각하지 마. 너희가 센 게 아니라 우리가 지친 거야. 그 손, [gold]베스페론[/gold]이 고른 손이야. 안 끝났어.[/stern]」 | 끝 |
| [fight](../04_Dialogue_Database/ashcloak_ambush.md#node-fight) | `greet` 5번 실패; `greet` 6번; `decide` 1번 실패; `decide` 2번 실패; `decide` 3번 실패; `decide` 4번 실패 | 시위가 끝까지 당겨집니다. 사이라의 손이 내내 떨리고 있었는데, 이제 떨리지 않습니다. 「[angry]빌어먹을. …베스페론한테 넘기느니 여기서 끝내. 셋 세면 쏜다. [drop]하나.[/drop][/angry]」 | 끝 |
| [settled](../04_Dialogue_Database/ashcloak_ambush.md#node-settled) | 시작 | 「[stern]얘기 끝났잖아. 가. 활 다시 올라가기 전에.[/stern]」 | 끝 |
| [mera](../04_Dialogue_Database/ashcloak_ambush.md#node-mera) | `greet` 1번 | 활시위가 천천히 풀립니다. 바위 위에서 누군가 웃음을 참는 소리도 들립니다. 「…그 아주머니는 아무한테나 물을 줘.」 사이라가 숨을 길게 내쉽니다. 「아니, 아무한테나는 아니지. 사람은 볼 줄 아니까. …말해 봐. 짧게.」 | `decide`, `truce`, `why` |

### 대화 bond_sayra_1

전체 분기: [bond_sayra_1](../04_Dialogue_Database/bond_sayra_1.md) · 기획 메모: 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다.

- 언제: 긴 휴식 · 필요한 인물 `sayra` · 우선순위 8 — [favor: sayra_15] 그리고 꺼짐(`bond_sayra_1`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 60 — [favor: sayra_15] 그리고 꺼짐(`bond_sayra_1`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_sayra_1.md#node-greet) | 시작 | 보초를 서던 사이라가 바위 옆자리를 턱으로 가리킵니다. 「앉든가. …여기서 보면, 네 모포가 제일 잘 보여.」 잠깐 말이 끊깁니다. 「지키기 좋다고. 그 얘기야.」 | `ask`, `off`, `pal`, `spark` |
| [ask](../04_Dialogue_Database/bond_sayra_1.md#node-ask) | `greet` 1번 | 「아니. 가끔.」 사이라가 장갑을 고쳐 낍니다. 「너 잘 때 손을 펴고 자더라. 난 주먹 쥐고 자는데. …부러워서 본 거야. [whisper]처음엔.[/whisper]」 | `off`, `pal`, `spark` |
| [spark](../04_Dialogue_Database/bond_sayra_1.md#node-spark) | `greet` 2번; `ask` 1번 | 사이라가 화살을 한 대 떨어뜨립니다. 줍지 않습니다. 「…가까우면, 조준이 안 돼.」 그러면서도 비켜나지는 않습니다. 어깨가 닿은 채로, 두 사람은 아무것도 없는 언덕을 아주 열심히 봅니다. | 끝 |
| [pal](../04_Dialogue_Database/bond_sayra_1.md#node-pal) | `greet` 3번; `ask` 2번 | 「…내가 자는 걸?」 사이라가 그 생각을 이리저리 굴려 봅니다. 「[smile]이상하네. 근데 싫진… 않아.[/smile]」 | 끝 |
| [off](../04_Dialogue_Database/bond_sayra_1.md#node-off) | `greet` 4번; `ask` 3번 | 「알았어.」 사이라가 바로 돌아앉습니다. 그날부터 그의 바위는 다른 쪽을 향합니다. 변명은 하지 않습니다. | 끝 |

### 대화 bond_sayra_2

전체 분기: [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) · 기획 메모: 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다.

- 언제: 긴 휴식 · 필요한 인물 `sayra` · 우선순위 8 — [favor: sayra_30] 그리고 `bond_sayra_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_sayra_2`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 60 — [favor: sayra_30] 그리고 `bond_sayra_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_sayra_2`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `spark_sayra`이면 → `heart`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_sayra_2.md#node-greet) | 시작 | 사이라가 활을 당신에게 내밉니다. 「잡아 봐. 남한테 준 적 없어. 단장님한테도.」 시위에 손때가 까맣게 배어 있습니다. | `heart`, `pal` |
| [heart](../04_Dialogue_Database/bond_sayra_2.md#node-heart) | `greet` 1번 | 사이라가 입을 열었다가 닫습니다. 활을 닦으려고 손을 뻗었는데, 활은 당신이 들고 있습니다. 「…나는, 손을 놓은 적이 있어. 언제 얘기인지는… 말할게. 언젠가.」 그가 장갑을 벗습니다. 「[tremble]근데 너는, 놓기 싫어. 그게… 무서울 만큼. 그래.[/tremble]」 | `no`, `taken`, `yes` |
| [yes](../04_Dialogue_Database/bond_sayra_2.md#node-yes) | `heart` 1번 | 사이라의 손이 주먹을 쥐려다가 멈춥니다. 하나씩, 손가락이 펴집니다. 「[whisper]…폈다.[/whisper]」 자기 손을 보면서 하는 말입니다. 「[smile]야. 이거 봐. 폈어.[/smile]」 | `dark`, `held` |
| [dark](../04_Dialogue_Database/bond_sayra_2.md#node-dark) | `yes` 1번 | 사이라가 열다섯 해 만에 보초를 거릅니다. [fade]활은 손 닿지 않는 데 있었습니다.[/fade] 아침에 일어나 보니 그는 아직 자고 있습니다. 손을 펴고서. | 끝 |
| [held](../04_Dialogue_Database/bond_sayra_2.md#node-held) | `yes` 2번 | 한 손으로는 활을 쏠 수 없습니다. 둘 다 그것을 알고, 둘 다 말하지 않습니다. 다행히 그날 밤에는 아무도 오지 않습니다. | 끝 |
| [no](../04_Dialogue_Database/bond_sayra_2.md#node-no) | `heart` 3번 | 「…그래. 옆이면 됐어.」 사이라가 장갑을 다시 낍니다. 한 번에 제대로 낍니다. 「[sad]말하니까 좀 낫다. 진짜로.[/sad]」 | 끝 |
| [taken](../04_Dialogue_Database/bond_sayra_2.md#node-taken) | `heart` 2번 | 「응. 봤어. 밤에 다 보인다니까, 여기서.」 사이라가 활을 돌려받습니다. 「그 손… 놓지 마. 놓으면, 내가 쏜다. [smile]농담이야. 반은.[/smile]」 | 끝 |
| [pal](../04_Dialogue_Database/bond_sayra_2.md#node-pal) | `greet` 2번 | 「어깨 내려. 숨은 반만 쉬고. 그다음엔… 놓으면 돼.」 화살은 과녁에서 한참 벗어나 솥을 맞힙니다. 토르방이든 누구든 고함을 지르기 전에, 사이라가 [smile]소리 내어 웃습니다.[/smile] | 끝 |

### 대화 bond_sayra_3

전체 분기: [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) · 기획 메모: 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로.

- 언제: 긴 휴식 · 필요한 인물 `sayra` · 우선순위 8 — `bond_sayra_2` 그리고 (`sayra_let_go_revealed` 또는 `sayra_forgiven` 또는 `sayra_exiled` 또는 `sayra_marok_accepts` 또는 `sayra_confessed_player` 또는 `sayra_confessed_torvan`) 그리고 꺼짐(`bond_sayra_3`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 60 — `bond_sayra_2` 그리고 (`sayra_let_go_revealed` 또는 `sayra_forgiven` 또는 `sayra_exiled` 또는 `sayra_marok_accepts` 또는 `sayra_confessed_player` 또는 `sayra_confessed_torvan`) 그리고 꺼짐(`bond_sayra_3`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [love: sayra]이면 → `love`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_sayra_3.md#node-greet) | 시작 | 사이라가 장갑을 벗어 불가에 널어 두었습니다. 「말하고 나면, 손이 가벼울 줄 알았는데. [sad]똑같이 무거워. 근데… 이제 왜 무거운지는 알아.[/sad]」 | `off`, `pal` |
| [pal](../04_Dialogue_Database/bond_sayra_3.md#node-pal) | `greet` 1번 | 「[smile]…손을 어떻게 나눠 들어.[/smile]」 사이라가 핀잔을 주면서 손을 내밉니다. 당신은 받칩니다. 정말로 조금 무겁습니다. | 끝 |
| [off](../04_Dialogue_Database/bond_sayra_3.md#node-off) | `greet` 2번 | 장갑은 진작에 말랐습니다. 둘 다 그 이야기를 하지 않습니다. | 끝 |
| [love](../04_Dialogue_Database/bond_sayra_3.md#node-love) | 시작 | 사이라가 짐을 꾸려 놓았습니다. 떠나지는 않고, 짐 옆에 앉아 있습니다. 「나 같은 거 옆에 있으면… 너도 놓칠지 몰라. 내가. 문이 닫히는데, 틈이 한 사람 치밖에 없으면.」 그가 당신을 못 봅니다. 「[tremble]그때 내가 또 놓으면, 어떡해?[/tremble]」 | `good`, `over` |
| [good](../04_Dialogue_Database/bond_sayra_3.md#node-good) | `love` 1번 | 사이라가 그 말을 입속으로 되풀이합니다. 둘 중 하나만. 그러더니 짐을 풉니다. 하나씩, 제자리에. 「…그 생각을, 왜 못 했지. [slow]열다섯 해 동안.[/slow]」 마지막으로 꺼낸 것은 장갑입니다. 그는 왼쪽 것을 [smile]당신에게 줍니다.[/smile] | 끝 |
| [over](../04_Dialogue_Database/bond_sayra_3.md#node-over) | `love` 2번 | 「…응. 맞아. 맞는 말이야.」 사이라가 짐을 어깨에 멥니다. 멀리 가지는 않습니다. 보초 서는 바위까지입니다. 「[sad]그래도 밤엔 볼 거야. 지키기 좋으니까. …그 얘기야.[/sad]」 | 끝 |

### 대화 camp_sayra_act1

전체 분기: [camp_sayra_act1](../04_Dialogue_Database/camp_sayra_act1.md) · 기획 메모: [C-사이라-1] 1막 캠프 대화. 장갑의 비밀(단장에게 말할지), 관문 마을 출신, 토르방을 알아봄.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_sayra_act1.md#node-greet) | `will_tell` 1번; `not_yet` 1번; `kept` 1번; `origin` 1번; `torvan` 1번; `daily` 1번 | 사이라가 모닥불 곁에서 활을 닦고 있습니다. 가만 보니 다 닦은 데를 또 닦습니다. | `close`, `daily`, `leave`, `origin`, `secret`, `torvan` |
| [secret](../04_Dialogue_Database/camp_sayra_act1.md#node-secret) | `greet` 2번 | 「[sad]몰라. 단장님이 나 열네 살 때 주워서, 밥 먹이고 활 쥐여 주고… 그런 사람한테 뭐라고 해. '저도 쏘셔야 돼요', 그래?[/sad]」 | `kept`, `not_yet`, `will_tell` |
| [will_tell](../04_Dialogue_Database/camp_sayra_act1.md#node-will_tell) | `secret` 1번 성공 | 사이라가 닦던 활을 내려놓습니다. 「[stern]…경계 안에서 만나면, 말할게. 남한테 듣는 것보단… 응. [drop]내 입으로.[/drop][/stern]」 | `greet` |
| [not_yet](../04_Dialogue_Database/camp_sayra_act1.md#node-not_yet) | `secret` 1번 실패 | 「맞는 말이야. 근데 넌 단장님이 활 드는 거 못 봤잖아. 표식 있는 사람한테. 난… 생각해 볼게.」 사이라는 다시 활을 닦기 시작합니다. | `greet` |
| [kept](../04_Dialogue_Database/camp_sayra_act1.md#node-kept) | `secret` 2번 | 「[smile]고마워. 그런 말 처음 들어. 재망토에선 다들 맹세가 먼저라고… 됐어. 아무튼.[/smile]」 사이라가 왼손 장갑을 당겨 고쳐 낍니다. | `greet` |
| [origin](../04_Dialogue_Database/camp_sayra_act1.md#node-origin) | `greet` 3번 | 「일곱째 관문 마을. 열네 살까지. 그날 저녁에 빠져나왔어. 문 닫히기 [fade]직전에…[/fade] 다음에.」 사이라가 내려놓았던 활을 도로 집어 듭니다. 오늘은 여기까지인 것 같습니다. | `greet` |
| [torvan](../04_Dialogue_Database/camp_sayra_act1.md#node-torvan) | `greet` 4번 | 활을 닦던 천이 멎습니다. 사이라가 모닥불 건너, 열두 걸음쯤 떨어진 토르방의 얼굴을 뜯어봅니다. 「[surprise]…뭐? 그 문 닫던 사람, 나 얼굴 기억해. 근데… 아니야. 수염이 없었어. [whisper]아닐 거야.[/whisper][/surprise]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_sayra_act1.md#node-daily) | `greet` 5번 | 「닦고 있으면 말 안 걸거든, 다들. …너 빼고.」 | `greet` |
| [leave](../04_Dialogue_Database/camp_sayra_act1.md#node-leave) | `greet` 6번 | 「자. 보초는 내가 서. 어차피 잠 없어.」 | 끝 |
| [close](../04_Dialogue_Database/camp_sayra_act1.md#node-close) | `greet` 1번 | 사이라가 말없이 옆으로 조금 비킵니다. 엉덩이 반쪽만큼입니다. 「…앉아. [whisper]넓으면 떨어지잖아.[/whisper]」 | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_sayra_act1.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_sayra_act1.md#node-close_end) | `close` 2번 | 사이라는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_sayra_act2

전체 분기: [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) · 기획 메모: 2막 캠프 대화(사이라). '그 밤' = [C-사이라-2] 직후.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 20 — `act2_started` 그리고 꺼짐(`act3_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) | `forgiven` 1번; `cold` 1번; `kept` 1번; `exiled` 1번; `accepted` 1번; `daily` 1번 | 사이라가 화살 깃을 고르고 있습니다. 그런데 당신이 보기에는 성한 깃도 몇 개 버리고 있습니다. | `accepted`, `close`, `cold`, `daily`, `exiled`, `forgiven`, `kept`, `leave` |
| [forgiven](../04_Dialogue_Database/camp_sayra_act2.md#node-forgiven) | `greet` 2번 | 「[smile]아침에 깃을 같이 손질했어. 말은 한마디도 안 하고. 근데 그게… 좋더라.[/smile]」 사이라가 깃 하나를 들어 빛에 비춰 봅니다. 이번 것은 버리지 않습니다. | `greet` |
| [cold](../04_Dialogue_Database/camp_sayra_act2.md#node-cold) | `greet` 3번 | 「[sad]응. 괜찮아. 나라도 그래. 15년 동안 미워할 사람이 필요했던 건… 나도니까.[/sad]」 | `greet` |
| [kept](../04_Dialogue_Database/camp_sayra_act2.md#node-kept) | `greet` 4번 | 「[tired]언젠가는. …열다섯 해째 그 소리네. 젠장.[/tired]」 | `greet` |
| [exiled](../04_Dialogue_Database/camp_sayra_act2.md#node-exiled) | `greet` 5번 | 「재망토가 집이었는데. 집에서 쫓겨난 거, 두 번째야. 첫 번째는 문이었고. [fade]이번엔…[/fade]」 사이라는 말을 맺지 못하고 다시 깃을 고르기 시작합니다. | `greet` |
| [accepted](../04_Dialogue_Database/camp_sayra_act2.md#node-accepted) | `greet` 6번 | 「[smile]'번지지 않는 한.' 단장님은 꼭 조건을 달아. 근데 조건이 있으면… 지킬 수 있잖아. 고맙더라, 그게.[/smile]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_sayra_act2.md#node-daily) | `greet` 7번 | 「요리. 못해. 바느질도. 노래는… 안 해. 토르방이 웃을걸.」 | `greet` |
| [leave](../04_Dialogue_Database/camp_sayra_act2.md#node-leave) | `greet` 8번 | 「잘 자.」 | 끝 |
| [close](../04_Dialogue_Database/camp_sayra_act2.md#node-close) | `greet` 1번 | 사이라가 말없이 옆으로 조금 비킵니다. 엉덩이 반쪽만큼입니다. 「…앉아. [whisper]넓으면 떨어지잖아.[/whisper]」 | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_sayra_act2.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_sayra_act2.md#node-close_end) | `close` 2번 | 사이라는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_sayra_act3

전체 분기: [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) · 기획 메모: [C-사이라-3] 마지막 야영. 마로크의 마지막 명령 — 해에 손을 뻗는 자를 쏘아라. 지키기(sayra_took_oath) / 망토를 태우기(sayra_cast_cloak).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 30 — `act3_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `sayra_took_oath`이면 → `after_oath`
- 말머리: `sayra_cast_cloak`이면 → `after_cast`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) | 시작 | 사이라가 편지 한 통을 쥐고 있습니다. 재망토 인장이 찍혀 있고, 얼마나 꽉 쥐었는지 귀퉁이가 벌써 구겨졌습니다. 「[stern]전령이 왔었어. 마지막 명령이래.[/stern]」 | `close`, `letter`, `letter_left`, `spread` |
| [spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) | `greet` 4번 | 사이라가 당신의 손등을 보고, 자기 활을 보고, 다시 손등을 봅니다. 「[sad]…그래서 보내셨구나.[/sad]」 | `letter`, `letter_left` |
| [letter](../04_Dialogue_Database/camp_sayra_act3.md#node-letter) | `greet` 2번; `spread` 1번 | 당신은 편지를 받아 읽습니다. 마로크의 편지: 「[letter]사이라. / 꼭대기에서 누군가 해에 손을 뻗으면 — 그게 누구든, 심지를 지닌 그 아이라도 — [red]쏘아라.[/red] 해를 잡는 손이 없어야 해가 진다. 너만 할 수 있다. 미안하다. — 마로크[/letter]」 | `cast`, `oath` |
| [letter_left](../04_Dialogue_Database/camp_sayra_act3.md#node-letter_left) | `greet` 3번; `spread` 2번 | 「쓰러지기 전에 써 두신 거래. '사이라. 꼭대기에서 누군가 해에 손을 뻗으면 — 그게 누구든 — [red]쏘아라.[/red] 해를 잡는 손이 없어야 해가 진다. 너만 할 수 있다. 미안하다. — 마로크'」 여기까지 읽고 사이라의 목소리가 갈라집니다. 「[sad][tremble]시발.[/tremble] …단장님 죽인 사람 옆에서 이걸 읽고 있네, 내가.[/sad]」 | `cast`, `oath` |
| [oath](../04_Dialogue_Database/camp_sayra_act3.md#node-oath) | `letter` 1번; `letter_left` 1번 | 「…그래. 누군가는 그 활을 들어야 하니까. 나라서 다행이야. 네가 안 뻗으면 쏠 일도 없어.」 사이라가 당신의 손을 봅니다. 「[sad]그러니까… [slow]뻗지 마.[/slow][/sad]」 | 끝 |
| [cast](../04_Dialogue_Database/camp_sayra_act3.md#node-cast) | `letter` 2번; `letter_left` 2번 | 편지가 불 속에서 타들어 갑니다. 사이라가 재로 물들인 망토까지 벗어 그 위에 던집니다. 「열다섯 해 동안 쏘는 사람이었어. 내일은 그냥… 옆에 서 있는 사람 할래.」 | 끝 |
| [after_oath](../04_Dialogue_Database/camp_sayra_act3.md#node-after_oath) | 시작 | 「활은 챙겼어. 쏠 일 없으면… 제일 좋고.」 | `bye` |
| [after_cast](../04_Dialogue_Database/camp_sayra_act3.md#node-after_cast) | 시작 | 「어깨가 가벼워. 이상하게.」 | `bye` |
| [bye](../04_Dialogue_Database/camp_sayra_act3.md#node-bye) | `after_oath` 1번; `after_cast` 1번 | 「…응. 너도.」 | 끝 |
| [close](../04_Dialogue_Database/camp_sayra_act3.md#node-close) | `greet` 1번 | 사이라가 말없이 옆으로 조금 비킵니다. 엉덩이 반쪽만큼입니다. 「…앉아. [whisper]넓으면 떨어지잖아.[/whisper]」 | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_sayra_act3.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_sayra_act3.md#node-close_end) | `close` 2번 | 사이라는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 clash_sayra_bruna

전체 분기: [clash_sayra_bruna](../04_Dialogue_Database/clash_sayra_bruna.md) · 기획 메모: 동료의 갈등(w9_clash.py) — sayra_bruna

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 40 — [동행: sayra] 그리고 [동행: bruna] 그리고 꺼짐(`clash_sayra_bruna_ok`) 그리고 꺼짐(`wait_clash_sayra_bruna`) 그리고 [동료가 세 번 이상 본 표식: bruna_mercy]
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `clash_sayra_bruna_2`이면 → `last`
- 말머리: `clash_sayra_bruna_1`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/clash_sayra_bruna.md#node-greet) | 시작 | 사이라는 화살을 세고, 브루나는 그 옆에서 삽날에 묻은 흙을 긁어내고 있습니다. 사이라: 「[stern]놓아준 게 몇이지. 그중 하나는 돌아와서 쏴. 내가 봤어, 그런 놈.[/stern]」 브루나: 「묻어 준 게 몇인지는 안 세요?」 그 말에 화살을 세던 사이라의 손이 멎습니다. 사이라: 「[sad]…세.[/sad]」 | `calmed`, `ignored`, `with_leaver`, `with_other` |
| [with_leaver](../04_Dialogue_Database/clash_sayra_bruna.md#node-with_leaver) | `greet` 1번 | 사이라는 화살통을 내려놓지 않고 등에 멘 채로 앉습니다. 사이라: 「…보는 건 내가 해. 너는 자.」 | 끝 |
| [with_other](../04_Dialogue_Database/clash_sayra_bruna.md#node-with_other) | `greet` 2번 | 사이라: 「[surprise][shake]그때면 늦—[/shake][/surprise]」 사이라는 말을 하다 말고 화살 하나를 부러뜨립니다. 아마 못 쓰는 화살이었을 겁니다. 그렇게 믿어 두는 편이 좋겠습니다. | 끝 |
| [ignored](../04_Dialogue_Database/clash_sayra_bruna.md#node-ignored) | `greet` 3번 실패; `greet` 4번 | 두 사람 다 더는 말이 없습니다. 삽날 긁는 소리와 화살 세는 소리만 들립니다. | 끝 |
| [calmed](../04_Dialogue_Database/clash_sayra_bruna.md#node-calmed) | `greet` 3번 성공 | 브루나가 삽을 땅에 세우며 말합니다. 브루나: 「그럼 돌아오는 놈은 그쪽이 쏴요, 묻는 건 내가 할 테니까.」 사이라: 「…그거 좀 웃기네.」 웃기다면서 사이라는 웃지 않습니다. 하지만 화살 세던 손은 멈췄습니다. | 끝 |
| [again](../04_Dialogue_Database/clash_sayra_bruna.md#node-again) | 시작 | 사이라가 장갑을 벗었다가 다시 낍니다. 사이라: 「[stern]또 놓아줬지. 재망토에선 세 번이면 망토 벗어. 한 번 벗어 봤어, 나. 두 번은 쉽더라. …[b]한 번 더 보면 갈게.[/b] 이번엔 말하고 가는 거야.[/stern]」 | `calmed2`, `warned` |
| [calmed2](../04_Dialogue_Database/clash_sayra_bruna.md#node-calmed2) | `again` 1번 | 사이라: 「…원래 안 자.」 그렇게 말하면서도 사이라는 활시위를 풉니다. 사이라: 「오늘은 뭐. 자 볼게.」 | 끝 |
| [warned](../04_Dialogue_Database/clash_sayra_bruna.md#node-warned) | `again` 2번; `again` 3번 | 사이라: 「[stern]알았어.[/stern]」 사이라는 그 한마디만 하고 돌아눕습니다. 활시위는 아직 풀지 않았습니다. | 끝 |
| [last](../04_Dialogue_Database/clash_sayra_bruna.md#node-last) | 시작 | 사이라가 떠날 채비를 마쳤습니다. 짐이라고는 활과 화살통뿐입니다. 브루나는 삽을 짚고 길을 막은 채 꿈쩍도 하지 않습니다. 사이라: 「[stern]비켜, 사제. 말하고 간다고 했잖아.[/stern]」 | `goes`, `stays` |
| [stays](../04_Dialogue_Database/clash_sayra_bruna.md#node-stays) | `last` 1번 성공; `last` 2번 성공 | 떠나려던 사이라의 발이 멈춥니다. 사이라: 「…몇이나 되는데.」 브루나: 「[stern]세어 봐요.[/stern]」 브루나가 막고 섰던 삽을 눕힙니다. 사이라는 그 자리에 앉아 손가락을 꼽아 보는데, 한 손으로는 모자랍니다. | 끝 |
| [goes](../04_Dialogue_Database/clash_sayra_bruna.md#node-goes) | `last` 1번 실패; `last` 2번 실패; `last` 3번 | 사이라: 「[sad]벗을 망토도 없고. 편하네.[/sad]」 사이라가 어둠 속으로 걸어 들어갑니다. 한 걸음은 들렸는데, [fade]두 걸음째부터는 소리가 없습니다.[/fade] | 끝 |

### 대화 sayra_gate

전체 분기: [sayra_gate](../04_Dialogue_Database/sayra_gate.md) · 기획 메모: [C-사이라-2] 일곱째 관문 광장. 굳은 리네 앞 — 15년 전 그 아이의 손을 놓은 것이 사이라. 토르방에게 고백할지. 리네가 이미 깨어났으면 greet_empty(아이가 서 있던 자리)에서 시작.

- 언제: 구역 진입: 일곱째 관문 구역 「rine_spot」(`rine_spot`) · 필요한 인물 `sayra` — [동행: sayra] 그리고 꺼짐(`sayra_let_go_revealed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`torvan_daughter_woken` 또는 `seventh_anchor_cut`)이면 → `greet_empty`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sayra_gate.md#node-greet) | 시작 | 관문 광장에 굳은 아이가 하나 서 있습니다. 그 앞에서 걸음을 멈춘 사이라의 손에서 활이 미끄러져 떨어집니다. 「[surprise][whisper]…리네.[/whisper] 리네잖아. 손이 아직… [tremble]뻗고 있어.[/tremble][/surprise]」 | `know` |
| [greet_empty](../04_Dialogue_Database/sayra_gate.md#node-greet_empty) | 시작 | 관문 광장을 지나던 사이라가 아무것도 없는 자리 앞에서 멈춥니다. 자세히 보니 먼지 위에 작은 발자국 둘이 문 쪽을 향해 나 있습니다. 사이라의 손에서 활이 미끄러져 떨어집니다. 「…여기였어. 리네가 여기 서 있었어. 15년을, [fade]손을 뻗고…[/fade]」 | `know` |
| [know](../04_Dialogue_Database/sayra_gate.md#node-know) | `greet` 1번; `greet_empty` 1번 | 「옆집 애야. 다섯 살. 그날 저녁에 해가 이상해져서 다들 관문으로 뛰는데, 내가 손을 잡고 뛰었어. 난 열네 살이었고. 문이 닫히고 있었어. 틈이 [fade]딱 한 사람…[/fade]」 사이라가 숨을 들이쉽니다. 「[sad][drop]놨어.[/drop] 시발, 내가 놨어. 그래서 나는 나갔고, 리네는 여기 남았어.[/sad]」 | `comfort`, `kept`, `torvan` |
| [torvan](../04_Dialogue_Database/sayra_gate.md#node-torvan) | `know` 1번 | 갑옷 끈을 만지던 토르방의 손이 멎어 있습니다. 토르방: 「[stern]그 틈. 내가 닫던 문이다. [b]그 애는 내 딸이다.[/b][/stern]」 사이라의 얼굴에서 핏기가 싹 가십니다. | `cold`, `forgive` |
| [forgive](../04_Dialogue_Database/sayra_gate.md#node-forgive) | `torvan` 1번 성공 | 토르방이 문을 봅니다. 그러고 나서 사이라를 봅니다. 토르방: 「손을 놓은 건 네가 아니다. [b]문을 닫은 건 나다.[/b] 열네 살짜리가 문보다 무거운 걸 들 순 없지.」 그 말에 사이라가 무릎을 꿇습니다. 토르방이 떨어진 활을 주워 건넵니다. 토르방: 「[stern]일어서라.[/stern]」 | 끝 |
| [cold](../04_Dialogue_Database/sayra_gate.md#node-cold) | `torvan` 1번 실패; `torvan` 2번 | 토르방: 「[stern]…문은 내가 닫았다. 그건 안다. [slow]지금은 그 말밖에 못 하겠다.[/slow][/stern]」 토르방이 돌아섭니다. 사이라는 떨어진 활을 줍지 않습니다. | 끝 |
| [comfort](../04_Dialogue_Database/sayra_gate.md#node-comfort) | `know` 2번 | 「[sad]다들 그래. 근데 놓는 순간을 내 손이 기억해. 그건 못 지워. …그래도 말은 했네. 15년 만에.[/sad]」 사이라가 왼손 장갑을 고쳐 낍니다. | 끝 |
| [kept](../04_Dialogue_Database/sayra_gate.md#node-kept) | `know` 3번 | 「[sad]고마워. …아니. 이건 고마워하면 안 되는 거잖아.[/sad]」 사이라가 떨어뜨렸던 활을 줍습니다. | 끝 |

### 대화 sayra_last

전체 분기: [sayra_last](../04_Dialogue_Database/sayra_last.md) · 기획 메모: [C-사이라-3] 해시계탑 꼭대기 — sayra_took_oath + act3_claimed_seat일 때 사이라가 활을 겨눔(엔진: 조건부 대화 시작). 내려놓기(sayra_lowered_bow) / 싸움(sayra_fought_last).

- 언제: 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 20 — `act3_claimed_seat` 그리고 `sayra_took_oath` 그리고 [동행: sayra]
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sayra_last.md#node-greet) | 시작 | 사이라가 시위를 당깁니다. 화살촉은 해로 뻗은 당신의 손을 겨누고 있습니다. 열 걸음이니 빗나갈 거리가 아닙니다. 그런데 그 화살촉이 떨리고 있습니다. 「[sad]뻗지 말라고 했잖아. [tremble]말했잖아.[/tremble][/sad]」 | `fight`, `lower` |
| [lower](../04_Dialogue_Database/sayra_last.md#node-lower) | `greet` 1번 성공; `greet` 2번 성공 | 시위가 천천히 풀리고, 화살이 사이라의 발치에 떨어집니다. 「[tired]…15년 전엔 손을 놨는데. 오늘은 활을 놓네.[/tired]」 사이라가 다가와 당신 옆에 섭니다. 「[stern]끝, 남겨. [slow]약속해.[/slow][/stern]」 | 끝 |
| [fight](../04_Dialogue_Database/sayra_last.md#node-fight) | `greet` 1번 실패; `greet` 2번 실패; `greet` 3번 | 당신을 겨눈 화살촉이 내내 떨리고 있었는데, 이제 떨리지 않습니다. 「[sad]…미안해. [drop]셋, 안 셀게.[/drop][/sad]」 | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [camp_last_night/sayra](../04_Dialogue_Database/camp_last_night.md#node-sayra) | — | 「[sad]쏠 일 없게 해 줘. 부탁이야.[/sad]」 |
| 대화 [camp_last_night/sayra](../04_Dialogue_Database/camp_last_night.md#node-sayra) | [동료가 가장 많이 본 표식: sayra_freedom] | 「너랑 다니면서 명령 안 들은 지… 꽤 됐어. 이상하지. 밤에 잠이 와.」 |
| 대화 [camp_last_night/sayra](../04_Dialogue_Database/camp_last_night.md#node-sayra) | [동료가 가장 많이 본 표식: sayra_honesty] | 「넌 숨긴 걸 말하라고 안 했어. 네 걸 먼저 말했지. …그게 더 치사해. 말하게 되잖아.」 |
| 대화 [camp_last_night/sayra](../04_Dialogue_Database/camp_last_night.md#node-sayra) | [동료가 가장 많이 본 표식: sayra_order] | 「네가 말하면 다들 움직이더라. 단장님도 그랬어. …그래서 가끔 무서워. 너 말고, [tremble]내가.[/tremble]」 |
| 대화 [camp_last_night/sayra_1](../04_Dialogue_Database/camp_last_night.md#node-sayra_1) | — | 「[stern]한 번 놓은 손이야. 알지? [drop]이번엔 안 놔.[/drop] 네가 맞을 거, 나도 맞아.[/stern]」 |
| 대화 [camp_last_night/sayra_2](../04_Dialogue_Database/camp_last_night.md#node-sayra_2) | — | 「[surprise]…자라고? 열다섯 해 만에 듣네, 그 말.[/surprise]」 |
| 대화 [camp_last_night/sayra_2](../04_Dialogue_Database/camp_last_night.md#node-sayra_2) | — | 「[tired]한 시간만.[/tired]」 |
| 대화 [camp_last_night/sayra_3](../04_Dialogue_Database/camp_last_night.md#node-sayra_3) | — | 「맞은 적이 없어. 열네 살 때 받은 거라…」 |
| 대화 [camp_last_night/sayra_3](../04_Dialogue_Database/camp_last_night.md#node-sayra_3) | — | 「[sad]아니다. 장갑은 멀쩡해. [whisper]손이 문제지.[/whisper][/sad]」 |
| 대화 [camp_last_night/sayra_love](../04_Dialogue_Database/camp_last_night.md#node-sayra_love) | — | 「…내일, 문이 닫히면.」 |
| 대화 [marok_camp/sayra](../04_Dialogue_Database/marok_camp.md#node-sayra) | — | 「[sad]단장님. …저도예요.[/sad]」 |
| 대화 [marok_camp/exiled](../04_Dialogue_Database/marok_camp.md#node-exiled) | — | 「[sad][tremble]…네. 단장님.[/tremble][/sad]」 |
| 대화 [night_anchor/sayra](../04_Dialogue_Database/night_anchor.md#node-sayra) | — | 「활을 쏘면, 그림자 보고 바람을 읽거든. 여기선 늘 똑같았는데. 오늘은… 다시 재야 했어.」 |
| 대화 [night_anchor/sayra](../04_Dialogue_Database/night_anchor.md#node-sayra) | [love: sayra] | 「…모양은, 맞네.」 |
| 대화 [night_anchor/sayra](../04_Dialogue_Database/night_anchor.md#node-sayra) | 꺼짐([favor: sayra_0]) | 「나머지도 끊을 거지. 그럼 됐어.」 |
| 대화 [night_border/sayra](../04_Dialogue_Database/night_border.md#node-sayra) | — | 「보초 서기 좋네. 밤이 없으니까.」 |
| 대화 [night_border/sayra](../04_Dialogue_Database/night_border.md#node-sayra) | [love: sayra] | 「이러면 밤이야. [smile]둘이서만.[/smile]」 |
| 대화 [night_border/sayra](../04_Dialogue_Database/night_border.md#node-sayra) | 꺼짐([favor: sayra_0]) | 「…여긴 내가 볼게. 넌 저쪽 봐.」 |
| 대화 [night_tithe/sayra](../04_Dialogue_Database/night_tithe.md#node-sayra) | — | 「그 줄에서… 애 하나가 옆 사람 손을 잡고 있었어. 꽉.」 |
| 대화 [night_tithe/sayra](../04_Dialogue_Database/night_tithe.md#node-sayra) | [love: sayra] | 「…등이 따뜻하면, 덜 무섭더라. [whisper]처음 알았어.[/whisper]」 |

## 대화가 끝난 뒤의 한마디

| 대화 | 조건 | 원문 |
|---|---|---|
| [db_lasko](../04_Dialogue_Database/db_lasko.md) | `db_lasko_cleared` | 깃발 하나 붙들고 석 달을… 하. …아니, 알 것 같아. 그거. |
| [lg_well](../04_Dialogue_Database/lg_well.md) | 조건 없음(항상) | 이 우물, 마른 거 아니야. 왕이 밑에 뭘 넣고 덮은 거지. 단장님이 그랬는데… 아니다. 밧줄 줘. |
| [nh_hesta](../04_Dialogue_Database/nh_hesta.md) | `nh_hesta_met` | 밤마다 씻었다고. …나도 그랬는데. 안 지워져, 그거. |
| [sw_captain](../04_Dialogue_Database/sw_captain.md) | `sw_aboard` 그리고 `sw_order_known` | 피오라는 애, 외웠대. 진짜로. 아무도 안 물어봤을 뿐이지. |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `banter_clipped_sum` | `act2_started` | 이세른 몰라스: 낙인자를 쏘는 손에 낙인이라. 계산이 안 맞아요.<br>사이라 벨: 그러니까 장갑을 끼지. |
| `banter_seen_you` | 항상 | 토르방 하르크: 뭐.<br>사이라 벨: …아니야. 아는 얼굴이랑 닮아서.<br>토르방 하르크: 수염 때문에 다들 그래. |
| `banter_watch` | 항상 | 토르방 하르크: 잠은 자나.<br>사이라 벨: 원래 잠이 없어.<br>토르방 하르크: 보초 선 놈들이 다 그렇게 말했지. 셋째 날에 쓰러졌고.<br>사이라 벨: …그럼 둘째 날에 깨울게. |
| `banter_feathers` | 항상 | 레오닉 바르탄: 활을 가르쳐 주실 수 있습니까?<br>사이라 벨: 왜. 그림자가 있잖아.<br>레오닉 바르탄: 제 손으로 하는 걸 하나쯤 갖고 싶어서요.<br>사이라 벨: …모자부터 벗어. 시위에 걸려. |
| `banter_sleeve` | 항상 | 사이라 벨: 내 장갑 훔쳤지.<br>티스 마르로우: 돌려놨잖아요.<br>사이라 벨: 왜 돌려놨어.<br>티스 마르로우: 안에 해가 있던데요. 난 해는 안 팔아요. |
| `banter_bow_wax` | 항상 | 브루나 오스케: 활은 왜 자꾸 닦아요?<br>사이라 벨: 너는 종을 왜 닦아.<br>브루나 오스케: …칠 일이 없으니까.<br>사이라 벨: 나는 쏠 일이 없었으면 해서. |
| `banter_trick_vials` | `lm_heist_gift` | 티스 마르로우: 트릭이 준 병, 마개에 이빨 자국 있는 거 봤어?<br>사이라 벨: 급할 때 입으로 땄겠지.<br>티스 마르로우: 아껴 둔 걸 준 거야. 우리한테. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「사이라 — 안개로 숨는다」 | 가까이 오지 마. 활이 먼저 울어. | `data/monsters/sayra_foe.json:1` |
| HP 50% 이하에서 물러날 때(언덕길) | …그만. 그만해! | `data/maps/ember_road.json:571` |
| 마지막 전투의 약속 발동(상대 vesperon) | 안 놔. 이번엔. | `data/content/vows.json:89` |

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `sayra_walked` | 깃발 `sayra_walked_out` | 사이라는 말을 해 주고 떠났습니다. 그 뒤로 길에서 화살을 맞았다는 낙인자는 없었습니다. |
| `sayra_1` | (깃발 `sayra_fought_last` 그리고 깃발 `world_sun_set`) | 사이라는 해를 잡으려던 손을 쏘았고, 해는 졌습니다. 그날 이후 사이라는 활을 들지 않았습니다. 일곱째 관문 옆 문지기 오두막에 활 하나가 걸려 있습니다. [slow]시위는 풀려 있습니다.[/slow] |
| `sayra_2` | 깃발 `sayra_fought_last` | 화살은 빗나갔고, 해는 지지 않았습니다. 사이라는 해시계탑이 보이는 언덕에 지금도 시위를 당긴 채 서 있습니다. |
| `sayra_3` | (깃발 `sayra_forgiven` 그리고 깃발 `world_sun_set`) | 리네가 깨어난 날, 관문 앞에는 사이라가 있었습니다. 리네는 사이라를 알아보지 못했습니다. 사이라는 아무 말 없이 그 애의 손을 잡았고, 이번에는 놓지 않았습니다. 토르방은 문지기를 하나 더 두었습니다. |
| `sayra_4` | (깃발 `sayra_marok_accepts` 그리고 깃발 `world_sun_set`) | 해가 지자 재망토에게는 쏠 사람이 없어졌습니다. 마로크는 망토를 벗었고, 사이라는 그를 처음으로 '아버지'라고 불렀습니다. 마로크는 대답 대신 사이라의 활을 고쳐 주었습니다. |
| `sayra_5` | 깃발 `world_sun_set` | 사이라는 변경의 길잡이가 되었습니다. 낙인이 사라진 사람들을 집까지 데려다주는 일을 합니다. 장갑은 이제 [slow]끼지 않습니다.[/slow] |
| `sayra_6` | 깃발 `sayra_exiled` | 재망토도 집도 잃은 사이라는 저녁이 따라오지 않는 곳까지 북쪽으로 갔습니다. 이제는 지켜 줄 사람이 없는데도, 사이라는 [slow]밤마다 깨어 있습니다.[/slow] |
| `sayra_7` | 항상(앞의 것이 모두 안 맞을 때) | 사이라는 해시계탑이 보이는 언덕에서 보초를 섭니다. 해가 지지 않으니, [slow]교대하러 오는 사람도 없습니다.[/slow] |
| `love_sayra_sun` | 깃발 `world_sun_set` | 사이라는 왼쪽 장갑이 없습니다. 당신에게 있으니까요. 추운 날이면 두 사람은 맨손을 맞잡고 다닙니다. 어느 쪽도 먼저 놓지 않습니다. |
| `love_sayra_endless` | 깃발 `world_endless` | 밤이 오지 않는 언덕에서 두 사람은 눈가리개를 나눠 씁니다. 그러면 밤입니다. [slow]둘이서만.[/slow] |

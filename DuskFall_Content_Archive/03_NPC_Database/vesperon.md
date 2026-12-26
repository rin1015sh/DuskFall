# 베스페론 (vesperon)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 베스페론 |
| 영어 이름 | Vesperon |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `gn_top` |
| 맵 | [호박 정원](../02_World_and_Maps/amber_garden.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [베스페론](../08_Combat_and_Character_Database/monsters.md#vesperon) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell), [`dead_vesperon`](../10_World_State_and_Flags/flags_def.md#dead_vesperon)이(가) 켜진다. |
| 관련 퀘스트 | [멈춘 숨](../05_Quest_Database/cq_iren.md)(퀘스트 단계 anchor, 퀘스트 단계 end_iren_made_anchor (완료)); [부치지 못한 편지](../05_Quest_Database/cq_isern.md)(퀘스트 단계 anchor, 퀘스트 단계 end_isern_made_anchor (완료)); [정원의 노인](../05_Quest_Database/mq_dream_garden.md)(퀘스트 단계 accepted, 퀘스트 단계 bargained, 퀘스트 단계 defied, 퀘스트 단계 heard, 퀘스트 단계 last, 퀘스트 단계 met, 퀘스트 단계 refused, 퀘스트 단계 refused2, 퀘스트 단계 refused3 (완료), 퀘스트 단계 spread2, 퀘스트 단계 spread3 (완료), 퀘스트 단계 summon, 퀘스트 시작); [해시계탑](../05_Quest_Database/mq_gnomon.md)(퀘스트 단계 ash, 퀘스트 단계 claimed, 퀘스트 단계 fell, 퀘스트 단계 no_spare, 퀘스트 단계 sided, 퀘스트 단계 spare, 퀘스트 단계 yielded); [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 cost, 퀘스트 단계 dream, 퀘스트 단계 goal) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · E6 · **떠난 자** · `act3_walked_away` · 등 뒤에서 일곱 번째 종. 왕이 해를 잡는다 — 통로는 저녁의 집이 '정원의 손님'으로 모아 둔 낙인자들(쉼터를 해방했어도 칼레단 정원의 손님들은 그대로다 — 쉼터와 정원은 다른 곳, 02_act2 쉼터 명부). · `docs/story/03_act3.md:300`
- 어휘·길이**: 가족과 정원의 말. 24자. **모든 인물 가운데 가장 긴 호흡.** 짧은 단문의 나열("첫째. 둘째.")은 이름을 읽을 때만 써서 귀하게 남긴다. `docs/story/VOICE_GUIDE.md:306`
- · B1-4 · 낙인 첫 수락 · `mark_spread_1` / `mark_refused_1` · 수락: 꿈속 노인이 2막에 더 자주·친밀하게. 거부: 첫 꿈 정원의 꽃 하나가 시든다(작은 징조) · `docs/story/00_overview.md:243`
- · B2-4 · 호박 정원의 첫 대면 · `vesperon_heard_out`(끝까지 들음) / `vesperon_defied`(공격·거부) / `vesperon_bargained`(조건 거래 — 동료 하나의 소원) · 들음: 3막 설득 DC 낮아짐, 그의 맹점 선택지 하나 열림. 거부: 3막 첫 대면이 전투로 시작. 거래: 3막에 그 동료가 베스페론 쪽에서 흔들림 · `docs/story/00_overview.md:252`
- · `mq_dream_garden` · 정원의 노인 · 1~2 · 첫 긴 휴식 → 호박 정원 · `docs/story/00_overview.md:315`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md) | (이름 없는 구역 `gnomon_top`) > 꼭대기 — 해시계 바늘 끝 | 183,43 | `vesperon` | 중립 | 항상 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md) | `data/maps/gnomon.json:1221` |

**장면 인물로 놓인 자리(대화 불가, 그림만)**

| 맵 | 칸 | 조건 | 원본 |
|---|---|---|---|
| [호박 정원](../02_World_and_Maps/amber_garden.md) | 21,20 | 꺼짐(`vesperon_defied`) | `data/maps/amber_garden.json:361` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) | 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건<br>대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건<br>대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_a` — 장치 작동 무리 진정 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_b` — 장치 작동 무리 진정 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_c` — 장치 작동 무리 진정 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_d` — 장치 작동 무리 진정 조건<br>컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 fell<br>종 `bell_7` — 종이 울리는 조건 |
| [`dead_vesperon`](../10_World_State_and_Flags/flags_def.md#dead_vesperon) | 이름의 책 `vesperon` — 이름의 책에 적힘 |
| [`spared_vesperon`](../10_World_State_and_Flags/flags_stuv.md#spared_vesperon) | 이름의 책 `vesperon` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [vesperon_last/fight](../04_Dialogue_Database/vesperon_last.md#node-fight) | **전투 시작/적대**: 베스페론와 그 세력 |
| [vesperon_last/shaken](../04_Dialogue_Database/vesperon_last.md#node-shaken) | **전투 시작/적대**: 베스페론와 그 세력 |
| [garden_vesperon/defied](../04_Dialogue_Database/garden_vesperon.md#node-defied) | **전투 시작/적대**: 세력 `garden_keepers` |
| [spare_anchor/iren](../04_Dialogue_Database/spare_anchor.md#node-iren) | 파티 이탈: 이렌 콜(그 자리에 남음) |
| [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) | 파티 이탈: 이세른 몰라스(그 자리에 남음) |

## 상황별 대사 전문

### 대화 vesperon_last

전체 분기: [vesperon_last](../04_Dialogue_Database/vesperon_last.md) · 기획 메모: [3-11] 해시계탑 꼭대기 — 베스페론과 말로 겨루기(진실 12·반전 3). B3-3: 내려놓음(yielded)·전투(fell)·편듦(sided)·자리 요구(claimed).

- 언제: 해시계탑의 베스페론에게 말 걸기(칸 183,43) — 조건 없음(항상)
- 언제: 구역 진입: 해시계탑 구역 「gnomon_top」(`gnomon_top`) · 필요한 인물 `vesperon` · 조건이 맞는 동안 되풀이 — 꺼짐(`vesperon_fight`) 그리고 꺼짐(`act3_vesperon_fell`) 그리고 꺼짐(`act3_vesperon_yielded`) 그리고 꺼짐(`act3_sided_with_vesperon`) 그리고 꺼짐(`act3_claimed_seat`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/vesperon_last.md#node-greet) | 시작 | 당신은 해시계 바늘의 꼭대기에 섰습니다. 지평선에 반쯤 걸린 해가 손을 뻗으면 닿을 것처럼 큽니다. 베스페론은 그 해를 향해 두 손을 뻗고 있습니다. 당신이 온 것을 알면서도 돌아보지 않습니다. 「왔구나. 앉을 자리도 없는 데로 불러서 미안하다. [wave]정원보다 바람이 세지.[/wave]」 | `claim`, `defied`, `fight`, `sided`, `talk` |
| [defied](../04_Dialogue_Database/vesperon_last.md#node-defied) | `greet` 3번 | 「그래, 정원에서도 그렇게 말했지. 그래도 한 번만 더 들어 주지 않겠느냐. [slow]이제 다음은 없으니 말이다.[/slow]」 그렇게 말하면서도 왕은 해를 향한 손을 거두지 않습니다. | `talk` |
| [talk](../04_Dialogue_Database/vesperon_last.md#node-talk) | `greet` 1번; `greet` 2번; `defied` 1번 | 「[sad]해가 이대로 지면 열다섯 해 치 끝이 한꺼번에 온단다. 죽기 직전에 멈춘 아이들, 오래 닳은 아이들, 그 절반은 눈을 뜨자마자 죽을 게다. 그 이름은 누가 읽어 주겠느냐. [slow]네가 읽겠느냐.[/slow][/sad]」 늘 잔잔하던 왕의 목소리가 떨리고 있습니다. 「[sad]너희는 그걸 해방이라 부르더구나. 나는 [tremble]미뤄 둔 장례[/tremble]라고 부른단다.[/sad]」 | `fight`, `q1`, `sided` |
| [yield](../04_Dialogue_Database/vesperon_last.md#node-yield) | `weigh` 1번 | 베스페론의 두 손이 천천히 내려옵니다. 해도 그 손을 따라 한 뼘 내려앉습니다. 「[sad][slow]…리세아. 첫째. 둘째. 셋째.[/slow][/sad]」 백마흔 해 동안 이름을 읽어 온 목소리가 갈라집니다. 「[sad]끝에 내 이름을 붙이마. 그게 맞겠지. 너는 젊어서— 아니. 너는 젊어서, [slow]옳구나.[/slow][/sad]」 | 끝 |
| [sided](../04_Dialogue_Database/vesperon_last.md#node-sided) | `greet` 4번; `talk` 2번 | 왕이 웃습니다. 정원에서 당신을 맞아 주던 그 웃음입니다. 「[smile]고맙구나. 그럼 네 손을 빌려주렴. 마지막 종이 울리거든 둘이서 함께 당기자꾸나. [wave]다시는 누구도 저 많은 이름을 혼자 읽지 않아도 되도록.[/wave][/smile]」 | 끝 |
| [claim](../04_Dialogue_Database/vesperon_last.md#node-claim) | `greet` 5번 | 왕이 당신 손등의 반원을 바라봅니다. 「[slow]…그래, 너라면 되겠구나.[/slow] 내 손이 아니어도 좋다고 한 말은 거짓이 아니었단다.」 그러고는 해를 향해 뻗고 있던 손을 거두고 한 걸음 물러납니다. 「끝을 남길지 없앨지는 네가 정하렴. 다만 놓치지는 말거라.」<br>— `mark_spread_3`일 때: 왕이 당신의 손등을 바라봅니다. 이제는 꽉 찬 [gold]원[/gold]입니다. 「[slow]…그래, 너라면 되겠구나.[/slow] 내 손이 아니어도 좋다고 한 말은 거짓이 아니었단다.」 그러고는 해를 향해 뻗고 있던 손을 거두고 한 걸음 물러납니다. 「끝을 남길지 없앨지는 네가 정하렴. 다만 놓치지는 말거라.」 | 끝 |
| [fight](../04_Dialogue_Database/vesperon_last.md#node-fight) | `greet` 6번; `talk` 3번; `weigh` 5번 | 왕이 한숨을 쉽니다. 「[tired]그래도 된단다. 문은 늘— 아니, [slow]이번에는 닫혀 있구나.[/slow][/tired]」 그의 손에서 햇빛이 칼처럼 길어집니다. 「[stern]금방 끝— 아니지. [wave]끝나지 않게 해 주마.[/wave][/stern]」 | 끝 |
| [q1](../04_Dialogue_Database/vesperon_last.md#node-q1) | `talk` 1번 | 왕은 여전히 해에서 눈을 떼지 않습니다. 「그러면 셋을 물으마. 백마흔 해 동안 내가 묻고도 답을 듣지 못한 것들이란다. [slow]사랑하는 것들이 왜 꼭 끝나야만 하느냐.[/slow]」 | `q1_no`, `q1_yes` |
| [q1_yes](../04_Dialogue_Database/vesperon_last.md#node-q1_yes) | `q1` 1번; `q1` 2번; `q1` 3번; `q1` 4번; `q1` 5번; `q1` 6번 성공 | 왕의 손끝이 흔들립니다. 그와 함께 해도 아주 조금 내려앉았다가 멈춥니다. 「[surprise][slow]…오래 물어 왔는데, 그런 답은 들어 본 적이 없구나.[/slow] 그러면 다음 것을 물으마.[/surprise]」 | `q2` |
| [q1_no](../04_Dialogue_Database/vesperon_last.md#node-q1_no) | `q1` 6번 실패; `q1` 7번 | 「[smile]너도 잘 모르겠다는 얼굴이구나. 괜찮다. 백마흔 해를 물은 나도 아직 몰라서 이렇게 또 묻는 거란다. 다음 것을 물으마.[/smile]」 | `q2` |
| [q2](../04_Dialogue_Database/vesperon_last.md#node-q2) | `q1_yes` 1번; `q1_no` 1번 | 「열다섯 해 미뤄 둔 장례가 한꺼번에 들이닥치는 날에, 그 값은 누가 치러야 하겠느냐. 묻는 나도 아니고, 대답하는 너도 아닐 텐데.」 | `q2_no`, `q2_yes` |
| [q2_yes](../04_Dialogue_Database/vesperon_last.md#node-q2_yes) | `q2` 1번; `q2` 2번; `q2` 3번; `q2` 4번; `q2` 5번; `q2` 6번 | 왕의 눈이 해를 떠나 당신에게로 옵니다. 「[surprise]…값을 치르는 이들에게도 저마다 제 목소리가 있었는데, [slow]내가 한 번도 물어본 적이 없다는 말이로구나.[/slow] 이제 하나 남았다.[/surprise]」 | `q3` |
| [q2_no](../04_Dialogue_Database/vesperon_last.md#node-q2_no) | `q2` 8번 실패; `q2` 9번 | 「결국 네가 치르는 것이 아니라 그 아이들이 치르는 거란다. 늘 그래 왔지. 이제 하나 남았다.」 | `q3` |
| [q3](../04_Dialogue_Database/vesperon_last.md#node-q3) | `q2_yes` 1번; `q2_no` 1번 | 왕이 당신의 손을 바라봅니다. 「너도 여기까지 오는 동안 여러 사람에게 끝을 나눠 주지 않았느냐. [slow]그 손이 내 손과 무엇이 다른지, 말해 줄 수 있겠느냐.[/slow]」 | `q3_ash`, `q3_no`, `q3_yes` |
| [q3_ash](../04_Dialogue_Database/vesperon_last.md#node-q3_ash) | `q3` 1번 | 낙인이 재가 되어 당신의 손등에서 떨어집니다. 재는 바람에 흩어지고, 왕은 그것이 다 사라질 때까지 눈으로 따라갑니다. 「[tired]…그래. [slow]남의 손으로는 안 되는 일이었구나.[/slow] 백마흔 해 동안 내 손으로도 못 한 일인데, 네게 시키려 했어.[/tired]」 | `weigh` |
| [q3_yes](../04_Dialogue_Database/vesperon_last.md#node-q3_yes) | `q3` 2번; `q3` 3번; `q3` 4번; `q3` 5번; `q3` 6번 성공 | 왕은 대꾸하지 않습니다. 바늘 끝을 스치는 바람이, 당신 귀에는 누군가 이름을 읽는 소리처럼 들립니다. 「[slow]…그렇구나.[/slow]」 | `weigh` |
| [q3_no](../04_Dialogue_Database/vesperon_last.md#node-q3_no) | `q3` 6번 실패; `q3` 7번 | 「[sad]그러면 너와 나는 다르지 않은 게로구나. [slow]조금은 다르기를 바랐단다, 나도.[/slow][/sad]」 왕의 목소리에 이겼다는 기색은 조금도 없습니다. | `weigh` |
| [weigh](../04_Dialogue_Database/vesperon_last.md#node-weigh) | `q3_ash` 1번; `q3_yes` 1번; `q3_no` 1번 | [gold]종[/gold]이 한 번 웁니다. 왕은 두 손을 해를 향해 뻗은 채, 세 물음과 당신의 세 대답을 입속으로 되짚어 봅니다. | `fight`, `shaken`, `yield` |
| [shaken](../04_Dialogue_Database/vesperon_last.md#node-shaken) | `weigh` 2번; `weigh` 3번; `weigh` 4번 | 해를 쥐고 있던 왕의 손 하나가 벌써 조금 풀려 있습니다. 「[sad]하나는 네 말이 맞았단다. 하나로 접기에는 [slow]내가 읽은 이름이 너무 많구나.[/slow] …이리 오너라.[/sad]」 그의 손에서 빛이 칼처럼 길어집니다. 그런데 그 칼끝이 흔들리고 있습니다. | 끝 |

### 대화 dream_garden_1

전체 분기: [dream_garden_1](../04_Dialogue_Database/dream_garden_1.md) · 기획 메모: [1-07] 첫 긴 휴식의 꿈. 정원의 노인(베스페론 — 이름 없음). 낙인 첫 수락/거부(B1-4).

- 언제: 긴 휴식 · 우선순위 10 — 꺼짐(`dream1_seen`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/dream_garden_1.md#node-greet) | `where` 1번; `who` 1번 | 저녁 빛이 든 정원입니다. 떨어지던 꽃잎들이 공중에 그대로 멈춰 있습니다. 백발의 노인이 시든 꽃 하나를 두 손으로 받치고 앉아 있다가, 당신을 보고 고개를 듭니다. 「[smile]아, 왔구나. 이리 와서 앉거라. [wave]여기서는 아무것도 서두르지 않아도 된단다.[/wave][/smile]」<br>— 자동 판정 `dream_old_man_sad`: 노인은 꽃에 물을 주지도, 볕 쪽으로 돌려 주지도 않습니다. 꽃잎 밑에 두 손을 받치고, 그저 떨어지지 않게 막고만 있습니다. | `flower`, `mark`, `where`, `who` |
| [where](../04_Dialogue_Database/dream_garden_1.md#node-where) | `greet` 1번 | 「정원이란다. 아주 오래된 정원인데, 해가 제일 고울 때 멈추어서 그 뒤로는 한 번도 저물지 않았지. 너는 많이 피곤해 보이는구나. 하기야 여기 오는 아이들은 다들 그렇더라.」 | `greet` |
| [who](../04_Dialogue_Database/dream_garden_1.md#node-who) | `greet` 2번 | 「[smile]늙은이지. 보다시피 정원 일을 하는. 이름은, 글쎄, 이름 같은 것은 다 끝난 사람들 묘비에나 새기는 것이라서 아직 끝나지 않은 나는 쓸 일이 별로 없단다.[/smile]」 | `greet` |
| [mark](../04_Dialogue_Database/dream_garden_1.md#node-mark) | `greet` 3번; `flower` 1번 | 「그건 병이 아니란다. 너는 아픈 게 아니라 [gold]남겨진[/gold] 거야. 끝을 마다한 너를 무언가가 골라 준 게지.」 노인이 꽃을 받치던 한 손을 떼어 당신 손등에 얹습니다. 「힘이 들거든 이걸 꼭 쥐어 보거라. 쓰러지는 그 순간을 멈추어 둘 수 있으니, 한 번은 쓰러지지 않을 게다.」 | `accept`, `cost`, `refuse` |
| [cost](../04_Dialogue_Database/dream_garden_1.md#node-cost) | `mark` 3번 | 노인이 웃습니다. 「[smile]대가라. 젊은 사람들은 늘 셈부터 하더구나. 쓰면 쓸수록 저녁이 네 몸에 조금씩 더 오래 머물 게다. 그뿐이야. 그리고 저녁은, 있어 보면 알겠지만, [wave]참 따뜻하단다.[/wave][/smile]」 | `accept`, `refuse` |
| [accept](../04_Dialogue_Database/dream_garden_1.md#node-accept) | `mark` 1번; `cost` 1번 | 「[smile]그래, 착하구나.[/smile]」 당신 손등의 반원이 [gold]호박빛[/gold]으로 달아오릅니다. 막 떨어지려던 꽃잎 하나가 공중에 멈춰 섭니다. 「끝이라는 건 고를 수 있는 것이고, 너는 그걸 고르지 않아도 된단다. 그 말만 기억해 두렴.」 | 끝 |
| [refuse](../04_Dialogue_Database/dream_garden_1.md#node-refuse) | `mark` 2번; `cost` 2번 | 노인은 섭섭한 기색 없이 손을 거둡니다. 「그래도 된단다. 문은 늘 열려 있으니까.」 그 사이에 받치고 있던 꽃에서 꽃잎이 한 장 떨어집니다. 노인의 눈이 꽃잎을 따라 내려가더니, 다시 올라오지 않습니다. | 끝 |
| [flower](../04_Dialogue_Database/dream_garden_1.md#node-flower) | `greet` 4번 | 노인이 꽃을 더 꼭 감쌉니다. 「[sad]놓으면 떨어지고, 떨어지면 그걸로 끝인데, 그래도 놓으라는 말이구나. …너는 아직 젊어서 그 말을 쉽게 하는 거란다.[/sad]」 | `mark` |

### 대화 dream_garden_3

전체 분기: [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) · 기획 메모: [2-08] 2막 두 번째 긴 휴식의 꿈. 노인이 정원의 실제 위치를 알려 줌(호박 정원 해금) + 낙인 2단계(저녁 걸음).

- 언제: 긴 휴식 · 우선순위 40 — `act2_started` 그리고 꺼짐(`dream3_seen`) 그리고 (`house_truth_seen` 또는 `knows_seven_anchors` 또는 `has_dawn_shard` 또는 `met_rowena` 또는 `vesperon_met`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/dream_garden_3.md#node-greet) | `what` 1번; `flower` 1번; `used` 1번 | 또 그 정원입니다. 이번에는 노인이 일어서 있고, 꽃을 받치던 두 손은 비어 있습니다. 「꿈에서 만나는 건 이제 그만하자꾸나. 너도 벌써 저녁 안에 들어와 있으니 말이다. 동쪽 들판 끝, [gold]꽃잎이 떠 있는 곳[/gold]으로 오너라. 네 발로 걸어서.」 | `flower`, `gift`, `used`, `what` |
| [what](../04_Dialogue_Database/dream_garden_3.md#node-what) | `greet` 1번 | 「[smile]내가 있지. 그리고 네가 묻고 싶어 하는 것들의 답도 있단다. 전부는 아니고. 늙은이는 늘 조금 남겨 두어야 다음에 또 찾아와 주지 않겠느냐.[/smile]」 | `greet` |
| [flower](../04_Dialogue_Database/dream_garden_3.md#node-flower) | `greet` 2번 | 노인이 자기 빈손을 내려다봅니다. 「[sad]떨어졌단다. 네가 내 손을 뿌리친 날이었는지 다른 날이었는지, 이제는 잘 모르겠구나. 상관없다. [slow]꽃은 또 있으니까.[/slow][/sad]」 | `greet` |
| [gift](../04_Dialogue_Database/dream_garden_3.md#node-gift) | `greet` 4번 | 「두 번째 선물이란다. 그림자에서 그림자로 걷는 법인데, 저녁 안에서는 그림자가 다 길게 누워 있으니 제법 쓸모가 있을 게다.」 노인이 당신에게 손을 내밉니다. | `accept`, `refuse` |
| [accept](../04_Dialogue_Database/dream_garden_3.md#node-accept) | `gift` 1번 | 당신이 마음먹은 쪽으로 발밑의 그림자가 한 뼘 늘어납니다. 「처음 걸음마를 뗀 아이처럼 잘하는구나. 기다리고 있으마.」 | 끝 |
| [refuse](../04_Dialogue_Database/dream_garden_3.md#node-refuse) | `gift` 2번 | 「[smile]그래도 된단다. 문은 늘— 아, 이 말은 전에도 했던가. 기다리고 있으마.[/smile]」 노인은 멋쩍게 웃으면서 손을 거둡니다. | 끝 |
| [used](../04_Dialogue_Database/dream_garden_3.md#node-used) | `greet` 3번 | 노인이 빈손을 쥐었다가 폅니다. 「안단다. 나도 거기 있었으니까. 네가 쓰러지려던 그 순간에 멈춘 것은 너였지만, [slow]붙들고 있던 것은 나였거든.[/slow] 고맙다는 말은 하지 말거라. 그러다 버릇이 된단다.」 | `greet` |

### 대화 dream_garden_4

전체 분기: [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) · 기획 메모: [3-02] 3막 첫 긴 휴식의 마지막 꿈. 낙인 3단계(마지막 선물 — E3 조건) 또는 세 번째 거부(놓아 주기 조건).

- 언제: 긴 휴식 · 우선순위 80 — `act3_started` 그리고 꺼짐(`dream4_seen`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/dream_garden_4.md#node-greet) | `tint` 1번 | 공중에 떠 있던 꽃잎이 이제 모두 떨어져 바닥에 쌓여 있습니다. 노인은 그 위에 앉아 있습니다. 금관을 벗어 무릎에 올려놓았습니다. 「왔구나. [slow]이게 마지막 꿈이란다.[/slow] 다음에는 탑 꼭대기에서 보게 될 테지. 그 전에 마지막 선물을 하나 주고 싶어서 불렀다.」 | `gift`, `petals`, `tint` |
| [petals](../04_Dialogue_Database/dream_garden_4.md#node-petals) | `greet` 2번 | 「그래, 다 떨어졌지. 그런데 잘 보렴, 하나도 끝나지는 않았단다. 떨어진 채로 이렇게 다 여기 있지 않느냐.」 노인이 꽃잎 한 장을 집어 당신에게 들어 보입니다. 「[smile][wave]끝이 없는 세상[/wave]이라는 건 이런 거란다. 무서우냐?[/smile]」 | `gift` |
| [gift](../04_Dialogue_Database/dream_garden_4.md#node-gift) | `greet` 1번; `petals` 1번 | 「해를 쥐는 법이란다. 이걸 받으면 네 손의 심지가 해를 통째로 견딜 테니, 마지막 종이 울릴 때 나 대신 네가 해를 잡을 수 있겠지. 받지 않아도 괜찮다. 그러면 내가 잡을 것이고, 내가 못 잡으면 누구도 못 잡을 테니까.」 | `accept`, `refuse` |
| [accept](../04_Dialogue_Database/dream_garden_4.md#node-accept) | `gift` 1번 | 손등의 반원이 차올라 온전한 원이 됩니다. [gold]해[/gold] 하나가 통째로 당신 손에 들어 있는데, 이상하게도 뜨겁지 않습니다. 「[smile]…고맙구나. 네 손이라면 이 늙은이도 마음을 놓을 수 있겠다. 끝을 남길지 없앨지는 그때 가서 네가 정하렴.[/smile]」 | 끝 |
| [refuse](../04_Dialogue_Database/dream_garden_4.md#node-refuse) | `gift` 2번 | 노인은 내민 손을 거두지 못한 채 당신의 손을 바라봅니다. 「[sad]세 번째로 내민 손인데, 뿌리치는구나.[/sad]」 웃고는 있는데, 얼굴의 주름이 그제야 모두 보입니다. 「[sad]그러면 내 손이 네게 닿을 일은 없겠지. [slow]네 손은 끝내 내 것이 아니었던 게야.[/slow][/sad]」 | 끝 |
| [tint](../04_Dialogue_Database/dream_garden_4.md#node-tint) | `greet` 3번 | 노인이 당신 손을 자기 손 옆에 나란히 놓습니다. 두 손의 색이 똑같습니다. 「[smile]보기 좋구나. 이것 보렴. 이렇게 두니 [slow]어느 쪽이 누구 손인지[/slow] 나도 잘 모르겠구나.[/smile]」 | `greet` |

### 대화 garden_vesperon

전체 분기: [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) · 기획 메모: [2-15] 호박 정원 — 베스페론 첫 직접 대면(진실 9). B2-4 끝까지 듣기·거부·동료 소원 거래. 첫인사 뒤의 물음은 모두 ask로 돌아온다(거래한 뒤에도 끝까지 들을 수 있다).

- 언제: 구역 진입: 호박 정원 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5 — 꺼짐(`vesperon_heard_out`) 그리고 꺼짐(`vesperon_defied`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `vesperon_met`이면 → `ask`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) | 시작 | 꿈에서 본 바로 그 정원입니다. 이번에는 꿈이 아닌데도 꽃잎이 정말로 공중에 떠 있습니다. 돌 의자 곁에 서 있던 노인이 돌아봅니다. 하얗게 센 머리 위에 가는 금관을 쓰고 있습니다. 「[smile]왔구나, 이번에는 네 발로 걸어서. 앉거라. 이제는 이름을 말해도 되겠지. [drop]베스페론이란다.[/drop] 에셀모어의 왕이었고, 아직도 그렇지.[/smile]」<br>— 자동 판정 `vesperon_sincere`: 왕은 말이 막히지도, 눈을 피하지도 않습니다. 거짓말을 하는 것 같지는 않습니다. 다만 당신 손등에 눈이 갈 때마다, 하려던 말을 한 번씩 삼킵니다. | `b_iren`, `b_isern`, `b_torvan`, `defied`, `hidden`, `why1`, `wick` |
| [ask](../04_Dialogue_Database/garden_vesperon.md#node-ask) | `hidden` 1번; `wick` 1번; `b_torvan` 1번; `b_isern` 1번; `b_iren` 1번 | 노인은 돌 의자 등받이에 손을 얹고 당신을 기다립니다. 꽃잎은 여전히 떨어지지 않습니다. 「더 물어보렴. 여기서는 누구도 너를 재촉하지 않는단다.」 | `b_iren`, `b_isern`, `b_torvan`, `defied`, `hidden`, `leave_be`, `why1`, `wick` |
| [leave_be](../04_Dialogue_Database/garden_vesperon.md#node-leave_be) | `ask` 8번 | 「그러려무나. 이 저녁은 어디로도 가지 않으니, 네가 언제 돌아오더라도 꼭 이대로 있을 게다.」 | 끝 |
| [hidden](../04_Dialogue_Database/garden_vesperon.md#node-hidden) | `greet` 6번; `ask` 6번 | 노인이 웃습니다. 「[smile]늙은이는 늘 조금 남겨 둔다고 했지 않느냐. 내가 남겨 둔 것은, [gold]해를 잡는 손이 꼭 내 손이 아니어도 좋다[/gold]는 말의 뜻이란다. 그날이 오면 너도 알게 될 게다.[/smile]」 | `ask` |
| [why1](../04_Dialogue_Database/garden_vesperon.md#node-why1) | `greet` 1번; `ask` 1번; `b_torvan` 2번; `b_isern` 2번; `b_iren` 2번 | 「[sad]나는 해마다 이름을 읽었단다. 큰 해넘이제 날, 그해에 죽은 이들의 이름을, 백마흔 해 동안. [slow]왕비 리세아. 첫째. 둘째. 셋째. 손자. 스승.[/slow] 사람들은 그걸 슬픔이라 부르더구나. 나는 세금이라 불렀다. 올루네는 묻지도 않고 해마다 거둬 갔으니까.[/sad]」 | `defied`, `why2` |
| [why2](../04_Dialogue_Database/garden_vesperon.md#node-why2) | `why1` 1번 | 「[stern]굶주림도 끝이 두려워서 아픈 것이고, 전쟁도 남의 끝을 가져오겠다는 짓이 아니더냐. 그러니 끝을 뽑아내면 고통은 뿌리째 마를 게다. 나는 올루네의 자리, 하루를 닫는 손의 자리에 앉으려 한단다. [wave]그리고 다시는 닫지 않으마.[/wave][/stern]」 | `defied`, `fade`, `why3` |
| [fade](../04_Dialogue_Database/garden_vesperon.md#node-fade) | `why2` 2번 | 「안다. 그 아이들에게 남은 시간이 모여서 내 손이 되어 줄 테니까. 내가 신이 되는 날에 돌려줄 거란다. 한 사람도, 한순간도 빠뜨리지 않고.」 | `fade2` |
| [fade2](../04_Dialogue_Database/garden_vesperon.md#node-fade2) | `fade` 1번 | 「그 순간에 머무는 거지. 아이는 아이로, 연인은 연인으로, 아프지 않고, [wave]영원히.[/wave]」 노인이 떠 있던 꽃잎 하나를 손끝으로 받칩니다. 「[sad]…그건 사는 게 아니라고 말하고 싶은 얼굴이구나. 너는 아직 젊어서 그 말을 쉽게 하는 거란다.[/sad]」 | `why3` |
| [why3](../04_Dialogue_Database/garden_vesperon.md#node-why3) | `why2` 1번; `fade2` 1번 | 「내가 신이 되고 싶어서 이러는 줄 아느냐. 나는 늙었단다. 끝이 없는 세상만 온다면 해를 잡는 손이 내 손이 아니어도 좋아. 이 말을 기억해 두렴. [slow]그날이 오면 네게 물으마.[/slow]」 노인의 눈이 당신의 손에 머물러 있습니다. | `defied`, `heard` |
| [heard](../04_Dialogue_Database/garden_vesperon.md#node-heard) | `why3` 1번 | 「[smile]끝까지 들어 주어서 고맙구나. 백마흔 해 동안 사람들은 내가 읽는 이름만 들었지, 내 말을 끝까지 들어 준 적은 없었단다. …이제 가 보거라. 정원은 늘 여기 있을 테니.[/smile]」 | 끝 |
| [wick](../04_Dialogue_Database/garden_vesperon.md#node-wick) | `greet` 2번; `ask` 2번 | 노인이 당신의 손을 두 손으로 받쳐 들고 가만히 들여다봅니다. 「…[gold]심지[/gold]가 있구나. 내 자리에 꼭 맞는 손을 네가 가지고 태어났어. 언젠가 그 이야기를 해야겠지만, 오늘은 그만두자꾸나.」 | `ask` |
| [b_torvan](../04_Dialogue_Database/garden_vesperon.md#node-b_torvan) | `greet` 3번; `ask` 3번 | 토르방이 숨을 멈춥니다. 「[smile]돌려주다마다. 내가 신이 되면 그 아이는 다섯 살 그대로, 아픈 데 없이, [wave]언제까지나[/wave] 아버지 곁에 있을 게다.[/smile]」 토르방은 대답하지 않습니다. 배낭끈을 확인하던 손이 매듭 위에 놓인 채 움직이지 않습니다. | `ask`, `why1` |
| [b_isern](../04_Dialogue_Database/garden_vesperon.md#node-b_isern) | `greet` 4번; `ask` 4번 | 「마렌은 셋째 닻이 끊어지던 밤에 벌써 풀려났단다. 지금은 내 탑에서 깨어 있지. 네가 오면 둘을 함께 있게 해 주마. 내 학생과 그 연인을, [wave]언제까지나.[/wave]」 이세른이 무언가 고쳐 말하려고 입을 엽니다. 하지만 문장을 잇지 못합니다. | `ask`, `why1` |
| [b_iren](../04_Dialogue_Database/garden_vesperon.md#node-b_iren) | `greet` 5번; `ask` 5번 | 「[smile]이렌. 내 첫 기사가 되어 줄 아이로구나. 내가 신이 되면 누구보다 너부터 고쳐 주마. [slow]약속한단다.[/slow][/smile]」 이렌의 숨이 멎었다가 돌아옵니다. 그러더니 당신이 보는 앞에서 무릎을 꿇습니다. | `ask`, `why1` |
| [defied](../04_Dialogue_Database/garden_vesperon.md#node-defied) | `greet` 7번; `ask` 7번; `why1` 2번; `why2` 3번; `why3` 2번 | 「[smile]막겠다고. 그래, 그래도 된단다. [wave]문은 늘 열려 있으니까.[/wave][/smile]」 노인의 모습이 웃는 얼굴 그대로 흐려집니다. 떠 있던 꽃잎이 한꺼번에 떨어지기 시작합니다. 그 사이로 정원지기 석상들이 고개를 돌립니다. [slow]하나도 빠짐없이 당신들 쪽입니다.[/slow] | 끝 |

### 대화 spare_anchor

전체 분기: [spare_anchor](../04_Dialogue_Database/spare_anchor.md) · 기획 메모: [3-08] 해시계탑 5층 '닻의 방' — 넷째~일곱째 닻이 무너지는 중. 베스페론의 목소리: 예비 닻 하나면 시간을 번다(B3-2).

- 언제: 구역 진입: 해시계탑 구역 「닻의 방」(`anchor_chamber`) — 꺼짐(`anchors_given`) 그리고 꺼짐(`anchors_left`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/spare_anchor.md#node-greet) | 시작 | 둥근 방에 네 사람이 빛줄기에 묶여 있습니다. 그중 둘은 벌써 반쯤 투명해졌습니다. 바로 위에서 [gold]종이 울리더니,[/gold] 천장에서 목소리가 내려옵니다. 「[wave]들었느냐.[/wave] 너무 빨리 우는구나. 너희가 꼭대기에 닿기 전에 저 둘이 끊어지고, 마지막 종도 울리고 말겠지. …예비 닻이 있단다. 오래된 낙인을 지닌 아이 하나만 서 주면, 한 시간을 벌 수 있지.」 | `iren`, `isern`, `none` |
| [iren](../04_Dialogue_Database/spare_anchor.md#node-iren) | `greet` 1번 | 이렌이 앞으로 나섭니다. 숨이 멎었다가, 다시 이어집니다. 이렌: 「…죽지 않고, 영원히 멈추는 거죠. 제가 원하던 거였어요.」 그러고는 빛에 가만히 손을 대 봅니다. 이렌: 「[smile]따뜻하네요. 이렇게 될 줄은 몰랐는데. 가요. 올라가요. 별은… [fade]다음에.[/fade][/smile]」 | 끝 |
| [isern](../04_Dialogue_Database/spare_anchor.md#node-isern) | `greet` 2번 | 이세른이 빛줄기가 닿는 바닥을 눈으로 재어 봅니다. 이세른: 「[proud]일곱째 점은 내가 계산한 자리야. 그러니 거기 설 사람을 고르라면, 정확히는, 나 말고 답이 없지.[/proud]」 그러고는 당신을 돌아봅니다. 이세른: 「계산은 맞아. 이번에도. [drop]가.[/drop]」<br>— 꺼짐(`isern_memory_restored`)일 때: 이세른이 빛줄기가 닿는 바닥을 눈으로 재어 봅니다. 이세른: 「일곱째 점은, 벽의 글씨가 맞다면, 제가 계산한 자리예요. 그러니 거기 설 사람을 고르라면 정확히는 저 말고 답이 없는 셈이죠.」 그러고는 당신을 돌아봅니다. 이세른: 「계산은 맞아요. 기억은 안 나지만요. [drop]가요.[/drop]」 | 끝 |
| [none](../04_Dialogue_Database/spare_anchor.md#node-none) | `greet` 3번 | 천장의 목소리가 웃습니다. 「그래, 뛰렴. 그럼 나는 너희를 기다리지 않고 [wave]먼저 잡기 시작하마.[/wave]」 위층에서 무언가 무겁게 가라앉는 소리가 납니다. 해가 한 뼘 더 내려앉은 겁니다. | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) | — | 「[smile][wave]내 가장 좋은 학생아,[/wave] 이번에는 끝까지 계산해 보지 않겠느냐. 해가 질 각도를 아는 사람은 세상에 너뿐이란다.[/smile]」 |
| 대화 [isern_maren/heir](../04_Dialogue_Database/isern_maren.md#node-heir) | — | 「[smile][wave]잘 왔다, 아이야.[/wave] 네 자리는 그동안 한 번도 치우지 않았단다.[/smile]」 |
| 대화 [isern_maren/heir](../04_Dialogue_Database/isern_maren.md#node-heir) | 꺼짐(`isern_memory_restored`) | 「[smile][wave]잘 왔다, 아이야.[/wave] 네 자리는 그동안 한 번도 치우지 않았단다.[/smile]」 |
| 대화 [last_bell/free_yielded](../04_Dialogue_Database/last_bell.md#node-free_yielded) | — | 「[sad][slow]…이렇게 생겼었지.[/slow][/sad]」 |

## 이름의 책에 적히는 줄(죽으면)

> 140년 동안 남의 이름을 읽었다.

`data/content/name_lines.json:62`

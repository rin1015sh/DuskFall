# 브루나 오스케 (bruna)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 브루나 오스케, 저녁의 대사제 브루나 |
| 영어 이름 | Bruna Oske |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | `olune_shrine`, `gn_chapel` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [해시계탑](../02_World_and_Maps/gnomon.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립, 파티 합류 가능 |
| 전투 능력 | [저녁의 대사제 브루나](../08_Combat_and_Character_Database/monsters.md#high_priest_bruna) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_bruna`](../10_World_State_and_Flags/flags_def.md#dead_bruna), [`dead_bruna_foe`](../10_World_State_and_Flags/flags_def.md#dead_bruna_foe)이(가) 켜진다. |
| 관련 퀘스트 | [여섯 사람의 이름](../05_Quest_Database/bruna_six.md)(퀘스트 단계 joined (완료), 퀘스트 단계 march, 퀘스트 단계 minded, 퀘스트 단계 named, 퀘스트 시작); [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md)(퀘스트 단계 brewery, 퀘스트 단계 end_bruna_left (완료), 퀘스트 단계 end_bruna_put_down_bell (완료), 퀘스트 단계 end_hp_fought (완료), 퀘스트 단계 left, 퀘스트 단계 putdown, 퀘스트 단계 rang (완료), 퀘스트 단계 silent (완료), 퀘스트 시작); [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 handprint, 퀘스트 단계 handprint_record, 퀘스트 단계 rumor); [잿개울의 치유사](../05_Quest_Database/mq_healer.md)(퀘스트 단계 met (완료), 퀘스트 단계 met_record (완료), 퀘스트 시작); [저녁의 집](../05_Quest_Database/mq_house_of_evening.md)(퀘스트 단계 rumor, 퀘스트 시작); [사당의 무덤](../05_Quest_Database/shrine_graves.md)(퀘스트 단계 fight, 퀘스트 단계 laid (완료), 퀘스트 단계 moved (완료), 퀘스트 단계 song (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 좋아하고 싫어하는 것 | 자비 +1, 희생 +1, 잔혹 -1, 욕심 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 장례를 너무 많이 치러 지친 해넘이 여신의 사제 — 기도에 대답하는 목소리가 여신의 것이 아니다. `docs/story/companions.md:298`
- 원하는 것:** 이 일을 끝내고 쉬기(양조장 '하루 끝'). **필요한 것:** 신이 없어도 자신이 사람들에게 해 온 일에 의미가 있었다고 믿기. `docs/story/companions.md:299`
- 버릇:** 허리의 종을 닦는다(15년째 칠 일이 없다). 욕을 참다가 반쯤 흘린다. 죽은 이에게 말을 건다("또 일어났어? 누워."). 술 종류를 손가락으로 센다. `docs/story/companions.md:300`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 길가 사당 | 64,112 | `bruna` | 동료 | 꺼짐(`bruna_at_march`) | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) | `data/maps/ashbrook_vale.json:762` |
| [해시계탑](../02_World_and_Maps/gnomon.md) | (이름 없는 구역 `chapel`) > 4층 — 종 없는 예배당 | 147,8 | `high_priest_bruna` | 중립 | `bruna_voice_embraced` | [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) | `data/maps/gnomon.json:639` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 52,95 | `bruna` | 동료 | 꺼짐(`bruna_recruited`) 그리고 꺼짐(`dead_bruna`) | [recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md) | `data/maps/vartan_march.json:168` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_bruna`](../10_World_State_and_Flags/flags_def.md#dead_bruna) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`dead_bruna_foe`](../10_World_State_and_Flags/flags_def.md#dead_bruna_foe) | 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 end_hp_fought (완료)<br>이름의 책 `bruna_foe` — 이름의 책에 적힘 |
| [`spared_bruna_foe`](../10_World_State_and_Flags/flags_stuv.md#spared_bruna_foe) | 이름의 책 `bruna_foe` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_bruna/fight_prep](../04_Dialogue_Database/recruit_bruna.md#node-fight_prep) | **전투 시작/적대**: 세력 `restless_dead` |
| [recruit_bruna/song_fail](../04_Dialogue_Database/recruit_bruna.md#node-song_fail) | **전투 시작/적대**: 세력 `restless_dead` |
| [recruit_bruna/join](../04_Dialogue_Database/recruit_bruna.md#node-join) | 동료 영입: 브루나 오스케 |
| [bruna_high_priest/brewery](../04_Dialogue_Database/bruna_high_priest.md#node-brewery) | 평화: 브루나 오스케이(가) 중립이 됨 |
| [bruna_high_priest/fight](../04_Dialogue_Database/bruna_high_priest.md#node-fight) | **전투 시작/적대**: 브루나 오스케와 그 세력 |
| [recruit_bruna_camp/cold](../04_Dialogue_Database/recruit_bruna_camp.md#node-cold) | 동료 영입: 브루나 오스케 |
| [recruit_bruna_camp/join](../04_Dialogue_Database/recruit_bruna_camp.md#node-join) | 동료 영입: 브루나 오스케 |
| [camp_bruna_act1/leaving](../04_Dialogue_Database/camp_bruna_act1.md#node-leaving) | 파티 이탈: 브루나 오스케 |
| [cloister_song/song](../04_Dialogue_Database/cloister_song.md#node-song) | 평화: 세력 `os_cloister` 전체이(가) 중립이 됨 |

## 상황별 대사 전문

### 대화 recruit_bruna

전체 분기: [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) · 기획 메모: [1-10] 잿개울 길가 사당(옛 브리엔 자리)의 장례 사제 브루나. 낙인 = '저녁 손자국'(진실 2), 저녁의 집 소문. 노래나 싸움으로 무덤을 재워도 바로 합류하지 않는다 — '무덤을 두고는 못 가요'(bruna_asked). 여섯 사람의 이름(bruna_names_found — 다리 통행세 판)이나 무덤을 봐 줄 사람(goblins_resettled)이 있어야 떠난다. 마음이 상했으면 바르탄 캠프로(recruit_bruna_camp).

- 언제: 잿개울 골짜기의 브루나 오스케에게 말 걸기(칸 64,112) — 꺼짐(`bruna_at_march`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `bruna_asked`이면 → `waiting`
- 말머리: (`bruna_graves_laid` 또는 `bruna_song_sung`)이면 → `laid`
- 말머리: `bruna_fight_together`이면 → `still_up`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) | `who` 1번; `graves` 2번; `sleep` 1번; `early` 2번 | 「[surprise]거기, 거기 멈춰요, 무덤 밟지 말고. …산 사람이네. 아이고, 다행이다. 오늘 밤엔 산 사람까지 묻을 힘은 없거든요.[/surprise]」<br>— 자동 판정 `knows_olune`: 당신은 사제복의 재 무늬를 알아봅니다. 해넘이의 여신 올루네를 섬기는 장례 사제입니다.<br>— 자동 판정 `bruna_exhausted`: 브루나의 눈 밑이 삽으로 파낸 것처럼 꺼져 있습니다. 말하는 사이에도 두 번이나 선 채로 고개가 떨어집니다. 분명 며칠은 제대로 못 잤을 겁니다. | `ask`, `early`, `graves`, `help`, `leave`, `mark`, `sleep`, `song_offer` |
| [mark](../04_Dialogue_Database/recruit_bruna.md#node-mark) | `greet` 1번; `laid` 2번; `waiting` 5번 | 브루나가 흙 묻은 손으로 당신의 손을 잡고 이리저리 뒤집어 봅니다. 「[sad]…[gold]저녁 손자국[/gold]이네. 경계 쪽에서 가끔 이런 게 묻어 와요, 죽은 사람 몸에. 산 사람한테 생긴 건 못 봤는데. 나도 못 고쳐요. 미안해요.[/sad]」 그렇게 말하면서 브루나는 자기 소매를 손목까지 끌어내립니다.<br>— 자동 판정 `bruna_hides_mark`: 산 사람한테 생긴 건 못 봤다고 말하면서, 브루나는 제 손목부터 가렸습니다. | `hermark`, `who` |
| [who](../04_Dialogue_Database/recruit_bruna.md#node-who) | `mark` 2번; `hermark` 1번 | 「경계 앞 바르탄 영지에 저녁의 집 사람들이 와 있대요. 거긴 뭐든 고친다고들, 아주 그냥 용하다고들 하더라고요. 이런 염—」 브루나는 무덤 쪽을 흘끗 보더니 얼른 입을 닦습니다. 「[surprise]아니, 죄송해요. 올루네께서 들으시면 혼나요.[/surprise]」 | `greet`, `help` |
| [hermark](../04_Dialogue_Database/recruit_bruna.md#node-hermark) | `mark` 1번 | 「[sad]…있어요. 어젯밤에요. 웃기죠, 남의 손자국 닦아 주던 사람한테 이게 묻었으니. 여신께 여쭤는 봤는데, 대답이 없으시네. 요즘 좀 바쁘신가 봐요.[/sad]」 브루나는 웃어 보이려 하지만, 웃음이 끝까지 가지 못합니다. | `who` |
| [graves](../04_Dialogue_Database/recruit_bruna.md#node-graves) | `greet` 2번 | 「[sad]피난민들이에요. 경계 쪽에서 걸어오다 여기서 멈춘 사람들. 신발 보면 알아요, 밑창이 없어. 내가 묻었죠. 근데 요즘은 묻어도 잘 안 누워 있어요. 해가 안 지면 하루가 안 끝나고, 하루가 안 끝나니까… 다 끝난 줄을 모르나 봐요.[/sad]」 | `greet`, `help` |
| [help](../04_Dialogue_Database/recruit_bruna.md#node-help) | `greet` 5번; `who` 2번; `graves` 1번; `early` 1번 | 「[tired]오늘 밤에 또 일어날 거예요. 여섯, 일곱. 혼자 막을 수는 있는데요, 삽도 있고, 기름도 있고… [slow]사실 못 해요.[/slow] 거짓말했네. 사제가.[/tired]」 | `fight_prep`, `leave`, `song_fail`, `song_offer` |
| [fight_prep](../04_Dialogue_Database/recruit_bruna.md#node-fight_prep) | `help` 1번 | 「고마워요, 진짜로. 무덤 사이에 서지 말고 길 쪽에서 받아요, 발목 잡히니까. 기름 등잔은 내 거니까 깨도 돼요. 저 사람들도 불은 싫어하거든요. …아이고, 양반은 못 되네. 저기, 벌써 흙이.」 | 끝 |
| [song_offer](../04_Dialogue_Database/recruit_bruna.md#node-song_offer) | `greet` 3번; `help` 2번 성공 | 같이 부르자는 말에 브루나의 눈이 커집니다. 「[surprise]같이요? …올루네 노래는요, 혼자 부르면 기도고 둘이 부르면 장례예요. 근데 [whisper]여태 나 혼자였거든요.[/whisper] 해 볼래요?[/surprise]」 | `song_fail`, `song_success` |
| [song_success](../04_Dialogue_Database/recruit_bruna.md#node-song_success) | `song_offer` 1번 성공; `song_offer` 2번 성공 | 두 사람의 [wave]노래[/wave]가 무덤 위로 낮게 깔립니다. 들썩이던 흙이 천천히 가라앉습니다. 브루나는 끝줄을 부르다 말고 소매로 얼굴을 문지릅니다. 「[sad]…미안해요, 흙이 들어가서. 저 봐요, 그냥 누워 있네. 형씨들, 잘 자.[/sad]」 | `ask`, `leave` |
| [song_fail](../04_Dialogue_Database/recruit_bruna.md#node-song_fail) | `help` 2번 실패; `song_offer` 1번 실패; `song_offer` 2번 실패 | 노래가 엇나가고, 흙 아래에서 손 하나가 불쑥 올라옵니다. 「[surprise]아이고, 형씨, 누워. 누우라니까! …안 눕네. 괜찮아요, 원래 다 이래요. [shout]칼 들어요![/shout][/surprise]」 | 끝 |
| [still_up](../04_Dialogue_Database/recruit_bruna.md#node-still_up) | 시작 | 「[shout]아직이에요![/shout] 저기 아직 서 있잖아요. 얘기는 다 눕히고 해요, 다 눕히고.」 | 끝 |
| [laid](../04_Dialogue_Database/recruit_bruna.md#node-laid) | 시작 | 브루나가 삽자루에 기대서 무덤을 하나씩 손가락으로 짚어 셉니다. 「[tired]…넷, 다섯, 여섯. 여섯 맞죠? 눈이 침침해서 자꾸 하나가 남아.[/tired]」 | `ask`, `leave`, `mark` |
| [sleep](../04_Dialogue_Database/recruit_bruna.md#node-sleep) | `greet` 6번 | 브루나에게서 웃음이 새어 나옵니다. 「[smile]잠이요? 그건 산 사람들 일이죠. 난 요즘 이분들 시간에 맞춰 살아서, 낮도 밤도 없고 술만 네 종류 있어요. …고마워요. 그런 거 물어봐 준 사람, 오랜만이네.[/smile]」 | `greet` |
| [early](../04_Dialogue_Database/recruit_bruna.md#node-early) | `greet` 7번 | 「[smile]어디를요? 여기 여섯 분을 두고요?[/smile]」 브루나가 삽자루를 두 손으로 고쳐 쥡니다. 「무덤을 두고는 못 가요. 묻은 사람이 가 버리면요, 이분들은 누가 눕혀요.」 | `greet`, `help` |
| [ask](../04_Dialogue_Database/recruit_bruna.md#node-ask) | `greet` 4번; `song_success` 1번; `laid` 1번 | 브루나가 삽을 내려놓으려다가 도로 집어 듭니다. 「가고 싶죠. 나도 신발 멀쩡할 때 좀 걷고 싶어요. 근데 무덤을 두고는 못 가요. 내일이면 또 일어나요, 이분들. [sad]이름을 못 불러 줬거든요.[/sad] 신발도 없이 온 사람들이라 뭘 알 수가 있어야지. [b]다리에서 통행세 대신 벗겨 갔대요, 그걸.[/b] 이런 염—」 | `leave`, `names`, `terms` |
| [terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) | `ask` 1번; `ask` 2번 | 「[surprise]…진짜로요?[/surprise]」 브루나가 무덤 여섯을 한 번 돌아봅니다. 「이름만 있으면 돼요. 이름을 부르고 닫아 주면, 그건 끝난 장례예요. 아니면 여기 눌러앉아 줄 사람. 땅 파는 거 안 싫어하고, 죽은 사람 안 무서워하는. [smile]그런 사람이 있으면 나도 좀 만나게 해 줘요.[/smile]」 | `keeper`, `leave`, `names` |
| [waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) | 시작 | 브루나가 무덤 하나하나의 흙을 삽등으로 두드려 다지고 있습니다. 「[tired]아직은 누워 있어요. 아직은. 혹시 뭐 좀 알아냈어요?[/tired]」<br>— `bruna_names_given`일 때: 브루나가 무덤 앞에 쪼그려 앉아 있습니다. 나무패 여섯 개에 이름이 하나씩 적혀 있습니다. 「조용하죠. 이름 하나에 이렇게 조용해지네, 사람이.」 | `join`, `keeper`, `leave`, `mark`, `names`, `names_cold` |
| [names](../04_Dialogue_Database/recruit_bruna.md#node-names) | `ask` 3번; `terms` 1번; `waiting` 2번 | 당신이 여섯 이름을 불러 줍니다. 메르타, 콜, 하니, 늙은 도브, 윈, 그리고 윈의 동생. 브루나는 무덤 앞에 한 사람씩 서서 그 이름을 다시 부르고, 삽등으로 흙을 한 번 눌러 줍니다. 마지막 이름에서 목이 멥니다. 「[sad]…동생은 이름도 안 적었네. 걔 이름은 내가 지어 줄게요.[/sad]」 | `join`, `leave` |
| [names_cold](../04_Dialogue_Database/recruit_bruna.md#node-names_cold) | `waiting` 3번 | 브루나는 이름 여섯을 다 받아 적고, 한 사람씩 불러 줍니다. 다 끝나고 나서야 당신을 봅니다. 「[sad]고마워요. 이건 진심이에요. 근데 같이는 못 가겠네. 길에서 들은 얘기가 있어요, 당신 얘기. …묻을 사람을 만들고 다니는 사람하고는, 내가 좀 그래요.[/sad] 난 바르탄 캠프로 갈까 봐요. 거기가 더 급하대서.」 | 끝 |
| [keeper](../04_Dialogue_Database/recruit_bruna.md#node-keeper) | `terms` 2번; `waiting` 4번 | 「[surprise]고블린이요? 무덤을?[/surprise]」 브루나가 웃으려다가 맙니다. 「…이야기를 통째로 외우고 다닌다는 그 할매요? 아기들도 꼭 두 번씩 센다면서요. 그런 사람이 지키면, 그럼 되지. 나보다 낫네. 난 자꾸 하나가 남는데.」 | `join`, `leave` |
| [join](../04_Dialogue_Database/recruit_bruna.md#node-join) | `waiting` 1번; `names` 1번; `keeper` 1번 | 브루나가 무덤을 한 번, 길을 한 번 봅니다. 그러고는 허리에 찬 종이 울리지 않게 손으로 꼭 쥐고 일어섭니다. 「[smile]…네. 끝났네요. 그럼 나, 가도 되는 거네. 삽은 두고 갈까 하다가, 가져가요. 길에도 사람은 있으니까.[/smile]」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_bruna.md#node-leave) | `greet` 8번; `help` 3번; `song_success` 2번; `laid` 3번; `ask` 4번; `terms` 3번 | 「조심해요. 해 진 뒤엔… 아, 해가 안 지지. 하여튼 조심해요. 발밑도요.」 | 끝 |

### 대화 bruna_high_priest

전체 분기: [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) · 기획 메모: [C-브루나-3 변형] bruna_voice_embraced — 해시계탑 4층의 저녁의 대사제 브루나(적).

- 언제: 해시계탑의 저녁의 대사제 브루나에게 말 걸기(칸 147,8) — `bruna_voice_embraced`
- 언제: 구역 진입: 해시계탑 구역 「chapel」(`chapel`) · 필요한 인물 `high_priest_bruna` — `bruna_voice_embraced`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bruna_high_priest.md#node-greet) | 시작 | 브루나가 흰 사제복을 입고 계단을 막고 서 있습니다. 허리의 종은 울리지 못하게 천으로 칭칭 감아 두었고, 손등은 호박빛으로 타고 있습니다. 「[tired]왔네요. 올라가지 마요. 해가 지면 다들 죽어요. 장례가 너무 많아. 삽 들 사람도 모자라요. 나 이제 그거 못 해요.[/tired]」 | `brewery`, `fight` |
| [brewery](../04_Dialogue_Database/bruna_high_priest.md#node-brewery) | `greet` 1번 성공; `greet` 2번 성공 | 브루나의 손에서 종이 미끄러집니다. 감아 둔 천이 풀리면서, 종은 바닥에 떨어져 [gold]맑게 웁니다.[/gold] 「[sad]…하루 끝. 하루가 안 끝나면 [tremble]미오는 언제 커서 한잔해.[/tremble][/sad]」 브루나는 다리가 풀린 듯 계단에 주저앉습니다. 「[tired]올라가요. 난 여기서… 장례 노래 연습이나 할게요.[/tired]」 | 끝 |
| [fight](../04_Dialogue_Database/bruna_high_priest.md#node-fight) | `greet` 1번 실패; `greet` 2번 실패; `greet` 3번 | 브루나는 종을 감은 천을 한 번 더 단단히 조입니다. 「[sad]이런 염병, 왜 하필 당신들이에요. [tremble]미안해요. 진짜로.[/tremble][/sad]」 | 끝 |

### 대화 recruit_bruna_camp

전체 분기: [recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md) · 기획 메모: [1-14] 피난민 캠프의 장례 천막 — 브루나의 1막 마지막 기회. 사당에서 함께 떠나지 않았으면 여기 있다(bruna_at_march — 사당에서는 사라짐). 여섯 이름을 가져왔거나 장례를 거들면 합류. 마음이 상했으면 변명하지 않아야 받아 준다.

- 언제: 바르탄 영지의 브루나 오스케에게 말 걸기(칸 52,95) — 꺼짐(`bruna_recruited`) 그리고 꺼짐(`dead_bruna`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) | 시작 | 브루나가 천막 앞에 누운 사람의 얼굴을 젖은 천으로 닦고 있습니다. 「[tired]잠깐만요. 이분 귀 뒤까지만 닦고. …사당은 비웠어요. 올 사람들이 다 여기서 멈추길래, 내가 이리로 왔죠.[/tired]」<br>— (`bruna_names_given` 또는 `bruna_graves_minded`)일 때: 브루나가 천막 앞에 누운 사람의 얼굴을 젖은 천으로 닦고 있습니다. 「[tired]잠깐만요. 이분 귀 뒤까지만 닦고. …사당 여섯 분은 잘 누워 있어요. 덕분에요. 그래서 이리로 왔죠, 여기가 더 급하대서.[/tired]」<br>— `bruna_asked`일 때: 브루나가 천막 앞에 누운 사람의 얼굴을 젖은 천으로 닦고 있습니다. 「[tired]잠깐만요. 이분 귀 뒤까지만 닦고. …무덤 두고는 못 간다고 해 놓고, 왔죠. 사흘 밤을 지켜봤는데 안 일어나더라고요. 그리고 올 사람들이 다 여기서 멈춘대서.[/tired]」 | `carry`, `leave`, `mark`, `names` |
| [names](../04_Dialogue_Database/recruit_bruna_camp.md#node-names) | `greet` 2번 | 브루나가 젖은 천을 든 채로 이름 여섯을 듣습니다. 메르타, 콜, 하니, 늙은 도브, 윈, 윈의 동생. 다 듣고 나서 사당 쪽을 보고 하나씩 도로 불러 줍니다. 「[sad]들렸을 거예요. 해가 안 지면 소리가 멀리 가요. …찾아 줬네, 진짜로.[/sad]」 | `join`, `leave` |
| [mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) | `greet` 1번 | 브루나가 천을 내려놓고 당신 손을 뒤집어 봅니다. 「[sad]…[gold]저녁 손자국[/gold]이네. 죽은 사람 몸에는 가끔 묻어 와요. 산 사람 건 처음 보고. 난 못 고쳐요. 미안해요.[/sad] 저기 흰 천막, 저녁의 집 사람들은 뭐든 고친다던데. 난 거기서 걸어 나온 사람을 못 봤지만.」 | `carry`, `leave` |
| [carry](../04_Dialogue_Database/recruit_bruna_camp.md#node-carry) | `greet` 3번; `mark` 1번 | 둘이서 사람을 옮기고, 흙을 덮고, 다음 사람을 옮깁니다. 넷째쯤에서 브루나가 노래를 부르기 시작합니다. 목이 쉬어서 자꾸 끊깁니다. 「[whisper]올루네의 노래는요, 원래 둘이 불러야 장례가 되거든요.[/whisper]」 | `sung` |
| [sung](../04_Dialogue_Database/recruit_bruna_camp.md#node-sung) | `carry` 1번; `carry` 2번 | 마지막 흙을 덮고 나서야 브루나가 허리를 폅니다. 「[sad]…고마워요. 이름을 다 못 물어봤네, 오늘은.[/sad] 저기, 어디로 가는지는 모르겠는데요. 가는 길에도 묻을 사람은 있을 거잖아요. [whisper]같이 가도 돼요?[/whisper]」<br>— [마음이 상함(호감 0 미만): bruna]일 때: 마지막 흙을 덮고 나서야 브루나가 허리를 폅니다. 「[sad]…고마워요. 이름을 다 못 물어봤네, 오늘은.[/sad] 원래 여기서 같이 가도 되냐고 물으려고 했거든요. 근데 들은 얘기가 있어서, 그 말이 잘 안 나오네. 당신이 한 일이요.」 | `cold`, `excuse`, `join`, `leave` |
| [cold](../04_Dialogue_Database/recruit_bruna_camp.md#node-cold) | `sung` 2번 | 브루나는 한참 동안 손톱 밑의 흙만 파냅니다. 「…그럼 됐어요. 아니, 된 건 아니고요. 그런 일 뒤에도 묻을 사람은 남잖아요. 그건 내가 할게요. [stern]근데 또 그러면, 나 종만 들고 갈 거예요. 말도 안 하고.[/stern]」 | 끝 |
| [excuse](../04_Dialogue_Database/recruit_bruna_camp.md#node-excuse) | `sung` 3번 | 「[sad]그렇겠죠. 다들 있더라고요, 사정이.[/sad]」 브루나가 다음 사람의 얼굴에 젖은 천을 얹습니다. 「여기 분들도 있었어요. 못 물어봤지만.」 | 끝 |
| [join](../04_Dialogue_Database/recruit_bruna_camp.md#node-join) | `names` 1번; `sung` 1번 | 「[smile]삽은 내 거예요. 대신 다른 거 드세요. 무거운 거 많아요.[/smile]」 브루나는 천막 안에 대고 누군가에게 인사를 하고, 한참 만에 짐을 메고 나옵니다. | 끝 |
| [leave](../04_Dialogue_Database/recruit_bruna_camp.md#node-leave) | `greet` 4번; `names` 2번; `mark` 2번; `sung` 4번 | 「조심히 가요. 발밑도 보고.」 | 끝 |

### 대화 bond_bruna_1

전체 분기: [bond_bruna_1](../04_Dialogue_Database/bond_bruna_1.md) · 기획 메모: 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다.

- 언제: 긴 휴식 · 필요한 인물 `bruna` · 우선순위 8 — [favor: bruna_15] 그리고 꺼짐(`bond_bruna_1`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 60 — [favor: bruna_15] 그리고 꺼짐(`bond_bruna_1`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_bruna_1.md#node-greet) | 시작 | 브루나가 당신의 신발을 불가에 뒤집어 놓고 있습니다. 「[smile]젖었길래요. 산 사람 신발 말리는 거, 내가 제일 좋아하는 일이에요. 죽은 사람 신발은 안 마르거든.[/smile]」 | `ask`, `off`, `pal`, `spark` |
| [ask](../04_Dialogue_Database/bond_bruna_1.md#node-ask) | `greet` 1번 | 브루나가 밑창을 두드려 봅니다. 「뒤축 안쪽이 닳았네. 뒤에 오는 사람 자꾸 돌아보는 걸음이에요, 이거. 오래 살겠다. [whisper]아니, 오래 살아요. 부탁이니까.[/whisper]」 | `off`, `pal`, `spark` |
| [spark](../04_Dialogue_Database/bond_bruna_1.md#node-spark) | `greet` 2번; `ask` 1번 | 브루나가 신발을 떨어뜨립니다. 재가 풀썩 일어납니다. 「아, 이런 젠— 아니, 저, 그. [surprise]연기가 매워서요.[/surprise]」 바람은 반대쪽으로 불고 있습니다. 「…신발 한 짝은 내가 갖고 있을게요. 내일도 와서 찾아가요.」 | 끝 |
| [pal](../04_Dialogue_Database/bond_bruna_1.md#node-pal) | `greet` 3번; `ask` 2번 | 「어머, 냄새나는데.」 그러면서 브루나는 벌써 한쪽을 벗었습니다. 둘은 맨발로 앉아 불을 쬡니다. 발가락을 쫙 펴니 하루가 끝난 것 같군요. | 끝 |
| [off](../04_Dialogue_Database/bond_bruna_1.md#node-off) | `greet` 4번; `ask` 3번 | 「그래요, 그럼.」 브루나가 신발을 가지런히 돌려놓습니다. 발끝이 불 쪽을 향하게 놓는 것은 잊지 않습니다. | 끝 |

### 대화 bond_bruna_2

전체 분기: [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) · 기획 메모: 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다.

- 언제: 긴 휴식 · 필요한 인물 `bruna` · 우선순위 8 — [favor: bruna_30] 그리고 `bond_bruna_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_bruna_2`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 60 — [favor: bruna_30] 그리고 `bond_bruna_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_bruna_2`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `spark_bruna`이면 → `heart`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_bruna_2.md#node-greet) | 시작 | 브루나가 술병 하나와 잔 두 개를 들고 옵니다. 「[smile]장례 끝나고 마시는 거 말고, 그냥 마시는 술. 나 그거 한 번도 안 해 봤어요. 오늘 할래요.[/smile]」 | `heart`, `pal` |
| [heart](../04_Dialogue_Database/bond_bruna_2.md#node-heart) | `greet` 1번 | 브루나가 잔을 채우다가 넘칩니다. 「나는요, 사람 끝을 하도 많이 봐서, 좋은 사람을 보면 관 치수부터 떠올라요. 병이죠. 근데 당신은…」 그가 술 묻은 손을 앞치마에 닦습니다. 「[drop]안 떠올라요.[/drop] 자꾸 내일 아침에 뭐 먹을지만 떠올라. [whisper]나 당신 좋아하나 봐요. 어떡해.[/whisper]」 | `no`, `taken`, `yes` |
| [yes](../04_Dialogue_Database/bond_bruna_2.md#node-yes) | `heart` 1번 | 브루나가 웃다가 울고, 울다가 딸꾹질을 합니다. 「[smile]두 개? 두 개씩? 아, 세상에. 나 달걀 진짜 잘 부쳐요.[/smile]」 허리의 종이 흔들립니다. 그는 처음으로 추를 누르지 않습니다. 종소리는 아주 작습니다. | `dark`, `held` |
| [dark](../04_Dialogue_Database/bond_bruna_2.md#node-dark) | `yes` 1번 | 종은 신발 옆에 나란히 놓입니다. 「[whisper]오늘 하루 끝.[/whisper]」 브루나가 속삭입니다. [fade]그리고 정말로 하루가 끝났습니다.[/fade] 아침에는 달걀이 세 개씩 있습니다. | 끝 |
| [held](../04_Dialogue_Database/bond_bruna_2.md#node-held) | `yes` 2번 | 두 사람은 양조장 이야기를 합니다. 통을 몇 개 둘지, 간판을 무슨 색으로 할지. 브루나는 의자를 하나 더 그려 넣습니다. 「[smile]당신 자리. 카운터 안쪽이요.[/smile]」 | 끝 |
| [no](../04_Dialogue_Database/bond_bruna_2.md#node-no) | `heart` 3번 | 「…네. 네, 그럼요.」 브루나가 넘친 술을 닦고 또 닦습니다. 「[smile]친구도 달걀은 먹잖아요. 그쵸? 내일 두 개 부칠게요.[/smile]」 | 끝 |
| [taken](../04_Dialogue_Database/bond_bruna_2.md#node-taken) | `heart` 2번 | 「알죠, 알죠.」 브루나가 잔을 비우고 숨을 크게 내쉽니다. 「[smile]아, 시원하다. 묻어 두면 냄새나거든요, 이런 건. 묻는 게 직업인데 내 건 안 묻을래요.[/smile]」 | 끝 |
| [pal](../04_Dialogue_Database/bond_bruna_2.md#node-pal) | `greet` 2번 | 「살아 있는 사람들을 위하여!」 브루나가 너무 크게 외쳐서 누군가 모포 속에서 투덜댑니다. 「[grin]들었죠? 살아 있네.[/grin]」 | 끝 |

### 대화 bond_bruna_3

전체 분기: [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) · 기획 메모: 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로.

- 언제: 긴 휴식 · 필요한 인물 `bruna` · 우선순위 8 — `bond_bruna_2` 그리고 (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced`) 그리고 꺼짐(`bond_bruna_3`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 60 — `bond_bruna_2` 그리고 (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced`) 그리고 꺼짐(`bond_bruna_3`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [love: bruna]이면 → `love`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_bruna_3.md#node-greet) | 시작 | 브루나가 빈 하늘을 보고 있습니다. 「이십 년을 누가 듣고 있다고 생각하고 살았어요. 근데 이제 아니까요. 그 자리에 아무도 없거나, [sad]아니면 내가 있거나.[/sad] 그럼 난 누구한테 투덜대죠?」 | `off`, `pal` |
| [pal](../04_Dialogue_Database/bond_bruna_3.md#node-pal) | `greet` 1번 | 「[smile]와, 대답하는 신은 처음이네.[/smile]」 브루나는 그 자리에서 신발이 아프다, 죽이 묽다, 비가 온다고 투덜댑니다. 비는 오지 않습니다. 당신은 하나하나 대답해 줍니다. | 끝 |
| [off](../04_Dialogue_Database/bond_bruna_3.md#node-off) | `greet` 2번 | 별은 없습니다. 브루나가 작게 콧노래를 부릅니다. 장례 때 부르는 노래인데 어쩐지 자장가 같습니다. | 끝 |
| [love](../04_Dialogue_Database/bond_bruna_3.md#node-love) | 시작 | 브루나가 손을 불빛에 뒤집어 봅니다. 「나는 끝을 맡은 사람이에요. 그건 신이 있든 없든 안 바뀌더라고. 언젠가 당신 이름도 내가 읽을지 몰라요.」 그가 당신을 봅니다. 「[tremble]그 생각만 하면 도망가고 싶어. 근데 도망가면 아침을 못 먹잖아.[/tremble] 나랑 있어 줄 거예요? 끝까지?」 | `good`, `over` |
| [good](../04_Dialogue_Database/bond_bruna_3.md#node-good) | `love` 1번 | 브루나가 이름의 책을 꺼내 맨 뒷장을 펼칩니다. 빈 줄 둘을 자로 대고 긋습니다. 「[smile]당신 거, 내 거. 붙여 놨어요. 아주 [b]한참[/b] 뒤에 쓸 거예요.[/smile]」 그러고는 책을 깔고 앉습니다. | 끝 |
| [over](../04_Dialogue_Database/bond_bruna_3.md#node-over) | `love` 2번 | 「…네.」 브루나가 종의 추를 엄지로 누릅니다. 「[sad]제가요, 작별 인사는 잘하거든요. 직업이니까. 근데 산 사람한테 하는 건… 이게 처음이네.[/sad] 고마웠어요.」 | 끝 |

### 대화 bruna_bell

전체 분기: [bruna_bell](../04_Dialogue_Database/bruna_bell.md) · 기획 메모: [C-브루나-3] 해시계탑 꼭대기, 마지막 종 직전. 브루나가 종을 칠지(bruna_rang_bell / bruna_silenced_bell).

- 언제: 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 필요한 인물 `bruna` · 우선순위 30 — (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) 그리고 [동행: bruna]
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bruna_bell.md#node-greet) | 시작 | 브루나가 허리에 차고 다니던 종을 풀어 손에 듭니다. 「[sad]이거 장례예요. 세상 통째로. 장례엔 종을 쳐야 하거든요, 하루 끝났다고. …치면 해가 질 거예요. 안 치면, 안 치면 난 또 이거나 닦고 앉았겠죠.[/sad]」 | `rang`, `silent` |
| [rang](../04_Dialogue_Database/bruna_bell.md#node-rang) | `greet` 1번 | [gold]종이 울립니다.[/gold] 15년을 닦기만 한 종인데도 소리는 막힘없이 하늘 끝까지 갑니다. 「[smile]…야, 너 이런 소리였냐.[/smile]」 브루나가 장례 노래를 시작합니다. 둘째 줄에 이르자, 아래 도시 어딘가에서 누군가의 목소리가 따라붙습니다. | 끝 |
| [silent](../04_Dialogue_Database/bruna_bell.md#node-silent) | `greet` 2번 | 브루나는 종을 손바닥에 꼭 쥐고, 소리가 나지 않게 엄지로 추를 누릅니다. 「…그래요. 오늘은 아니네요. 신발은, [fade]신고 있죠, 뭐.[/fade]」 | 끝 |

### 대화 camp_bruna_act1

전체 분기: [camp_bruna_act1](../04_Dialogue_Database/camp_bruna_act1.md) · 기획 메모: 1막 캠프 대화(브루나). 악 루트 이탈 포함.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_bruna_act1.md#node-greet) | `voice` 1번; `refused` 1번; `olune` 1번; `dream` 1번; `bell` 1번; `names` 1번 | 브루나가 허리에 찬 작은 종을 닦고 있습니다. 소리가 나지 않게 엄지로 추를 꼭 누르고 있습니다. 「왜요. 장례 예약이면 다음 달까지 꽉 찼어요.」 | `bell`, `close`, `dream`, `leave`, `leaving`, `names`, `olune`, `refused`, `voice` |
| [voice](../04_Dialogue_Database/camp_bruna_act1.md#node-voice) | `greet` 4번 | 브루나가 닦던 종을 신발 옆에 내려놓습니다. 「[wary]몰라요. 안 물어봤어요, [whisper]물으면 바로 대답할 것 같아서.[/whisper] 들어 보고 마음에 안 들면요, 그 애 열은 누가 내려 준 게 되는 거예요? 도로 물러요?[/wary]」 | `greet` |
| [refused](../04_Dialogue_Database/camp_bruna_act1.md#node-refused) | `greet` 5번 | 브루나는 멀쩡한 신발 끈을 풀었다가 고쳐 맵니다. 「[smile]힘들었죠. 애는 끙끙대지, 나는 해 줄 게 없지, 이런 염— 아니, 죄송해요, 입이. 근데 고마워요. 한 번 불렀으면 계속 불렀을 거예요. 쉽거든요. 삽질보다 훨씬.[/smile]」 | `greet` |
| [olune](../04_Dialogue_Database/camp_bruna_act1.md#node-olune) | `greet` 6번 | 「[smile]하루 닫아 주는 엄마요. 일 끝내고 신발 벗을 때 있죠, 발가락 쫙 펴지고, 아, 오늘은 끝났다. 그게 올루네예요. …요즘은 다들 신발을 못 벗어요. 하루가 안 끝나서.[/smile]」 | `greet` |
| [dream](../04_Dialogue_Database/camp_bruna_act1.md#node-dream) | `greet` 7번 | 「[smile]양조장이요. 동생 헤다랑. 이름도 정했어요, '하루 끝'. 장례 끝나면 다들 한잔하잖아요, 난 평생 남이 따라 주는 것만 봤거든.[/smile]」 그러더니 신이 나서 손가락까지 꼽아 가며 술을 셉니다. 「[grin]흑맥주 하나, 꿀술 하나, 그리고 아주 쓴 거 하나. 쓴 건 장례용.[/grin]」 | `greet` |
| [bell](../04_Dialogue_Database/camp_bruna_act1.md#node-bell) | `greet` 8번 | 브루나가 종을 손바닥에 올려놓고 무게를 달아 보듯 까딱거립니다. 「해가 딱 넘어갈 때 치는 종이거든요, 이게. 해가 안 넘어가니 칠 일이 있나요. 올루네 사제들 종이 15년째 다 이래요. 광만 나요. 거울로 써도 돼, 이제.」 | `greet` |
| [leaving](../04_Dialogue_Database/camp_bruna_act1.md#node-leaving) | `greet` 3번 | 브루나는 벌써 길 떠나는 옷으로 갈아입고 허리에 종을 달고 있습니다. 「난 사람을 묻는 사람이에요. 산 사람을 묶어서 보내는 사람이 아니라. [shake]당신들한텐 종도 안—[/shake]」 거기까지 말하고는 입을 꾹 다뭅니다. 「[sad]…아니에요. 그 말은 안 할래요. 잘 있어요.[/sad]」 | 끝 |
| [leave](../04_Dialogue_Database/camp_bruna_act1.md#node-leave) | `greet` 9번 | 「[smile]잘 자요. 아침까지 일어나지 마요. 아, 아침이 없지.[/smile]」 | 끝 |
| [names](../04_Dialogue_Database/camp_bruna_act1.md#node-names) | `greet` 2번 | 브루나는 아무것도 묻지 않고 책을 받아 펴더니, 종을 한 번 울립니다. 그러고는 이름과, 무엇을 하던 사람인지만 하나씩 읽어 줍니다. 좋은 사람이었는지는 말하지 않습니다. 다 읽은 이름에는 줄을 긋습니다. 「…됐어요. 이제 이건 당신만 아는 이름이 아니에요. 그게 장례예요. 별거 아니죠. 별거 아닌 걸 안 하면 별일이 돼요.」 | `greet` |
| [close](../04_Dialogue_Database/camp_bruna_act1.md#node-close) | `greet` 1번 | 브루나가 두 팔을 활짝 벌립니다. 「[smile]어서 와요, 어서 와. 아이고, 살아 있네. 따뜻한 거 봐.[/smile]」 매번 하는 말인데 매번 정말로 기뻐합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_bruna_act1.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_bruna_act1.md#node-close_end) | `close` 2번 | 브루나는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_bruna_act2

전체 분기: [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) · 기획 메모: 2막 캠프 대화(브루나). '그 밤' = [C-브루나-2] 직후.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 20 — `act2_started` 그리고 꺼짐(`act3_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) | `released2` 1번; `mantle2` 1번; `serei` 1번; `daily` 1번; `names` 1번 | 브루나가 종을 닦지도 않고 그냥 쥐고 있습니다. 옆에 둔 헝겊은 접힌 그대로입니다. 「앉아요. 신발 말리는 중이에요.」 그런데 당신이 보기에 신발은 벌써 말라 있습니다. | `close`, `daily`, `leave`, `mantle`, `names`, `released`, `serei` |
| [released](../04_Dialogue_Database/camp_bruna_act2.md#node-released) | `greet` 3번 | 브루나가 웃으면서 이야기를 시작합니다. 「[smile]칠 일이 생기긴 하더라고요. 딱 한 번. 내가 내 신 장례를 치렀어요. 사제 이십 년에 이런 장례는 또 처음이네. 노래도 끝까지 안 틀리고, [fade]나 진짜 잘했—[/fade][/smile]」 웃던 얼굴 그대로, 뒷말이 나오지 않습니다. | `released2` |
| [released2](../04_Dialogue_Database/camp_bruna_act2.md#node-released2) | `released` 1번 | 「섬기긴 뭘 섬겨요. 사람 묻고, 사람 고치고, 술 팔 거예요. 원래 하던 거. 신이 계실 때도 삽은 내가 들었어요.」 | `greet` |
| [mantle](../04_Dialogue_Database/camp_bruna_act2.md#node-mantle) | `greet` 4번 | 브루나가 빛나는 손을 이리저리 뒤집어 봅니다. 「[tired]뜨겁죠. 이게 신 되는 느낌이면 별로예요, 새 신발보다 별로야. 다들 나한테 기도 안 했으면 좋겠어요. 들리거든요. 다. 지금도 누가 신발 한 짝을 찾아 달래.[/tired]」 | `mantle2` |
| [mantle2](../04_Dialogue_Database/camp_bruna_act2.md#node-mantle2) | `mantle` 1번 | 「모르겠어요. 올루네도 좋아서 맡은 건 아니었을걸요. 관 앞쪽은 꼭 남더라고. 다들 눈치만 보다가, 그냥, 누가 드는 거죠.」 | `greet` |
| [serei](../04_Dialogue_Database/camp_bruna_act2.md#node-serei) | `greet` 5번 | 브루나는 대답하면서 종을 꼭 쥡니다. 「[sad]그 사람이 나예요. 그 목소리를 계속 불렀으면 딱 그렇게 됐을 나. 근데 [whisper]손이 따뜻하더라고요.[/whisper] 이런 젠— …나빠 보였으면 얼마나 좋아요.[/sad]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_bruna_act2.md#node-daily) | `greet` 6번 | 「썼어요. '양조장 터 알아봐 놔, 물 좋은 데로.' 답장 올 리는 없죠, 우린 경계 안이잖아. 부칠 데도 없는데 봉투까지 붙였네.」 | `greet` |
| [leave](../04_Dialogue_Database/camp_bruna_act2.md#node-leave) | `greet` 7번 | 「잘 자요. 신발은 벗고요.」 | 끝 |
| [names](../04_Dialogue_Database/camp_bruna_act2.md#node-names) | `greet` 2번 | 브루나는 책을 받아 불빛 쪽으로 기울이고 [gold]종을 한 번 울립니다.[/gold] 이름과 무엇을 하던 사람인지만 읽는데, 가끔 아는 사람에게 하듯 말을 건넵니다. 「[sad]…고생했다. 누워. 너는, 아이고, [whisper]너는 왜 벌써 여기 있냐.[/whisper][/sad]」 다 읽은 이름에는 줄을 긋습니다. 「됐어요. 이제 당신 혼자 아는 이름 아니에요.」 | `greet` |
| [close](../04_Dialogue_Database/camp_bruna_act2.md#node-close) | `greet` 1번 | 브루나가 두 팔을 활짝 벌립니다. 「[smile]어서 와요, 어서 와. 아이고, 살아 있네. 따뜻한 거 봐.[/smile]」 매번 하는 말인데 매번 정말로 기뻐합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_bruna_act2.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_bruna_act2.md#node-close_end) | `close` 2번 | 브루나는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_bruna_act3

전체 분기: [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md) · 기획 메모: 3막 캠프(브루나).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 30 — `act3_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_bruna_act3.md#node-greet) | `after` 1번; `scared` 1번; `names` 1번 | 브루나가 맨발로 앉아 종을 닦고 있습니다. 오늘은 보이지 않는 안쪽까지 닦습니다. 「왔어요? 내일 입을 옷이 없어서 이거라도 닦네요.」 | `after`, `close`, `leave`, `names`, `scared` |
| [after](../04_Dialogue_Database/camp_bruna_act3.md#node-after) | `greet` 3번 | 「[smile]장례요. 아주 큰 거, 15년 치. 그다음에 술. 흑맥주, 꿀술, 쓴 거, 순서대로 다. 그다음에… 잘 거예요. 맨발로.[/smile]」 | `greet` |
| [scared](../04_Dialogue_Database/camp_bruna_act3.md#node-scared) | `greet` 4번 | 「[smile]에이, 장례 사제는 남들 무서운 날이 일하는 날인데.[/smile]」 브루나는 그렇게 말하며 웃다가 종을 놓칩니다. 「…아, 시발. [tremble]무서워. 무서워 죽겠어.[/tremble]」 말해 놓고는 숨을 길게 내쉽니다. 「[smile]와. 이십 년 참은 건데. 시원하네요, 이거.[/smile]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_bruna_act3.md#node-leave) | `greet` 5번 | 「[smile]잘 자요. 내일 해 지면, 그땐 진짜 밤이에요. 이불 덮는 밤.[/smile]」 | 끝 |
| [names](../04_Dialogue_Database/camp_bruna_act3.md#node-names) | `greet` 2번 | 당신이 말을 꺼내기도 전에 브루나가 손부터 내밉니다. 책을 받아 종을 울리고, 하나씩 읽어 나갑니다. 목이 쉬어 가는데도 한 이름도 건너뛰지 않고, 마지막 이름까지 줄을 긋습니다. 「…됐다. 다들 누웠어요. 내일은 새로 쓸 이름 없게 해요, 우리. 난 빈칸 좋아해요.」 | `greet` |
| [close](../04_Dialogue_Database/camp_bruna_act3.md#node-close) | `greet` 1번 | 브루나가 두 팔을 활짝 벌립니다. 「[smile]어서 와요, 어서 와. 아이고, 살아 있네. 따뜻한 거 봐.[/smile]」 매번 하는 말인데 매번 정말로 기뻐합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_bruna_act3.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_bruna_act3.md#node-close_end) | `close` 2번 | 브루나는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 cloister_song

전체 분기: [cloister_song](../04_Dialogue_Database/cloister_song.md) · 기획 메모: [2-14] 올루네 사원 회랑 문턱. 저녁 예배 줄을 선 채 일어선 사제들(호박 망령 6) — 브루나와 장례 노래를 부르면 전투 없이 눕는다(os_priests_rest). 종교 DC 15, 1막에서 같이 부른 적이 있으면(bruna_song_sung) 12.

- 언제: 구역 진입: 올루네 사원 구역 「cloister_gate」(`cloister_gate`) · 필요한 인물 `bruna` · 우선순위 5 — [동행: bruna] 그리고 꺼짐(`os_priests_rest`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cloister_song.md#node-greet) | 시작 | 회랑 안뜰에 사제복을 입은 것들이 지성소를 향해 줄지어 서 있습니다. 저녁 예배를 드리던 줄 그대로입니다. 브루나는 문턱에서 걸음을 멈춥니다. 「[sad]…정원 무덤이 왜 비었나 했더니. 다들 여기 와 있었어? 신발도 안 벗고. 예배 끝내 줄 사람이 안 와서, 여태.[/sad]」 | `fight`, `off`, `song` |
| [song](../04_Dialogue_Database/cloister_song.md#node-song) | `greet` 1번 성공; `greet` 2번 성공 | 두 사람의 [wave]노래[/wave]가 회랑 기둥 사이를 돕니다. 줄 맨 앞의 사제가 고개를 숙이자 그 옆이, 그 뒤가 따라 숙입니다. 호박빛이 꺼진 사제들은 서 있던 자리에 천천히 눕습니다. 「[sad]하루 닫는다. 고생들 했어, 15년이나. 할매도 누워. 형씨도. …[slow]됐다.[/slow] 신발은 내가 벗겨 줄게.[/sad]」 | 끝 |
| [off](../04_Dialogue_Database/cloister_song.md#node-off) | `greet` 1번 실패; `greet` 2번 실패 | 노래가 둘째 줄에서 어긋나고 맙니다. 그러자 사제들의 고개가 한꺼번에 이쪽으로 돌아옵니다. 눈마다 호박빛이 타고 있습니다. 「[surprise]이런 염— 아니, 너희 말고! 우리가 틀린 게 아니에요, 너무 기다린 거지. [shout]종![/shout] 안뜰에 떨어진 종을 세워요, 종소리는 알아들을 거예요![/surprise]」 | 끝 |
| [fight](../04_Dialogue_Database/cloister_song.md#node-fight) | `greet` 3번 | 브루나가 한숨을 삼키고 소매를 걷습니다. 「[tired]…그럼 빨리 끝내 줍시다. 오래 끌면 저 사람들 무릎만 상해요. 안뜰에 떨어진 종이 셋 있네요. 바로 세우면 울릴 거예요. 그 소리는 저 사람들도 알아들어요.[/tired]」 | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [af_mio/bruna](../04_Dialogue_Database/af_mio.md#node-bruna) | — | 「[smile]식었네요. 진짜로. …이거 고장 난 거 아니에요. 차례를 기다리는 거예요. 누가 다 끝냈을 때, 잘 끝냈을 때 치는 거라서.[/smile]」 |
| 대화 [af_mio/bruna](../04_Dialogue_Database/af_mio.md#node-bruna) | — | 「그때도 쳐요. [slow]그때는 더 크게요.[/slow]」 |
| 대화 [bruna_mio/bruna](../04_Dialogue_Database/bruna_mio.md#node-bruna) | — | 「[surprise]잠깐만요, 제가 한 줄 빼먹었나 봐요. …안 들으시네. 이런 염— 아니, 죄송해요, 어머니.[/surprise]」 |
| 대화 [bruna_mio/bruna](../04_Dialogue_Database/bruna_mio.md#node-bruna) | — | 「저기서 누가 대답을 해요. 자기를 부르래요. 그럼 애가 안 아플 거래요. [whisper]목소리가, 참 다정해요.[/whisper]」 |
| 대화 [bruna_mio/answered](../04_Dialogue_Database/bruna_mio.md#node-answered) | — | 「…고맙다고 해야 하는데요, 이거. 누구 앞으로 해야 할지를 모르겠네.」 |
| 대화 [bruna_mio/refused](../04_Dialogue_Database/bruna_mio.md#node-refused) | — | 「그래요. 그래야죠. 자, 물 더 가져와요. 우물 제일 밑에 있는 걸로, 차가운 거. 밤새 갈아 줄 거니까.」 |
| 대화 [bruna_mio/refused_ok](../04_Dialogue_Database/bruna_mio.md#node-refused_ok) | — | 「[smile]봐요. 신 없이도 되네. 발이 좀 젖을 뿐이지.[/smile]」 |
| 대화 [camp_last_night/bruna](../04_Dialogue_Database/camp_last_night.md#node-bruna) | — | 「종은 닦아 놨고요, 삽은 안 챙겼어요. 내일은 쓸 일 없게 하려고요.」 |
| 대화 [camp_last_night/bruna](../04_Dialogue_Database/camp_last_night.md#node-bruna) | [동료가 가장 많이 본 표식: bruna_mercy] | 「[smile]당신 덕에 장례를 몇 번 덜 했어요. 신발이 덜 닳았더라니까요. 일이 줄어서 기분 좋은 건 또 처음이네.[/smile]」 |
| 대화 [camp_last_night/bruna](../04_Dialogue_Database/camp_last_night.md#node-bruna) | [동료가 가장 많이 본 표식: bruna_sacrifice] | 「[stern]요즘 자꾸 맨 앞에 서죠. 저기요, 저 그런 사람 많이 묻어 봤거든요? 그러지 마요. …아니, 해요. 대신 [slow]나 보이는 데서요.[/slow][/stern]」 |
| 대화 [camp_last_night/bruna](../04_Dialogue_Database/camp_last_night.md#node-bruna) | [동료가 가장 많이 본 표식: bruna_cruelty] | 「당신이 보낸 사람들 이름, 제가 적어 뒀어요. 원망하는 거 아니에요. 술 마시면 잊어버리니까, [whisper]누구 하나는 적어 둬야죠.[/whisper]」 |
| 대화 [camp_last_night/bruna_1](../04_Dialogue_Database/camp_last_night.md#node-bruna_1) | — | 「[grin]아, 시— 아니, 죄송해요. 네, 내일은 휴무예요. 쓰러진 사람한테는 이럴 거예요. '[b]누구 맘대로 누워? 일어나.[/b]' 저한테도요.[/grin]」 |
| 대화 [camp_last_night/bruna_2](../04_Dialogue_Database/camp_last_night.md#node-bruna_2) | — | 「[smile]맥주, 능금주, 꿀술, 그리고 이름 모르는 거. 네 번째가 제일 좋아요. 누가 따라 줬는지만 기억나는 거.[/smile]」 |
| 대화 [camp_last_night/bruna_3](../04_Dialogue_Database/camp_last_night.md#node-bruna_3) | — | 「[smile]했죠. 대답은 없고요. …근데 없으니까 좋더라고요. [whisper]조용한 게 어떤 건지, 이제 아니까.[/whisper][/smile]」 |
| 대화 [camp_last_night/bruna_love](../04_Dialogue_Database/camp_last_night.md#node-bruna_love) | — | 「달걀이요. 네 개. [smile]아니, 큰일 하고 왔으니까 여섯 개.[/smile]」 |
| 대화 [camp_orso_act1/bruna](../04_Dialogue_Database/camp_orso_act1.md#node-bruna) | — | 「[angry]그 손으로 무덤 파 본 적은 있어요?[/angry]」 |
| 대화 [camp_orso_act1/bruna](../04_Dialogue_Database/camp_orso_act1.md#node-bruna) | — | 「그게 더 나쁜 거잖아요, [shake]이런 염—[/shake] 아니, 됐어요.」 |
| 대화 [clash_sayra_bruna/greet](../04_Dialogue_Database/clash_sayra_bruna.md#node-greet) | — | 「묻어 준 게 몇인지는 안 세요?」 |
| 대화 [clash_sayra_bruna/calmed](../04_Dialogue_Database/clash_sayra_bruna.md#node-calmed) | — | 「그럼 돌아오는 놈은 그쪽이 쏴요, 묻는 건 내가 할 테니까.」 |
| 대화 [clash_sayra_bruna/stays](../04_Dialogue_Database/clash_sayra_bruna.md#node-stays) | — | 「[stern]세어 봐요.[/stern]」 |
| 대화 [night_anchor/bruna](../04_Dialogue_Database/night_anchor.md#node-bruna) | — | 「울 뻔했어요. 얘가. 닻 끊길 때 손바닥에서 부르르 하더라고. 15년을 놀았으면서 [smile]일하기 싫은 게 아니었나 봐.[/smile]」 |
| 대화 [night_anchor/bruna](../04_Dialogue_Database/night_anchor.md#node-bruna) | [love: bruna] | 「[whisper]봐요. 얘도 당신 좋아한다니까.[/whisper]」 |
| 대화 [night_anchor/bruna](../04_Dialogue_Database/night_anchor.md#node-bruna) | 꺼짐([favor: bruna_0]) | 「좋은 일 한 거예요. 알죠? 좋은 일은 좋은 일이니까.」 |
| 대화 [night_border/bruna](../04_Dialogue_Database/night_border.md#node-bruna) | — | 「못 벗겠어요. 하루가 끝나야 벗는 건데 안 끝나잖아. 발만 붓네. 이런 염— [smile]…병, 할 뻔했네.[/smile]」 |
| 대화 [night_border/bruna](../04_Dialogue_Database/night_border.md#node-bruna) | [love: bruna] | 「[smile]됐다. 우리는 오늘 끝. 해가 뭐라든.[/smile]」 |
| 대화 [night_border/bruna](../04_Dialogue_Database/night_border.md#node-bruna) | 꺼짐([favor: bruna_0]) | 「자요. 난 좀 있다가.」 |
| 대화 [night_tithe/bruna](../04_Dialogue_Database/night_tithe.md#node-bruna) | — | 「줄에 섰던 사람 거예요. 끈이 한쪽만 꽉 묶였더라고. 급했나 봐. [sad]…이런 건 어디다 묻어요?[/sad]」 |
| 대화 [night_tithe/bruna](../04_Dialogue_Database/night_tithe.md#node-bruna) | [love: bruna] | 「[whisper]있네. 두 짝 다 있네.[/whisper]」 |
| 대화 [night_tithe/bruna](../04_Dialogue_Database/night_tithe.md#node-bruna) | 꺼짐([favor: bruna_0]) | 「오늘은 농담 안 할래요.」 |
| 대화 [olune_last/released](../04_Dialogue_Database/olune_last.md#node-released) | — | 「[sad]…끝까지 안 틀렸다. 들었어? [tremble]안 틀렸다고.[/tremble][/sad]」 |
| 대화 [olune_last/mantle](../04_Dialogue_Database/olune_last.md#node-mantle) | — | 「[sad]난 양조장 하고 싶었는데. 이런 염— …[tremble]하고 싶었는데.[/tremble][/sad]」 |
| 대화 [olune_last/embraced](../04_Dialogue_Database/olune_last.md#node-embraced) | — | 「[sad]미안해요, 어머니. 저는… 대답해 주는 쪽이 좋아요. [whisper]무덤가는 너무 조용했어요.[/whisper][/sad]」 |

## 대화가 끝난 뒤의 한마디

| 대화 | 조건 | 원문 |
|---|---|---|
| [calledan_arrival](../04_Dialogue_Database/calledan_arrival.md) | 조건 없음(항상) | 장례에 웃음소리가 났던 나라예요. 난 그게 좋았어요. |
| [db_arrive](../04_Dialogue_Database/db_arrive.md) | 조건 없음(항상) | 어머, 저거 하루 닫는 종이에요. 물속에서도 치네. …누가 치는 거래요, 저걸? |
| [db_hagen](../04_Dialogue_Database/db_hagen.md) | `db_hagen_rests` | 할배, 누워. 아니, 됐다, 앉아서 자. 오늘은 아무도 안 깨워. 깨우는 놈 있으면 내가 삽으로 때려 줄게. |
| [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | `knows_vesperon_goal` | 세금이라니요. 장례 사제 앞에서 할 말이 따로 있지, 삽자루로 확. …근데요, 나도 그렇게 생각한 적 있어요. 비 오는 날 셋을 묻고 나서. |
| [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) | `gw_kids_moved` | 하나도 안 끌었어요. 다 업었어요, 저 덩치로, 발끝도 안 닿게. …아이고, 이런 염— 먼지예요, 먼지. 눈에 들어갔어요. |
| [lg_after](../04_Dialogue_Database/lg_after.md) | `lg_home_six` | 저 노래 듣고 있으니까 발이 안 시리네요. 오늘은 그걸로 됐어요. |
| [lg_descend](../04_Dialogue_Database/lg_descend.md) | 조건 없음(항상) | 해가 한 번도 안 든 데라 저녁도 반밖에 못 들어왔나 봐요. 그래서 걷는 거예요. 자지도 깨지도 못하고. |
| [lm_arrive](../04_Dialogue_Database/lm_arrive.md) | 조건 없음(항상) | 저 등 좀 봐요, 심지가 없어요. 장례도 마지막엔 등을 끄는데, 여긴 끄는 법을 아예 빼고 만들었나 봐요. |
| [lm_bern](../04_Dialogue_Database/lm_bern.md) | `lm_gloves_given` | 저도 손을 씻고 또 씻던 때가 있어요. 안 지워져요. 다른 데 쓰는 수밖에 없어요. |
| [lm_trick](../04_Dialogue_Database/lm_trick.md) | `lm_heist_returned` | 벽돌 무덤이네요. …저는 저것보다 못한 것도 봤어요. |
| [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) | `nh_mirrors_dark` | 저 종, 음이 틀렸어요. …아, 고치지 마요. 냅둬요. 밥 먹으라는 종이 예쁘게 울려서 뭐 해요. |
| [nh_yuni](../04_Dialogue_Database/nh_yuni.md) | `nh_yuni_free` | 틀린 걸 틀렸다고 했잖아요, 저 나이에. 나는 아직도 술 핑계를 대는데. …늦긴 뭐가 늦어요. |
| [nh_yuni_mill](../04_Dialogue_Database/nh_yuni_mill.md) | 조건 없음(항상) | 저 애, 손이 따뜻해요. 웬만한 사제보다 나아요. …웬만한 사제가 저고요. |
| [sd_wake](../04_Dialogue_Database/sd_wake.md) | 조건 없음(항상) | 저쪽에서 아이가 손을 흔드는데요. 아는 아이예요? |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `banter_god_invoice` | `bruna_goddess_released` | 티스 마르로우: 신 장례 치른 거, 돈은 받았어요?<br>브루나 오스케: 받을 데가 없잖아.<br>티스 마르로우: 내가 청구서 써 줄까요? 목소리 흉내로.<br>브루나 오스케: …써 봐요. 그분 목소리로. |
| `banter_silver_bell` | `orso_confessed` | 브루나 오스케: 은방울, 줬다면서요.<br>오르소 케인: 장례 사제한테 칭찬받으니까 이상하네.<br>브루나 오스케: 칭찬 아니에요. …조금은 맞고. |
| `banter_still_reaching` | `torvan_daughter_left` | 브루나 오스케: 그 애 손이요. 안 차가웠어요.<br>토르방 하르크: 만져 봤나.<br>브루나 오스케: 사제잖아요. 차가운 손은 제가 제일 잘 알아요. 그건 아니었어요.<br>토르방 하르크: …고맙다. |
| `banter_your_mother` | (`tis_mother_tricked` 또는 `tis_mother_let_go` 또는 `tis_mother_exposed`) | 브루나 오스케: …괜찮아?<br>티스 마르로우: 네 가지 대답이 있어요. 어느 걸로 할까요?<br>브루나 오스케: 안 하는 걸로.<br>티스 마르로우: …그건 처음 팔아 보네. |
| `banter_mourner` | 항상 · 맵 바르탄 영지, 잿개울 골짜기, 숲 여울 | 브루나 오스케: 너 지난번 그 과부 장례식에 있었지.<br>티스 마르로우: …조문객이었어요. 아주 진심인.<br>브루나 오스케: 부조는 얼마 했는데.<br>티스 마르로우: … |
| `banter_no_proof` | 꺼짐(`isern_memory_restored`) | 이세른 몰라스: 신은 증명이 안 돼요.<br>브루나 오스케: 당신 기억도 증명이 안 되잖아요.<br>이세른 몰라스: …그건 무슨 뜻이죠.<br>브루나 오스케: 몰라요. 그냥 해 본 소리예요. |
| `banter_stew` | 항상 | 토르방 하르크: 스튜 말이다.<br>브루나 오스케: 짜죠.<br>토르방 하르크: …말하지 마라.<br>브루나 오스케: 장례 사제가 비밀 하나는 잘 지켜요. |
| `banter_list_of_drinks` | 항상 | 브루나 오스케: 아가씨, 술은 뭐 좋아해요?<br>레오닉 바르탄: 포도주를… 한 잔이요. 식사 때.<br>브루나 오스케: 그건 약이고요. 술이요, 술.<br>레오닉 바르탄: …추천해 주십시오. |
| `banter_wheat` | `act2_started` · 맵 호박 평원, 일곱째 관문, 호박 정원 | 브루나 오스케: 15년째 같은 밀밭이에요. 질리지도 않나.<br>이세른 몰라스: 밀은 질리지 않아요.<br>브루나 오스케: 그건 증명했어요?<br>이세른 몰라스: …아니요. 가설이에요. |
| `banter_bell_counts` | `act2_started` | 브루나 오스케: 종이 또 치네.<br>토르방 하르크: 몇 번째지.<br>브루나 오스케: 세지 마요. 종은 세라고 치는 게 아니에요.<br>토르방 하르크: 그럼?<br>브루나 오스케: 오늘은 여기까지. 그 말이에요. |
| `banter_last_street` | `act3_started` · 맵 왕도 칼레단 | 티스 마르로우: 저 사람들, 다 깨면 배고프겠다.<br>브루나 오스케: 15년 치요.<br>티스 마르로우: 빵집부터 깨우자고 해요, 우리. |
| `banter_quiet_city` | `act3_started` · 맵 왕도 칼레단 | 레오닉 바르탄: 수도에 오면 드레스를 입을 줄 알았습니다.<br>브루나 오스케: 지금 옷도 좋아요. 피만 좀 닦으면.<br>레오닉 바르탄: 제 피가 아니라서 예의상 두었습니다. |
| `banter_holding_hands` | 항상 | 브루나 오스케: 손 잡는 거, 우리 사제들이랑 똑같네요.<br>이렌 콜: 저는 보내 드리려고 잡는 게 아니에요.<br>브루나 오스케: 알아요. 그래서 무서운 거예요. |
| `banter_bow_wax` | 항상 | 브루나 오스케: 활은 왜 자꾸 닦아요?<br>사이라 벨: 너는 종을 왜 닦아.<br>브루나 오스케: …칠 일이 없으니까.<br>사이라 벨: 나는 쏠 일이 없었으면 해서. |
| `banter_orel_ash` | `orel_sent_away` | 브루나 오스케: 그 여관, 문지방에 발자국 아직 있을까요?<br>이세른 몰라스: 재 위의 발자국은 바람 한 번이면 없어집니다.<br>브루나 오스케: 안에서 문을 닫아 뒀잖아요, 우리가. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 65% — 「저녁 기도 — 시종들의 기도가 브루나를 지킨다」 | 무릎 꿇으세요. 저녁이 오고 있어요. | `data/monsters/high_priest_bruna.json:1` |
| HP 30% — 「브루나 — 저녁이 입을 연다」 | 들려요? 저한테 노래하고 있어요. | `data/monsters/high_priest_bruna.json:1` |
| 마지막 전투의 약속 발동(상대 vesperon) | 오늘 장례 휴무예요. 전부 다요. | `data/content/vows.json:47` |

## 이름의 책에 적히는 줄(죽으면)

> 이름을 읽어 주던 사람이었다. 이건 누가 읽나.

`data/content/name_lines.json:9`

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `bruna_walked` | 깃발 `bruna_walked_out` | 브루나는 삽을 메고 떠났습니다. 그가 지나간 길가의 무덤에는 모두 이름이 있습니다. 이름의 책에는 아직 비어 있는 줄이 하나 있습니다. |
| `bruna_1` | (깃발 `bruna_mantle_taken` 그리고 깃발 `act3_rite_rewritten`) | 브루나는 끝맺음의 새 신이 되었습니다. 브루나가 원한 자리는 아니었습니다. 신이 되어 처음 일으킨 기적은, 헤다의 꿈에 나타나 양조장 열쇠를 넘겨준 일이었습니다. |
| `bruna_2` | (깃발 `bruna_voice_embraced` 그리고 깃발 `bruna_put_down_bell` 그리고 깃발 `world_sun_set`) | 대사제였던 브루나는 사제복을 벗었습니다. 해가 진 뒤로 그는 남은 생을 모두 장례에 썼습니다. 밀린 15년 치를, [slow]한 사람씩 보내 주었습니다.[/slow] |
| `bruna_3` | (깃발 `bruna_voice_embraced` 그리고 깃발 `world_endless`) | 브루나는 끝나지 않는 저녁의 첫 대사제가 되었습니다. 아무도 죽지 않으니 치를 장례도 없습니다. 그런데도 그는 [slow]지금도 매일 종을 닦습니다.[/slow] |
| `bruna_4` | (깃발 `bruna_rang_bell` 그리고 깃발 `world_sun_set`) | 브루나는 사제복을 벗고 양조장을 열었습니다. 이름은 '하루 끝'입니다. 장례를 부탁받으면 투덜대면서도 갑니다. 쓴 술은 장례식이 있는 날에만 팝니다. |
| `bruna_5` | 깃발 `world_endless` | 양조장 '하루 끝'은 문을 열었지만 손님이 오지 않습니다. 하루가 끝나지 않으니까요. 브루나는 매일 종을 닦습니다. 그리고 매일 쓴 술을 한 잔 따라 [fade]혼자 마십니다.[/fade] |
| `bruna_mio` | 깃발 `mio_keeps_bell` | 방앗간 사당에는 작은 종이 있고, 그 종을 치는 사람도 작습니다. 미오는 종을 치고 나서도 손을 떼지 않습니다. 브루나는 일 년에 한 번 들러 그 소리를 듣습니다. 반음 틀렸다고 말은 하는데, 고치지는 않습니다. |
| `bruna_6` | 항상(앞의 것이 모두 안 맞을 때) | 브루나는 이제 장례 노래만 부릅니다. 기도는 하지 않습니다. 브루나: 「듣는 사람 없어도 돼요. 노래는 원래 죽은 사람 들으라고 부르는 거니까.」 |
| `love_bruna_sun` | 깃발 `world_sun_set` | '하루 끝' 양조장의 카운터 안쪽에는 의자가 둘 있습니다. 문을 닫으면 브루나가 당신의 신발을 벗겨 주고, 당신이 그의 신발을 벗겨 줍니다. 아침은 [smile]늘 달걀입니다.[/smile] |
| `love_bruna_endless` | 깃발 `world_endless` | 하루가 끝나지 않는 세상에서도, 브루나는 문을 닫는 시간을 정했습니다. 당신이 하품을 하면 [slow]그때가 하루의 끝입니다.[/slow] |

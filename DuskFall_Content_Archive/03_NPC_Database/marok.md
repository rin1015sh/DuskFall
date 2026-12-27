# 재망토 단장 마로크 (marok)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 마로크 엘스 |
| 영어 이름 | Commander Marok Els |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ashcloak`, `ashcloak_square` — 공동체 잿빛 망토 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [마로크 엘스](../08_Combat_and_Character_Database/monsters.md#marok_els) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok)이(가) 켜진다. |
| 관련 퀘스트 | [놓은 손](../05_Quest_Database/cq_sayra.md)(퀘스트 단계 accepted, 퀘스트 단계 exiled); [재 망토](../05_Quest_Database/mq_ashcloak.md)(퀘스트 단계 allied, 퀘스트 단계 asked, 퀘스트 단계 end_marok_dead (완료), 퀘스트 단계 forgave); [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 anchors); [일곱 닻](../05_Quest_Database/mq_seven_anchors.md)(퀘스트 단계 list, 퀘스트 단계 list_read, 퀘스트 단계 marok, 퀘스트 시작); [새벽 조각](../05_Quest_Database/sq_dawn_shard.md)(퀘스트 단계 crater, 퀘스트 단계 marok, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **재망토 기사단** (에셀모어 잔당) · 낙인자를 모두 죽여 베스페론이 해를 못 잡게 함. 사실 틀리지 않았다 — 방법이 잔인할 뿐 · 기사단장 마로크 엘스(인간 팔라딘, 61세 — 토르방에게 명령을 전한 그 사람), 부관 사이라 벨(하프엘프 파이터) · 1막 매복에서 말로 휴전(`ashcloak_truce`) → 2막 닻 정보 제공. 3막 수도 공성에서 연합 · 1막 매복에서 몰살(`ashcloak_slain`), 낙인을 3단계까지 번지게 하면 3막에 재적대 · `docs/story/00_overview.md:203`
- · 토르방 — 관문 폐쇄 명령의 출처 · **받아들이되 고침** · 명령은 천문원 경고를 들고 온 왕실 기사 **마로크 엘스**(지금의 재망토 기사단장)가 전함. 경고는 **반만 사실** — 그 시각 빠져나온 이 중 소수만 낙인을 지녔다. 토르방은 반쪽짜리 진실 때문에 문을 닫았다. 1막 옛 대장 보르스 데일은 "명령은 위에서 왔다"까지만 알고, 그 위가 마로크라는 건 1막 매복/2막 재망토 야영지에서 이어짐 · `docs/story/00_overview.md:294`
- 새 몬스터(2막): **황혼 물든 마법사**(CR 3~5, 바탕 priest·cultist_fanatic — 같은 주문 반복 AI), **부원장 오스렐**(CR 6), **재망토 단장 마로크**(CR 7, 바탕 bandit_captain + 팔라딘 주문), **재망토 기사 2막판**(CR 3), **정원 수호자**(CR 4, 바탕 돌 골렘 약화판), **종 지기**(CR 5, 바탕 와이트), **세레이 담**(CR 5, 바탕 priest). 기존: 와이번, 흉조 사냥개. `docs/story/02_act2.md:458`
- 대화: `calledan_factions` — greet → ashcloak(`act3_with_ashcloak`, `!dead_marok`) / **ashcloak_heir**(마로크가 죽었으면 — 늙은 기사가 단장의 약속을 지킨다, 같은 플래그) / house(`act3_with_house`, `!dead_serei`) / **house_heir**(세레이가 죽었으면 오렐이 원장의 열쇠로 — 같은 플래그) / house_seized / osrel(`observatory_calmed` + alone, `!dead_osrel`) / alone. (2026-12-15: 죽은 지도자가 다시 나오지 않게 함) `docs/story/03_act3.md:107`
- 원하는 것:** 단장 마로크에게 버림받지 않기, 그리고 쏘아야 할 때 쏠 수 있는 사람이기. **필요한 것:** 15년 전 놓은 손을 말하고, 이번엔 활 대신 손을 잡기. `docs/story/companions.md:528`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 재망토 야영지 | 82,13 | `marok` | 중립 | 항상 | [marok_camp](../04_Dialogue_Database/marok_camp.md) | `data/maps/amber_fields.json:923` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 63,70 | `marok_square` | 중립 | `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | [st_marok_square](../04_Dialogue_Database/st_marok_square.md) | `data/maps/calledan.json:3293` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 end_marok_dead (완료)<br>이름의 책 `marok` — 이름의 책에 적힘 |
| [`spared_marok`](../10_World_State_and_Flags/flags_stuv.md#spared_marok) | 이름의 책 `marok` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [marok_camp/fight](../04_Dialogue_Database/marok_camp.md#node-fight) | **전투 시작/적대**: 재망토 단장 마로크와 그 세력 |

## 상황별 대사 전문

### 대화 marok_camp

전체 분기: [marok_camp](../04_Dialogue_Database/marok_camp.md) · 기획 메모: [2-06] 재망토 야영지. 단장 마로크 엘스. 일곱 닻(진실 8의 반쪽)·아들 카스(일곱째 관문의 닻)·새벽 조각·동맹. 1막 B1-3에 따라 갈래.

- 언제: 호박 평원의 마로크 엘스에게 말 걸기(칸 82,13) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/marok_camp.md#node-greet) | `accepts` 1번; `exiled` 1번; `anchors` 2번; `son` 1번; `torvan` 1번; `truce` 1번 | 재로 물든 천막들 사이에서, 늙은 기사가 지도 위에 돌을 하나씩 올려놓고 있습니다. 당신이 들어서자 고개를 듭니다. 「반쪽 해. 너희가 그 낙인자들인가. 앉아라. 오늘은 활 안 겨눈다.」<br>— `ashcloak_allied`일 때: 마로크가 지도 위의 돌 하나를 손가락으로 누른 채 고개를 듭니다. 「왔나. 앉게. 물을 게 있으면 지금 묻고.」 | `allied`, `anchors`, `kas_cut`, `leave`, `sayra`, `son`, `tl_muster`, `tl_wind`, `torvan`, `truce`, `vengeance`, `wary` |
| [sayra](../04_Dialogue_Database/marok_camp.md#node-sayra) | `greet` 5번 | 마로크가 고개를 들다가 사이라를 봅니다. 「[surprise]사이라. 살아 있었구나. 편지는—[/surprise]」 사이라가 말없이 왼손 장갑을 벗습니다. 손등에 [gold]잿빛 반원[/gold]이 있습니다. 사이라: 「[sad]단장님. …저도예요.[/sad]」 지도 위의 돌을 움켜쥔 마로크의 손마디가 하얗게 질립니다. 「[sad][slow]너도냐.[/slow][/sad]」 | `accepts`, `exiled` |
| [accepts](../04_Dialogue_Database/marok_camp.md#node-accepts) | `sayra` 1번 성공; `sayra` 2번 성공 | 마로크가 움켜쥐었던 돌을 내려놓습니다. 「[sad]번지지 않는 한. …번지지 않는 한, [slow]너는 사이라다.[/slow][/sad]」 목소리가 갈라지지만 그는 멈추지 않습니다. 천막 밖까지 들리게 말합니다. 「[stern]낙인은 쏜다. 그 맹세는 내가 세웠다. [b]오늘 내가 어긴다.[/b] 밖에 다들 들었나.[/stern]」 | `greet` |
| [exiled](../04_Dialogue_Database/marok_camp.md#node-exiled) | `sayra` 1번 실패; `sayra` 2번 실패; `sayra` 3번 | 「[stern]…가라. 맹세대로면 쏴야 하는데 손이 안 움직인다. 이 야영지에 다시 오지 마라.[/stern]」 마로크가 등을 돌립니다. 사이라가 그 등에 대고 대답합니다. 사이라: 「[sad][tremble]…네. 단장님.[/tremble][/sad]」 | `greet` |
| [vengeance](../04_Dialogue_Database/marok_camp.md#node-vengeance) | `greet` 1번 | 지도 위를 오가던 마로크의 손이 멈춥니다. 「[sad]열네 살에 나를 따라왔다. 딸 같은 아이였다.[/sad]」 그가 천천히 일어섭니다. 천막 밖에서는 기사들이 칼에 손을 얹습니다. 「[stern]할 말이 있으면 해라. [drop]짧게.[/drop][/stern]」 | `fight`, `forgave`, `tl_rite` |
| [forgave](../04_Dialogue_Database/marok_camp.md#node-forgave) | `vengeance` 1번 성공; `tl_rite` 1번 | 마로크가 도로 자리에 앉습니다. 「[tired]…우리가 늘 먼저 겨눴지. 그래. 그게 우리 방식이었다. 죽인 사람 앞에 고개 숙이러 온 놈은 15년 동안 없었다. 앉아라. [slow]사이라 몫까지 들어라.[/slow][/tired]」 | `anchors` |
| [fight](../04_Dialogue_Database/marok_camp.md#node-fight) | `vengeance` 1번 실패; `vengeance` 2번; `vengeance` 3번 실패 | 「[shake]너 같은 개자식한테 죽으라고 키운 애가 아니다.[/shake]」 마로크가 탁자를 밀치자 지도 위의 돌들이 바닥으로 쏟아집니다. 「[shout]재망토! 칼 뽑아라.[/shout]」 | 끝 |
| [anchors](../04_Dialogue_Database/marok_camp.md#node-anchors) | `greet` 2번; `forgave` 1번 | 「[gold]일곱 사람.[/gold] 해를 지평선에 묶은 말뚝이다. 왕이 골랐고, 천문원이 박았다. 하나는 끊어졌다. 너희 손등에 해 조각이 박힌 그 밤에. 여섯을 마저 끊으면 해가 진다. 우린 15년을 그걸로 버텼다.」<br>— `ashcloak_allied`일 때: 「[gold]일곱 사람[/gold]일세. 해를 지평선에 묶은 말뚝이지. 왕이 골랐고, 천문원이 박았네. 하나는 끊어졌어. 자네들 손등에 해 조각이 박힌 그 밤에. 여섯을 마저 끊으면 해가 지네. 우린 15년을 그걸로 버텼어.」 | `greet`, `son` |
| [son](../04_Dialogue_Database/marok_camp.md#node-son) | `greet` 3번; `anchors` 1번 | 「있다. 관문 탑 꼭대기. [b]카스 엘스.[/b]」 마로크가 지도 위의 돌 하나를 손에 쥡니다. 「[sad]…내 아들이다. 왕을 믿고 자원했지. 15년째 그 자리 앞까지 올라갔다가 내려온다. [slow]난 못 끊는다.[/slow] 너희가 해 다오.[/sad]」<br>— `ashcloak_allied`일 때: 「있네. 관문 탑 꼭대기. [b]카스 엘스.[/b]」 마로크가 지도 위의 돌 하나를 손에 쥡니다. 「[sad]…내 아들일세. 왕을 믿고 자원했지. 15년째 그 자리 앞까지 올라갔다가 내려오네. [slow]난 못 끊어.[/slow] 자네들이 해 주게.[/sad]」 | `greet` |
| [torvan](../04_Dialogue_Database/marok_camp.md#node-torvan) | `greet` 4번 | 토르방: 「[stern]명령서. 당신 서명이었다.[/stern]」 마로크: 「일곱째 관문 경비병인가. …그날 안쪽에 내 아들이 있었다.」 토르방: 「[sad][b]딸이 있었다.[/b][/sad]」 마로크: 「문은.」 토르방: 「[stern]닫았다. 명령대로.[/stern]」 두 사람은 그 이상 아무것도 묻지 않습니다. | `greet` |
| [truce](../04_Dialogue_Database/marok_camp.md#node-truce) | `greet` 6번 | 「사이라가 자네들 얘기를 했네. 말로 활을 내리게 했다고.」 마로크가 작은 함을 열어 보입니다. 안에 [gold]호박빛 조각[/gold] 하나가 들어 있습니다. 「셋째 닻이 끊어질 때 떨어진 해 조각이네. 멈춘 사람 [b]하나[/b]를 깨우지. 깨울 사람이 있으면 쓰게. 마지막 저녁엔 같이 서세. 수도에서.」 | `greet` |
| [allied](../04_Dialogue_Database/marok_camp.md#node-allied) | `greet` 7번 성공 | 「물러선 놈들끼리라. …좋네. 수도에서 보세. 자네들 그 표식이 번지지 않는다면.」 | `greet` |
| [wary](../04_Dialogue_Database/marok_camp.md#node-wary) | `greet` 7번 실패 | 「[stern]말은 잘하는군. 그날 물러선 게 뜻이었나, 겁이었나. 난 모른다. 모르는 놈하고는 등을 안 맞댄다.[/stern]」 마로크는 다시 지도로 눈을 돌립니다. 그 이야기는 끝났다는 뜻일 겁니다. | `greet` |
| [leave](../04_Dialogue_Database/marok_camp.md#node-leave) | `greet` 9번 | 마로크는 벌써 지도에서 다음 돌을 옮기고 있습니다. 「해 조심하고.」 | 끝 |
| [kas_cut](../04_Dialogue_Database/marok_camp.md#node-kas_cut) | `greet` 8번 | 마로크가 지도에서 돌 하나를 치우고, 그 빈자리를 손바닥으로 덮습니다. 「[sad]…고맙다. [slow]그 아이가, 무슨 말을 하던가.[/slow][/sad]」 | `kas_word` |
| [kas_word](../04_Dialogue_Database/marok_camp.md#node-kas_word) | `kas_cut` 1번 | 마로크가 고개를 끄덕이려다 맙니다. 손바닥은 아직 지도 위 그 자리를 덮고 있습니다. 천막 밖에서 기사들이 하나씩 등을 돌려 섭니다. | `greet` |
| [tl_wind](../04_Dialogue_Database/marok_camp.md#node-tl_wind) | `greet` 10번 | 마로크가 지도에서 눈을 떼고 당신 얼굴을 봅니다. 「스무 해 버릇이다. 젊은 놈들은 바람 때문인 줄 안다.」 그러고는 발치에 있던 화살통을 당신 쪽으로 밀어 줍니다. 「눈이 좋은 놈한테 주려고 남겨 둔 거다.」<br>— `ashcloak_allied`일 때: 마로크가 지도에서 눈을 떼고 당신 얼굴을 봅니다. 「스무 해 버릇일세. 젊은 놈들은 바람 때문인 줄 알지.」 그러고는 발치에 있던 화살통을 당신 쪽으로 밀어 줍니다. 「눈이 좋은 사람한테 주려고 남겨 둔 걸세. 가져가게.」 | `greet` |
| [tl_muster](../04_Dialogue_Database/marok_camp.md#node-tl_muster) | `greet` 11번 | 당신의 말에 천막 밖의 기사 하나가 저도 모르게 발뒤꿈치를 붙입니다. 마로크가 코로 숨을 내쉽니다. 웃은 것 같기도 합니다. 「[smile]쉬어. …그 말 들은 지 오래됐군. 여기 놈들은 이제 신고도 안 해. 다들 죽을 날만 세니까.[/smile]」 | `greet` |
| [tl_rite](../04_Dialogue_Database/marok_camp.md#node-tl_rite) | `vengeance` 3번 성공 | 당신은 사이라의 이름을 세 번 부릅니다. 세 번째에는 재망토 기사들이 함께 부릅니다. 칼자루를 쥐고 있던 마로크의 손이 스르르 미끄러져 내립니다. | `forgave` |

### 대화 st_marok_square

전체 분기: [st_marok_square](../04_Dialogue_Database/st_marok_square.md)

- 언제: 왕도 칼레단의 마로크 엘스에게 말 걸기(칸 63,70) — `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_marok_square.md#node-greet) | 시작 | 「여기가 근위대 사열 자리였네. 나는 저 끝, 셋째 돌에 섰지. 지금 서 보니 돌이 좀 내려앉았군.」 | `q0`, `q1` |
| [q0](../04_Dialogue_Database/st_marok_square.md#node-q0) | `greet` 1번; `q1` 1번 | 「열다섯 해 동안 쏜 화살 수를 아네. 자네들이 문을 열면, 그 수를 왕께 고하고 나서 후회할 참일세.」 | `q1` |
| [q1](../04_Dialogue_Database/st_marok_square.md#node-q1) | `greet` 2번; `q0` 1번 | 「그때는 [drop]내가 쏘겠네.[/drop] 자네들 먼저. 그게 부탁이라면 부탁이고.」 그가 당신 어깨를 툭 칩니다. 손이 무겁습니다. | `q0` |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「마로크 — 재망토를 부른다」 | 재망토! 내 뒤로 서라. 아직 안 끝났다. | `data/monsters/marok_els.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 해를 되돌리려고 재를 뒤집어썼다.

`data/content/name_lines.json:38`

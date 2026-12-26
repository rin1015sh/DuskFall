# 오렐 수사 (orel)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 오렐 수사 |
| 영어 이름 | Brother Orel |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `house`, `calledan_folk` — 공동체 저녁의 집, 칼레단 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 가능 |
| 거래 | [저녁의 집 물품](../07_Item_and_Equipment_Database/shops.md), [느린 해 여관 물건](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel)이(가) 켜진다. |
| 관련 퀘스트 | [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 cure); [저녁의 집](../05_Quest_Database/mq_house_of_evening.md)(퀘스트 단계 iren, 퀘스트 단계 lord, 퀘스트 단계 offer, 퀘스트 시작); [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md)(퀘스트 단계 sends, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 대화: `calledan_factions` — greet → ashcloak(`act3_with_ashcloak`, `!dead_marok`) / **ashcloak_heir**(마로크가 죽었으면 — 늙은 기사가 단장의 약속을 지킨다, 같은 플래그) / house(`act3_with_house`, `!dead_serei`) / **house_heir**(세레이가 죽었으면 오렐이 원장의 열쇠로 — 같은 플래그) / house_seized / osrel(`observatory_calmed` + alone, `!dead_osrel`) / alone. (2026-12-15: 죽은 지도자가 다시 나오지 않게 함) `docs/story/03_act3.md:106`
- 계기: 오렐 수사 클릭 `docs/story/01_act1.md:383`
- 등장: 오렐 수사(인간 priest_acolyte, friendly, 세력 `house`), 이렌 콜(아스트란 팔라딘 — 입구 경비, indifferent, 세력 `house` — 이 장면에선 말 걸면 "수사님께 말씀하세요." 한 줄) `docs/story/01_act1.md:385`
- 악: 오렐 수사(상점 `shop_house` — 저녁의 집 물품: 마비·수면 계열 소모품), 수사들 `docs/story/02_act2.md:98`
- 오렐: "다시 뵙네요. 저녁은 기다린다고 했지요." / "We meet again. I said the evening waits." `docs/story/02_act2.md:103`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 출장 수도원 | 20,46 | `orel` | 중립 | `act1_refugees_given` 그리고 꺼짐(`dead_orel`) | [orel_house_shop](../04_Dialogue_Database/orel_house_shop.md) | `data/maps/amber_fields.json:580` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `inn_common`) > 여관 '느린 해' | 13,112 | `inn_orel` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`) | [calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md) | `data/maps/calledan.json:481` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 저녁의 집 출장소 | 24,70 | `orel` | 중립 | 항상 | [house_outpost](../04_Dialogue_Database/house_outpost.md) | `data/maps/vartan_march.json:347` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`) — 인물·적 등장 조건<br>이름의 책 `orel` — 이름의 책에 적힘 |
| [`spared_orel`](../10_World_State_and_Flags/flags_stuv.md#spared_orel) | 이름의 책 `orel` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 orel_house_shop

전체 분기: [orel_house_shop](../04_Dialogue_Database/orel_house_shop.md) · 기획 메모: [2-02] 악 루트 거점 출장 수도원 — 오렐 수사. 상점 shop_house(마비·수면 계열).

- 언제: 호박 평원의 오렐 수사에게 말 걸기(칸 20,46) — `act1_refugees_given` 그리고 꺼짐(`dead_orel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/orel_house_shop.md#node-greet) | 시작 | 「[smile]다시 뵙네요. 저녁은 기다린다고 말씀드렸지요. 필요한 것은 모두 갖추어 두었습니다. 잠이 필요하시면, [slow]잠도요.[/slow] …병에 담긴 거지만요.[/smile]」 | `bye`, `revived`, `shop` |
| [shop](../04_Dialogue_Database/orel_house_shop.md#node-shop) | `greet` 1번 | 「천천히 고르십시오. 저녁의 집은 누구도 서두르게 하지 않습니다.」 | 끝 |
| [revived](../04_Dialogue_Database/orel_house_shop.md#node-revived) | `greet` 2번 | 「돌아오셨군요. 저녁이 함께하시기를. …더 주무셔도 되는데요.」 | 끝 |
| [bye](../04_Dialogue_Database/orel_house_shop.md#node-bye) | `greet` 3번 | 「저녁은 기다립니다. 저녁이 함께하시기를.」 | 끝 |

### 대화 calledan_inn_orel

전체 분기: [calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md) · 기획 메모: [3-S02] 칼레단 여관 거점 — 오렐 수사(악 루트). 상점 shop_calledan, 들판 소식.

- 언제: 왕도 칼레단의 오렐 수사에게 말 걸기(칸 13,112) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) | `still` 1번; `vartan` 1번; `gob` 1번; `tl_ash` 1번; `turned` 1번; `meant` 1번 | 「어서 오십시오. 저녁의 집은 누구도 서두르게 하지 않습니다. 침상은 데워 두었습니다.」 외워 둔 인사가 텅 빈 여관에 울립니다. 오렐도 그 소리를 들었는지 목소리를 낮춥니다. 「…왕의 손님들이 묵으실 거래서요. 여기선 침상이 식지를 않더라고요.」 | `bye`, `gob`, `letters`, `revived`, `shop`, `still`, `tl_ash`, `vartan` |
| [shop](../04_Dialogue_Database/calledan_inn_orel.md#node-shop) | `greet` 1번 | 「천천히 고르십시오. 저녁의 집은 누구도 서두르게 하지 않습니다.」 | 끝 |
| [revived](../04_Dialogue_Database/calledan_inn_orel.md#node-revived) | `greet` 6번 | 「[smile]돌아오셨군요. 저녁이 함께하시기를. …꼭대기에서도 이렇게 다시 뵈면 좋겠어요.[/smile]」 | 끝 |
| [still](../04_Dialogue_Database/calledan_inn_orel.md#node-still) | `greet` 3번 | 차를 따르던 오렐의 손이 멎습니다. 「[wary]고요골은 불탔습니다. 재망토의 소행입니다. 저녁의 집은 불을 내지 않습니다. [whisper]…그렇게 말씀드리라고 들었어요.[/whisper] 나오신 분이 몇 안 된다는 것도요.[/wary]」 그는 다시 차를 따르기 시작합니다. 하지만 잔은 아까부터 가득 차 있습니다. | `greet` |
| [vartan](../04_Dialogue_Database/calledan_inn_orel.md#node-vartan) | `greet` 4번 | 「영주님께서는 영지 분들을 모시고 경계 안으로 드셨습니다. 왕께 올릴 것이 있으시답니다.」 베개를 두드리던 손이 점점 느려집니다. 「[sad]…영지는 반쯤 저녁에 잠겼대요. 무엇을 올리시는지는, 외울 문장을 못 받았어요.[/sad]」 | `greet` |
| [gob](../04_Dialogue_Database/calledan_inn_orel.md#node-gob) | `greet` 5번 | 「농가에서 버섯을 보내 주셨습니다. 정성에 감사드립니다.」 오렐이 바구니 밑에서 쪽지를 꺼내 읽어 줍니다. 「'할매가 그랬다, 먹고 이겨라.' …고블린 분들 인사에는 답하는 문구가 없어요. 뭐라고 하면 좋을까요?」 | `greet` |
| [bye](../04_Dialogue_Database/calledan_inn_orel.md#node-bye) | `greet` 7번 | 「저녁은 기다립니다. 저녁이 함께하시기를.」 | 끝 |
| [tl_ash](../04_Dialogue_Database/calledan_inn_orel.md#node-tl_ash) | `greet` 8번 | 오렐의 빗자루가 멎습니다. 「[wary]…벌레가 들어서요.[/wary]」 재를 쓸어 낼 것처럼 문지방으로 가더니, 막상 쓸지는 않습니다. 「[smile]원장님께는 벌레가 없다고 말씀드리겠습니다. [whisper]오늘 밤은요.[/whisper][/smile]」 | `greet` |
| [letters](../04_Dialogue_Database/calledan_inn_orel.md#node-letters) | `greet` 2번 | 오렐이 빗자루를 벽에 세우려고 합니다. 빗자루는 두 번이나 넘어지고 세 번째에야 겨우 섭니다. 「[sad]…거짓말은 한 줄도 안 썼습니다. 그게 더 나쁘다는 건 요즘 알았어요. 원장님이 물으셔서 대답했어요. 저는, 묻는 말에 대답하는 사람이라서요.[/sad]」 | `meant`, `out`, `quiet`, `turned` |
| [turned](../04_Dialogue_Database/calledan_inn_orel.md#node-turned) | `letters` 1번 | 오렐의 펜이 첫 글자에서 멈추고, 다시 찍은 잉크도 쓰기 전에 말라 버립니다. 「[sad]…거짓말은 써 본 적이 없어서요. 글씨가 예쁘게 안 나오네요.[/sad]」 그래도 그는 끝까지 쓰고 봉투를 봉합니다. 「원장님은 아실 거예요. 그래도 보낼게요.」 | `greet` |
| [meant](../04_Dialogue_Database/calledan_inn_orel.md#node-meant) | `letters` 2번 성공 | 「[sad]네. …지금도요. 그런데 요즘은 잠에서 깨는 소리가 들렸으면 좋겠어요. 코 고는 소리도요. 이상하죠.[/sad]」 빈 침상들을 바라보던 오렐이 당신에게 열쇠 하나를 내밉니다. 「창고예요. 필요한 만큼 가져가세요. [whisper]이건 편지에 안 써요.[/whisper]」 | `greet` |
| [quiet](../04_Dialogue_Database/calledan_inn_orel.md#node-quiet) | `letters` 2번 실패 | 「[sad]…모르겠어요. 저는 진심으로 한 일이 제일 많이 틀려서요. 문구는 틀린 적이 없는데.[/sad]」 | `greet` |
| [out](../04_Dialogue_Database/calledan_inn_orel.md#node-out) | `letters` 3번 | 오렐이 앞치마를 풀어 접습니다. 나가면서 문지방에 뿌려 둔 재를 밟는 바람에, 거기 자기 발자국이 남습니다. 오렐은 그 발자국을 가만히 내려다봅니다. 「…침상은 데워 두었습니다. 저녁은 기다립니다. [fade]저녁이…[/fade]」 외운 문구가 거기서 끊깁니다. | 끝 |

### 대화 house_outpost

전체 분기: [house_outpost](../04_Dialogue_Database/house_outpost.md) · 기획 메모: [1-16] 바르탄 영지의 저녁의 집 출장소. 오렐 수사. '치료' 제안(표면 목표 1), 헌납의 실마리, 이렌 첫 등장.

- 언제: 바르탄 영지의 오렐 수사에게 말 걸기(칸 24,70) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/house_outpost.md#node-greet) | `cure` 2번; `free` 1번; `what` 1번; `convoy` 1번; `rehearsed` 1번; `iren` 1번 | 「[smile]어서 오십시오. 지치셨지요. 저녁의 집은 누구도 서두르게 하지 않습니다. 차 한 잔 드릴까요?[/smile]」<br>— 자동 판정 `orel_rehearsed`: 수사는 천막 자락이 다 걷히기도 전에 '지치셨지요'라고 말했습니다. 눈도 당신이 아니라 찻잔에 가 있습니다. 아무래도 누가 들어오든 하는 말인 것 같습니다.<br>— 자동 판정 `saw_iren_pause`: 천막 입구에 선 기사가 숨이 멎은 것처럼 잠깐 굳었다가, 다시 숨을 쉽니다. | `convoy`, `cure`, `iren`, `leave`, `rehearsed`, `what` |
| [cure](../04_Dialogue_Database/house_outpost.md#node-cure) | `greet` 1번 | 오렐이 당신 손등의 반원을 보더니 들고 있던 찻주전자를 내려놓습니다. 「[smile]물론입니다. 아, 축복받은 표식이군요. 이건 병이 아니라 부르심입니다. 본원에 가시면 원장님께서 그 짐을 내려 주실 겁니다. 경계 안, 사흘 걸음입니다. …원장님 말씀으로는요.[/smile]」 | `free`, `greet` |
| [free](../04_Dialogue_Database/house_outpost.md#node-free) | `cure` 1번 | 「저녁은 값을 받지 않습니다. 다만, 음, 가시는 길에 함께 갈 분들이 있어요. 아픈 분들이요. 호위를 서 주시면 저희야 감사하지요.」 | `greet` |
| [what](../04_Dialogue_Database/house_outpost.md#node-what) | `greet` 2번 | 「요양원입니다. 죽어 가는 분들을 저녁 안으로 모십니다. 시간이 멈추어 아프지 않습니다. 끝을 조금 미루는 것뿐입니다. 누구에게나 미룰 권리가 있습니다.」 오렐은 단숨에 거기까지 말하고 나서야 숨을 쉽니다. 「[smile]…저는 이 대목이 제일 좋아요.[/smile]」 | `greet` |
| [convoy](../04_Dialogue_Database/house_outpost.md#node-convoy) | `greet` 3번 | 「[wary]원하는 분들만 모십니다.[/wary]」 오렐은 공연히 찻잔을 반 바퀴 돌립니다. 그 말만으로는 마음에 걸리는 모양입니다. 「…대부분은요. 영주님께서 보내 주시는 분들도 있어요. 영주님은 정말 좋은 분이세요.」 | `greet` |
| [rehearsed](../04_Dialogue_Database/house_outpost.md#node-rehearsed) | `greet` 4번 | 오렐의 미소가 그 자리에 굳습니다. 「[surprise]…[slow]수천 번이요.[/slow] 돌아가시는 분들께 같은 말을 수천 번. 이상한가요? 장례 사제들도 같은 노래를 부르잖아요. 어서 오십… 아, 이건 했지요.[/surprise]」 | `greet` |
| [iren](../04_Dialogue_Database/house_outpost.md#node-iren) | `greet` 5번 | 「이렌 경이세요. 저녁의 집의 기사님이십니다. 저희 첫 환자이기도 하셨고요. 경계 밖에 너무 계시면 안 되는 분이라… 아, 이건 문구에 없는 말이네요.」 | `greet` |
| [leave](../04_Dialogue_Database/house_outpost.md#node-leave) | `greet` 6번 | 「저녁은 기다립니다.」 | 끝 |

### 대화 orel_letters

전체 분기: [orel_letters](../04_Dialogue_Database/orel_letters.md) · 기획 메모: 저녁의 집 원장 책상의 편지 묶음 — 오렐이 우리를 적어 보낸 것(기획서 6-6). orel_letters_read → 여관의 오렐, swapped → 광장의 수사 하나가 빠진다

- 언제: 자리·물건에 말 걸기(살펴보기): 저녁의 집 본원 살펴보기 `orel_letters` — 꺼짐(`orel_letters_read`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/orel_letters.md#node-greet) | 시작 | 책상 위에 편지 다섯 통이 흰 끈으로 묶여 있습니다. 맨 위 편지의 글씨가 낯익습니다. 당신이 아는 [b]오렐 수사[/b]의 글씨입니다. | `leave`, `read`, `seen` |
| [seen](../04_Dialogue_Database/orel_letters.md#node-seen) | `greet` 2번 실패 | 당신이 빼낸 끈이 책상을 스치며 작은 소리를 냅니다. 원장은 여전히 등을 돌리고 있는데, 아무래도 다 알고 있는 것 같습니다. 원장: 「[smile]그 아이 글씨가 참 예쁘지요? 나중에 보여 드릴게요. [slow]나중에요.[/slow][/smile]」 | 끝 |
| [read](../04_Dialogue_Database/orel_letters.md#node-read) | `greet` 1번; `greet` 2번 성공 | 「원장님께. 반쪽 해를 지닌 분들은 오늘 양초 셋과 마른 빵을 사셨습니다. 한 분은 잠을 못 주무십니다. 서쪽으로 가신답니다. 친절한 분들입니다. 꼭 [b]쉬게 해[/b] 드렸으면 합니다.」 당신들 이야기입니다. 다섯 통에 모두 당신들이 산 물건과 한 말, 가는 길이 적혀 있습니다. 그리고 끝에는 매번 '친절한 분들입니다'라고 되어 있습니다. | `blot`, `leave_read`, `swapped`, `taken` |
| [swapped](../04_Dialogue_Database/orel_letters.md#node-swapped) | `read` 1번 성공 | 당신은 다섯 통을 옆에 펴 놓고 한 획씩 따라 씁니다. 마지막 줄도 똑같이 '친절한 분들입니다'로 맺습니다. 거기서 획이 조금 떨렸지만 괜찮을 겁니다. 오렐의 글씨도 꼭 그 자리에서 떨리니까요. | 끝 |
| [blot](../04_Dialogue_Database/orel_letters.md#node-blot) | `read` 1번 실패 | 잉크가 번져서 '친절한'이라는 글자가 뭉개집니다. 이래서는 누구도 속지 않을 겁니다. 당신은 여섯 번째 편지를 불쏘시개로 쓰고, 다섯 통은 도로 묶어 둡니다. | 끝 |
| [taken](../04_Dialogue_Database/orel_letters.md#node-taken) | `read` 2번 | 당신은 편지 다섯 통을 품에 넣습니다. 다 합쳐도 마른 빵 한 쪽보다 얇습니다. | 끝 |
| [leave_read](../04_Dialogue_Database/orel_letters.md#node-leave_read) | `read` 3번 | 당신은 끈을 원래대로 묶어 놓습니다. 두 번 돌리고 매듭을 한 번 지으니, 손댄 티가 나지 않습니다. | 끝 |
| [leave](../04_Dialogue_Database/orel_letters.md#node-leave) | `greet` 3번 | 당신은 편지 묶음을 그대로 둡니다. 끈은 여전히 단단히 묶여 있습니다. | 끝 |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## 이름의 책에 적히는 줄(죽으면)

> 편지에 늘 같은 마지막 줄을 썼다. 친절한 분들입니다.

`data/content/name_lines.json:47`

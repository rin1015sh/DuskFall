# 할다 (halda)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 할다 |
| 영어 이름 | Halda |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `refugees`, `calledan_folk` — 공동체 물방앗간 사람들, 칼레단 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [물방앗간 보급](../07_Item_and_Equipment_Database/shops.md), [느린 해 여관 물건](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_halda`](../10_World_State_and_Flags/flags_def.md#dead_halda)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 등장: 루트별 안내자 — 선: 피난민 대표 **할다**(인간 농부, friendly), 악: 이렌(동료), 기회주의: 없음 `docs/story/02_act2.md:80`
- · 해요체 · 예의와 온기. **악의를 가장 잘 숨긴다** · 브루나, 이렌, 세레이, 이세른(기억 전), 할다 · `docs/story/VOICE_GUIDE.md:128`
- 늘어짐(00_overview 2.5.1):** 피난민들은 제 발로 들어온 사람들이라 지금은 평소대로 움직인다. 2막 동안 거점에 들를 때마다 바크가 조금씩 바뀐다 — 처음: 할다 "이상하네, 하루 종일 일해도 안 배고파요." / 두 번째 이후: 오세 "할다 걸음이 좀 느려졌어요. 본인은 모르고요." / 3막 [3-01]: "우리도 언젠가 저 들판 사람들처럼 되겠죠. 해가 안 지면." (en: "Strange — I work all day and never get hungry." / "Halda's walking a bit slower. She hasn't noticed." / "Someday we'll be like the people in those fields. If the sun never sets.") — 선 루트의 구원에 시한이 있다는 것을 보여 줌(엔진: 거점 방문 횟수 → 플래그 없음 → 2막 메인 진행 플래그 `house_truth_seen`·`knows_seven_anchors` 유무로 바크 단계를 나눔). `docs/story/02_act2.md:101`
- 선: 할다(상점 `shop_mill` — 기본 보급), 피난민 치유사 **오세**(부활·치료 — 캠프지기 기능 일부), 과부 이다(살아 있음), 보르스(`torvan_captain_spared`면 — "술 끊었다." 통찰 12: 거짓말이다) `docs/story/02_act2.md:97`
- 할다: "1년이라던 영주 말, 들었죠? 1년 안에 경계가 우리 마을 다 먹고 우릴 따라 들어올 거래요. 그럼 여기서 살아야죠. 방앗간 바퀴는 안 돌지만 지붕은 있어요." / "Heard what the lord said — one year? Within a year the border'll eat our whole village and follow us in. So we'll live here. The mill wheel doesn't turn, but the roof holds." `docs/story/02_act2.md:102`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 물방앗간 > 버려진 물방앗간 | 32,108 | `halda` | 중립 | `act1_refugees_saved` 그리고 꺼짐(`bell_5`) | [halda_mill](../04_Dialogue_Database/halda_mill.md) | `data/maps/amber_fields.json:573` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 58,78 | `halda` | 중립 | `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`) | [calledan_halda](../04_Dialogue_Database/calledan_halda.md) | `data/maps/calledan.json:1495` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `inn_common`) > 여관 '느린 해' | 13,112 | `inn_halda` | 중립 | `act1_refugees_saved` | [calledan_inn_halda](../04_Dialogue_Database/calledan_inn_halda.md) | `data/maps/calledan.json:470` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_halda`](../10_World_State_and_Flags/flags_def.md#dead_halda) | 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 3 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `halda` — 이름의 책에 적힘 |
| [`spared_halda`](../10_World_State_and_Flags/flags_stuv.md#spared_halda) | 이름의 책 `halda` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 halda_mill

전체 분기: [halda_mill](../04_Dialogue_Database/halda_mill.md) · 기획 메모: [2-02] 선 루트 거점 물방앗간 — 피난민 대표 할다. 상점 shop_mill. 늘어짐 바크(배고프지 않음).

- 언제: 호박 평원의 할다에게 말 걸기(칸 32,108) — `act1_refugees_saved` 그리고 꺼짐(`bell_5`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/halda_mill.md#node-greet) | `well` 1번 | 「이상하네, 하루 종일 장작을 패도 배가 안 고파요. …1년이라던 영주 말, 들었죠? 1년 안에 경계가 우리 마을을 다 먹고 우릴 따라 들어올 거래요. 그럼 여기서 살아야죠. 방앗간 바퀴는 안 돌지만 지붕은 있어요.」 | `bye`, `shop`, `well` |
| [well](../04_Dialogue_Database/halda_mill.md#node-well) | `greet` 2번 | 「[wary]괜찮아요. 너무 괜찮아요. 기침하던 애도 뚝 그치고, 손톱은 깎을 일이 없고. 그런데 이다 아주머니가 매일 같은 노래를 불러요. 부를 때마다 새로 배운 노래래요.[/wary]」 | `greet` |
| [shop](../04_Dialogue_Database/halda_mill.md#node-shop) | `greet` 1번 | 「많진 않아요. 만져 보고 골라요. 값은, 뭐, 옛날 마을 값으로.」 | 끝 |
| [bye](../04_Dialogue_Database/halda_mill.md#node-bye) | `greet` 3번 | 「바퀴가 돌면 알려 드릴게요. 안 돌겠지만.」 | 끝 |

### 대화 calledan_halda

전체 분기: [calledan_halda](../04_Dialogue_Database/calledan_halda.md) · 기획 메모: 종 5 뒤 칼레단에 온 할다 — 방앗간 곡식이 떨어졌다. 광장 사람들의 마음(refugees)이 여기서 이어진다.

- 언제: 왕도 칼레단의 할다에게 말 걸기(칸 58,78) — `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_halda.md#node-greet) | `mill` 1번; `why` 1번; `fed` 1번; `square` 1번 | 빈 자루 셋을 깔고 앉아 있던 할다가 당신을 보고 벌떡 일어섭니다. 「[smile]거기도 살아 있었네! 빵 그냥 줬던 거, 기억해요? 그 빵이 마지막 밀이었어요. 말 안 했죠. 말하면 안 먹을 얼굴이라.[/smile]」 | `bye`, `fed`, `mill`, `square`, `why` |
| [mill](../04_Dialogue_Database/calledan_halda.md#node-mill) | `greet` 1번 | 「[smile]일흔 그대로. 하나도 안 줄었어요. 이다는 아직 그 노래를 불러요. 요즘은 둘째 절도 불러요. 둘째 절이 있는 노래였더라고.[/smile]」 | `greet` |
| [why](../04_Dialogue_Database/calledan_halda.md#node-why) | `greet` 2번 | 「곡식 얻으러요. 안 늙고 안 아픈데 배는 고프대요, 애들이. 배고픈 건 좋은 거라고 오세가 그러데요. 하루가 돌아오는 중이라고. 그래서 왔죠. 하루 치가 얼만지 물어보러.」 | `greet` |
| [fed](../04_Dialogue_Database/calledan_halda.md#node-fed) | `greet` 3번 | 할다는 보급품을 자루에 넣지 않고 두 손으로 받아 듭니다. 「[smile][slow]…이건 외상 아니에요.[/slow] 저울 없이 받은 건 갚는 법이 달라요. 광장 사람들한테 당신 얘기를 할게요. 나쁜 얘기 빼고.[/smile]」 | `greet` |
| [square](../04_Dialogue_Database/calledan_halda.md#node-square) | `greet` 4번 | 「알아요. 헌납의 밤도 광장이었어요. 그때는 다들 줄을 섰죠. 이번엔 줄 말고 뒷문 쪽에 서 있으라고 할게요. 서로 손 잡고요. 뛰면 넘어지니까.」 | `greet` |
| [bye](../04_Dialogue_Database/calledan_halda.md#node-bye) | `greet` 5번 | 「[smile]살아서 봐요. 그게 제일 싼 거예요.[/smile]」 | 끝 |

### 대화 calledan_inn_halda

전체 분기: [calledan_inn_halda](../04_Dialogue_Database/calledan_inn_halda.md) · 기획 메모: [3-S02] 칼레단 여관 거점 — 할다(선 루트). 상점 shop_calledan, 들판 소식.

- 언제: 왕도 칼레단의 할다에게 말 걸기(칸 13,112) — `act1_refugees_saved`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) | `why` 1번; `still` 1번; `vartan` 1번; `gob` 1번 | 「[smile]왔네요. 문이 닫히기 전에 우리도 들어왔어요. 여관이 비어 있길래 불부터 피웠어요. 장작이 줄지를 않네요. 여기선 아무것도 안 줄어요. 그러니까 푹 쉬어요. 끝나기 전에 한 번은.[/smile]」 | `bye`, `gob`, `shop`, `still`, `vartan`, `why` |
| [why](../04_Dialogue_Database/calledan_inn_halda.md#node-why) | `greet` 5번 | 「방앗간에 있으나 여기 있으나 해가 안 지긴 마찬가지니까요. 그럴 거면 제일 먼저 지는 걸 볼 데로 오자 했죠. 다들 걸음이 느려졌어요. 해가 계속 저러면 우리도 저 들판 사람들처럼 되겠죠. 국자 든 채로.」 | `greet` |
| [shop](../04_Dialogue_Database/calledan_inn_halda.md#node-shop) | `greet` 1번 | 「빈 집들에서 모은 거예요. 주인이 깨어나면 돌려줄 거니까, 값은 적어 둬요.」 | 끝 |
| [still](../04_Dialogue_Database/calledan_inn_halda.md#node-still) | `greet` 2번 | 「고요골이 탔대요. 누구는 재망토가 질렀다 하고, 누구는 저녁의 집이 제 손으로 놨다 하고. 직접 본 사람은 없어요. 나온 사람이 몇 없다길래 이름을 물어봤는데, 이름까지 아는 사람은 또 없더라고요.」 | `greet` |
| [vartan](../04_Dialogue_Database/calledan_inn_halda.md#node-vartan) | `greet` 3번 | 「[wary]바르탄 댁 땅이 반이나 먹혔다네요. 영주님은 사람들을 데리고 경계 안으로 들어왔대요. 왕한테 뭘 바치러 간다나. 나는 그 댁에서 '바친다'는 소리만 나오면 목덜미가 서늘해요. 장작을 하나 더 넣어야겠네.[/wary]」 | `greet` |
| [gob](../04_Dialogue_Database/calledan_inn_halda.md#node-gob) | `greet` 4번 | 「[smile]농가 고블린들이 버섯을 한 자루 보냈어요. '할매가 그랬다, 먹고 이겨라'래요. 국 끓여 놨으니까 먹고 가요. 내가 먼저 먹어 봤는데, 멀쩡해요.[/smile]」 | `greet` |
| [bye](../04_Dialogue_Database/calledan_inn_halda.md#node-bye) | `greet` 6번 | 「불은 안 꺼뜨릴게요. 꺼지지도 않지만.」 | 끝 |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_amber_fields_5` | 항상 · 호박 평원 | 치유사 오세: 저울이 또 기울었어요.<br>할다: 내 손가락이 올라가 있어서 그래. 돌려주는 쪽으로. |
| `gossip_amber_fields_8` | [수배: any] · 호박 평원 | 할다: 누가 남의 물건을 들고 다닌다던데.<br>치유사 오세: 할다. 바로 저기 있어요.<br>할다: 알아. 그러니까 하는 말이야. |

## 이름의 책에 적히는 줄(죽으면)

> 빵값을 안 받았다.

`data/content/name_lines.json:18`

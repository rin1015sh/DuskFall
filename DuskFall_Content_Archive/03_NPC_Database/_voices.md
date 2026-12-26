# 사물·짐승·공용 화자

사람이 아니라 물건·짐승·시신이 화자이거나, 어느 세력이든 같은 대화를 쓰는 경우다.

## voice.beast_den_alpha

**굴의 어미**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The Den Mother |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [beast_den_alpha/told](../04_Dialogue_Database/beast_den_alpha.md#node-told) | 평화: 굴의 어미이(가) 중립이 됨 |
| [beast_den_alpha/heart](../04_Dialogue_Database/beast_den_alpha.md#node-heart) | 평화: 굴의 어미이(가) 중립이 됨 |
| [beast_den_alpha/wait](../04_Dialogue_Database/beast_den_alpha.md#node-wait) | 평화: 굴의 어미이(가) 중립이 됨 |
| [beast_den_alpha/let](../04_Dialogue_Database/beast_den_alpha.md#node-let) | 평화: 굴의 어미이(가) 중립이 됨 |
| [beast_den_alpha/bite](../04_Dialogue_Database/beast_den_alpha.md#node-bite) | **전투 시작/적대**: 굴의 어미와 그 세력 |

#### 상황별 대사 전문

##### 대화 beast_den_alpha

전체 분기: [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md) · 기획 메모: 언덕길 늑대 굴의 우두머리 — 새끼 하나가 호박빛으로 굳었다

- 언제: 자리·물건에 말 걸기(살펴보기): 언덕길 세력 `den_wolves` — (`animals` 또는 [숙련: animal_handling] 또는 [직업: druid] 또는 [직업: ranger])
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/beast_den_alpha.md#node-greet) | 시작 | 커다란 늑대가 돌처럼 굳은 새끼 앞에 엎드린 채 고개만 들어 당신을 봅니다. 새끼의 털은 한쪽만 닳아 있습니다. 어미의 혀가 닿는 쪽입니다. 굳은 뒤로도 내내 핥아 준 모양입니다. | `bite`, `heart`, `let`, `pup`, `told` |
| [told](../04_Dialogue_Database/beast_den_alpha.md#node-told) | `greet` 1번 | 「[wary]찢긴 귀 냄새가 난다. 너한테서. 살았군. 셋도?[/wary]」 당신이 고개를 끄덕이자 큰 늑대가 길게 숨을 내쉽니다. 「가라. 굴은 지나가도 된다. 이 아이만 밟지 마라.」 | 끝 |
| [pup](../04_Dialogue_Database/beast_den_alpha.md#node-pup) | `greet` 2번 | 「[sad]눈이 오기 전. 저녁이 굴 입구까지 왔다가 갔다. 이 아이만 꼬리가 밖에 있었다.[/sad]」 어미가 새끼의 배에 가만히 코끝을 댑니다. 「따뜻하다. 숨을 쉰다. [slow]내가 백 번 쉴 때 한 번.[/slow]」 | `bite`, `wait` |
| [heart](../04_Dialogue_Database/beast_den_alpha.md#node-heart) | `greet` 4번 성공 | 손바닥을 대고 기다려도 아무것도 느껴지지 않습니다. 그런데 막 손을 떼려는 순간, 가슴 안쪽에서 톡 하고 한 번 뜁니다. 어미는 당신의 얼굴을 가만히 살핍니다. 그러고는 앞발을 끌어당겨 지나갈 자리를 내줍니다. | 끝 |
| [wait](../04_Dialogue_Database/beast_den_alpha.md#node-wait) | `pup` 1번 | 「해가 지면.」 늑대는 그 말을 뼈다귀처럼 천천히 씹어 봅니다. 「기다린다. 기다리는 건 잘한다. 지나가라.」 | 끝 |
| [let](../04_Dialogue_Database/beast_den_alpha.md#node-let) | `greet` 3번 성공 | 늑대는 당신 냄새를 한 번 맡더니 다시 새끼에게 고개를 묻습니다. 그러자 다른 늑대들도 벽 쪽으로 비켜섭니다. 굴 한가운데로 길이 났습니다. 지나가도 좋다는 뜻인 것 같습니다. | 끝 |
| [bite](../04_Dialogue_Database/beast_den_alpha.md#node-bite) | `greet` 3번 실패; `greet` 4번 실패; `greet` 5번; `pup` 2번 | 어미가 새끼를 타 넘어 당신 앞을 막아섭니다. 짖지도 않고 으르렁대지도 않습니다. 어두운 벽 쪽에서 [red]눈[/red]이 하나씩 켜집니다. 굴에 있던 늑대가 모두 일어난 겁니다. | 끝 |

## voice.beast_farm_wolves

**귀가 찢긴 늑대**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | Torn-Eared Wolf |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md)(퀘스트 단계 farm_spared) |
| 실행 확인 | 엔진 단위 실행 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [beast_farm_wolves/trust](../04_Dialogue_Database/beast_farm_wolves.md#node-trust) | 평화: 귀가 찢긴 늑대이(가) 중립이 됨 |
| [beast_farm_wolves/leave](../04_Dialogue_Database/beast_farm_wolves.md#node-leave) | 평화: 귀가 찢긴 늑대이(가) 중립이 됨 |
| [beast_farm_wolves/fed](../04_Dialogue_Database/beast_farm_wolves.md#node-fed) | 평화: 귀가 찢긴 늑대이(가) 중립이 됨 |
| [beast_farm_wolves/bite](../04_Dialogue_Database/beast_farm_wolves.md#node-bite) | **전투 시작/적대**: 귀가 찢긴 늑대와 그 세력 |

#### 상황별 대사 전문

##### 대화 beast_farm_wolves

전체 분기: [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md) · 기획 메모: 불탄 농가의 늑대 둘 — 짐승의 말이나 다루는 솜씨가 있으면 싸움 없이 끝난다

- 언제: 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `vale_wolves` — (`animals` 또는 [숙련: animal_handling] 또는 [직업: druid] 또는 [직업: ranger])
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/beast_farm_wolves.md#node-greet) | 시작 | 늑대가 이빨을 드러내고 있지만 달려들지는 않습니다. 다른 한 마리는 무너진 헛간 앞에서 꼼짝도 하지 않습니다. 가만히 들어 보니 헛간 안에서 [whisper]아주 작은 소리[/whisper]가 납니다. 아무래도 무언가를 지키고 있는 것 같습니다. | `bite`, `fed`, `speech`, `trust` |
| [speech](../04_Dialogue_Database/beast_farm_wolves.md#node-speech) | `greet` 1번 | 「[wary]동쪽 굴. 저녁이 왔다. 새끼 넷. 하나는 안 깼다. 셋을 물고 뛰었다. 저기.[/wary]」 늑대가 헛간을 돌아봤다가, 다시 당신 냄새를 맡습니다. 「[wary]너. 탄 냄새. 사람이 불을 들고 오면 문다. [drop]불을 들었나.[/drop][/wary]」 | `bite`, `fed`, `leave` |
| [trust](../04_Dialogue_Database/beast_farm_wolves.md#node-trust) | `greet` 2번 성공 | 늑대가 먼저 고개를 돌립니다. 그러자 헛간에서 새끼 셋이 기어 나오고, 그중 한 마리는 당신 장화 끈을 물고 늘어집니다. 어미가 새끼를 하나씩 물어 북쪽으로 옮깁니다. 이제 싸울 일은 없겠습니다. | 끝 |
| [leave](../04_Dialogue_Database/beast_farm_wolves.md#node-leave) | `speech` 1번 | 「강. 물고기.」 늑대가 코로 새끼 셋을 깨워 데리고 나갑니다. 그러다 한 번 멈춰 서서 당신을 돌아봅니다. 「동쪽 굴에 가면, 안 깬 하나가 있다. 밟지 마라.」 | 끝 |
| [fed](../04_Dialogue_Database/beast_farm_wolves.md#node-fed) | `greet` 3번; `speech` 2번 | 늑대는 햄 냄새를 맡더니 한 입도 먹지 않고 헛간 안으로 물고 들어갑니다. 곧 안에서 서로 먹겠다고 다투는 소리가 납니다. 이윽고 새끼 셋이 배가 동그래져서는 어미를 따라 북쪽으로 떠납니다. | 끝 |
| [bite](../04_Dialogue_Database/beast_farm_wolves.md#node-bite) | `greet` 2번 실패; `greet` 4번; `speech` 3번 | 늑대의 귀가 뒤로 납작하게 눕습니다. 두 마리가 헛간을 등지고 나란히 섭니다. 헛간에서 나던 작은 소리도 뚝 그쳤습니다. 이제 한 발짝도 물러서지 않을 겁니다. | 끝 |

## voice.beast_grove_spiders

**알을 품은 거미**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | Brooding Spider |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md)(퀘스트 단계 grove_spared) |
| 실행 확인 | 엔진 단위 실행 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [beast_grove_spiders/deal](../04_Dialogue_Database/beast_grove_spiders.md#node-deal) | 평화: 알을 품은 거미이(가) 중립이 됨 |
| [beast_grove_spiders/paid](../04_Dialogue_Database/beast_grove_spiders.md#node-paid) | 평화: 알을 품은 거미이(가) 중립이 됨 |
| [beast_grove_spiders/hungry](../04_Dialogue_Database/beast_grove_spiders.md#node-hungry) | **전투 시작/적대**: 알을 품은 거미와 그 세력 |

#### 상황별 대사 전문

##### 대화 beast_grove_spiders

전체 분기: [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md) · 기획 메모: 숲의 거미 — 짐승의 말이 통하면 거래할 수 있다

- 언제: 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 세력 `grove_spiders` — `animals`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/beast_grove_spiders.md#node-greet) | `trapper` 2번 | 거미의 눈 여덟 개가 하나씩 차례로 당신을 향해 돌아갑니다. 「무거워. 따뜻해. 실을 건드리기도 전에 말부터 하네. 그런 건 처음이야. 말해. 먹을지는 그다음에 정할게.」 | `deal`, `hungry`, `paid`, `trapper` |
| [trapper](../04_Dialogue_Database/beast_grove_spiders.md#node-trapper) | `greet` 2번 | 「[stern]쇠 이빨을 묻는 것. 내 딸 넷이 쇠 이빨에 물렸어. 실이 밤새 떨렸지. 그래서 쌌어. 먹지는 않았어. 쇠 맛이 나서.[/stern]」 | `deal`, `greet` |
| [deal](../04_Dialogue_Database/beast_grove_spiders.md#node-deal) | `greet` 1번 성공; `trapper` 1번 | 「길 하나. 좋아. 나무 사이는 내 것, 길은 네 것.」 거미들이 나무 위로 올라가고, 길을 막던 줄 하나가 끊어져 바람에 날아갑니다. 「셋째 굴의 자루는 가져가. 무거워서 실이 처져.」 | 끝 |
| [paid](../04_Dialogue_Database/beast_grove_spiders.md#node-paid) | `greet` 3번 | 「[surprise]달아. 꿀이야? 여기까지 단 게 온 적이 없는데.[/surprise]」 눈 여덟 개가 모두 햄에 가 있습니다. 당신이 거미줄 바로 밑으로 지나가는데도 그중 하나도 따라오지 않습니다. | 끝 |
| [hungry](../04_Dialogue_Database/beast_grove_spiders.md#node-hungry) | `greet` 1번 실패; `greet` 4번 | 「[stern][slow]정했어.[/slow][/stern]」 그 말과 함께 당신 발밑에 깔려 있던 줄이 한꺼번에 팽팽해집니다. | 끝 |

## voice.dead_caravan

**죽은 마부**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | A Dead Drover |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [무너진 초소](../02_World_and_Maps/fallen_watch.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md)(퀘스트 단계 chest, 퀘스트 시작) |
| 실행 확인 | 엔진 단위 실행 |

#### 상황별 대사 전문

##### 대화 dead_caravan

전체 분기: [dead_caravan](../04_Dialogue_Database/dead_caravan.md) · 기획 메모: 무너진 감시탑 행렬의 죽은 마부

- 언제: 자리·물건에 말 걸기(살펴보기): 무너진 초소 살펴보기 `caravan_wreck` — `corpse` 그리고 꺼짐(`dead_caravan_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `ask`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [ask](../04_Dialogue_Database/dead_caravan.md#node-ask) | `a0` 1번; `a1` 1번; `a2` 1번 | 죽은 마부의 턱이 삐걱 열립니다. 눈은 감긴 그대로이고, 목소리는 아주 먼 데서 오는 것처럼 들립니다. 「[wave]…묻는 말에만. 답한다.[/wave]」 | `a0`, `a1`, `a2`, `rest` |
| [a0](../04_Dialogue_Database/dead_caravan.md#node-a0) | `ask` 1번 | 「하늘이 접혔다. 천처럼. 손이 뜨거웠다. 넘어졌다. 말이 울었다. 말은 안 넘어졌다.」 | `ask` |
| [a1](../04_Dialogue_Database/dead_caravan.md#node-a1) | `ask` 2번 | 「작은 손. 빵을 먼저 집었다. 그다음에 나를 봤다. [slow]울면서 찔렀다.[/slow]」 | `ask` |
| [a2](../04_Dialogue_Database/dead_caravan.md#node-a2) | `ask` 3번 | 「절벽 위 큰 것이 목에 건 열쇠. 우리 상자 열쇠. 동굴에 있다. 훈제한 것. 겨울 것.」 | `ask` |
| [rest](../04_Dialogue_Database/dead_caravan.md#node-rest) | `ask` 4번 | 턱이 천천히 닫힙니다. 손을 대 보니 손등에 난 반원 자국부터 식어 가고 있습니다. | 끝 |

## voice.dead_courier_talk

**엎어진 전령**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The Fallen Courier |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

#### 상황별 대사 전문

##### 대화 dead_courier_talk

전체 분기: [dead_courier_talk](../04_Dialogue_Database/dead_courier_talk.md) · 기획 메모: 언덕길 전령

- 언제: 자리·물건에 말 걸기(살펴보기): 언덕길 살펴보기 `dead_courier` — `corpse` 그리고 꺼짐(`dead_courier_talk_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `ask`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [ask](../04_Dialogue_Database/dead_courier_talk.md#node-ask) | `a0` 1번; `a1` 1번; `a2` 1번 | 전령이 입을 열자 말보다 먼저 재가 흘러나옵니다. 그러고도 전할 것이 남은 모양입니다. 「[wave]…전달. 사항.[/wave]」 | `a0`, `a1`, `a2`, `rest` |
| [a0](../04_Dialogue_Database/dead_courier_talk.md#node-a0) | `ask` 1번 | 「받는 이. 바르탄 영주 오드릭. 보내는 이. 저녁의 집. '올해는 열로 모자랍니다.' 이상.」 | `ask` |
| [a1](../04_Dialogue_Database/dead_courier_talk.md#node-a1) | `ask` 2번 | 「재를 두른 자들. 숲을 태웠다. 숨을 데를 없애려고. 나는 거기 숨어 있었다.」 | `ask` |
| [a2](../04_Dialogue_Database/dead_courier_talk.md#node-a2) | `ask` 3번 | 「받는 이. 집. 늦는다고. [fade]…많이 늦는다고.[/fade]」 | `ask` |
| [rest](../04_Dialogue_Database/dead_courier_talk.md#node-rest) | `ask` 4번 | 가방 끈을 꼭 쥐고 있던 손가락이 스르르 풀립니다. 이제 전할 것을 다 전한 모양입니다. | 끝 |

## voice.dead_gaol_eight

**여덟 사람의 뼈**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The Bones of Eight |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)(퀘스트 단계 gate) |
| 실행 확인 | 엔진 단위 실행 |

#### 상황별 대사 전문

##### 대화 dead_gaol_eight

전체 분기: [dead_gaol_eight](../04_Dialogue_Database/dead_gaol_eight.md) · 기획 메모: 등불 없는 옥 수문 앞의 여덟

- 언제: 자리·물건에 말 걸기(살펴보기): 빛 없는 옥 살펴보기 `gate_dead` — `corpse` 그리고 꺼짐(`dead_gaol_eight_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `ask`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [ask](../04_Dialogue_Database/dead_gaol_eight.md#node-ask) | `a0` 1번; `a1` 1번; `a2` 1번 | 뼈 여덟 벌이 한꺼번에 말을 합니다. 조금씩 박자가 어긋나서, 같은 말이 메아리처럼 겹쳐 들립니다. 「[wave]…먼저. 먼저. 가라고. 했다.[/wave]」 | `a0`, `a1`, `a2`, `rest` |
| [a0](../04_Dialogue_Database/dead_gaol_eight.md#node-a0) | `ask` 1번 | 「다들 남겠다고 했다. 제비를 뽑았다. 짧은 게 나왔는데 다들 제 것이 짧다고 했다. 물이 찼다.」 | `ask` |
| [a1](../04_Dialogue_Database/dead_gaol_eight.md#node-a1) | `ask` 2번 | 「바깥. 바람 냄새가 났다. 감개는 셋이 돌리면 빠르다. 하나는 남아야 한다.」 | `ask` |
| [a2](../04_Dialogue_Database/dead_gaol_eight.md#node-a2) | `ask` 3번 | 「[sad][slow]이름을 불러 다오.[/slow] 번호 말고. 명부에 있다. 사십일부터 사십팔.[/sad]」 | `ask` |
| [rest](../04_Dialogue_Database/dead_gaol_eight.md#node-rest) | `ask` 4번 | 쇠살을 붙들고 있던 손가락뼈들이 달그락 떨어져 내립니다. 여덟 사람이 한꺼번에 손을 놓았습니다. | 끝 |

## voice.dead_trapper

**거미줄에 싸인 덫꾼**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The Web-Wrapped Trapper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

#### 상황별 대사 전문

##### 대화 dead_trapper

전체 분기: [dead_trapper](../04_Dialogue_Database/dead_trapper.md) · 기획 메모: 잿개울 거미 굴의 덫꾼

- 언제: 자리·물건에 말 걸기(살펴보기): 잿개울 골짜기 살펴보기 `den_victim` — `corpse` 그리고 꺼짐(`dead_trapper_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `ask`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [ask](../04_Dialogue_Database/dead_trapper.md#node-ask) | `a0` 1번; `a1` 1번; `a2` 1번 | 거미줄에 칭칭 감긴 채로 입이 있는 자리만 움찔거립니다. 실에 막혀 목소리가 먹먹합니다. 「[fear][wave]…이빨. 이빨 조심.[/wave][/fear]」 | `a0`, `a1`, `a2`, `rest` |
| [a0](../04_Dialogue_Database/dead_trapper.md#node-a0) | `ask` 1번 | 「숲 어귀. 칼집 셋. 그 왼쪽. 하나 더. 굴 앞. 내가 묻고 내가 밟았다.」 | `ask` |
| [a1](../04_Dialogue_Database/dead_trapper.md#node-a1) | `ask` 2번 | 「안쪽 굴. 자루. 물약 둘. 아껴 뒀다. 아끼면 안 되는 거였다.」 | `ask` |
| [a2](../04_Dialogue_Database/dead_trapper.md#node-a2) | `ask` 3번 | 「[sad]새끼 넷. 덫에. 나는 못 봤다고 했다. [slow]봤다.[/slow][/sad]」 | `ask` |
| [rest](../04_Dialogue_Database/dead_trapper.md#node-rest) | `ask` 4번 | 몸을 감싼 거미줄이 숨을 쉬듯 한 번 부풀었다가 푹 꺼집니다. 그 뒤로는 움직이지 않습니다. | 끝 |

## voice.dead_wet_walker

**젖은 종지기**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The Drowned Ringer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md)(퀘스트 단계 heard, 퀘스트 시작); [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md)(퀘스트 단계 hands, 퀘스트 시작) |
| 실행 확인 | 엔진 단위 실행 |

#### 상황별 대사 전문

##### 대화 dead_wet_walker

전체 분기: [dead_wet_walker](../04_Dialogue_Database/dead_wet_walker.md) · 기획 메모: 종골의 젖은 종지기

- 언제: 자리·물건에 말 걸기(살펴보기): 종골 살펴보기 `wet_walker` — `corpse` 그리고 꺼짐(`dead_wet_walker_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `ask`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [ask](../04_Dialogue_Database/dead_wet_walker.md#node-ask) | `a0` 1번; `a1` 1번; `a2` 1번 | 종지기가 입을 벌리자 물부터 쏟아집니다. 물이 다 빠지고 나서야 말이 나옵니다. 「[wave]…아직. 울리나.[/wave]」 | `a0`, `a1`, `a2`, `rest` |
| [a0](../04_Dialogue_Database/dead_wet_walker.md#node-a0) | `ask` 1번 | 「[gold]종[/gold]이 부른다. 하겐이 부른다. 올라가라고. 다들 올라가라고. 그래서 올라온다. [slow]죽었어도.[/slow]」 | `ask` |
| [a1](../04_Dialogue_Database/dead_wet_walker.md#node-a1) | `ask` 2번 | 「둑 위. 등불 하나. 여자. 손잡이를 돌렸다. 울면서 셌다. 계단에 선 아이들을.」 | `ask` |
| [a2](../04_Dialogue_Database/dead_wet_walker.md#node-a2) | `ask` 3번 | 「당기지 마라. 같이 잡아라. 그 사람은 혼자 잡고 있다.」 | `ask` |
| [rest](../04_Dialogue_Database/dead_wet_walker.md#node-rest) | `ask` 4번 | 내내 쥐고 있던 밧줄을 놓듯이 손이 펴집니다. 손바닥에 고여 있던 물이 손가락 사이로 흘러내립니다. | 끝 |

## voice.law_confront

**추궁하는 사람**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The One Who Saw |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | — |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [law_confront/greet](../04_Dialogue_Database/law_confront.md#node-greet) | 동료 관계(본 일의 표식): 기만(`deceit`) |
| [law_confront/let_go_lie](../04_Dialogue_Database/law_confront.md#node-let_go_lie) | 동료 관계(본 일의 표식): 기만(`deceit`) |
| [law_confront/let_go_fear](../04_Dialogue_Database/law_confront.md#node-let_go_fear) | 동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [law_confront/fight](../04_Dialogue_Database/law_confront.md#node-fight) | **전투 시작/적대**: 추궁하는 사람와 그 세력 |

#### 상황별 대사 전문

##### 대화 law_confront

전체 분기: [law_confront](../04_Dialogue_Database/law_confront.md) · 기획 메모: 공용 추궁 대화(law.gd). 어느 세력이든 이 하나로 추궁한다. {fine} {bribe} {name}은 그때의 값.

- 언제: 범죄가 들켜 추궁받을 때 — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/law_confront.md#node-greet) | `returned` 3번; `unmoved` 1번; `insulted` 1번 | 「거기 {name}, 멈춰요. 본 사람이 있어요. 도망칠 생각이면 지금 말고 저 문 앞에서 하고, 말할 생각이면 여기서 해요. 벌금은 금화 {fine}닢이에요.」 | `bribed`, `fight`, `flee`, `insulted`, `jail`, `let_go`, `let_go_fear`, `let_go_lie`, `paid`, `returned`, `unmoved` |
| [returned](../04_Dialogue_Database/law_confront.md#node-returned) | `greet` 1번 | 당신이 내놓은 물건을 하나씩 꼼꼼히 세어 봅니다. 「…다 있네요. 그래도 없던 일은 아니에요. 금화 {fine}닢.」 | `greet`, `paid`, `poor` |
| [poor](../04_Dialogue_Database/law_confront.md#node-poor) | `returned` 2번 | 「돈은 없는데 돌려줄 마음은 있었다. …그런 도둑은 처음 보네요. 하룻밤 자고 가요. 문은 잠글 거예요.」 | `flee`, `jail` |
| [paid](../04_Dialogue_Database/law_confront.md#node-paid) | `greet` 2번; `returned` 1번 | 「받았어요. 장부에는 '물건값'이라고 적을게요. 다음에는 정말 물건값이면 좋겠네요.」 | — |
| [bribed](../04_Dialogue_Database/law_confront.md#node-bribed) | `greet` 3번 | 금화를 받은 손이 슬그머니 닫힙니다. 「[wary]…제가 잘못 본 것 같네요. 오늘은 해가 좀 눈부셔서요.[/wary]」 | — |
| [let_go](../04_Dialogue_Database/law_confront.md#node-let_go) | `greet` 4번 성공 | 당신을 가만히 보던 얼굴에서 한숨이 새어 나옵니다. 「[sad][slow]저도 그런 해가 있었어요.[/slow] 가요. 대신 여기서 그 얼굴로 다시 만나지는 말죠.[/sad]」 | — |
| [let_go_lie](../04_Dialogue_Database/law_confront.md#node-let_go_lie) | `greet` 5번 성공 | 「[wary]…그래요? 옷이 비슷했나. 됐어요, 가 봐요.[/wary]」 돌아서 가는데 등 뒤로 시선이 한 번 더 따라붙습니다. 다 믿지는 않은 모양입니다. | — |
| [let_go_fear](../04_Dialogue_Database/law_confront.md#node-let_go_fear) | `greet` 6번 성공 | 상대가 주위를 둘러보고는 한 걸음 물러납니다. 「[tremble]…아니요.[/tremble] 저도 집에 가야죠. 저는 아무것도 못 봤어요.」 | — |
| [unmoved](../04_Dialogue_Database/law_confront.md#node-unmoved) | `greet` 4번 실패 | 「[tired]그 말, 오늘만 세 번째예요. 다들 먹일 입이 있더라고요. 벌금은 {fine}닢 그대로예요.[/tired]」 | `greet` |
| [insulted](../04_Dialogue_Database/law_confront.md#node-insulted) | `greet` 5번 실패; `greet` 6번 실패 | 상대의 표정이 굳더니 수첩에 줄 하나를 더 긋습니다. 「[angry]그렇게 나올 줄은 몰랐네요. 벌금을 더 적을게요. 이제 {fine}닢이에요.[/angry]」 | `greet` |
| [jail](../04_Dialogue_Database/law_confront.md#node-jail) | `greet` 7번; `poor` 1번 | 당신은 좁은 방에 갇힙니다. 있는 것이라고는 짚 한 단과 물그릇 하나뿐입니다. 밖에서는 누가 밤새 같은 노래를 자꾸 틀리게 부릅니다. 아침에 문이 열렸을 때 훔친 물건은 사라졌고, 당신은 잠도 별로 자지 못했습니다. | — |
| [flee](../04_Dialogue_Database/law_confront.md#node-flee) | `greet` 8번; `poor` 2번 | 발소리가 당신을 따라오다가 점점 멀어집니다. 그래도 얼굴은 이미 봤을 겁니다. 한동안은 이 근처에서 눈에 띄지 않는 게 좋겠습니다. | — |
| [fight](../04_Dialogue_Database/law_confront.md#node-fight) | `greet` 9번 | 상대의 목소리가 낮아지고, 외투 자락이 뒤로 젖혀집니다. 「[stern]겨우 이런 일로 칼을. …그래요. [drop]그럼.[/drop][/stern]」 | — |

## voice.pick_blackmail

**손목을 잡은 사람**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The One Holding Your Wrist |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | — |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [pick_blackmail/scared](../04_Dialogue_Database/pick_blackmail.md#node-scared) | 동료 관계(본 일의 표식): 잔혹(`cruelty`) |

#### 상황별 대사 전문

##### 대화 pick_blackmail

전체 분기: [pick_blackmail](../04_Dialogue_Database/pick_blackmail.md) · 기획 메모: 소매치기가 걸렸을 때: 눈감는 값을 부르는 사람(temper blackmail).

- 언제: 소매치기가 들켰을 때(품 표의 temper) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/pick_blackmail.md#node-greet) | 시작 | 누가 당신의 손목을 덥석 잡습니다. 그런데 소리를 지르기는커녕 오히려 목소리를 낮춥니다. 「[grin][whisper]쉿.[/whisper] 소리 지르면 저도 귀찮아져요. 금화 서른 닢이면 저는 그냥 손이 따뜻했던 걸로 할게요.[/grin]」 | `ok`, `scared`, `shout` |
| [ok](../04_Dialogue_Database/pick_blackmail.md#node-ok) | `greet` 1번 | 그 사람은 당신의 손목을 놓고 구겨진 소매까지 매만져 줍니다. 「[smile]좋은 하루 보내세요. 아, 저쪽 큰 모자 쓴 사람은 안 돼요. 제 사촌이에요.[/smile]」 | — |
| [scared](../04_Dialogue_Database/pick_blackmail.md#node-scared) | `greet` 2번 성공 | 당신의 손목에서 손이 떨어집니다. 그 사람은 손가락을 하나씩 접어 소매 속에 감춥니다. 「…[tremble]농담이었어요.[/tremble] 여기서는 다들 이런 농담을 해요.」 | — |
| [shout](../04_Dialogue_Database/pick_blackmail.md#node-shout) | `greet` 2번 실패; `greet` 3번 | 「[shout]도둑이야![/shout]」 소리가 어찌나 큰지, 지른 사람도 놀란 얼굴입니다. | — |

## voice.pick_fear

**손목을 잡은 사람**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The One Holding Your Wrist |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | — |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [pick_fear/greet](../04_Dialogue_Database/pick_fear.md#node-greet) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [pick_fear/greet](../04_Dialogue_Database/pick_fear.md#node-greet) | 동료 관계(본 일의 표식): 잔혹(`cruelty`), 욕심(`greed`) |
| [pick_fear/greet](../04_Dialogue_Database/pick_fear.md#node-greet) | 동료 관계(본 일의 표식): 자비(`mercy`) |

#### 상황별 대사 전문

##### 대화 pick_fear

전체 분기: [pick_fear](../04_Dialogue_Database/pick_fear.md) · 기획 메모: 소매치기가 걸렸을 때: 겁먹고 내미는 사람(temper fear).

- 언제: 소매치기가 들켰을 때(품 표의 temper) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/pick_fear.md#node-greet) | 시작 | 들킨 건 당신인데, 겁을 먹은 건 저쪽입니다. 손목을 잡을 생각도 못 하고 뒤로 물러서다가 넘어질 뻔합니다. 「가져가요. 이게 다예요. [tremble]정말로 이게 다예요.[/tremble]」 | `give`, `leave_it`, `take` |
| [leave_it](../04_Dialogue_Database/pick_fear.md#node-leave_it) | `greet` 1번 | 그 사람은 두 손으로 주머니를 덮고 서서 고개를 끄덕입니다. 「[fear]…네. 네, 네. 아무것도 못 봤어요.[/fear]」 | — |
| [take](../04_Dialogue_Database/pick_fear.md#node-take) | `greet` 2번 | 그 사람은 세어 보지도 않고 당신에게 돈을 건넵니다. 그러고는 서둘러 걸어갑니다. 뛰고 싶은 걸 억지로 참는 걸음입니다. | — |
| [give](../04_Dialogue_Database/pick_fear.md#node-give) | `greet` 3번 | 당신이 돌아서고 나서야 등 뒤에서 묻는 소리가 들립니다. 「[surprise]…왜요?[/surprise]」 그 사람은 돈을 받은 손바닥을 아직 접지도 못하고 있습니다. | — |

## voice.pick_recruit

**손목을 잡은 사람**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | The One Holding Your Wrist |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | — |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [pick_recruit/again](../04_Dialogue_Database/pick_recruit.md#node-again) | 동료 관계(본 일의 표식): 기만(`deceit`) |

#### 상황별 대사 전문

##### 대화 pick_recruit

전체 분기: [pick_recruit](../04_Dialogue_Database/pick_recruit.md) · 기획 메모: 소매치기가 걸렸을 때: 솜씨를 사는 사람(temper recruit).

- 언제: 소매치기가 들켰을 때(품 표의 temper) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/pick_recruit.md#node-greet) | 시작 | 당신의 손목을 잡은 사람이 화를 내는 대신 손가락을 하나씩 살펴봅니다. 물건을 고르는 눈입니다. 「엄지가 느리네. 나머지는 쓸 만해. 누구한테 배웠어?」 | `again`, `again_fail`, `self`, `teacher` |
| [self](../04_Dialogue_Database/pick_recruit.md#node-self) | `greet` 1번 | 「그런 것 같더라. 다음에는 말을 걸면서 해. 사람은 대답할 때 주머니를 안 봐.」 그러고는 당신의 손을 놓아줍니다. | — |
| [teacher](../04_Dialogue_Database/pick_recruit.md#node-teacher) | `greet` 2번 | 「그럼 좋은 스승은 아니었네.」 그 사람은 웃으면서 당신의 손을 놓아줍니다. 「가. 오늘 일은 수업료로 치지.」 | — |
| [again](../04_Dialogue_Database/pick_recruit.md#node-again) | `greet` 3번 성공 | 그 사람은 제 주머니를 만져 보고서야 비어 있는 걸 압니다. 그러더니 어깨를 들썩이며 웃습니다. 「[grin]아. 아아. 가져가. 돌려받으면 내가 못 배우잖아.[/grin]」 | — |
| [again_fail](../04_Dialogue_Database/pick_recruit.md#node-again_fail) | `greet` 3번 실패 | 이번에는 손등을 찰싹 얻어맞습니다. 아프지는 않습니다. 「[b]엄지[/b]라니까. 가 봐.」 | — |

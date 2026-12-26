# 늦게 온 상인 (calledan.inn_keeper_other)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 늦게 온 상인 |
| 영어 이름 | The Late Merchant |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [느린 해 여관 물건](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 소리:** 바람이 없다. 먼 곳의 소리가 늦게 도착한다(연출: 바크 자막이 반 박자 늦게). `docs/story/02_act2.md:12`
- 떠난 토르방(`torvan_left`):** 관문 광장에 그가 먼저 와 있다. 리네 앞에 앉아 있다. "늦었군. 아니, 내가 일찍 온 거지. 15년 늦게." 그는 다시 합류하지 않는다(설득 불가). 리네를 깨울지는 플레이어가 새벽 조각으로 정할 수 있다 — 깨우면 토르방이 "…고맙다는 말은 안 하겠다. 너희한텐." 그리고 리네를 데리고 피난처로 간다. `docs/story/companions.md:88`
- 놓치면: 나무 말을 못 찾으면 토르방의 딸 이야기는 2막 [C-토르방-2]에서야 처음 나옴(더 늦게, 더 아프게). `docs/story/01_act1.md:117`
- · E3a · 새 신은 하루를 닫았다. 다만 예전 여신보다 조금 늦게, 조금 다정하게. 사람들은 해 질 녘이면 이유 없이 손등을 쓰다듬는 버릇이 생겼다. 그곳에 누군가의 손이 있었던 것처럼. · The new god closed the day — only a little later than the old goddess had, and a little more gently. People took to stroking the backs of their hands at dusk for no reason, as if someone's hand had once rested there. · `docs/story/03_act3.md:318`
- 결과: pressed → 2막 [C-이세른-2] 편지 장면이 천문관 1층에서(빨리). spared → 천문관 꼭대기에서(늦게, 그녀가 먼저 "같이 올라가 주겠소?"라고 청함). `docs/story/companions.md:229`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `inn_common`) > 여관 '느린 해' | 13,112 | `inn_keeper_other` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel` | [calledan_inn_merchant](../04_Dialogue_Database/calledan_inn_merchant.md) | `data/maps/calledan.json:493` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 calledan_inn_merchant

전체 분기: [calledan_inn_merchant](../04_Dialogue_Database/calledan_inn_merchant.md) · 기획 메모: 칼레단 여관 거점 — 할다도 오렐도 없을 때(문이 닫히기 전에 들어온 상인). 상점 shop_calledan.

- 언제: 왕도 칼레단의 늦게 온 상인에게 말 걸기(칸 13,112) — 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) | `still` 1번; `vartan` 1번; `gob` 1번 | 「축제에 물건을 대러 왔는데 15년 늦었지 뭡니까. 문이 열린 틈에 들어왔더니 손님은 다 굳어 있고. 움직이는 손님은 당신들이 처음입니다.」 | `bye`, `gob`, `shop`, `still`, `vartan` |
| [shop](../04_Dialogue_Database/calledan_inn_merchant.md#node-shop) | `greet` 1번 | 「떨이는 아닙니다. 하지만 내일이 온다는 보장도 없으니, 잘 해 드리지요.」 | 끝 |
| [still](../04_Dialogue_Database/calledan_inn_merchant.md#node-still) | `greet` 2번 | 「거래처 하나가 통째로 탔습니다. 재망토 짓이라는 말이 반, 저녁의 집이 스스로 했다는 말이 반이지요. 저는 출처 모르는 물건은 안 삽니다. 살아 나온 분이 몇 안 된다는 것, 그것만 확실합니다.」 | `greet` |
| [vartan](../04_Dialogue_Database/calledan_inn_merchant.md#node-vartan) | `greet` 3번 | 「반값이 됐습니다. 땅이 반만 남았으니까요. 영주님은 사람들을 데리고 경계 안으로 들어오셨답니다. 왕께 무얼 바치러 간다는데, 그 짐이 뭔지는 말을 안 해요. 그런 거래엔 저는 안 낍니다.」 | `greet` |
| [gob](../04_Dialogue_Database/calledan_inn_merchant.md#node-gob) | `greet` 4번 | 「농가 고블린들이 버섯 한 자루를 보냈습니다. 값은 안 적혀 있고, '할매가 그랬다, 먹고 이겨라'랍니다. 공짜가 제일 비싼 법인데, 이건 그냥 드셔도 될 것 같습니다.」 | `greet` |
| [bye](../04_Dialogue_Database/calledan_inn_merchant.md#node-bye) | `greet` 5번 | 「[smile]이기십시오. 외상값 받으러 가야 하니까.[/smile]」 | 끝 |

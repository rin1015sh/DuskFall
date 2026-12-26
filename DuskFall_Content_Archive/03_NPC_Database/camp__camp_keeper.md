# 캠프지기 우르사 (camp.camp_keeper)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 산적 두목 |
| 영어 이름 | Ursa the Campkeeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | — |
| 맵 | [캠프](../02_World_and_Maps/camp.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [산적 두목](../08_Combat_and_Character_Database/monsters.md#bandit_captain) 수치 |
| 대화 | 가능 |
| 거래 | [캠프 보급관](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **회색귀 고블린** (밀려난 자들) · 먹고 살 땅. 언젠가 옛 굴로 돌아가기 · 두목 그루샥(기존 goblin_boss 재해석), 늙은 이야기꾼 니브 · 1막 감시탑에서 통행세·식량으로 화해 → 잿개울 움푹 땅 무리 설득(`goblins_resettled`) · 감시탑·움푹 땅에서 몰살(`goblins_slain`), 바르탄에 노역으로 팔면(`goblins_sold`) · `docs/story/00_overview.md:205`
- · 3 · 1막 초 · 고블린들은 굶주린 피난민이다 — 그들 땅이 저녁에 삼켜졌다 · 고블린 두목·포로 고블린·흔적(옛 굴의 지도) · [1-05], [1-S02] · `docs/story/00_overview.md:144`
- 잿개울 산적 = 순수 지역 이야기(황혼과 무관 — 북쪽 탑 두목은 그냥 무서운 사람). 티스가 숨어 있다. 짐승들(ashbrook_beasts) = 경계에서 밀려난 짐승 — 숲(grove)에 황혼에 물든 늑대 한 마리가 섞여 있다(작은 떡밥). `docs/story/00_overview.md:210`
- 등장: 산적 두목 칼린 녹스(bandit_captain, hostile, 세력 `bandits`) — 기존 배치에 이름만 `docs/story/01_act1.md:287`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [캠프](../02_World_and_Maps/camp.md) | — | 8,5 | `camp_keeper` | 중립 | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `data/maps/camp.json:132` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 camp_keeper

전체 분기: [camp_keeper](../04_Dialogue_Database/camp_keeper.md) · 기획 메모: 캠프지기(자체 NPC): 부활(200gp)·재분배(100gp — 말하는 사람)·보급관 상점·떠나기.

- 언제: 캠프의 산적 두목에게 말 걸기(칸 8,5) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_keeper.md#node-greet) | `revived` 1번 | 「불 꺼지기 전에 왔군. 앉게. 앉아서 말하게. 뭐가 필요한가?」 | `bye`, `respec`, `revived`, `shop` |
| [revived](../04_Dialogue_Database/camp_keeper.md#node-revived) | `greet` 1번 | 「숨 돌아왔네. 등 두드리지 말고 물부터 먹이게. …다음엔 업고 오지 말고 걸어서들 오고.」 | `greet` |
| [respec](../04_Dialogue_Database/camp_keeper.md#node-respec) | `greet` 2번 | 「눈 감게. 불 쪽으로 더 붙어. 손에 밴 것부터 하나씩 풀어 보지.」 | 끝 |
| [shop](../04_Dialogue_Database/camp_keeper.md#node-shop) | `greet` 3번 | 「골라 보게. 만졌으면 제자리에 놓고.」 | 끝 |
| [bye](../04_Dialogue_Database/camp_keeper.md#node-bye) | `greet` 4번 | 「밥은 먹고 가나? …됐네, 가게. 불은 켜 두지.」 | 끝 |

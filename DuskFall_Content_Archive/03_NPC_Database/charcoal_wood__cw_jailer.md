# 조는 간수 보름 (charcoal_wood.cw_jailer)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 조는 간수 보름 |
| 영어 이름 | Borm, the Dozing Jailer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `cw_band` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [버그베어 전사](../08_Combat_and_Character_Database/monsters.md#bugbear_warrior) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · B02 · 티스 ↔ 브루나 · 1막 바르탄 캠프 장례 천막 앞 · 둘 다 파티 · 브루나 "너 지난번 그 과부 장례식 거기 있었지." 티스 "…조문객이었어요. 아주 진심인." 브루나 "부조는 얼마 했는데." 티스 "…" / Bruna "You were at that widow's funeral, weren't you." Tis "...As a mourner. A very sincere one." Bruna "How much did you give?" Tis "..." · `docs/story/companions.md:625`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 숯광 > 숯광 | 121,11 | `cw_jailer` | 중립 | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`) | [cw_jailer](../04_Dialogue_Database/cw_jailer.md) | `data/maps/charcoal_wood.json:179` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/orc_warrior.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [cw_jailer/no](../04_Dialogue_Database/cw_jailer.md#node-no) | **전투 시작/적대**: 조는 간수 보름와 그 세력 |

## 상황별 대사 전문

### 대화 cw_jailer

전체 분기: [cw_jailer](../04_Dialogue_Database/cw_jailer.md) · 기획 메모: 숯굽는 숲 숯광 — 조는 버그베어. 재우거나, 매수하거나, 겁주거나.

- 언제: 숯굽는 숲의 조는 간수 보름에게 말 걸기(칸 121,11) — 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cw_jailer_asleep`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_jailer.md#node-greet) | 시작 | 버그베어가 벽에 기대 꾸벅꾸벅 졸고 있습니다. 무릎 위에 뜨다 만 목도리가 있습니다. 당신의 발소리에 한쪽 눈이 반쯤 열립니다. 「…교대야?」 | `back`, `no`, `paid`, `sleep`, `up` |
| [up](../04_Dialogue_Database/cw_jailer.md#node-up) | `greet` 1번 성공; `greet` 5번 | 「[tired]으응… 고마워.[/tired] 추워, 여기.」 버그베어가 목도리를 끌며 뚜껑 쪽으로 올라갑니다. 한 번도 돌아보지 않습니다. | 끝 |
| [sleep](../04_Dialogue_Database/cw_jailer.md#node-sleep) | `greet` 2번 성공 | 눈이 다시 감깁니다. 코 고는 소리가 동굴만큼 깊어집니다. | 끝 |
| [paid](../04_Dialogue_Database/cw_jailer.md#node-paid) | `greet` 3번 | 버그베어가 금화를 깨물어 보고, 아주 큰 소리로 말합니다. 「[grin]나 잔다! 엄청 깊이![/grin]」 | 끝 |
| [no](../04_Dialogue_Database/cw_jailer.md#node-no) | `greet` 1번 실패; `greet` 2번 실패 | 두 눈이 다 열립니다. 「…너 털이 없네.」 생각하는 데 시간이 조금 걸립니다. 「[shout]침입자다![/shout]」 | 끝 |
| [back](../04_Dialogue_Database/cw_jailer.md#node-back) | `greet` 4번 | 「교대 아니면 말 걸지 마…」 눈이 다시 스르르 감깁니다. | 끝 |
| [again](../04_Dialogue_Database/cw_jailer.md#node-again) | 시작 | 버그베어가 목도리를 덮고 자고 있습니다. 진짜로 자는지는 알 수 없습니다. | 끝 |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 말뚝 진영 | 거기 서. 대장이 부르지 않은 사람은 울타리 안에 못 들어간다. |

# 젊은 수사 (calledan.house_asks)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 젊은 수사 |
| 영어 이름 | A Young Brother |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_square` — 공동체 저녁의 집 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 x_erase, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 목적(디자인): 상냥하고 예의 바른, 아버지를 믿고 싶은 젊은이. 영입은 쉽다 — 어려운 건 [1-18]이다. `docs/story/01_act1.md:373`
- · 카스 엘스 · 합쇼체 · 0 · 굳었을 때 나이 그대로의 젊은 군인. 아버지와 갈린다 · `docs/story/VOICE_GUIDE.md:334`
- · 헤스타·다리야·유스·시에나·유니(해요체 젊은이) · 헤스타 = 화가 나 있음, 다리야 = 갚을 목록, 유스 = 느려서 단어가 빠짐, 시에나 = 노래 박자, 유니 = 배운 말 흉내 · `docs/story/VOICE_GUIDE.md:351`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 92,74 | `house_asks` | 중립 | `house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`) | [calledan_house_asks](../04_Dialogue_Database/calledan_house_asks.md) | `data/maps/calledan.json:1498` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [calledan_house_asks/wake](../04_Dialogue_Database/calledan_house_asks.md#node-wake) | 공동체 평판 +1: 물방앗간 사람들 — 쉼터 사람들이 깨어날 준비를 시켰다 |
| [calledan_house_asks/free](../04_Dialogue_Database/calledan_house_asks.md#node-free) | 동료 관계(본 일의 표식): 자유(`freedom`) |

## 상황별 대사 전문

### 대화 calledan_house_asks

전체 분기: [calledan_house_asks](../04_Dialogue_Database/calledan_house_asks.md) · 기획 메모: 저녁의 집을 차지한 뒤(C13) — 집이 주인에게 묻는다. house_told_wake · house_told_wait · house_told_free

- 언제: 왕도 칼레단의 젊은 수사에게 말 걸기(칸 92,74) — `house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_house_asks.md#node-greet) | 시작 | 「[wary]저… 이제 이 집은 당신들 거라고 들었습니다. 그럼 여쭤봐도 됩니까. 아침 기도는 뭐라고 하면 됩니까? 아침이 없어서 안 했는데, 주인이 바뀌면 하는 건지. 그리고 쉼터의 사람들은요. 등에 기름은 계속 채웁니까?[/wary]」 | `free`, `wait`, `wake` |
| [wake](../04_Dialogue_Database/calledan_house_asks.md#node-wake) | `greet` 1번 | 수사는 소매를 걷어붙이고 손바닥에 물, 담요, 등이라고 받아 적습니다. 「몇 명분입니까. …전부요. 네. [b]전부.[/b]」 그러고는 걸어서 나가는가 싶더니, 두 걸음 만에 뛰기 시작합니다. | 끝 |
| [wait](../04_Dialogue_Database/calledan_house_asks.md#node-wait) | `greet` 2번 | 「네. 그대로. 원장님도 늘 그렇게 말씀하셨습니다.」 수사가 고개를 숙입니다. 물으러 올 때는 한참 머뭇거리더니, 물러가는 것은 금방입니다. | 끝 |
| [free](../04_Dialogue_Database/calledan_house_asks.md#node-free) | `greet` 3번 | 「[surprise]…저희가요?[/surprise]」 수사가 뒤를 돌아보고, 뒤에 선 수사들도 덩달아 자기 뒤를 돌아봅니다. 수사는 애꿎은 빈 물통만 들었다 놓습니다. 「정해 본 적이 없어서요. 저는, [slow]저는 물을 데우고 싶습니다.[/slow]」 | 끝 |

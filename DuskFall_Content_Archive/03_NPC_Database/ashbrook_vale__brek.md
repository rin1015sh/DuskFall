# 감독관 브렉 (ashbrook_vale.brek)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 산적 칼잡이 |
| 영어 이름 | Overseer Brek |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `vartan` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [산적 칼잡이](../08_Combat_and_Character_Database/monsters.md#bandit) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md)(퀘스트 단계 buyer) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 3은 입이 험한 인물(보르스·산적·칼잡이·간수·재망토 병사·라스코 무리)에게는 버릇이어도 된다. 그 밖의 인물에게는 **한 인물에 한두 번**, 가장 무너지는 장면에서만. `docs/story/VOICE_GUIDE.md:97`
- · 산적·칼잡이·간수 · 해체 · 3~4 · 겁먹을수록 욕이 는다. 먼저 부모를 건드리는 쪽이 겁먹은 쪽이다 · `docs/story/VOICE_GUIDE.md:346`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | — | 44,88 | `brek` | 중립 | 항상 | [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md) | `data/maps/ashbrook_vale.json:749` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 vartan_recruiter

전체 분기: [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md) · 기획 메모: [1-08] 잿개울 농가 길목의 바르탄 광산 감독관. 고블린을 노역꾼으로 팔 수 있다는 정보(B1-2의 세 번째 갈래 열쇠).

- 언제: 잿개울 골짜기의 산적 칼잡이에게 말 걸기(칸 44,88) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/vartan_recruiter.md#node-greet) | `gob` 1번; `estate` 1번; `tl_chains` 1번 | 「일꾼 구하오. 바르탄 영지 광산. 먹여 주고 재워 주오. 사람이든 아니든 상관없소.」 | `estate`, `gob`, `leave`, `tl_chains` |
| [gob](../04_Dialogue_Database/vartan_recruiter.md#node-gob) | `greet` 1번 | 「움푹 땅에 고블린 한 무리가 있다 들었소. 데려오면 머릿수대로 쳐 주겠소. 사슬은 우리 쪽에서 준비하고.」 브렉은 무슨 말을 더 하려다가 그만둡니다. 「…밥은 진짜로 나오오.」 | `greet` |
| [estate](../04_Dialogue_Database/vartan_recruiter.md#node-estate) | `greet` 2번 | 「[wary]경계 바로 앞인데 경계가 안 넘어오는 땅이오. 영주님 덕이라고들 하오. 어떻게 하시는지는… [whisper]나는 광산 일만 보오.[/whisper][/wary]」 | `greet` |
| [leave](../04_Dialogue_Database/vartan_recruiter.md#node-leave) | `greet` 3번 | 「마음 바뀌면 오시오. 나는 여기 있으니.」 | 끝 |
| [tl_chains](../04_Dialogue_Database/vartan_recruiter.md#node-tl_chains) | `greet` 4번 | 브렉이 허리춤에 달린 고리를 얼른 손으로 덮습니다. 그래도 당신은 [b]열두 개[/b]까지 셌습니다. 「…머릿수당이오. 내 머리도 세고 있소. 올해는 광산이 아니라 서쪽으로 보낸다 하오. [whisper]왜냐고는, 안 물었소.[/whisper]」 | `greet` |

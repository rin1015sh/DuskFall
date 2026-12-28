# 밭에 사는 회색귀 (ashbrook_vale.farm_settler_a)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 고블린 검사 |
| 영어 이름 | Greyear Settler |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `settled_goblins` — 공동체 회색귀 |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 검사](../08_Combat_and_Character_Database/monsters.md#goblin_warrior) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, king, leave, seat, solo, talk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 1 · 첫 1시간 안에 "베스페론을 막아라"가 목표로 나오지 않는다 · **통과** · [1-01]~[1-11] 대화 9개의 화면 글에 '베스페론'·'황혼낙하' 0회(자동 검사). 이름은 [1-12] 언덕길 매복(잿개울 뒤 — 약 2~3시간)에서 처음. 첫 목표는 "살아남아라 → 치유사를 찾아라" · `docs/story/00_overview.md:406`
- · 5 · 결말 5개+, 조건이 flags.md 플래그로만 · **통과** · 결말 8개(E1·E1b·E2·E3a·E3b·E4·E5·E6). 조건 플래그 10개 모두 flags.md 3막 표에 있음(자동 검사) · `docs/story/00_overview.md:410`
- · 6 · 모든 플래그가 켜는 곳·읽는 곳을 하나 이상 · **통과(조건부)** · 등록부 219행 모두 두 칸이 채워짐(자동 검사). 단 일부 '읽는 곳'은 대화 JSON이 아니라 장면 카드의 바크·맵 배치(`[막-번호]` 표기)·에필로그 슬라이드다 — 맵·에필로그 데이터를 만들 때 실제로 읽게 해야 함. 엔진이 켜야 하는 태그 10개(`*_in_party` 6, 조사 태그 4 외)는 engine_needs H3·6.4 · `docs/story/00_overview.md:411`
- · 7 · 대화 JSON이 5.1 형식, 모든 goto·success·fail이 실제 노드, 끝나지 않는 노드 없음 · **통과** · 66개 검사 오류 0(능력치·기술 이름, 효과 종류, ko/en 둘 다 포함) · `docs/story/00_overview.md:412`
- > 2026-12-05 점검. 자동 검사(대화·퀘스트 구조, 플래그 등록부, 금지어, 초반 대화 화면 글)는 스크립트로 돌렸고, 나머지는 문서를 대조했다. `docs/story/00_overview.md:401`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 불탄 농가 | 22,112 | `farm_settler_a` | 중립 | `goblins_resettled` | [st_settler_a](../04_Dialogue_Database/st_settler_a.md) | `data/maps/ashbrook_vale.json:737` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/goblin_swordsman.webp`

## 상황별 대사 전문

### 대화 st_settler_a

전체 분기: [st_settler_a](../04_Dialogue_Database/st_settler_a.md)

- 언제: 잿개울 골짜기의 고블린 검사에게 말 걸기(칸 22,112) — `goblins_resettled`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `farm_cellar_known` 그리고 꺼짐(`settler_a_cellar`)이면 → `cellar`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_settler_a.md#node-greet) | 시작 | 「이거 순무. 이거 풀. 이거 순무. 이거… 농부, 이거 뭐야?」 고블린이 뿌리째 뽑은 것을 당신 코앞에 내밉니다. | `q0` |
| [q0](../04_Dialogue_Database/st_settler_a.md#node-q0) | `greet` 1번 | 고블린이 얼른 도로 심고 흙을 다독입니다. 「미안. 더 자.」 | — |
| [cellar](../04_Dialogue_Database/st_settler_a.md#node-cellar) | 시작 | 「너 지하실 봤지? 냄새 난다, 너한테서. 버섯은 우리가 안 심었다. 혼자 왔다. 그래서 이름 지어 줬다. 농부 둘.」 | — |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_ashbrook_vale_1` | 항상 · 잿개울 골짜기 | 고블린 검사: 밀은 언제 익어?<br>고블린 검사: 해가 지면.<br>고블린 검사: …그럼 밀 말고. |

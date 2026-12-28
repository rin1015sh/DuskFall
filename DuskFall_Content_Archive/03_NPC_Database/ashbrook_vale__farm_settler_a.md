# 밭에 사는 회색귀 (ashbrook_vale.farm_settler_a)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 고블린 전사 |
| 영어 이름 | Greyear Settler |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `settled_goblins` — 공동체 회색귀 |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 전사](../08_Combat_and_Character_Database/monsters.md#goblin_warrior) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, king, leave, seat, solo, talk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 목적(디자인): 마지막 해넘이가 오면 경계 안 시간이 한꺼번에 흐른다. 관문 마을은 혼란에 빠질 것이다. 토르방은 그때 그 문 앞에 서겠다고 한다 — **최종 전투에서 빠지는 것을 감수하고**. 플레이어는 강한 전사를 잃을지, 그를 붙잡을지 고른다. `docs/story/companions.md:101`
- 등장: 그루샥(goblin_boss, hostile, 세력 `clearing_goblins`), 고블린 전사 3(goblin_warrior) `docs/story/01_act1.md:86`
- 장소: `ashbrook_vale` / hollow 구역(기존) — 망꾼 고블린 2(기존), 니브와 무리(새끼·늙은이 6, 전사 4) `docs/story/01_act1.md:249`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 불탄 농가 | 22,112 | `farm_settler_a` | 중립 | `goblins_resettled` | [st_settler_a](../04_Dialogue_Database/st_settler_a.md) | `data/maps/ashbrook_vale.json:737` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/goblin_swordsman.webp`

## 상황별 대사 전문

### 대화 st_settler_a

전체 분기: [st_settler_a](../04_Dialogue_Database/st_settler_a.md)

- 언제: 잿개울 골짜기의 고블린 전사에게 말 걸기(칸 22,112) — `goblins_resettled`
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
| `gossip_ashbrook_vale_1` | 항상 · 잿개울 골짜기 | 고블린 전사: 밀은 언제 익어?<br>고블린 전사: 해가 지면.<br>고블린 전사: …그럼 밀 말고. |

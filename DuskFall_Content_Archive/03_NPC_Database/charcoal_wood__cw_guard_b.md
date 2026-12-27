# 진영을 지키는 병사 (charcoal_wood.cw_guard_b)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 진영을 지키는 병사 |
| 영어 이름 | Camp Soldier |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `cw_band` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [홉고블린 전사](../08_Combat_and_Character_Database/monsters.md#hobgoblin_warrior) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 6. 병사: 「동쪽으로 뛰다 멈췄다. 경계 쪽. 얼굴이 웃고 있다. 집에 가는 길이었다.」 / "Stopped mid-run, eastward, toward the border. He's smiling. He was on his way home." `docs/story/02_act2.md:431`
- 3은 입이 험한 인물(보르스·산적·칼잡이·간수·재망토 병사·라스코 무리)에게는 버릇이어도 된다. 그 밖의 인물에게는 **한 인물에 한두 번**, 가장 무너지는 장면에서만. `docs/story/VOICE_GUIDE.md:97`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 말뚝 진영 | 22,14 | `cw_guard_b` | 중립 | 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`) | [cw_guard](../04_Dialogue_Database/cw_guard.md) | `data/maps/charcoal_wood.json:152` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/hobgoblin.webp`

## 상황별 대사 전문

### 대화 cw_guard

전체 분기: [cw_guard](../04_Dialogue_Database/cw_guard.md) · 기획 메모: 숯굽는 숲 — 병사들의 짧은 말.

- 언제: 숯굽는 숲의 숯을 세는 병사에게 말 걸기(칸 18,12) — 꺼짐(`cw_drove`)
- 언제: 숯굽는 숲의 진영을 지키는 병사에게 말 걸기(칸 22,14) — 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`)
- 언제: 숯굽는 숲의 숯마당 병사에게 말 걸기(칸 36,33) — 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cw_deal`이면 → `deal`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_guard.md#node-greet) | 시작 | 병사가 언 손가락에 입김을 붑니다. 「[stern]숯만 봐. 나 말고.[/stern]」 | `fingers`, `leave` |
| [fingers](../04_Dialogue_Database/cw_guard.md#node-fingers) | `greet` 1번 | 장갑 낀 손에 손가락이 셋뿐입니다. 「둘은 여울에 두고 왔어. [slow]얼음이 달라고 해서.[/slow]」 | `ford`, `leave` |
| [ford](../04_Dialogue_Database/cw_guard.md#node-ford) | `fingers` 1번 | 「해가 안 지는 땅 북쪽. 거기는 [b]겨울이 멈췄어.[/b] 열다섯 해째 같은 눈이 내려.」 병사가 다시 숯마당을 봅니다. 「말 많이 했다. 가.」 | 끝 |
| [deal](../04_Dialogue_Database/cw_guard.md#node-deal) | 시작 | 「대장이 웃었어.」 병사가 주위를 둘러보고 말합니다. 「[whisper]소문내지 마.[/whisper]」 | 끝 |
| [leave](../04_Dialogue_Database/cw_guard.md#node-leave) | `greet` 2번; `fingers` 2번 | 입김이 한 번 더 하얗게 오릅니다. | 끝 |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 말뚝 진영 | 거기 서. 대장이 부르지 않은 사람은 울타리 안에 못 들어간다. |

# 바느질하는 고블린 니트 (charcoal_wood.cw_goblin_sew)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 바느질하는 고블린 니트 |
| 영어 이름 | Nit, a Goblin with a Needle |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `cw_band` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 졸개](../08_Combat_and_Character_Database/monsters.md#goblin_minion) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md)(퀘스트 단계 mittens) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 15년간 · 황혼 경계가 해마다 몇 리씩 밖으로 밀려남. 경계 안 땅을 잃은 **회색귀 고블린**·짐승들이 변경으로 밀려남 · `docs/story/00_overview.md:59`
- · **회색귀 고블린** (밀려난 자들) · 먹고 살 땅. 언젠가 옛 굴로 돌아가기 · 두목 그루샥(기존 goblin_boss 재해석), 늙은 이야기꾼 니브 · 1막 감시탑에서 통행세·식량으로 화해 → 잿개울 움푹 땅 무리 설득(`goblins_resettled`) · 감시탑·움푹 땅에서 몰살(`goblins_slain`), 바르탄에 노역으로 팔면(`goblins_sold`) · `docs/story/00_overview.md:205`
- · 11 · 기존 콘텐츠(감시탑·잿개울·캠프)가 자리 잡음 · **통과** · 감시탑 [1-01]~1-05, 잿개울 [1-08]~1-S03, 캠프지기=우르사. 브리엔·오렌 정리는 engine_needs 7절 · `docs/story/00_overview.md:416`
- 처음 1시간 점검:** 감시탑~잿개울 앞부분([1-01]~[1-10])에는 베스페론·황혼낙하라는 말이 없다. 브루나의 "저녁", 고블린의 "해가 안 지는 저녁"만 있다. `docs/story/01_act1.md:32`
- 장소: `fallen_watch` / cave 구역(기존) — 잠긴 상자 `cave_chest` 옆에 **새 조사 지점 `caravan_packs`**(고블린이 끌고 온 행렬 짐 더미) `docs/story/01_act1.md:107`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 말뚝 진영 | 21,9 | `cw_goblin_sew` | 중립 | 꺼짐(`cw_drove`) | [cw_sewer](../04_Dialogue_Database/cw_sewer.md) | `data/maps/charcoal_wood.json:215` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/goblin.webp`

## 상황별 대사 전문

### 대화 cw_sewer

전체 분기: [cw_sewer](../04_Dialogue_Database/cw_sewer.md) · 기획 메모: 숯굽는 숲 진영 — 벙어리장갑을 뜨는 고블린. 카락의 사정을 먼저 알려 준다.

- 언제: 숯굽는 숲의 바느질하는 고블린 니트에게 말 걸기(칸 21,9) — 꺼짐(`cw_drove`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_sewer.md#node-greet) | 시작 | 작은 고블린이 상자 뒤에 앉아 바늘을 부지런히 움직입니다. 무릎 위에 벙어리장갑이 쌓여 있습니다. 「서른여덟. 두 켤레만 더. [stern]밟지 마![/stern]」 | `leave`, `who` |
| [who](../04_Dialogue_Database/cw_sewer.md#node-who) | `greet` 1번 | 「여울에 있는 애들.」 바늘이 멈추지 않습니다. 「마흔하나야. 근데 마흔 켤레만 떠. [slow]대장이 하나는 자기가 뜬대.[/slow] 엄청 못 떠. 엄지가 두 개야.」 | `count`, `leave` |
| [count](../04_Dialogue_Database/cw_sewer.md#node-count) | `who` 1번 | 「[drop]지난주에는 마흔셋이었어.[/drop]」 니트가 실을 이로 끊습니다. 「그러니까 말 시키지 마.」 | 끝 |
| [leave](../04_Dialogue_Database/cw_sewer.md#node-leave) | `greet` 2번; `who` 2번 | 바늘 끝이 불빛에 반짝, 반짝합니다. | 끝 |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 말뚝 진영 | 거기 서. 대장이 부르지 않은 사람은 울타리 안에 못 들어간다. |

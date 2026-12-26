# 치유사 오세 (ose)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 치유사 오세 |
| 영어 이름 | Ose the Healer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 가능 |
| 거래 | [물방앗간 보급](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ose`](../10_World_State_and_Flags/flags_def.md#dead_ose)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 선: 할다(상점 `shop_mill` — 기본 보급), 피난민 치유사 **오세**(부활·치료 — 캠프지기 기능 일부), 과부 이다(살아 있음), 보르스(`torvan_captain_spared`면 — "술 끊었다." 통찰 12: 거짓말이다) `docs/story/02_act2.md:97`
- 늘어짐(00_overview 2.5.1):** 피난민들은 제 발로 들어온 사람들이라 지금은 평소대로 움직인다. 2막 동안 거점에 들를 때마다 바크가 조금씩 바뀐다 — 처음: 할다 "이상하네, 하루 종일 일해도 안 배고파요." / 두 번째 이후: 오세 "할다 걸음이 좀 느려졌어요. 본인은 모르고요." / 3막 [3-01]: "우리도 언젠가 저 들판 사람들처럼 되겠죠. 해가 안 지면." (en: "Strange — I work all day and never get hungry." / "Halda's walking a bit slower. She hasn't noticed." / "Someday we'll be like the people in those fields. If the sun never sets.") — 선 루트의 구원에 시한이 있다는 것을 보여 줌(엔진: 거점 방문 횟수 → 플래그 없음 → 2막 메인 진행 플래그 `house_truth_seen`·`knows_seven_anchors` 유무로 바크 단계를 나눔). `docs/story/02_act2.md:101`
- 11. "저런, 거기 내내 서 계셨어요? 다리 아프시겠다. 내려오세요. 앉아서 얘기해요." `docs/story/VOICE_GUIDE.md:371`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 36,119 | `ose` | 중립 | `act1_refugees_saved` | [ose_healer](../04_Dialogue_Database/ose_healer.md) | `data/maps/amber_fields.json:574` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ose`](../10_World_State_and_Flags/flags_def.md#dead_ose) | 이름의 책 `ose` — 이름의 책에 적힘 |
| [`spared_ose`](../10_World_State_and_Flags/flags_stuv.md#spared_ose) | 이름의 책 `ose` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 ose_healer

전체 분기: [ose_healer](../04_Dialogue_Database/ose_healer.md) · 기획 메모: [2-02] 선 루트 물방앗간 — 피난민 치유사 오세. 부활(캠프지기와 같은 값).

- 언제: 호박 평원의 치유사 오세에게 말 걸기(칸 36,119) — `act1_refugees_saved`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/ose_healer.md#node-greet) | 시작 | 「다친 사람이 있으면 데려와요. 여기선 피가 천천히 흘러요. 그래서 시간이 있어요.」 | `bye`, `halda_gone`, `heir`, `revived` |
| [revived](../04_Dialogue_Database/ose_healer.md#node-revived) | `greet` 1번 | 「…됐어요, 돌아왔어요. 숨이 느리죠? 놀라지 말아요. 곧 제 속도를 찾을 거예요.」 | 끝 |
| [bye](../04_Dialogue_Database/ose_healer.md#node-bye) | `greet` 4번 | 「그럼 다행이고요. 천천히 가요. 여기선 다 그래요.」 | 끝 |
| [heir](../04_Dialogue_Database/ose_healer.md#node-heir) | `greet` 3번 | 오세가 저울 접시에 앉은 먼지를 후 불어 냅니다. 「제가 보고 있어요. 저울은 못 쓰겠더라고요. 할다가 어느 쪽을 누르고 있었는지 몰라서. …그냥 달라는 만큼 드려요. 뭐 드릴까요?」 | 끝 |
| [halda_gone](../04_Dialogue_Database/ose_healer.md#node-halda_gone) | `greet` 2번 | 「칼레단에 갔어요. 곡식을 얻어 온다고. 저울은 두고 갔어요. 돌아올 사람은 저울을 두고 가는 거래요. …물건은 제가 내드릴게요.」 | 끝 |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_amber_fields_4` | 항상 · 호박 평원 | 피난민: 오늘이 며칠째죠?<br>치유사 오세: 아직 첫날이에요. 여기서는. |
| `gossip_amber_fields_5` | 항상 · 호박 평원 | 치유사 오세: 저울이 또 기울었어요.<br>할다: 내 손가락이 올라가 있어서 그래. 돌려주는 쪽으로. |
| `gossip_amber_fields_6` | `bell_3` · 호박 평원 | 피난민: 고요골 사람이 물을 얻으러 왔었는데, 아직 문간에 서 있어요.<br>치유사 오세: 담요를 덮어 줘요. 춥진 않겠지만. |
| `gossip_amber_fields_8` | [수배: any] · 호박 평원 | 할다: 누가 남의 물건을 들고 다닌다던데.<br>치유사 오세: 할다. 바로 저기 있어요.<br>할다: 알아. 그러니까 하는 말이야. |

## 이름의 책에 적히는 줄(죽으면)

> 이름보다 나이를 먼저 물었다.

`data/content/name_lines.json:49`

# 벼랑의 푸른 어미 (noonhold.wyvern_mother)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 벼랑의 푸른 어미 |
| 영어 이름 | The Blue Mother of the Cliff |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `nh_wyvern` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 적 |
| 전투 능력 | [벼랑의 푸른 어미](../08_Combat_and_Character_Database/monsters.md#noonhold_wyvern) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain)이(가) 켜진다. |
| 관련 퀘스트 | [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md)(퀘스트 단계 left (완료), 퀘스트 단계 slain_bait (완료), 퀘스트 단계 slain_nest (완료), 퀘스트 시작) |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 5 · 벼랑의 그림자 `sq_wyvern` · 한낮 수도원 · 추적·보스 사냥 · 피 묻은 계단 · 부러진 활 · 미끼로 꾀어 잡음 / 둥지를 습격 / 알을 돌려주고 내쫓음 · 계단이 안전해짐 · 와이번 비늘 망토 / 날개의 부적 · `docs/content_expansion/DESIGN.md:70`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 와이번 둥지 | 67,31 | `wyvern_mother` | 적 | 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`) | [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) | `data/maps/noonhold.json:306` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/canyon_bat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) | 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(slain)<br>대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건(꺼져 있어야 함)<br>퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 시작<br>퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 slain_nest (완료)<br>퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 slain_bait (완료) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [nh_wyvern/calm](../04_Dialogue_Database/nh_wyvern.md#node-calm) | 평화: 세력 `nh_wyvern` 전체이(가) 중립이 됨 |

## 상황별 대사 전문

### 대화 nh_wyvern

전체 분기: [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) · 기획 메모: 알을 돌려주면 떠난다(게르트에게 알 이야기를 했으면 판정 없이). 아니면 낭떠러지 위의 싸움.

- 언제: 한낮 수도원의 벼랑의 푸른 어미에게 말 걸기(칸 67,31) — 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`)
- 언제: 구역 진입: 한낮 수도원 구역 「와이번 둥지」(`wyvern_nest`) · 필요한 인물 `wyvern_mother` — 꺼짐(`nh_wyvern_slain`) 그리고 꺼짐(`nh_wyvern_left`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_wyvern.md#node-greet) | 시작 | 커다란 날개가 해를 가립니다. 와이번은 빈 알자리를 몸으로 감싸고 앉아 있고, 배에는 [red]부러진 화살대[/red]가 박혀 있습니다. 당신을 보고 머리를 낮추지만, 아직 달려들지는 않습니다. | `calm`, `fight`, `startle` |
| [startle](../04_Dialogue_Database/nh_wyvern.md#node-startle) | `greet` 1번 실패 | 알이 돌에 부딪쳐 [b]딱[/b] 소리를 냅니다. 그 소리에 어미의 눈이 뒤집힙니다. 와이번은 뒷발로 알을 채어 등 뒤에 놓고, 곧장 당신에게 달려듭니다. | 끝 |
| [calm](../04_Dialogue_Database/nh_wyvern.md#node-calm) | `greet` 1번 성공; `greet` 2번 | 와이번이 알의 뾰족한 쪽부터 둥근 쪽까지 천천히 냄새를 맡습니다. 그러다 목 안쪽에서 [wave]낮은 소리[/wave]를 내자, 알 속에서 [whisper]똑같은 소리가 대답합니다.[/whisper] 어미는 알을 발에 쥐고 벼랑 끝으로 걸어가 그대로 날아오릅니다. 빈 둥지에는 빠진 앞니 하나가 남아 있습니다. | — |
| [fight](../04_Dialogue_Database/nh_wyvern.md#node-fight) | `greet` 3번 | 와이번이 날개를 활짝 펴자, 자갈이 벼랑 아래로 굴러 떨어집니다. 귀를 기울여도 바닥에 닿는 소리가 [fade]좀처럼 들리지 않습니다.[/fade] | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「어미가 날아오른다」 | (말 없음) | `data/monsters/noonhold_wyvern.json:1` |

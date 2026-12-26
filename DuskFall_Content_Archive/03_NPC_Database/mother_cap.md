# 어미버섯 (mother_cap)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 어미버섯 |
| 영어 이름 | The Mother Cap |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `gw_mother` |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 처음 태도 | 적 |
| 전투 능력 | [어미버섯](../08_Combat_and_Character_Database/monsters.md#mother_cap) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_mother_cap`](../10_World_State_and_Flags/flags_def.md#dead_mother_cap), [`gw_mother_burned`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_burned)이(가) 켜진다. |
| 관련 퀘스트 | [어미버섯](../05_Quest_Database/sq_mother_cap.md)(퀘스트 단계 asleep (완료), 퀘스트 단계 burned_lost (완료), 퀘스트 단계 burned_safe (완료), 퀘스트 단계 spared (완료), 퀘스트 단계 three, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 역사**: 1막 고블린들이 쫓겨난 고향. 굳은 버섯밭 한가운데에서 어미버섯이 15년 동안 굳은 새끼들의 꿈을 먹고 자랐다. 대신 새끼들은 한 톨도 닳지 않았다. `docs/content_expansion/DESIGN.md:46`
- 공간**: 버섯 숲 들머리 · 윗굴(입구 둘) · 버섯밭 계단 · 우물방 · 숨구멍 갱도 · 새끼방 · 어미버섯 굴 `docs/content_expansion/DESIGN.md:47`
- · 11 · 어미버섯 `sq_mother_cap` · 옛 굴 · 보스·도덕적 선택 · 닳지 않은 새끼들 · 태움 / 살려 둠 / 새끼를 옮기고 태움 · 새끼들의 앞날 · 홀씨 지팡이 / 꿈의 갓 · `docs/content_expansion/DESIGN.md:76`
- · R2 회색귀 옛 굴 `greyear_warren` · 됨 — 52×40 + 굴 다섯(버섯밭 여섯 단·우물방·숨구멍 갱도·새끼방·어미버섯). 호박 평원 북서 숲에서 · `sq_greyear_warren`·`sq_mother_cap` · 숨 참는 갱도(독 홀씨 함정 길) · tests/test_greyear_warren.gd · 시뮬(보통 100%, 어려움 어미버섯 100%·평균 4.7명 쓰러짐) · `docs/content_expansion/DESIGN.md:115`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 어미버섯 굴 > 어미버섯 굴 | 308,12 | `mother_cap` | 적 | 꺼짐(`gw_mother_asleep`) | [gw_mother](../04_Dialogue_Database/gw_mother.md) | `data/maps/greyear_warren.json:15` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/half_troll.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_mother_cap`](../10_World_State_and_Flags/flags_def.md#dead_mother_cap) | 이름의 책 `mother_cap` — 이름의 책에 적힘 |
| [`gw_mother_burned`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_burned) | 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)<br>대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 burned_safe (완료)<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 burned_lost (완료)<br>에필로그 `byroads/gw_kids_worn` — 에필로그 장면<br>사건 장부 `d_gw_mother_burned` — 사건 장부 |
| [`spared_mother_cap`](../10_World_State_and_Flags/flags_stuv.md#spared_mother_cap) | 이름의 책 `mother_cap` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [gw_mother/sleep](../04_Dialogue_Database/gw_mother.md#node-sleep) | 평화: 세력 `gw_mother` 전체이(가) 중립이 됨 |
| [gw_mother/spare](../04_Dialogue_Database/gw_mother.md#node-spare) | 평화: 세력 `gw_mother` 전체이(가) 중립이 됨 |
| [gw_mother/fight](../04_Dialogue_Database/gw_mother.md#node-fight) | **전투 시작/적대**: 세력 `gw_mother` |

## 상황별 대사 전문

### 대화 gw_mother

전체 분기: [gw_mother](../04_Dialogue_Database/gw_mother.md) · 기획 메모: 우두머리. 재움(심지 → 지팡이)·살려 둠(꿈 하나 → 갓)·태움(싸움).

- 언제: 회색귀 옛 굴의 어미버섯에게 말 걸기(칸 308,12) — 꺼짐(`gw_mother_asleep`)
- 언제: 구역 진입: 회색귀 옛 굴 구역 「어미버섯 굴」(`mother_cap`) · 필요한 인물 `mother_cap` — 꺼짐(`gw_mother_asleep`) 그리고 꺼짐(`gw_mother_spared`) 그리고 꺼짐(`gw_mother_burned`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `gw_mother_spared`이면 → `full`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gw_mother.md#node-greet) | 시작 | 굴 한가운데에서 커다란 붉은 갓이 숨을 쉬듯 부풀었다 가라앉습니다. 목소리는 귀가 아니라 꿈속에서처럼 들려옵니다. 니브를 닮았다가, 아이 같았다가, 당신이 아는 누군가의 목소리가 됩니다. 「[wave]깨어 있는 것들이구나.[/wave] 오랜만이야. [wave]깨어 있는 꿈은 맛이 세지.[/wave]」 | `fight`, `gone`, `why` |
| [why](../04_Dialogue_Database/gw_mother.md#node-why) | `greet` 1번 | 「[wary]너희 왕의 저녁이 저 애들을 바스러뜨리려 했어. 나는 뿌리를 감았지. 열다섯 해 동안 귀털 하나 안 상했어. 그 대신 꿈을 조금 먹었고. 공정하지 않니? 너희가 나를 태우면 저 애들은 오늘부터 닳기 시작해.[/wary]」 그런데 말하는 동안 뿌리 끝 몇 가닥이 슬며시 갓 밑으로 들어갑니다. 당신에게 보이고 싶지 않은 모양입니다. | `fight`, `sleep`, `spare`, `three`, `tl_taste` |
| [three](../04_Dialogue_Database/gw_mother.md#node-three) | `why` 1번; `tl_taste` 1번 | 숨 쉬듯 움직이던 갓이 멎습니다. 「[slow]…그래. 셋.[/slow] 그다음엔 걷게 되겠지. 저 바깥 것들처럼. 나도 이러려던 게 아니야. 배가 고팠고, [fade]저 애들은 따뜻했어.[/fade]」 | `fight`, `sleep`, `spare` |
| [gone](../04_Dialogue_Database/gw_mother.md#node-gone) | `greet` 2번 | 붉은 갓이 조금 처집니다. 「[sad]알아. 발끝이 시리더라. 그럼 이제 나와 배고픔뿐이네. 너희 넷은 얼마나 꿀까.[/sad]」 | `fight`, `sleep` |
| [sleep](../04_Dialogue_Database/gw_mother.md#node-sleep) | `why` 3번 성공; `three` 1번 성공; `gone` 1번 성공; `gone` 2번 성공 | 붉은 갓이 천천히 오므라듭니다. 주름 사이에서 쏟아진 홀씨가 바닥에 눈처럼 쌓입니다. 어디선가 아이 목소리로 한 번 웃더니, 굴이 조용해집니다. 갓이 있던 자리에는 단단한 심지 하나가 남았습니다. | — |
| [spare](../04_Dialogue_Database/gw_mother.md#node-spare) | `why` 2번; `three` 2번 | 무엇을 내줄지는 당신이 고를 수 없습니다. 가느다란 뿌리가 이마에 닿았다가 떨어집니다. 그러자 기억 속 어딘가 한 자리가 비었습니다. 거기 있던 것이 [fade]따뜻했다는 것[/fade]만 알겠습니다. 「[smile][wave]…맛있어라.[/wave] 열 해는 가겠다.[/smile]」 작은 갓 하나가 툭 떨어져 당신 발치로 굴러 옵니다. | — |
| [full](../04_Dialogue_Database/gw_mother.md#node-full) | 시작 | 갓이 아까보다 훨씬 느긋하게 숨을 쉽니다. 배가 부른 모양입니다. 「열 해. 약속은 지켜.」 | `fight` |
| [fight](../04_Dialogue_Database/gw_mother.md#node-fight) | `greet` 3번; `why` 3번 실패; `why` 4번; `three` 1번 실패; `three` 3번; `gone` 1번 실패 | 숨 쉬던 갓이 딱 멎습니다. 「[angry][drop]그럼 전부 두고 가.[/drop][/angry]」 이제는 아이 목소리도, 니브의 목소리도 아닙니다. 천장에 매달린 홀씨주머니가 한꺼번에 열립니다. | 끝 |
| [tl_taste](../04_Dialogue_Database/gw_mother.md#node-tl_taste) | `why` 5번 | 갓이 숨을 멈춥니다. 당신이 제대로 짚은 모양입니다. 「[sad]…너는 읽을 줄 아는구나. 꿈은 배가 차지 않아. 아무리 먹어도.[/sad]」 | `three` |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 60% — 「어미버섯이 새끼를 부른다 — 살아 있는 동안 굳은살이 피해를 막는다」 | (말 없음) | `data/monsters/mother_cap.json:1` |
| HP 25% — 「갓이 찢어진다」 | (말 없음) | `data/monsters/mother_cap.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 잠든 이들을 먹이고 있었다. 사람은 아니다. 그래도 적는다.

`data/content/name_lines.json:41`

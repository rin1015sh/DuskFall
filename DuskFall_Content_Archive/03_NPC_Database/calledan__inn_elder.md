# 쉼터에서 깨어난 노인 (calledan.inn_elder)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 쉼터에서 깨어난 노인 |
| 영어 이름 | The Old Man from the Hospice |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 목적(디자인): 반전 3 — "막기만 하면 된다"는 믿음이 흔들린다. 해가 그냥 지면 깨어나는 이 절반이 죽는다. 그는 틀리지 않았다 — 플레이어는 이미 [2-14] 올루네·[2-09] 오스렐의 계산·[2-13] 관문 마을에서 같은 답을 봤을 수 있다(그러면 이 순간은 '거짓말인가'가 아니라 '그렇다면 다른 길은 없나'가 된다. 다른 길 = 올루네의 손을 이은 브루나 — E5). 그래서 말로 겨룰 가치가 있다. 그동안 쌓은 모든 것(정원에서 들은 것, 쉼터에서 깨운 것, 리네, 이렌의 질문, 테반의 말, 시간을 산 것)이 설득 선택지로 돌아온다. `docs/story/03_act3.md:217`
- · 쉼터에서 깨어난 사람들 · `house_kept_freed` · 16 · `docs/story/03_act3.md:226`
- · `house_kept_freed` + (E1·E1b·E5) · 저녁의 집 쉼터에서 깨어난 이들은 대부분 그해 겨울을 넘기지 못했다. 그들은 그 겨울을 자기 손으로 살았다. 세레이 담은 그들의 장례를 모두 직접 치렀다. 종을 쳐서. · Most of those who woke in the House's sanctuary did not survive that winter. They lived that winter with their own hands. Serei Dahm held every one of their funerals herself. Ringing the bell. · `docs/story/03_act3.md:331`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `inn_common`) > 여관 '느린 해' | 19,113 | `inn_elder` | 중립 | `house_kept_freed` | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | `data/maps/calledan.json:504` |

겉모습: 인형 설정 `{"hair": "#d8d4c8", "skin": "#d0a888", "tunic": "#7a7468", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 calledan_awakened

전체 분기: [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) · 기획 메모: [3-01] house_kept_freed — 쉼터에서 깨어난 이들의 행렬.

- 언제: 왕도 칼레단의 쉼터에서 깨어난 이에게 말 걸기(칸 26,122) — `house_kept_freed`
- 언제: 왕도 칼레단의 쉼터에서 깨어난 이에게 말 걸기(칸 27,124) — `house_kept_freed`
- 언제: 왕도 칼레단의 쉼터에서 깨어난 이에게 말 걸기(칸 25,120) — `house_kept_freed`
- 언제: 왕도 칼레단의 쉼터에서 깨어난 노인에게 말 걸기(칸 19,113) — `house_kept_freed`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/calledan_awakened.md#node-greet) | 시작 | 「[smile]우리도 보러 왔어요. 해가 지는 거. 15년 동안 못 봤으니까.[/smile]」 | `hurt`, `stay` |
| [stay](../04_Dialogue_Database/calledan_awakened.md#node-stay) | `greet` 1번 | 「[smile]걱정 마요. 천천히 걸으니까. 넘어지기 전에 잡아 줄 사람도 많고요.[/smile]」 | 끝 |
| [hurt](../04_Dialogue_Database/calledan_awakened.md#node-hurt) | `greet` 2번 | 「[smile]알아요. 깨어날 때도 아팠어요. 그래도 그날 아침에 배가 고팠어요. 15년 만에. 그게 얼마나 좋았는지 몰라요.[/smile]」 그러면서 손으로 배를 문지르며 웃습니다. | 끝 |

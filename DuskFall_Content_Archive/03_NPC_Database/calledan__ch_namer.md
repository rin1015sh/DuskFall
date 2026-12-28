# 이름을 적는 도렌 (calledan.ch_namer)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 이름을 적는 도렌 |
| 영어 이름 | Doren, Who Writes Names |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 결말 판정은 3막 마지막 장면에서 켜지는 플래그 **하나**로 나뉘고(B3-4), 슬라이드 내용은 다른 플래그로 바뀐다. 엔진엔 "하나라도(any)"가 없으므로 결말마다 조건을 `all` 조합으로 적는다. `docs/story/00_overview.md:269`
- > 동료 개인 퀘스트 1단계(`[C-이름-1]`)는 3단계 `companions.md`에서 장면 카드로 쓴다 — 여기서는 **어디서 시작되는지**만 적는다. `docs/story/01_act1.md:5`
- > 동료 개인 퀘스트 2단계(`[C-이름-2]`)의 장면 카드 정본은 `companions.md`. 여기서는 **위치·계기·메인과 얽히는 지점**만 적는다. `docs/story/02_act2.md:4`
- > 대화 JSON이 있는 장면은 카드에 노드 구조 요약과 핵심 대사만 적는다(전문은 JSON이 정본). JSON이 없는 짧은 장면은 카드에 대사 전문을 쓴다. `docs/story/01_act1.md:4`
- 선택지의 표식은 `tools/story/data/option_marks.txt`에 적는다. 각 동료 끝 "호감도 생기면" 메모가 그 표의 기준이다. `docs/story/companions.md:24`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 꺼지지 않는 대장간 > 옛 왕궁 앞채 | 76,39 | `ch_namer` | 중립 | 항상 | [st_namer](../04_Dialogue_Database/st_namer.md) | `data/maps/calledan.json:11` |

겉모습: 인형 설정 `{"hair": "#8a8078", "skin": "#8a5a3c", "tunic": "#5a5a4a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_namer

전체 분기: [st_namer](../04_Dialogue_Database/st_namer.md)

- 언제: 왕도 칼레단의 이름을 적는 도렌에게 말 걸기(칸 76,39) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_namer.md#node-greet) | 시작 | 노인이 무릎에 판자를 얹고 굳은 신하들의 이름을 적고 있습니다. 「저 양반은 콧대로 알았고, 저 부인은 반지로 알았소. 저기 저 젊은이가 문제요. 아무 특징이 없어.」 | `q0`, `q1` |
| [q0](../04_Dialogue_Database/st_namer.md#node-q0) | `greet` 1번; `q1` 1번 | 「해가 지면 다들 한꺼번에 깨거나, 한꺼번에 죽거나 할 거 아니오. 어느 쪽이든 부를 이름은 있어야지.」 | `q1` |
| [q1](../04_Dialogue_Database/st_namer.md#node-q1) | `greet` 2번; `q0` 1번 | 노인이 첫 장을 넘겨 보여 줍니다. 맨 윗줄에 이미 적혀 있습니다. 「급한 순서대로 적었소.」 | `q0` |

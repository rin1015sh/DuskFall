# 까치 (ashbrook_vale.magpie_mother)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 까치 |
| 영어 이름 | A Magpie |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `magpie` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [올빼미](../08_Combat_and_Character_Database/monsters.md#owl) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [왼짝 장화](../05_Quest_Database/sq_left_boot.md)(퀘스트 단계 nest) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | — | 9,50 | `magpie_mother` | 중립 | 항상 | [sq_magpie](../04_Dialogue_Database/sq_magpie.md) | `data/maps/ashbrook_vale.json:564` |

겉모습: 인형 설정 `{"hair": "#2a4a6a", "skin": "#20242c", "skin2": "#e8e8e4"}` · 그림 `res://assets/actors/monsters/canyon_bat.webp`

## 상황별 대사 전문

### 대화 sq_magpie

전체 분기: [sq_magpie](../04_Dialogue_Database/sq_magpie.md) · 기획 메모: 왼짝 장화 — 새끼를 둥지에 돌려주면 bt_nest(모기가 장화를 준다).

- 언제: 잿개울 골짜기의 까치에게 말 걸기(칸 9,50) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `peck`
- 말머리: `bt_nest`이면 → `thanks`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [peck](../04_Dialogue_Database/sq_magpie.md#node-peck) | 시작 | 바위 꼭대기에 나뭇가지와 천 조각과 숟가락으로 지은 둥지가 있습니다. 까치가 날개를 펴고 당신의 이마를 노립니다. 둥지 안에는 새끼가 둘, 그리고 빈자리가 하나 있습니다. | `home`, `leave`, `spoon`, `talk` |
| [home](../04_Dialogue_Database/sq_magpie.md#node-home) | `peck` 1번 | 새끼가 형제들 사이로 비집고 들어갑니다. 까치는 셋을 하나씩 부리로 세어 보고, 처음부터 다시 셉니다. [b]셋입니다.[/b] 까치가 당신의 머리 위를 한 바퀴 돌더니, 둥지에서 반짝이는 것 하나를 물어다 발치에 떨어뜨립니다. 동전이군요. | 끝 |
| [talk](../04_Dialogue_Database/sq_magpie.md#node-talk) | `peck` 2번 | 「[surprise]하나! 하나 없다! 셋이었다! 세다가 졸았다![/surprise] 초록 작은 것, 하나 있다? 초록 작은 것, [b]먹나?[/b]」 안 먹는다고 하자 까치가 날개를 접습니다. 「데려와. 반짝이 준다. [slow]하나 준다.[/slow]」 | 끝 |
| [spoon](../04_Dialogue_Database/sq_magpie.md#node-spoon) | `peck` 3번 | 은숟가락입니다. 손잡이에 불탄 농가의 문장과 같은 [b]사과 무늬[/b]가 새겨져 있군요. 당신의 이마에는 부리 자국이 두 개 생겼습니다. | 끝 |
| [thanks](../04_Dialogue_Database/sq_magpie.md#node-thanks) | 시작 | 까치가 당신을 알아보고 고개를 까딱합니다. 둥지에서 입 셋이 한꺼번에 벌어집니다. | `leave` |
| [leave](../04_Dialogue_Database/sq_magpie.md#node-leave) | `peck` 4번; `thanks` 1번 | 까치는 당신이 내려가는 내내 욕처럼 들리는 소리를 냅니다. | 끝 |

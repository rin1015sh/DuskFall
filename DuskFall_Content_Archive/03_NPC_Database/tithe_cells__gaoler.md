# 졸린 간수 (tithe_cells.gaoler)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 졸린 간수 |
| 영어 이름 | Drowsy Gaoler |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tc_gaol` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [수금꾼](../08_Combat_and_Character_Database/monsters.md#tithe_collector) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | (이름 없는 구역 `cell_row`) > 초소 지하 | 20,8 | `gaoler` | 중립 | 꺼짐(`tc_gaoler_fooled`) | [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) | `data/maps/tithe_cells.json:23` |

겉모습: 인형 설정 `{"accent": "#b8903a", "armor": "leather", "head": {"color": "#4a4238", "shape": "hood"}, "outfit_parts": ["scarf"], "tunic": "#6a5a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [tc_gaoler/fight](../04_Dialogue_Database/tc_gaoler.md#node-fight) | **전투 시작/적대**: 졸린 간수와 그 세력 |

## 상황별 대사 전문

### 대화 tc_gaoler

전체 분기: [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) · 기획 메모: 초소 지하 감방 복도 — 의자에서 조는 간수. 깨우면 둘러대거나(기만), 도로 재우거나, 싸운다. 열쇠는 허리춤에 있다(소매치기 pockets.json tc_gaoler). 술과 주사위 내기는 minigames(high_eye).

- 언제: 초소 지하 감방의 졸린 간수에게 말 걸기(칸 20,8) — 꺼짐(`tc_gaoler_fooled`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tc_gaoler_ring`이면 → `asleep`
- 말머리: `tc_gaoler_ok`이면 → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tc_gaoler.md#node-greet) | 시작 | 간수가 의자에 앉아 고개를 떨구고 있습니다. 허리춤에서 [gold]열쇠 꾸러미[/gold]가 숨소리에 맞춰 흔들립니다. 당신의 그림자가 얼굴에 닿자 간수가 한쪽 눈을 뜹니다. 「…교대냐?」 | `asleep`, `dice`, `fight`, `fooled`, `unsure` |
| [unsure](../04_Dialogue_Database/tc_gaoler.md#node-unsure) | `greet` 1번 실패; `greet` 2번 실패 | 간수가 눈을 비빕니다. 「…교대면 모자를 써야지. 너 모자 어쨌어.」 그러다 당신의 맨발을 봅니다. 아직 고함을 지르지는 않습니다. | `dice`, `fight`, `sky` |
| [dice](../04_Dialogue_Database/tc_gaoler.md#node-dice) | `greet` 3번; `unsure` 2번 | 간수의 눈이 번쩍 뜨입니다. 「[grin]…주사위?[/grin] 야간조는 셋인데 둘은 내기를 안 해. 사흘을 혼자 굴렸다고.」 간수는 열쇠 꾸러미를 무릎에 올려놓습니다. 「한 판만이야. 스물하나 넘으면 지는 거 알지?」 | 끝 |
| [sky](../04_Dialogue_Database/tc_gaoler.md#node-sky) | `unsure` 1번 | 「…하늘이 흔들렸어?」 간수가 몸을 조금 일으킵니다. 「난 또 내가 취한 줄 알았네. [tired]그럼 진짜로 흔들린 거였구나.[/tired]」 간수는 한참 천장을 보더니, 더 생각하기 싫다는 듯 도로 눈을 감습니다. 열쇠는 여전히 허리춤에 있습니다. | 끝 |
| [fooled](../04_Dialogue_Database/tc_gaoler.md#node-fooled) | `greet` 1번 성공; `greet` 6번 | 「드디어.」 간수가 하품을 하며 [gold]열쇠 꾸러미[/gold]를 던져 줍니다. 「열일곱 번째는 아직 자. 하플링은 시끄러우니까 대꾸하지 마. 나는 짚단 창고에 가서 잘란다. [wary]깨우지 마.[/wary]」 간수는 정말로 자러 갑니다. | 끝 |
| [asleep](../04_Dialogue_Database/tc_gaoler.md#node-asleep) | `greet` 2번 성공; `greet` 5번 | 간수가 입맛을 다시고 도로 고개를 떨굽니다. 코 고는 소리가 납니다. 열쇠 꾸러미는 여전히 허리춤에서 흔들리고 있습니다. | 끝 |
| [fight](../04_Dialogue_Database/tc_gaoler.md#node-fight) | `greet` 4번; `unsure` 3번 | 간수가 의자째 뒤로 넘어지며 몽둥이를 더듬습니다. 「[shout]자루가, 자루가 걸어 나왔다![/shout]」 | 끝 |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | cell_row | 어… 어? 야, 너 어떻게 나왔어. 들어가. 얼른 들어가! |

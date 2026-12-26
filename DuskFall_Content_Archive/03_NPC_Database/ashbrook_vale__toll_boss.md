# 통행소 산적 (ashbrook_vale.toll_boss)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 산적 |
| 영어 이름 | Toll Bandit |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `toll_bandits` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 적 |
| 전투 능력 | [산적](../08_Combat_and_Character_Database/monsters.md#bandit) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md)(퀘스트 단계 bluff, 퀘스트 단계 passed, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 11 · 기존 콘텐츠(감시탑·잿개울·캠프)가 자리 잡음 · **통과** · 감시탑 [1-01]~1-05, 잿개울 [1-08]~1-S03, 캠프지기=우르사. 브리엔·오렌 정리는 engine_needs 7절 · `docs/story/00_overview.md:416`
- > **2026-12-26부터 이 맵은 게임에 없다.** 아래는 처음 기획이고, 지금은 `ashbrook_vale` 남쪽 길에서 이렇게 일어난다: [1-01] 하몬 [82, 128] · [1-02] 그루샥 78, 120 · [1-03] 나무 말은 행렬 짐 더미 · [1-04] 토르방은 마차 앞, 이어서 사당 옆 무덤 · [1-05] 이세른은 통행소 남쪽 국경 표석, 떼어 간 석 줄 찾기. 세 동료는 첫 대화로 합류하지 않는다 — 계획 8절. `docs/story/01_act1.md:60`
- ③ 잿개울을 건너라 (다리 통행소·짐승·움푹 땅 고블린) `docs/story/00_overview.md:168`
- · 골짜기 · `ashbrook_vale` · [1-08]~[1-11], [1-S01]~[1-S03] · 2 → 3 · 농가·통행소·움푹 땅·탑·숲·사당 6 · `docs/story/01_act1.md:17`
- · 티스 · [1-09] 다리 통행소 · 고자질하면 `tis_fled_toll` → [1-14] 캠프에서 과부 이다 곁에 있음 · `docs/story/01_act1.md:49`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 다리 통행소 | 73,72 | `toll_boss` | 적 | 항상 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md) | `data/maps/ashbrook_vale.json:91` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [bandit_toll/let_pass](../04_Dialogue_Database/bandit_toll.md#node-let_pass) | 평화: 통행소 산적이(가) 중립이 됨 |
| [bandit_toll/scared_pass](../04_Dialogue_Database/bandit_toll.md#node-scared_pass) | 평화: 통행소 산적이(가) 중립이 됨 |
| [bandit_toll/flee](../04_Dialogue_Database/bandit_toll.md#node-flee) | 평화: 통행소 산적이(가) 중립이 됨 |
| [bandit_toll/paid](../04_Dialogue_Database/bandit_toll.md#node-paid) | 평화: 통행소 산적이(가) 중립이 됨 |
| [bandit_toll/angry](../04_Dialogue_Database/bandit_toll.md#node-angry) | **전투 시작/적대**: 통행소 산적와 그 세력 |
| [bandit_toll/fight](../04_Dialogue_Database/bandit_toll.md#node-fight) | **전투 시작/적대**: 통행소 산적와 그 세력 |

## 상황별 대사 전문

### 대화 bandit_toll

전체 분기: [bandit_toll](../04_Dialogue_Database/bandit_toll.md) · 기획 메모: 잿개울 골짜기 다리 통행소: 산적 우두머리가 통행세를 요구한다. 통찰(자동)로 감시탑 두목을 겁낸다는 것을 알면 위협·기만이 열린다. 평화 해결은 통행소 산적만 중립(pacify) — 감시탑 산적은 따로.

- 언제: 잿개울 골짜기의 산적에게 말 걸기(칸 73,72) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `bandit_toll_passed`이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bandit_toll.md#node-greet) | 시작 | 「[grin][shout]어이, 거기 서.[/shout] 이 다리가 공짜로 보이냐? 혼자든 떼거리든 금화 마흔 닢. 깎아 달란 놈은 물에 던진다.[/grin]」<br>— 자동 판정 `fears_captain`: 산적은 말을 한마디 할 때마다 북쪽 언덕 위의 탑을 힐끔거립니다. 그러고 나면 목소리가 조금씩 더 커집니다. 저 위에 있는 누군가가 들을까 봐 신경이 쓰이는 모양입니다. | `angry`, `fight`, `flee`, `let_pass`, `paid`, `scared_pass`, `tl_sack`, `tl_spear` |
| [let_pass](../04_Dialogue_Database/bandit_toll.md#node-let_pass) | `greet` 1번 성공; `tl_spear` 1번; `tl_sack` 1번 | 「[wary]…쳇. 재수가 없으려니까. 지나가. 마음 바뀌기 전에 빨리.[/wary]」 | 끝 |
| [scared_pass](../04_Dialogue_Database/bandit_toll.md#node-scared_pass) | `greet` 2번 성공 | 「[tremble]두, 두목이?[/tremble] 시발, 그걸 왜 이제 말해! 올라가, 얼른. …우리가 붙잡았단 말은 하지 말고. 어?」 | 끝 |
| [flee](../04_Dialogue_Database/bandit_toll.md#node-flee) | `greet` 3번 성공 | 산적 하나가 창을 내리자 나머지도 눈치를 보며 따라 내립니다. 다리로 가는 길이 열렸습니다. 「[wary]…두목한텐 아무도 안 지나갔다고 할 거야. 그러니까 너희도 닥치고 가.[/wary]」 | 끝 |
| [paid](../04_Dialogue_Database/bandit_toll.md#node-paid) | `greet` 4번 | 「[proud]진작 그럴 것이지. 탑 근처엔 얼씬도 하지 마라. 거긴 돈으로도 안 돼.[/proud]」 | 끝 |
| [angry](../04_Dialogue_Database/bandit_toll.md#node-angry) | `greet` 1번 실패; `greet` 2번 실패; `greet` 3번 실패; `greet` 7번 실패 | 「주둥이 놀리는 값은 따로 받아야겠네. [shout]개자식들, 주머니째 털어 버려![/shout]」 | 끝 |
| [fight](../04_Dialogue_Database/bandit_toll.md#node-fight) | `greet` 5번 | 「[stern]야, 느그 어미가 너 다리 밑에서 주웠다고 하디? 잘됐네. 거기 도로 처박아 줄게.[/stern]」 그런데 웃는 놈이 하나도 없습니다. 다들 창을 얼마나 세게 쥐었는지 손마디가 하얗습니다. 「…뭘 봐, 시발. [shout]쳐! 치라고![/shout]」 | 끝 |
| [settled](../04_Dialogue_Database/bandit_toll.md#node-settled) | 시작 | 「[stern]또 왜. 지나가라고 했잖아.[/stern]」 | 끝 |
| [tl_spear](../04_Dialogue_Database/bandit_toll.md#node-tl_spear) | `greet` 6번 | 산적은 귀까지 빨개져서 슬그머니 창을 고쳐 쥡니다. 「[sad]…석 달. 밥이 끊겨서 나왔어. 우리 두목은 스무 해 있었고. 취하면 [b]옛 순찰 노래[/b]를 불러. 그 노래 아는 놈한테는 술도 줘. …가. 그냥 지나가.[/sad]」 | `let_pass` |
| [tl_sack](../04_Dialogue_Database/bandit_toll.md#node-tl_sack) | `greet` 7번 성공 | 옆에 섰던 산적이 자루를 하나 들어 보더니 얼굴이 굳습니다. 「[fear]…이거 언제부터 이랬어. 염병, 두목이 알면— [whisper]너희는 여기 안 왔어. 나는 자루를 안 들어 봤고.[/whisper][/fear]」 | `let_pass` |

# 리네 (rine)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 리네 |
| 영어 이름 | Rine |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 같은 이름 리네(대화 rine_camp·torvan_rine) |
| 소속(세력) | — |
| 맵 | [캠프](../02_World_and_Maps/camp.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 black, fight, king, seat, talk, x_erase, x_rite |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **호박(琥珀)** · 굳은 저녁빛 속에 갇힌 사람들 — 호박 속 벌레처럼 · 경계 안 멈춘 사람들의 표면이 호박빛으로 굳어 있음, 리네, 마렌 · `docs/story/00_overview.md:35`
- · 15년 전 그날 · 동쪽 일곱째 관문. 왕실 기사 **마로크 엘스**가 천문원 경고("지금 나오는 자는 왕의 씨앗을 품는다")를 전하며 관문 폐쇄 명령. 하사관 토르방 하르크가 문을 닫음. 딸 리네가 안쪽에 남음 · `docs/story/00_overview.md:56`
- · **굳음(호박)** · ① 15년 전 그 순간 경계 안에 있던 사람 ② 경계가 **밀려 나오며 덮친** 곳의 사람 ③ 저녁의 집이 **저녁 등불**로 재운 사람 · 그 순간 그대로 멈춤. 늙지 않음. 그림자가 길어지는 구역에선 일부가 호박 망령으로 움직임. **굳은 채로 조금씩 닳음** · 들판의 추수꾼, 리네, 회색귀 옛 굴, 쉼터의 일흔(헌납), 굳은 보르스 · `docs/story/00_overview.md:97`
- 캠프 = 일행의 쉼터. 캠프지기는 늙은 하프오크 **우르사**(순수 서비스 NPC, 막마다 캠프 대화 한 줄씩). 리네가 깨어나면 캠프에 머문다. `docs/story/00_overview.md:212`
- · 사이라 벨 · 레인저 · 하프엘프 29 · 부랑아 · **선 루트** [1-19] 재망토 편지(`ashcloak_truce`) · 15년 전 놓은 리네의 손, 재망토의 맹세 · 마로크의 마지막 명령 — 해를 잡는 손을 쏘아라 · `docs/story/00_overview.md:226`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [캠프](../02_World_and_Maps/camp.md) | — | 7,6 | `rine` | 중립 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | [rine_camp](../04_Dialogue_Database/rine_camp.md) | `data/maps/camp.json:121` |

**장면 인물로 놓인 자리(대화 불가, 그림만)**

| 맵 | 칸 | 조건 | 원본 |
|---|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 40,59 | 꺼짐(`seventh_anchor_cut`) 그리고 꺼짐(`torvan_daughter_woken`) | `data/maps/seventh_gate.json:856` |

겉모습: 인형 설정 `{"hair": "#8a5a30", "scale": 0.66, "skin": "#e0b088", "tunic": "#b8564a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 rine_camp

전체 분기: [rine_camp](../04_Dialogue_Database/rine_camp.md) · 기획 메모: [C-토르방-2] 깨어난 리네(캠프 — 우르사 곁). rine_knows_father에 따라 부르는 말이 다르다.

- 언제: 캠프의 리네에게 말 걸기(칸 7,6) — `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `rine_knows_father`이면 → `greet_knows`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/rine_camp.md#node-greet) | 시작 | 리네가 우르사 뒤에 숨어서 얼굴만 쏙 내밉니다. 「저 아저씨 또 나무 깎아. 아빠 친구래. 아빠는 언제 와?」 | `food`, `soon` |
| [greet_knows](../04_Dialogue_Database/rine_camp.md#node-greet_knows) | 시작 | 리네가 다리 셋인 나무 말을 불 옆에 세웁니다. 말은 자꾸 넘어지는데, 리네는 그때마다 다시 세웁니다. 「[wary]아빠가 다리 하나 더 깎아 준대. 아빠 손이 [b]엄청[/b] 커졌어. 수염도 났어. 이상해.[/wary]」 | `food`, `waited` |
| [soon](../04_Dialogue_Database/rine_camp.md#node-soon) | `greet` 1번 | 「[sad]…응.[/sad]」 리네가 토르방 쪽을 봅니다. 「저 아저씨도 그렇게 말했어. 그 말 할 때 울려고 했어.」 | 끝 |
| [waited](../04_Dialogue_Database/rine_camp.md#node-waited) | `greet_knows` 1번 | 「알아. 아빠가 나 볼 때마다 숨 참아. 나 이제 안 멈추는데.」 | 끝 |
| [food](../04_Dialogue_Database/rine_camp.md#node-food) | `greet` 2번; `greet_knows` 2번 | 「[smile]스튜 먹었어. 두 그릇. 짠데 맛있어. 할머니가 더 준댔어.[/smile]」 | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [torvan_rine/woken](../04_Dialogue_Database/torvan_rine.md#node-woken) | — | 「…아저씨 누구야? [tremble]우리 아빠는?[/tremble] 우리 아빠 수염 없어.」 |
| 대화 [torvan_rine/rine_knows](../04_Dialogue_Database/torvan_rine.md#node-rine_knows) | — | 「[sad]…그거 내 거야. [tremble]다리 하나 없어.[/tremble][/sad]」 |
| 대화 [torvan_rine/rine_hides](../04_Dialogue_Database/torvan_rine.md#node-rine_hides) | — | 「[fear]아니야. 우리 아빠 수염 없어.[/fear]」 |
| 대화 [torvan_rine_alone/woken](../04_Dialogue_Database/torvan_rine_alone.md#node-woken) | — | 「[wary]…아저씨 누구야?[/wary]」 |

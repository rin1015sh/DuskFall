# 코빈 (calledan.lc_corbin)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 코빈 |
| 영어 이름 | Corbin |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `calledan_folk` — 공동체 칼레단 사람들 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [마지막 손님](../05_Quest_Database/sq_last_cup.md)(퀘스트 단계 c) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 술집 '마지막 잔' > 술집 '마지막 잔' | 40,107 | `lc_corbin` | 중립 | 항상 | [sq_corbin](../04_Dialogue_Database/sq_corbin.md) | `data/maps/calledan.json:650` |

겉모습: 인형 설정 `{"hair": "#6a3a1e", "skin": "#c89a78", "tunic": "#7a5a2a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_corbin

전체 분기: [sq_corbin](../04_Dialogue_Database/sq_corbin.md) · 기획 메모: 마지막 손님 ③ 노래하던 이 — 둔칸의 형. 하루만 벌고 돌아가겠다고 했다.

- 언제: 왕도 칼레단의 코빈에게 말 걸기(칸 40,107) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lc_c`이면 → `done`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_corbin.md#node-greet) | 시작 | 어깨가 넓은 남자가 류트를 뒤집어 놓고 그 위에 팔꿈치를 괴고 있습니다. 「노래 청하러 왔으면 돌아가요. [tired]중간에 끊긴 노래가 하나 있어서, 그걸 못 끝내면 다른 걸 못 불러요.[/tired]」 | `duncan`, `leave`, `song` |
| [song](../04_Dialogue_Database/sq_corbin.md#node-song) | `greet` 2번 | 「동생 재우는 노래요. 절반 부르면 자는 녀석이라 [b]끝을 몰라요.[/b] 떠나는 날 아침에도 절반만 부르고 나왔지. '하루만 벌고 올게' 하고.」 그가 류트의 등을 두드립니다. 「끝을 안 정해 놓은 노래예요. 그 녀석이 한 번도 안 깨어 있어서.」 | `leave`, `line`, `sing`, `sing_no` |
| [duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) | `greet` 1번 | 코빈이 벌떡 일어나자 의자가 넘어갑니다. 「[surprise]둔칸을 봤어요? 어디서? 몇 살로 보이던가요?[/surprise]」 | `fine`, `free`, `slow` |
| [free](../04_Dialogue_Database/sq_corbin.md#node-free) | `duncan` 1번 | 코빈이 넘어진 의자를 세우다가 그대로 주저앉아 웃습니다. 「온다고요? 그 느림보가? [grin]내가 데리러 가야지, 누가 누구를 데리러 와![/grin]」 그가 류트를 뒤집어 줄을 고릅니다. 절반에서 끊긴 노래가 이어집니다. 끝은 지금 짓고 있는 것 같습니다. '일어나 보니 네가 와 있네.' 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [slow](../04_Dialogue_Database/sq_corbin.md#node-slow) | `duncan` 2번; `fine` 1번 | 「[shake]느려졌다고.[/shake]」 그가 큰 손을 폈다 쥡니다. 「내가 하루만 벌고 간다고 해서, 그 녀석이 나를 찾으려고 하루를 버는 거네. [slow]바보 형제네.[/slow]」 그는 류트를 바로 놓습니다. 화난 손으로 뜯는 자장가는 거의 행진곡 같습니다. 끝도 그렇게 났습니다. '[b]기다려라, 형이 간다.[/b]' 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [fine](../04_Dialogue_Database/sq_corbin.md#node-fine) | `duncan` 3번 | 「…그래요?」 코빈이 당신의 얼굴을 봅니다. 노래하는 사람은 귀가 밝습니다. 「[slow]거짓말할 때 반음 올라가시네.[/slow]」 잔은 비어 있습니다. | `leave`, `slow` |
| [sing](../04_Dialogue_Database/sq_corbin.md#node-sing) | `song` 1번 성공 | 당신의 손끝에서 서툰 첫 소절이 나오자, 코빈이 저도 모르게 다음 소절을 흥얼거립니다. 절반에서 그가 멈춥니다. 당신은 멈추지 않습니다. 없는 끝을 향해 아무 음이나 하나 더 뜯습니다. 「…아.」 그가 류트를 빼앗다시피 받아 듭니다. 「거기, 그 음. 그거예요.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [line](../04_Dialogue_Database/sq_corbin.md#node-line) | `song` 2번 성공 | '일어나면 내가 있을게.' 코빈이 소리 없이 입술로 따라 해 봅니다. 「[slow]약속을 어긴 놈이 부르기에는 염치없는 가산데.[/slow]」 그러더니 류트를 바로 놓습니다. 「…그러니까 지키면 되겠네.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다. | 끝 |
| [sing_no](../04_Dialogue_Database/sq_corbin.md#node-sing_no) | `song` 1번 실패; `song` 2번 실패 | 코빈이 류트를 손바닥으로 덮습니다. 「[tired]마음은 고마운데, 그 노래는 그렇게 안 가요.[/tired]」 | 끝 |
| [done](../04_Dialogue_Database/sq_corbin.md#node-done) | 시작 | 코빈이 노래를 부르고 있습니다. 끝까지 갔다가 처음으로 돌아가고, 또 끝까지 갑니다. | 끝 |
| [leave](../04_Dialogue_Database/sq_corbin.md#node-leave) | `greet` 3번; `song` 3번; `fine` 2번 | 그가 류트 위에 턱을 올려놓습니다. | 끝 |

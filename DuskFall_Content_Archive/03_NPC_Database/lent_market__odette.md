# 오데트 (lent_market.odette)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 오데트 |
| 영어 이름 | Odette |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_small` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md)(퀘스트 단계 sent, 퀘스트 단계 shut (실패)) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 23,38 | `odette` | 중립 | 항상 | [sq_odette](../04_Dialogue_Database/sq_odette.md) | `data/maps/lent_market.json:209` |

겉모습: 인형 설정 `{"hair": "#e8e4dc", "skin": "#e0c8b4", "tunic": "#5a4a6a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_odette

전체 분기: [sq_odette](../04_Dialogue_Database/sq_odette.md) · 기획 메모: '열어 보지 마시오' 2단 — 상자의 주인. 아침 하나를 사려고 제 하루를 15년 팔았다(마흔다섯인데 여든으로 보인다). 칼레단의 페렌에게 마저 전해 달라고 한다.

- 언제: 하루장터의 오데트에게 말 걸기(칸 23,38) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `rw_shut`이면 → `shut`
- 말머리: `rw_sent`이면 → `after`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_odette.md#node-greet) | 시작 | 처마 밑 의자에 백발의 여자가 앉아 있습니다. 손등에는 검버섯이 가득한데, 목소리는 이상할 만큼 젊군요. 「[smile]오데트를 찾는다면 나예요.[/smile] 놀란 얼굴이네. 괜찮아요. 나도 거울 볼 때마다 놀라니까.」 | `confess`, `leave`, `liebox`, `lost`, `sealed`, `sold` |
| [sealed](../04_Dialogue_Database/sq_odette.md#node-sealed) | `greet` 1번 | 오데트가 봉인을 손끝으로 더듬습니다. 뜯지 않은 것을 확인하더니 눈을 감습니다. 「[slow]안 열었네.[/slow] 열어 본 사람을 탓할 생각은 없었어요. 나라도 열었을 테니까.」 | `ask`, `story` |
| [story](../04_Dialogue_Database/sq_odette.md#node-story) | `sealed` 1번; `sealed` 2번 | 「아침 하나요. 진짜 아침.」 오데트가 상자를 무릎에 올려놓습니다. 「열다섯 해 전에 결혼하기로 한 사람이 칼레단에 반지를 찾으러 갔어요. [b]페렌[/b]이라고. 그날 해가 멈췄죠. 나는 여기서 내 하루를 팔고, 또 팔고, 모아서 아침을 하나 샀어요. 병에 든 하루가 아니라 진짜 아침을. [slow]나 올해 마흔다섯이에요.[/slow]」 | `ask`, `why` |
| [why](../04_Dialogue_Database/sq_odette.md#node-why) | `story` 2번 | 「[grin]그 사람 때문에 판 게 아니에요. 화가 나서 팔았지.[/grin] 해가 우리 것을 하나 가져갔잖아요. 하나는 돌려받아야죠. 하나면 돼요.」 | `ask` |
| [ask](../04_Dialogue_Database/sq_odette.md#node-ask) | `sealed` 3번; `story` 1번; `why` 1번 | 「당신들, 칼레단으로 가는 사람들이죠. 얼굴에 써 있어요.」 오데트가 상자를 도로 당신에게 밀어 줍니다. 「나는 이제 언덕 하나도 못 넘어요. 운하 옆에 [b]'마지막 잔'[/b]이라는 술집이 있어요. 거기서 만나기로 했거든요. 그 사람은 늦으면 술집에서 기다리는 사람이에요. …[slow]전해 줄래요?[/slow]」 | `own`, `whose`, `yes` |
| [whose](../04_Dialogue_Database/sq_odette.md#node-whose) | `ask` 3번 | 오데트의 손이 멈춥니다. 「…내 것만은 아니에요. 모자라는 건 조합에서 샀어요. [slow]누구 거였는지는 묻지 않았고요.[/slow] 당신, 아는 얼굴이군요. 그중 하나의 주인을.」 | `duncan`, `yes` |
| [duncan](../04_Dialogue_Database/sq_odette.md#node-duncan) | `whose` 1번 | 오데트가 상자를 한참 내려다봅니다. 그러고는 봉인을 뜯지 않은 채 당신의 손에 쥐여 줍니다. 「[b]당신이 정해요.[/b] 그 사람한테 주면 그 사람의 하루고, 페렌에게 주면 내 아침이에요. 어느 쪽이든 원망하지 않을게요. [slow]나는 이미 화를 다 썼어요.[/slow]」 | 끝 |
| [yes](../04_Dialogue_Database/sq_odette.md#node-yes) | `ask` 1번; `whose` 2번 | 「[smile]고마워요.[/smile] 만나면 이렇게 전해요. '늦은 건 너야.'」 오데트는 웃고 있지만, 상자에서 손을 떼는 데 시간이 걸립니다. | 끝 |
| [own](../04_Dialogue_Database/sq_odette.md#node-own) | `ask` 2번 | 오데트가 당신을 빤히 보다가 상자를 무릎으로 끌어당깁니다. 「…내 거라고요. [slow]그 생각을 한 번도 안 했네.[/slow]」 봉인이 뜯기고, 처마 밑에 흰 빛이 고입니다. 장터의 소음 사이로 새소리가 들립니다. 오데트는 손바닥으로 빛을 받으며 한동안 앉아 있습니다. 「따뜻하다. [b]맞아, 이런 거였어.[/b] …칼레단에 가거든 이 반지만 돌려줘요. 기다리지 말라고.」 | 끝 |
| [confess](../04_Dialogue_Database/sq_odette.md#node-confess) | `greet` 2번 | 오데트가 빈 상자의 바닥을 손끝으로 쓸어 봅니다. 「…어땠어요?」 당신이 대답할 때까지 기다립니다. 「빛 말이에요. 무슨 색이었어요?」 | `nothing`, `pay`, `told` |
| [told](../04_Dialogue_Database/sq_odette.md#node-told) | `confess` 1번; `liebox` 1번 | 오데트가 눈을 감고 듣습니다. 다 듣고도 한동안 눈을 뜨지 않습니다. 「[slow]빵 냄새까지.[/slow] …비싸게 샀는데, 값은 했네.」 그녀가 손가락에서 가느다란 반지를 뽑습니다. 「칼레단에 '마지막 잔'이라는 술집이 있어요. 거기 페렌이라는 사람에게 이걸 돌려줘요. [b]그리고 방금 그 얘기를, 똑같이 해 줘요.[/b]」 | 끝 |
| [pay](../04_Dialogue_Database/sq_odette.md#node-pay) | `confess` 2번 | 오데트가 금화를 세지도 않고 밀어냈다가, 마음을 바꿔 열 닢만 집습니다. 「[grin]내 하루가 이것밖에 안 해요. 나머지는 넣어 둬요.[/grin]」 그러고는 가느다란 반지를 뽑아 줍니다. 「칼레단의 '마지막 잔'이라는 술집에, 페렌이라는 사람이 있을 거예요. 이걸 돌려줘요.」 | 끝 |
| [nothing](../04_Dialogue_Database/sq_odette.md#node-nothing) | `confess` 3번; `liebox` 2번 | 「[slow]…그래요.[/slow]」 오데트가 빈 상자를 의자 밑에 넣습니다. 더는 당신을 보지 않습니다. | 끝 |
| [liebox](../04_Dialogue_Database/sq_odette.md#node-liebox) | `greet` 3번 | 오데트가 상자를 코에 대 봅니다. 「빵 냄새가 나네요.」 그러고는 당신을 봅니다. 화난 얼굴은 아닙니다. 「[slow]거짓말은 안 해도 돼요. 나는 이제 시간이 없어서, 거짓말은 못 사거든요.[/slow]」 | `nothing`, `told` |
| [lost](../04_Dialogue_Database/sq_odette.md#node-lost) | `greet` 4번 | 「길에서.」 오데트가 고개를 끄덕입니다. 「조합 가게 안쪽 선반에 [b]새 물건[/b]이 들어왔다던데. 아침이 든 상자라더군요.」 그녀는 화를 내지 않습니다. 그게 더 견디기 어렵습니다. | 끝 |
| [sold](../04_Dialogue_Database/sq_odette.md#node-sold) | `greet` 5번 | 오데트가 짧게 웃습니다. 「얼마 받았어요? [slow]…내가 산 값의 반도 안 되네.[/slow] 다음에는 나한테 먼저 와요. 더 쳐줄게.」 웃음이 가신 얼굴로 그녀는 가느다란 반지를 뽑아 줍니다. 「칼레단의 '마지막 잔'에 페렌이라는 사람이 있을 거예요. 이거나 돌려줘요.」 | 끝 |
| [after](../04_Dialogue_Database/sq_odette.md#node-after) | 시작 | 오데트가 의자에 기대어 당신에게 손을 흔듭니다. 「아직 안 갔어요? [grin]그 사람은 기다리는 걸 잘해요. 나는 못하고.[/grin]」 | `gave`, `leave` |
| [gave](../04_Dialogue_Database/sq_odette.md#node-gave) | `after` 1번 | 오데트는 오래 말이 없습니다. 「…웃던가요, 그 사람?」 당신이 그렇다고 하자, 그녀는 가느다란 반지를 뽑아 당신의 손에 올려놓습니다. 「[slow]그럼 됐어요.[/slow] 페렌한테는 이것만.」 | 끝 |
| [shut](../04_Dialogue_Database/sq_odette.md#node-shut) | 시작 | 오데트는 눈을 감고 있습니다. 눈꺼풀이 이따금 움직입니다. | 끝 |
| [leave](../04_Dialogue_Database/sq_odette.md#node-leave) | `greet` 6번; `after` 2번 | 「[smile]천천히 다녀요.[/smile] 장터에서 그런 말 하는 사람은 나밖에 없을걸요.」 | 끝 |

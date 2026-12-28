# 조합장 살로메 바인 (salome)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 조합장 살로메 바인 |
| 영어 이름 | Guildmaster Salome Vayne |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_guild` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_salome`](../10_World_State_and_Flags/flags_def.md#dead_salome)이(가) 켜진다. |
| 관련 퀘스트 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md)(퀘스트 단계 loophole (완료), 퀘스트 단계 lost (완료), 퀘스트 단계 paid (완료)); [모래의 출처](../05_Quest_Database/sq_sand_source.md)(퀘스트 단계 share (완료), 퀘스트 시작); [시간 금고](../05_Quest_Database/sq_vault.md)(퀘스트 단계 gone (완료), 퀘스트 단계 sold (완료)) |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 셈은 셋에게만 남긴다.** 지금은 거의 모두가 수를 세며 감정을 말한다. 핌·살로메·다리야의 버릇으로 한정하면 개성이 되고, 나머지는 다른 방법을 찾는다. 본편에서는 오드릭과 레오닉이 가진다. `docs/story/VOICE_GUIDE.md:360`
- · 합쇼체(-습니다) · 거리, 격식, 직업의 말 · 레오닉, 오렐(판매 문구), 살로메, 베른, 카스·점등인 · `docs/story/VOICE_GUIDE.md:132`
- 어미는 이미 잘 나뉘어 있고 그루샥·라스코·마디·트릭·살로메·파벨·노나는 지금도 또렷하다. 겹치는 사람만 갈라 놓는다. `docs/story/VOICE_GUIDE.md:350`
- · 살로메·하룬 전투 외침 · 평소 존대가 전투에서 반말로 바뀐다. 의도로 살리려면 바뀌는 순간의 한 줄을 둔다 · `docs/story/VOICE_GUIDE.md:357`
- · R4 하루장터 `lent_market` · 됨 — 장마당·지붕길·투기장·회관 층 도면·금고·체질장. 호박 평원 남쪽 고요골 샛길에서 · `sq_borrowed_day`·`sq_vault`·`sq_sand_source` · 모래 투기장 세 판 · tests/test_lent_market.gd · 시뮬(보통 살로메 90~100%, 어려움 투기장 셋째 판 50%·살로메 70%) · `docs/content_expansion/DESIGN.md:117`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | (이름 없는 구역 `hall_floor`) > 저울 회관 | 67,30 | `salome` | 중립 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | [lm_salome](../04_Dialogue_Database/lm_salome.md) | `data/maps/lent_market.json:238` |

겉모습: 인형 설정 `{"accent": "#c8a040", "accent2": "#3a2430", "hair": "#c8c0b0", "hair_style": "hair_bun", "outfit_parts": ["stole"], "skin": "#d8b090", "tunic": "#5a2e3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_salome`](../10_World_State_and_Flags/flags_def.md#dead_salome) | 이름의 책 `salome` — 이름의 책에 적힘 |
| [`spared_salome`](../10_World_State_and_Flags/flags_stuv.md#spared_salome) | 이름의 책 `salome` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lm_salome

전체 분기: [lm_salome](../04_Dialogue_Database/lm_salome.md) · 기획 메모: 모래시계 조합장. 굳은 이를 깎아 산 이를 걷게 한다 — 셈은 맞다고 믿는다. 악의가 아니라 산수로 드러난다.

- 언제: 하루장터의 조합장 살로메 바인에게 말 걸기(칸 67,30) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lm_share`이면 → `partner`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_salome.md#node-greet) | `guild` 1번; `tl_patron` 1번 | 살로메 바인이 저울 접시에 모래를 딱 한 알 얹습니다. 그 한 알에도 바늘이 움직입니다. 「한 알이 숨 한 번입니다. 당신은 지금 [b]내 숨[/b]을 쓰고 있어요. 용건은요?」 | `bye`, `debt`, `giveback`, `guild`, `inform`, `tl_patron`, `truth` |
| [guild](../04_Dialogue_Database/lm_salome.md#node-guild) | `greet` 5번 | 「느려지는 사람에게 시간을 팝니다. 안 사면 느려지다 굳지요. 열다섯 해 동안 이 담장 안에서 굳은 사람은 열셋입니다. 담장 밖에서는 세지도 못했고요. 나쁜 장사라고 생각하면, 등이 없는 쪽으로 걸어 보세요.」 | `bye`, `greet` |
| [debt](../04_Dialogue_Database/lm_salome.md#node-debt) | `greet` 1번 | 살로메는 손가락으로 저울 테두리를 천천히 돌리며 셈을 읊습니다. 「하루를 빌렸고, 하루에 하루씩 붙었습니다. 삼천 하루. 돈으로는 삼백으로 쳐 드리지요. 아니면 동생 쪽을 저희가 맡습니다.」 | `bye`, `half`, `loophole`, `nohalf`, `paid`, `sold`, `tl_seal` |
| [half](../04_Dialogue_Database/lm_salome.md#node-half) | `debt` 3번 성공; `debt` 7번; `tl_seal` 1번 | 「…백오십. 내가 깎아 준 건 다섯 해 만입니다. 소문내지 마세요.」 | `bye`, `paid` |
| [nohalf](../04_Dialogue_Database/lm_salome.md#node-nohalf) | `debt` 3번 실패; `debt` 6번 실패 | 「[stern]이유는 다들 그럴듯합니다. 하지만 깎아 주면 다음 사람도 깎아 달라고 하지요. 그다음 사람은 그냥 달라고 하고요. 삼백입니다.[/stern]」 | `bye`, `paid` |
| [paid](../04_Dialogue_Database/lm_salome.md#node-paid) | `debt` 1번; `half` 1번; `nohalf` 1번; `partner` 1번 | 살로메는 저울 바늘이 완전히 멎기를 기다렸다가 장부의 한 줄을 지웁니다. 「정산했습니다. 하나 충고하지요. 그 사람은 또 빌리러 옵니다. 다들 그래요.」 그러면서도 작은 모래등 하나를 당신 앞으로 밀어 놓습니다. 「이건 덤입니다. 동생 몫.」 | — |
| [loophole](../04_Dialogue_Database/lm_salome.md#node-loophole) | `debt` 2번 | 살로메가 계약서를 두 번 읽습니다. 두 번째는 눈에 띄게 천천히 읽습니다. 「[wary][slow]…저물지 않았으니 갚을 날이 온 적이 없다.[/slow] 이자도 없다.[/wary]」 저울 바늘이 떨리는데, 자세히 보니 떨리는 것은 저울을 짚은 살로메의 손입니다. 「누구에게 보여 줬습니까? 아무에게도요? 다리야의 빚은 없던 일로 하지요. 조용히 하는 값으로.」 | — |
| [sold](../04_Dialogue_Database/lm_salome.md#node-sold) | `debt` 4번 | 살로메의 손이 저울에서 떨어집니다. 「[stern]빚 주인도 아닌 사람이 그런 말을 하는군요.[/stern]」 금화 백오십이 책상 위로 밀려옵니다. 창밖을 보니 미늘창을 든 경비 둘이 벌써 여인숙 쪽으로 가고 있습니다. 잠시 뒤 누군가 이름을 부르는 소리가 들립니다. 그 소리는 끊기지 않고 길게, 점점 더 길게 늘어집니다. | — |
| [inform](../04_Dialogue_Database/lm_salome.md#node-inform) | `greet` 3번 | 살로메가 종이에 이름을 받아 적습니다. 「[b]트릭.[/b] 조합을 도운 사람에게는 문을 열어 둡니다. 위층도 아래층도 보고 가세요. 만지지는 말고.」 그러고는 금화 이백과 통행패를 당신 앞에 꺼내 놓습니다. | — |
| [giveback](../04_Dialogue_Database/lm_salome.md#node-giveback) | `greet` 4번; `partner` 2번 | 살로메는 반지를 내려다보기만 하고 손을 대지 않습니다. 「이건 물건이 아니라 [b]사람[/b]입니다. 이 장터에 처음 걸어 들어온 이의 한 시간. 내가 직접 받았지요. 무섭지 않다고 하더군요.」 그러고는 반지 옆에 통행패와 금화 이백오십을 놓습니다. 「돌려준 사람은 당신이 처음입니다.」 | `bye` |
| [truth](../04_Dialogue_Database/lm_salome.md#node-truth) | `greet` 2번 | 살로메는 부정하지 않습니다. 「[stern]굳은 사람은 아픈 줄 모릅니다. 산 사람은 알지요. [b]예순하나[/b]를 깎아서 [b]이백 명[/b]이 걷습니다. 셈을 다시 해 보시겠어요? 나는 매일 밤 하는데, 매번 같은 답이 나와요.[/stern]」 그러더니 서랍에서 인장 하나를 꺼내 당신 앞에 놓습니다. 「지분 이 할. 셈을 같이 할 사람이 필요했어요.」 | `asked`, `share`, `warned` |
| [asked](../04_Dialogue_Database/lm_salome.md#node-asked) | `truth` 2번 | 내내 흔들리던 저울 바늘이 멎습니다. 「[sad][slow]…한 사람에게는요.[/slow][/sad]」 살로메는 더 말하지 않습니다. 당신은 책상 위 저울 접시에서 닳은 약혼반지 하나를 봅니다. 아무래도 추로 쓰고 있는 모양입니다. | `share`, `warned` |
| [share](../04_Dialogue_Database/lm_salome.md#node-share) | `truth` 1번; `asked` 1번 | 인장을 받아 드니 차갑고, 보기보다 무겁습니다. 첫 몫이라며 금화 삼백도 함께 건네줍니다. 「좋습니다. 이제 [b]당신 셈[/b]이기도 해요. 체질장은 보지 않는 게 좋아요. 나도 안 갑니다.」 | — |
| [warned](../04_Dialogue_Database/lm_salome.md#node-warned) | `truth` 3번; `asked` 2번 | 「장종은 장마당에 있습니다. 치면 다들 모이지요. 모인 사람들이 등 밑에 서 있다는 것만 기억하세요.」 | — |
| [partner](../04_Dialogue_Database/lm_salome.md#node-partner) | 시작 | 살로메가 장부를 당신 쪽으로 돌려놓습니다. 「이번 달 셈입니다. 확인하시겠어요?」 훑어보니 숫자는 맞습니다. 이 사람의 숫자는 언제나 맞습니다. | `giveback`, `paid` |
| [bye](../04_Dialogue_Database/lm_salome.md#node-bye) | `greet` 6번; `guild` 2번; `debt` 5번; `half` 2번; `nohalf` 2번; `giveback` 2번 | 살로메는 저울 접시에서 모래 한 알을 덜어 냅니다. 당신이 쓴 숨은 거기까지라는 뜻인 것 같습니다. | 끝 |
| [tl_seal](../04_Dialogue_Database/lm_salome.md#node-tl_seal) | `debt` 6번 성공 | 살로메가 저울대 밑을 엄지로 쓸어 봅니다. 검인이 있어야 할 자리인데, 매끈하기만 합니다. 「[surprise]…조합 규약 아홉째 줄. 그걸 읽은 사람이 아직 있군요.[/surprise]」 | `half` |
| [tl_patron](../04_Dialogue_Database/lm_salome.md#node-tl_patron) | `greet` 7번 | 저울 바늘이 한 눈금 흔들리자, 살로메가 손끝으로 눌러 세웁니다. 「[wary]그쪽 조건이 낫군요. 계약을 아는 분이면 이것도 아시겠지요. 끝나는 날이 안 적힌 계약은 누구에게 좋은지.[/wary]」 | `greet` |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) | — | 「장종은 불이 났을 때 칩니다. 어디에 불이 났지요?」 |
| 대화 [lm_rally_talk/crowd](../04_Dialogue_Database/lm_rally_talk.md#node-crowd) | — | 「[stern]내려놓는 건 쉽지요. 내일 아침에 다리가 안 움직일 때도 그 표정이면 좋겠군요.[/stern]」 |
| 대화 [lm_rally_talk/doubt](../04_Dialogue_Database/lm_rally_talk.md#node-doubt) | — | 「불은 없군요. 종 친 값은 받아야겠습니다.」 |
| 대화 [lm_rally_talk/back_off](../04_Dialogue_Database/lm_rally_talk.md#node-back_off) | — | 「[proud]잘 생각하셨습니다. 종은 묶어 두겠습니다. 두 번 치실 일은 없을 테니까요.[/proud]」 |
| 대화 [lm_rally_talk/peace](../04_Dialogue_Database/lm_rally_talk.md#node-peace) | — | 「[tired]이 모래로 이백 명이 열다섯 해를 걸었어요. 깎인 사람은 예순하나. 셈은 내가 맞습니다. [slow]…맞는데, 하기 싫은 셈이었지요.[/slow][/tired]」 |
| 대화 [lm_rally_talk/fight](../04_Dialogue_Database/lm_rally_talk.md#node-fight) | — | 「[stern]오늘 영업은 끝났습니다. 장부 지켜. [drop]저것들은 치우고.[/drop][/stern]」 |

## 이름의 책에 적히는 줄(죽으면)

> 한 알이 숨 한 번이라고 했다. 마지막 한 알까지 달았다.

`data/content/name_lines.json:56`

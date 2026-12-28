# 감독 바스코 (lent_market.vasco)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 감독 바스코 |
| 영어 이름 | Vasco the Foreman |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_guild` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [받지 못한 품삯](../05_Quest_Database/sq_wages.md)(퀘스트 단계 won) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 장소: `ashbrook_vale` / 남쪽 진입로 → farm 구역 북쪽 길가에 감독관 브렉(새 NPC 스폰) `docs/story/01_act1.md:200`
- 등장: 감독관 브렉(인간 평민, indifferent, 세력 `vartan`) `docs/story/01_act1.md:203`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 48,38 | `vasco` | 중립 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | [sq_vasco](../04_Dialogue_Database/sq_vasco.md) | `data/maps/lent_market.json:177` |

겉모습: 인형 설정 `{"hair": "#2e241c", "skin": "#b88860", "tunic": "#6a3a2a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [sq_vasco/all](../04_Dialogue_Database/sq_vasco.md#node-all) | 공동체 평판 +4: lent_market — 빼돌린 하루를 돌려받아 줌 |

## 상황별 대사 전문

### 대화 sq_vasco

전체 분기: [sq_vasco](../04_Dialogue_Database/sq_vasco.md) · 기획 메모: '받지 못한 품삯' — 하루를 빼돌린 감독. 설득·협박·장부·내기(vasco_eye).

- 언제: 하루장터의 감독 바스코에게 말 걸기(칸 48,38) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `dn_won`이면 → `won`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_vasco.md#node-greet) | 시작 | 감독이 책상 위에서 주사위를 굴리고 있습니다. 허리에는 [b]작은 모래병[/b] 하나가 매달려 있습니다. 병에 붙은 종이가 떨어지려고 하는군요. 「일자리? 하루 일하면 하루 준다. 밥은 네가 알아서 먹고.」 | `dice`, `dun`, `leave`, `name` |
| [dun](../04_Dialogue_Database/sq_vasco.md#node-dun) | `greet` 1번; `name` 1번 | 「줬어. 장부에 있다.」 감독이 책상 위의 장부를 손바닥으로 덮습니다. 「못 받았다는 놈이 하루에 [b]둘[/b]씩은 있지.」 | `caught`, `deny`, `dice`, `give`, `leave` |
| [name](../04_Dialogue_Database/sq_vasco.md#node-name) | `greet` 2번 | 감독이 병을 뒤집어 이름이 안 보이게 합니다. 「내 거야. [wary]이름이 비슷한 놈이 있는 거지.[/wary]」 종이에 적힌 이름은 '바스코'와는 조금도 비슷하지 않습니다. | `dice`, `dun`, `leave` |
| [give](../04_Dialogue_Database/sq_vasco.md#node-give) | `dun` 2번 성공; `dun` 3번 성공; `dun` 6번 | 감독이 코로 숨을 길게 내쉬더니 병을 떼어 책상에 던집니다. 「가져가. [angry]다음부터는 제때 와서 받으라고 해.[/angry]」 제때 못 온 것은 굳었기 때문이라는 말은, 하지 않아도 알 것 같습니다. | 끝 |
| [caught](../04_Dialogue_Database/sq_vasco.md#node-caught) | `dun` 1번 | 바스코의 손이 장부 위에서 굳습니다. 모래가 모자라서 굳은 것은 아닙니다. 「[whisper]…얼마면 돼.[/whisper]」 | `all`, `bribe` |
| [all](../04_Dialogue_Database/sq_vasco.md#node-all) | `caught` 1번 | 바스코가 책상 서랍을 엽니다. 작은 모래병 아홉 개가 굴러다닙니다. 전부 다른 이름입니다. 「[shake]내가 다 쓴 건 아니야. 반은 남아 있잖아.[/shake]」 그날 오후, 장터의 짐꾼 여덟이 갑자기 뛰어다니기 시작합니다. | 끝 |
| [bribe](../04_Dialogue_Database/sq_vasco.md#node-bribe) | `caught` 2번 | 금화 마흔 닢과 모래병이 책상 위를 미끄러져 옵니다. 바스코는 벌써 장부의 그 쪽을 찢고 있습니다. | 끝 |
| [deny](../04_Dialogue_Database/sq_vasco.md#node-deny) | `dun` 2번 실패; `dun` 3번 실패 | 「[grin]할 말 끝났어?[/grin] 뒤에 줄 섰다.」 뒤에는 아무도 없습니다. 감독은 다시 주사위를 굴립니다. | `dice`, `leave` |
| [dice](../04_Dialogue_Database/sq_vasco.md#node-dice) | `greet` 3번; `dun` 4번; `name` 2번; `deny` 1번 | 감독의 눈이 반짝입니다. 「[grin]병을 걸자고? 나야 어차피 공짜로 얻은…[/grin] 크흠. 앉아. 스물하나 넘으면 지는 거야.」 | 끝 |
| [won](../04_Dialogue_Database/sq_vasco.md#node-won) | 시작 | 감독이 빈 허리띠를 만지작거립니다. 「[tired]주사위가 나를 싫어해.[/tired] 볼일 끝났지?」 | `dice2`, `leave` |
| [dice2](../04_Dialogue_Database/sq_vasco.md#node-dice2) | `won` 1번 | 「[grin]돈이라면야.[/grin]」 주사위가 벌써 굴러가고 있습니다. | 끝 |
| [leave](../04_Dialogue_Database/sq_vasco.md#node-leave) | `greet` 4번; `dun` 5번; `name` 3번; `deny` 2번; `won` 2번 | 「바빠. 하루가 [b]짧거든.[/b]」 | 끝 |

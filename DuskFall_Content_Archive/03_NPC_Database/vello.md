# 저울지기 벨로 (vello)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저울지기 벨로 |
| 영어 이름 | Vello, the Weigher |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_guild` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [조합 가게](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_vello`](../10_World_State_and_Flags/flags_def.md#dead_vello)이(가) 켜진다. |
| 관련 퀘스트 | [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md)(퀘스트 단계 guild (완료), 퀘스트 단계 vello, 퀘스트 시작); [시간 금고](../05_Quest_Database/sq_vault.md)(퀘스트 단계 ways, 퀘스트 시작) |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 합계 전투 16(선택 포함 18). 평화 해결은 `pacify`로 처치 경험치를 그대로 주므로, 말로 많이 푼 플레이어도 5레벨로 2막에 들어간다. `docs/story/01_act1.md:21`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | (이름 없는 구역 `hall_floor`) > 저울 회관 | 61,35 | `vello` | 중립 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_vello](../04_Dialogue_Database/lm_vello.md) | `data/maps/lent_market.json:216` |

겉모습: 인형 설정 `{"accent": "#c8a040", "hair": "#5a3a24", "hair_style": "hair_swept", "outfit_parts": ["stole"], "skin": "#e0b898", "tunic": "#4a4a6a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_vello`](../10_World_State_and_Flags/flags_def.md#dead_vello) | 이름의 책 `vello` — 이름의 책에 적힘 |
| [`spared_vello`](../10_World_State_and_Flags/flags_stuv.md#spared_vello) | 이름의 책 `vello` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lm_vello

전체 분기: [lm_vello](../04_Dialogue_Database/lm_vello.md) · 기획 메모: 회관 창구. 위아래층 통행패(lm_hall_pass)를 말로 얻는 길 — 금고 '말' 갈래.

- 언제: 하루장터의 저울지기 벨로에게 말 걸기(칸 61,35) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lm_vello.md#node-greet) | 시작 | 「다음 분. 한 시간은 은화 여덟, 하루는 금화 스물. 만지지 마시고, 숨은 옆으로 쉬세요. 저울이 흔들려요.」 | `nopass`, `pass`, `sd_ledger`, `sd_turnin`, `sell`, `up` |
| [up](../04_Dialogue_Database/lm_vello.md#node-up) | `greet` 6번 | 「문서고요. 아래는 금고. 조합 사람만 다녀요. 금고는 모래시계 셋을 차례대로 뒤집어야 열리는데, 차례는 [b]위층 벽[/b]에 떡하니 걸려 있죠. 조합장님 신조라나. 아무도 안 읽어요.」 「[surprise][whisper]…방금 건 못 들은 걸로 해 주세요.[/whisper][/surprise]」 | — |
| [pass](../04_Dialogue_Database/lm_vello.md#node-pass) | `greet` 1번 성공; `greet` 2번 성공; `greet` 8번; `greet` 9번 | 벨로가 소매로 추를 슬쩍 가리면서 통행패를 당신 쪽으로 밀어 줍니다. 「[wary]저는 점심 먹으러 간 겁니다. 이 땅에는 점심밖에 없으니까, 오래 걸려요.[/wary]」 | — |
| [nopass](../04_Dialogue_Database/lm_vello.md#node-nopass) | `greet` 1번 실패; `greet` 2번 실패 | 벨로가 저울 접시를 당신 쪽으로 밉니다. 뒤에 줄 선 사람들이 전부 당신을 쳐다봅니다. 「저울 핑계로 위층 가겠다는 분, 많이 뵀어요. 진짜 검사관은 열다섯 해 동안 한 번도 안 왔고요. 의심스러우면 올라가 보시든가요. …안 하세요? 다음 분.」 | 끝 |
| [sell](../04_Dialogue_Database/lm_vello.md#node-sell) | `greet` 5번 | 벨로가 저울에서 눈을 떼고 당신 손의 굳은살을 봅니다. 허리의 칼도 봅니다. 「보통은 금화 스물이요. …일행까지 통째로면 [gold]삼백[/gold]. 오늘은 조합이 그런 손을 찾거든요.」 | `sell_sure`, `sell_what` |
| [sell_what](../04_Dialogue_Database/lm_vello.md#node-sell_what) | `sell` 1번 | 「그건 산 쪽에서 정하죠. 파신 분은 모르시는 게 깔끔하고요. 눈 감았다 뜨면 내일이에요. 쉬신 건 아니니까 몸은 좀 무거우실 거고.」 | `sell_sure` |
| [sell_sure](../04_Dialogue_Database/lm_vello.md#node-sell_sure) | `sell` 2번; `sell_what` 1번 | 벨로가 금화 주머니를 먼저 밀어 줍니다. 그러고는 빈 모래병 하나를 당신 앞에 놓고, 종이에 당신 이름을 적어 붙입니다. 「선불이에요. 여기 보세요. 병이요.」 | — |
| [sd_ledger](../04_Dialogue_Database/lm_vello.md#node-sd_ledger) | `greet` 4번 | 벨로가 장부를 당신 쪽으로 반만 돌립니다. 「빚 받으러 다니셨죠. 네 집. 세 집에서 [b]모래 세 병[/b] 걷어 오셨고, 한 집은 '집에 없음'. 글씨 좋으시던데요.」 장부의 글씨는 당신 글씨입니다. | 끝 |
| [sd_turnin](../04_Dialogue_Database/lm_vello.md#node-sd_turnin) | `greet` 3번 | 벨로가 종이에 적힌 이름을 읽고, 병을 들어 불빛에 비춰 봅니다. 「…한 병이 비더라니. 찾아 주신 값이에요.」 금화 백 닢이 저울 접시에 쌓입니다. 접시가 내려가는 데 한참 걸립니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 저울을 속인 적이 없다고 했다. 한 번 빼고.

`data/content/name_lines.json:61`

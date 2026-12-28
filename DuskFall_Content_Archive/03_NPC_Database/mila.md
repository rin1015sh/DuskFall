# 그릇 장수 밀라 (mila)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 그릇 장수 밀라 |
| 영어 이름 | Mila the Potter |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_small` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_mila`](../10_World_State_and_Flags/flags_def.md#dead_mila)이(가) 켜진다. |
| 관련 퀘스트 | [고양이 회의](../05_Quest_Database/sq_cat_council.md)(퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 주인공의 낙인:** 반원 한가운데 **작은 점** — 끊어진 셋째 닻 고리의 심(심지). 부스러기가 아니라 고리의 가운데가 통째로 박힌 것. 해를 잡을 그릇으로 가장 알맞다. 그래서 꿈속 노인(베스페론)이 주인공만 찾아온다. `docs/story/00_overview.md:123`
- 2. **반해 낙인**이라는 이름과, 주인공 낙인만 '해의 심지'(특별한 그릇)라는 설정 — 주인공을 특별하게 만드는 게 괜찮은지, 아니면 동료와 같은 낙인자 중 하나로 둘지. `docs/story/00_overview.md:389`
- · **꺼진 등불** · `leonic_lamp_out` · 계약을 끊는 대가로 쓰러진다. E1·E5면 해가 질 때 숨을 거두며 "예의상… 아니, 진심으로, 고마웠습니다." E3·E4면 점등인의 새 그릇 — 새 질서의 등을 켜는 자. · `docs/story/companions.md:438`
- 완전한 문장.** 주어와 서술어를 갖춘다. 명사로 끊는 토막("빈 그릇. 식은 불.")과 뜻을 숨긴 짧은 암시를 문장으로 푼다. 소리 내어 읽어 어색하면 고친다. `docs/story/VOICE_GUIDE.md:32`
- · `leonic_lamp_out` · 레오닉은 점등인의 새 그릇이 되었다. 끝나지 않는 저녁의 등을 켜는 자. 그녀의 그림자는 이제 그녀보다 먼저 움직인다. · Leonic became the Lamplighter's new vessel — the one who lights the lamps of the endless evening. Her shadow moves before she does now. · `docs/story/03_act3.md:394`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 42,44 | `mila` | 중립 | 항상 | [sq_mila](../04_Dialogue_Database/sq_mila.md) | `data/maps/lent_market.json:33` |

겉모습: 인형 설정 `{"hair": "#5a3a24", "skin": "#d0a080", "tunic": "#8a5a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_mila`](../10_World_State_and_Flags/flags_def.md#dead_mila) | 퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) — 퀘스트 단계 lost (실패) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [sq_mila/buy](../04_Dialogue_Database/sq_mila.md#node-buy) | 공동체 평판 -1: 하루장터 — 체질꾼에게서 고양이 낮잠을 되샀다 |

## 상황별 대사 전문

### 대화 sq_mila

전체 분기: [sq_mila](../04_Dialogue_Database/sq_mila.md) · 기획 메모: 작은 퀘스트 '고양이 회의' — 빚을 갚으려고 고양이들의 낮잠을 체질꾼에게 팔았다.

- 언제: 하루장터의 그릇 장수 밀라에게 말 걸기(칸 42,44) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ct_cruel`이면 → `after_cruel`
- 말머리: `ct_roofhome`이면 → `after_roof`
- 말머리: `ct_done`이면 → `after`
- 말머리: `ct_asked`이면 → `wait`
- 말머리: `ct_truth`이면 → `wait`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_mila.md#node-greet) | 시작 | 가판의 그릇마다 쥐가 한 마리씩 들어앉아 있습니다. 여자가 하나를 들어 엎자 쥐가 툭 떨어집니다. 「일곱 마리였어요. 고양이가. [tired]어느 날 자고 일어나니까 하나도 없더라고요.[/tired]」 | `ask`, `leave`, `odd`, `sad`, `why` |
| [why](../04_Dialogue_Database/sq_mila.md#node-why) | `greet` 2번 | 「그걸 알면 제가 이러고 있겠어요?」 대답이 조금 빠릅니다. 밀라는 쥐를 소매로 쫓으며 당신의 눈을 피합니다. | `ask`, `leave` |
| [odd](../04_Dialogue_Database/sq_mila.md#node-odd) | `greet` 3번 성공 | 눈 밑이 까맣습니다. 그런데 [b]잠을 못 잔 얼굴은 아닙니다.[/b] 부끄러워서 못 잔 척하는 얼굴에 가깝습니다. | `ask` |
| [sad](../04_Dialogue_Database/sq_mila.md#node-sad) | `greet` 3번 실패 | 지쳐 보입니다. 이 장터에서 안 지쳐 보이는 사람은 드뭅니다. | `ask`, `leave` |
| [ask](../04_Dialogue_Database/sq_mila.md#node-ask) | `greet` 1번; `why` 1번; `odd` 1번; `sad` 1번 | 「까망이, 버터, 반장갑, 세모, 잠꾸러기, 할멈.」 손가락을 여섯 개 꼽고 나서 한숨을 쉽니다. 「대장이 후추예요. [b]높은 데[/b]를 좋아하죠. 물고기면 다 넘어와요. 후추만 빼고요.」 | 끝 |
| [wait](../04_Dialogue_Database/sq_mila.md#node-wait) | 시작 | 「찾았어요?」 밀라가 까치발을 하고 당신의 등 뒤를 봅니다. | `caught`, `leave` |
| [caught](../04_Dialogue_Database/sq_mila.md#node-caught) | `wait` 1번 | 그릇 하나가 손에서 미끄러집니다. 깨지지는 않았습니다. 「[shake]…고양이는 하루에 열여섯 시간을 자요.[/shake] 저는 네 시간을 자고요. 조금 덜어도 모를 줄 알았어요.」 목소리가 작아집니다. 「[sad]빚이 사흘 밀렸거든요. 사흘이요. 여기서는 그게 돈이 아니라 진짜 사흘이에요.[/sad]」 | `buy`, `cruel`, `novoid`, `sorry`, `void` |
| [buy](../04_Dialogue_Database/sq_mila.md#node-buy) | `caught` 1번; `novoid` 1번 | 밀라가 돈을 쥐고 뒷골목으로 뛰어갑니다. 돌아온 손에는 모래 여섯 줌이 든 병이 들려 있습니다. 하나씩 열 때마다 어디선가 [whisper]고르릉[/whisper] 소리가 납니다. | 끝 |
| [void](../04_Dialogue_Database/sq_mila.md#node-void) | `caught` 2번 성공 | 밀라가 계약서를 꺼냅니다. 파는 이의 자리에 발도장이 여섯 개 찍혀 있습니다. 「발도장도 도장인 줄 알았죠.」 조합의 법에는 '제 손으로 쓴 이름'이라고 되어 있습니다. 밀라의 눈이 커집니다. 「[surprise]…손이 아니네요. 발이네요![/surprise]」 | 끝 |
| [novoid](../04_Dialogue_Database/sq_mila.md#node-novoid) | `caught` 2번 실패 | 계약서에는 발도장이 여섯 개 찍혀 있습니다. 어딘가 이상한데, 어디가 이상한지 말로 할 수가 없습니다. 조합의 글씨는 원래 그렇게 쓰여 있습니다. | `buy`, `sorry` |
| [sorry](../04_Dialogue_Database/sq_mila.md#node-sorry) | `caught` 3번; `novoid` 2번 | 밀라가 가판을 덮고 지붕 밑으로 갑니다. 한참 위를 올려다보며 뭐라고 말합니다. 들리지는 않습니다. 저녁이 되어도 고양이는 내려오지 않습니다. 다만 밀라의 빈 그릇에 쥐가 한 마리 놓여 있습니다. 죽은 쥐입니다. 고양이 말로는 꽤 큰 선물입니다. | 끝 |
| [cruel](../04_Dialogue_Database/sq_mila.md#node-cruel) | `caught` 4번 | 밀라가 당신을 보다가 고개를 숙입니다. 「…네. 그래야겠죠.」 그 뒤로 이 장터의 고양이들은 당신이 지나가면 일제히 고개를 돌립니다. | 끝 |
| [after](../04_Dialogue_Database/sq_mila.md#node-after) | 시작 | 그릇이 전부 비어 있습니다. 쥐도 없습니다. 가판 밑에서 고양이 세 마리가 한 덩어리로 자고 있습니다. 밀라가 손가락을 입에 댑니다. 「[whisper]쉿.[/whisper]」 | 끝 |
| [after_roof](../04_Dialogue_Database/sq_mila.md#node-after_roof) | 시작 | 밀라는 이제 장사를 마치면 지붕 위에 그릇 일곱 개를 놓고 옵니다. 「[smile]안 내려와요. 그래도 그릇은 비어 있더라고요.[/smile]」 | 끝 |
| [after_cruel](../04_Dialogue_Database/sq_mila.md#node-after_cruel) | 시작 | 밀라의 가판은 다시 조용합니다. 쥐들이 그릇 안에서 편히 자고 있습니다. | 끝 |
| [leave](../04_Dialogue_Database/sq_mila.md#node-leave) | `greet` 4번; `why` 2번; `sad` 2번; `wait` 2번 | 쥐 한 마리가 찻잔에서 고개를 내밀고 당신을 배웅합니다. | 끝 |

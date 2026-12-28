# 간장독 할머니 (denna)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 간장독 할머니 |
| 영어 이름 | The Grandmother with No Crock |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_denna`](../10_World_State_and_Flags/flags_def.md#dead_denna)이(가) 켜진다. |
| 관련 퀘스트 | [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md)(퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 seek, 퀘스트 시작); [우는 우물](../05_Quest_Database/sq_weeping_well.md)(퀘스트 단계 done (완료)) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 기본**: 할머니의 해라체. 7자. 아주 짧다. 되묻지 않는다. 비유는 '문' 하나만. `docs/story/VOICE_GUIDE.md:323`
- 이렌(반투명한 첫 줄 앞에서): "…이분. 제가 처음 데려온 분이에요. 열 살쯤 된 여자아이— 아니, 아니에요. 할머니였어요. 제가 손을 잡았어요. 이렇게 흐렸나요? 이렇게… 비쳐 보였나요?" — (주의: 아이는 저녁의 집이 받지 않았다 — 1막 장부의 '수사가 아이는 받지 않겠다 함'. 이렌의 혼동은 기억이 흐려지는 그 자신의 소모 신호) `docs/story/companions.md:480`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 27,112 | `denna_mill` | 중립 | `act1_refugees_saved` 그리고 `cr_done` | [sq_denna](../04_Dialogue_Database/sq_denna.md) | `data/maps/amber_fields.json:794` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 48,106 | `denna` | 중립 | 항상 | [sq_denna](../04_Dialogue_Database/sq_denna.md) | `data/maps/vartan_march.json:538` |

겉모습: 인형 설정 `{"hair": "#d8d4cc", "skin": "#c8a080", "tunic": "#6a4a5a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_denna`](../10_World_State_and_Flags/flags_def.md#dead_denna) | 퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) — 퀘스트 단계 lost (실패) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [sq_denna/whole](../04_Dialogue_Database/sq_denna.md#node-whole) | 공동체 평판 +2: 순례자들 — 할머니의 간장독을 날라 줬다 |
| [sq_denna/seed](../04_Dialogue_Database/sq_denna.md#node-seed) | 공동체 평판 +2: 순례자들 — 깨뜨린 독을 숨기지 않았다 |
| [sq_denna/mended](../04_Dialogue_Database/sq_denna.md#node-mended) | 공동체 평판 +2: 순례자들 — 깨뜨린 독을 고쳐다 줬다 |
| [sq_denna/boy](../04_Dialogue_Database/sq_denna.md#node-boy) | 공동체 평판 +3: 순례자들 — 명부에 오른 아이를 숨겨 줬다 |

## 상황별 대사 전문

### 대화 sq_denna

전체 분기: [sq_denna](../04_Dialogue_Database/sq_denna.md) · 기획 메모: 작은 퀘스트 '할머니의 간장독' — 바르탄 피난민 캠프. 독(soy_crock)은 45kg에 뛰거나 떨어지면 깨진다(fragile.gd). 깨지면 한 국자(soy_dregs)가 남는다. 솔직히 말하기·이어 붙이기·바꿔치기.

- 언제: 호박 평원의 간장독 할머니에게 말 걸기(칸 27,112) — `act1_refugees_saved` 그리고 `cr_done`
- 언제: 바르탄 영지의 간장독 할머니에게 말 걸기(칸 48,106) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cr_done` 그리고 `cr_lie` 그리고 꺼짐(`cr_late`)이면 → `after_lie`
- 말머리: `cr_done`이면 → `after`
- 말머리: `cr_asked`이면 → `wait`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_denna.md#node-greet) | 시작 | 천막 앞에 앉은 할머니가 빈 땅을 손바닥으로 고르고 있습니다. 딱 독 하나 놓을 만한 자리입니다. 「여기야. [stern]여기라고 해도 없잖아.[/stern] 길에 두고 왔어. 내 간장독을.」 | `cart`, `leave`, `rude`, `what` |
| [cart](../04_Dialogue_Database/sq_denna.md#node-cart) | `greet` 2번 | 「실었지. 수레가 먼저 죽었어.」 할머니가 손을 툭툭 텁니다. 「바퀴가 빠지니까 사람들이 다들 자루부터 집더라. [slow]독을 집은 사람은 없었고.[/slow]」 | `leave`, `what` |
| [rude](../04_Dialogue_Database/sq_denna.md#node-rude) | `greet` 3번 | 할머니가 당신을 위아래로 봅니다. 「[stern]너는 뭘 먹고 컸니.[/stern]」 그러더니 옆자리를 두드립니다. 「앉아. 앉아서 들어. 서서 들으면 다 별일 아닌 것 같아.」 | `leave`, `what` |
| [what](../04_Dialogue_Database/sq_denna.md#node-what) | `greet` 1번; `cart` 1번; `rude` 1번 | 「예순 해 된 간장이야. 줄면 붓고, 줄면 붓고. 그러니까 맨 밑에는 우리 시어머니가 담근 게 아직 있어.」 손바닥이 빈 땅에 멈춥니다. 「딸애 주려던 거야. [sad]작년에 명부에 이름이 올랐지.[/sad] 그래도 독은 있어야 할 것 아니니.」 | `ask`, `far`, `leave` |
| [far](../04_Dialogue_Database/sq_denna.md#node-far) | `what` 2번 | 「가라고 안 했어.」 할머니가 다시 땅을 고릅니다. 「그냥 자리를 봐 두는 거야. [smile]자리가 있으면 뭐가 와도 오거든.[/smile]」 | `ask`, `leave` |
| [ask](../04_Dialogue_Database/sq_denna.md#node-ask) | `what` 1번; `far` 1번 | 「남서쪽 큰길 옆이야. 부서진 수레 곁에 있어. 젊은 사람 하나 무게는 되고, [b]뛰면 깨져.[/b] 떨어뜨려도 깨지고.」 할머니가 손가락을 하나 듭니다. 「걸어. 살살. [grin]우리 영감이 나한테 장가올 때처럼.[/grin]」 | `leave_ok` |
| [leave_ok](../04_Dialogue_Database/sq_denna.md#node-leave_ok) | `ask` 1번 | 할머니가 고개를 끄덕이고, 빈 땅의 먼지를 한 번 더 닦아 냅니다. 「아, 그리고. [b]서쪽 우물[/b]에서 누가 밤마다 노래를 불러. 지나는 길이면 한번 들여다봐.」 | 끝 |
| [wait](../04_Dialogue_Database/sq_denna.md#node-wait) | 시작 | 「왔니.」 할머니가 당신의 손부터 봅니다. 자리는 아직 비어 있습니다. | `honest`, `mended`, `notyet`, `swap_no`, `swap_ok`, `whole` |
| [notyet](../04_Dialogue_Database/sq_denna.md#node-notyet) | `wait` 5번 | 「알아. 빈손이잖니.」 재촉하는 말투는 아닙니다. 「수레 옆이야. 남서쪽 큰길. [b]뛰지 말고.[/b]」 | 끝 |
| [whole](../04_Dialogue_Database/sq_denna.md#node-whole) | `wait` 1번 | 독이 자리에 꼭 맞습니다. 할머니가 뚜껑을 열고 새끼손가락을 넣었다가 입에 댑니다. 한참 아무 말도 하지 않습니다. 「[sad]…그대로네.[/sad]」 그러고는 작은 병에 간장을 한 국자 따라 당신에게 쥐여 줍니다. 「[smile]줄면 부어. 줄면 붓고.[/smile]」 | 끝 |
| [honest](../04_Dialogue_Database/sq_denna.md#node-honest) | `wait` 2번; `swap_no` 1번 | 할머니가 국자를 받아 들고 냄새를 맡습니다. 「예순 해가 한 국자가 됐네.」 야단을 맞을 줄 알았는데, 그가 빈 땅을 가리킵니다. 「아무 독이나 하나 갖다 놔. 한 국자면 돼. [slow]시어머니도 한 국자로 시작했어.[/slow]」 | `seed`, `seek` |
| [seek](../04_Dialogue_Database/sq_denna.md#node-seek) | `honest` 2번 | 「서두를 것 없어. 간장은 원래 안 서둘러.」 | 끝 |
| [seed](../04_Dialogue_Database/sq_denna.md#node-seed) | `honest` 1번 | 새 독의 바닥에 검은 한 국자가 고입니다. 할머니가 그 위로 소금물을 붓습니다. 「예순 해 뒤에 맛보러 와.」 농담인 줄 알았는데 웃지 않습니다. 「[smile]안 오기만 해 봐.[/smile]」 | 끝 |
| [mended](../04_Dialogue_Database/sq_denna.md#node-mended) | `wait` 3번 | 할머니의 손가락이 이어 붙인 금을 따라갑니다. 「금이 어디로 갔는지 알겠네. 이쪽으로 떨어졌구나.」 한 국자 남은 간장을 도로 부으며 그가 말합니다. 「[smile]깨졌다고 안 했으면 물어볼 뻔했어.[/smile]」 | 끝 |
| [swap_ok](../04_Dialogue_Database/sq_denna.md#node-swap_ok) | `wait` 4번 성공 | 할머니가 새끼손가락을 넣었다가 입에 댑니다. 「…그래. [slow]이 맛이지.[/slow] 수고했다.」 당신이 돌아선 뒤에도 그는 오래 독을 들여다봅니다. 예순 해 동안 날마다 맛본 사람입니다. 모를 리가 없습니다. | 끝 |
| [swap_no](../04_Dialogue_Database/sq_denna.md#node-swap_no) | `wait` 4번 실패 | 할머니가 뚜껑도 열지 않고 독을 손등으로 두드립니다. 「빈 소리가 나네.」 화난 얼굴이 아닙니다. 그래서 더 곤란합니다. 「깨졌지? 깨졌으면 깨졌다고 해. [stern]나이 든 사람 앞에서 연기하지 말고.[/stern]」 | `flee`, `honest` |
| [flee](../04_Dialogue_Database/sq_denna.md#node-flee) | `swap_no` 2번 | 등 뒤에서 그가 말합니다. 「독은 고맙다.」 그 말이 제일 무겁습니다. | 끝 |
| [after](../04_Dialogue_Database/sq_denna.md#node-after) | 시작 | 독 위에 돌 하나가 얌전히 얹혀 있습니다. 「뚜껑 날아갈까 봐.」 할머니가 당신을 보고 턱짓을 합니다. 「[smile]밥은 먹고 다니니?[/smile]」 | `boy`, `leave_fed` |
| [after_lie](../04_Dialogue_Database/sq_denna.md#node-after_lie) | 시작 | 할머니가 당신을 보고 웃습니다. 독의 뚜껑은 닫혀 있고, 그 위에 먼지가 앉았습니다. | `late`, `leave_fed` |
| [late](../04_Dialogue_Database/sq_denna.md#node-late) | `after_lie` 1번 | 「알아.」 할머니가 옆자리를 두드립니다. 「[smile]언제 말하나 했지.[/smile]」 | 끝 |
| [boy](../04_Dialogue_Database/sq_denna.md#node-boy) | `after` 2번 | 할머니가 젖은 아이를 한 번 보고, 더 묻지 않고 담요를 폅니다. 「우리 손주야. 어제 왔어. [stern]누가 물으면 그렇게 말해.[/stern]」 아이의 어깨가 내려갑니다. 「앉아라. 국 식는다.」 | 끝 |
| [leave_fed](../04_Dialogue_Database/sq_denna.md#node-leave_fed) | `after` 1번; `after_lie` 2번 | 「그럼 됐다.」 | 끝 |
| [leave](../04_Dialogue_Database/sq_denna.md#node-leave) | `greet` 4번; `cart` 2번; `rude` 2번; `what` 3번; `far` 2번 | 할머니는 다시 빈 땅을 고릅니다. 돌멩이 하나를 골라내 옆으로 던집니다. | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [gd_ruo/open](../04_Dialogue_Database/gd_ruo.md#node-open) | — | 「루오 아버지인가? 우리 루오 못 봤수?」 |

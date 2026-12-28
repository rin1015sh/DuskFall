# 꼬마 고블린 모기 (ashbrook_vale.midge)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 꼬마 고블린 모기 |
| 영어 이름 | Midge, a Goblin Child |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `goblin_child` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 졸개](../08_Combat_and_Character_Database/monsters.md#goblin_minion) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [왼짝 장화](../05_Quest_Database/sq_left_boot.md)(퀘스트 단계 got, 퀘스트 단계 kid, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 기본**: 해체. **욕**: 3 / 4, 욕이 버릇인 인물. 애정도 욕으로 한다. **호칭**: 꼬마, 하르크. `docs/story/VOICE_GUIDE.md:327`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | — | 6,58 | `midge` | 중립 | 항상 | [sq_midge](../04_Dialogue_Database/sq_midge.md) | `data/maps/ashbrook_vale.json:561` |

겉모습: 인형 설정 `{"body_mul": {"head_r": 1.3}, "weapon": ""}` · 그림 `res://assets/actors/monsters/goblin.webp`

## 상황별 대사 전문

### 대화 sq_midge

전체 분기: [sq_midge](../04_Dialogue_Database/sq_midge.md) · 기획 메모: 장화를 새 둥지로 쓰는 고블린 아이. 장화 속에 까치 새끼가 있다.

- 언제: 잿개울 골짜기의 꼬마 고블린 모기에게 말 걸기(칸 6,58) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `bt_got` 그리고 꺼짐(`bt_scared`)이면 → `done`
- 말머리: `bt_kid`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_midge.md#node-greet) | 시작 | 바위 그늘에 고블린 아이가 장화 한 짝을 끌어안고 앉아 있습니다. 당신을 보더니 이빨을 드러내고 으르렁거립니다. 그러자 장화 안에서도 짹짹 소리가 납니다. 「[whisper]쉿! 너 말고.[/whisper] …이거 내 거야. 저리 가.」 | `chick`, `laugh`, `leave`, `owner`, `scare` |
| [again](../04_Dialogue_Database/sq_midge.md#node-again) | 시작 | 모기가 장화를 끌어안습니다. 장화가 짹 하고 웁니다. 「또 왔어.」 | `coin`, `food`, `leave`, `nest`, `trade` |
| [chick](../04_Dialogue_Database/sq_midge.md#node-chick) | `greet` 1번; `owner` 1번; `laugh` 1번 | 아이가 장화 목을 조금 벌려 보여 줍니다. 깃털도 다 안 난 까치 새끼가 입을 쩍 벌리고 있습니다. 「떨어졌어. [b]저 위에서.[/b] 엄마 새가 못 데려가. 나도 못 올라가. 나 다리 아파.」 아이의 발목이 부어 있습니다. | `ankle`, `ankle_no`, `nest`, `owner` |
| [owner](../04_Dialogue_Database/sq_midge.md#node-owner) | `greet` 2번; `chick` 3번 | 「[angry]거짓말. 임자 없었어. 땅에 있었어.[/angry]」 아이가 장화를 더 꽉 안습니다. 「그리고 얘 집이야. 네 집 뺏으면 좋아?」 | `chick`, `coin`, `hat`, `hat_no`, `leave` |
| [nest](../04_Dialogue_Database/sq_midge.md#node-nest) | `again` 2번; `chick` 1번; `ankle_no` 1번; `hat_no` 2번 | 아이가 한참 망설이다가 새끼를 두 손으로 떠서 건넵니다. 「[whisper]꽉 쥐면 안 돼. 숨 쉬게.[/whisper] 저기 바위 꼭대기야. 까치가 쪼아도 때리지 마. 엄마라서 그래.」 | 끝 |
| [trade](../04_Dialogue_Database/sq_midge.md#node-trade) | `again` 1번 | 「[grin]봤어! 다 봤어![/grin] 엄마 새가 빙글빙글 돌았어!」 아이가 장화를 거꾸로 들고 탈탈 텁니다. 지푸라기와 새똥과, 덜그럭 소리가 나는 [b]뒤축[/b]. 「이제 빈집이야. 가져. 냄새나.」 | 끝 |
| [ankle](../04_Dialogue_Database/sq_midge.md#node-ankle) | `chick` 2번 성공 | 당신이 천을 감아 주는 동안 아이는 숨도 쉬지 않습니다. 다 감자 발목을 이리저리 돌려 봅니다. 「…안 아프다. 너 고블린이야?」 그러더니 장화에서 새끼를 꺼내 제 모자에 옮겨 담습니다. 「가져. 나는 이제 올라갈 수 있어.」 | 끝 |
| [ankle_no](../04_Dialogue_Database/sq_midge.md#node-ankle_no) | `chick` 2번 실패 | 당신이 건드리자마자 아이가 비명을 지르고, 장화도 비명을 지릅니다. 「[angry]아파! 만지지 마![/angry]」 | `leave`, `nest` |
| [hat](../04_Dialogue_Database/sq_midge.md#node-hat) | `owner` 3번 성공 | 아이가 모자에 손을 넣어 봅니다. 볼에도 대 봅니다. 「…[b]진짜[/b] 따뜻하다.」 이사는 금방 끝납니다. 새끼는 모자 속에서 두어 번 돌더니 잠들어 버립니다. 「장화는 가져. 모자가 더 좋은 집이야.」 | 끝 |
| [hat_no](../04_Dialogue_Database/sq_midge.md#node-hat_no) | `owner` 3번 실패 | 아이가 냄새를 맡아 보더니 코를 싸쥡니다. 「[grin]네 머리 냄새 나. 얘 죽어.[/grin]」 | `coin`, `leave`, `nest` |
| [coin](../04_Dialogue_Database/sq_midge.md#node-coin) | `again` 4번; `owner` 2번; `hat_no` 1번 | 아이가 금화를 하나씩 깨물어 봅니다. 「[grin]안 달다.[/grin] 근데 반짝여.」 새끼는 풀로 엮은 둥지로 옮겨지고, 장화는 당신 것이 됩니다. 금화 하나는 새끼 옆에 놓입니다. 「까치는 이거 좋아해.」 | 끝 |
| [food](../04_Dialogue_Database/sq_midge.md#node-food) | `again` 3번 | 아이가 고기를 절반으로 찢습니다. 절반은 제 입에, 절반은 잘게 뜯어 장화 속에. 「…얘가 다 먹었다. [b]배부르면 집이 좁대.[/b]」 새끼는 아이의 모자로 이사하고, 장화는 당신 것이 됩니다. | 끝 |
| [scare](../04_Dialogue_Database/sq_midge.md#node-scare) | `greet` 3번 성공 | 아이가 장화를 떨어뜨리고 뒷걸음칩니다. 떨어진 장화에서 짹 소리가 한 번 나고 멎습니다. 아이가 새끼를 낚아채 품에 넣고 달아납니다. 다리를 절면서도 빠르군요. 장화만 남았습니다. | 끝 |
| [laugh](../04_Dialogue_Database/sq_midge.md#node-laugh) | `greet` 3번 실패 | 아이가 눈을 동그랗게 떴다가 깔깔 웃습니다. 「[grin]못한다! 이렇게 하는 거야. 크르르르![/grin]」 장화도 따라서 짹짹거립니다. 당신은 으르렁거리는 법을 배우고 있습니다. | `chick`, `leave` |
| [done](../04_Dialogue_Database/sq_midge.md#node-done) | 시작 | 「[grin]크르르르![/grin]」 아이가 반갑게 으르렁거립니다. 머리 위로 까치 한 마리가 빙글빙글 돕니다. | 끝 |
| [leave](../04_Dialogue_Database/sq_midge.md#node-leave) | `greet` 4번; `again` 5번; `owner` 4번; `ankle_no` 2번; `hat_no` 3번; `laugh` 2번 | 등 뒤에서 아이가 장화에 대고 속삭입니다. 「[whisper]갔어. 이제 울어도 돼.[/whisper]」 | 끝 |

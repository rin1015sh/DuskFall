# 올루네 (olune)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | (스폰 없음 — 대화에만 나옴) |
| 영어 이름 | Olune |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 대화 화자 |
| 소속(세력) | — |
| 맵 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 처음 태도 | — |
| 전투 능력 | — |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 배치된 생물이 아니라 죽지 않는다. |
| 관련 퀘스트 | [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md)(퀘스트 단계 mantle, 퀘스트 단계 released, 퀘스트 단계 voice); [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 cost, 퀘스트 단계 goal) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 15년 전, 에셀모어의 마법사 왕 베스페론은 **"아무것도 끝나지 않는 세상"**을 만들려고 해를 지평선에 묶었다. 해넘이와 끝맺음의 여신 올루네는 하루를 닫지 못해 죽어 가고, `docs/story/00_overview.md:13`
- · **저녁 종** · 올루네의 사제가 하루를 닫을 때 치는 종. 끝맺음의 소리 · 브루나의 허리 종, 15년 전 모든 종이 한꺼번에 울리고 멈춘 일, 3막 시한 "일곱 번의 종" · `docs/story/00_overview.md:34`
- 올루네(Olune), 모든 하루를 닫는 어머니** — 해넘이·쉼·끝맺음. 죽은 이를 눕히고, 하루를 끝내 다음 날을 가능하게 한다. `docs/story/00_overview.md:43`
- · 160년 → · 해마다 **큰 해넘이제** — 올루네 사제들이 그해 죽은 이를 노래로 보내고, 왕이 그 이름을 전부 읽는다. 베스페론은 140번 읽었다. 왕비 리세아, 세 자녀, 손자, 친구, 스승의 이름을 차례로 · `docs/story/00_overview.md:52`
- 그가 원하는 것:** 끝이 없는 세상. 죽음·이별·상실이 없는 세상. 그는 끝맺음의 여신 올루네의 자리를 빼앗아 **"끝나지 않는 저녁"의 신**이 되려 한다. `docs/story/00_overview.md:66`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [olune_last/embraced](../04_Dialogue_Database/olune_last.md#node-embraced) | 파티 이탈: 브루나 오스케 |

## 상황별 대사 전문

### 대화 olune_last

전체 분기: [olune_last](../04_Dialogue_Database/olune_last.md) · 기획 메모: [C-브루나-2]·[2-14] 올루네 사원 지성소. 죽지 못하는 여신(진실 9의 반쪽 — 목소리의 정체). B2-3: 보내 드림·빛을 받음·목소리 수락 / 브루나 없으면 주인공이.

- 언제: 구역 진입: 올루네 사원 구역 「sanctum_heart」(`sanctum_heart`) · 조건이 맞는 동안 되풀이 · 우선순위 9 — 꺼짐(`bruna_goddess_released`) 그리고 꺼짐(`bruna_mantle_taken`) 그리고 꺼짐(`bruna_voice_embraced`) 그리고 꺼짐(`olune_released`) 그리고 꺼짐(`olune_given_to_king`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/olune_last.md#node-greet) | 시작 | 지성소 안에는 늙은 여인이 해 질 녘 빛 속에 누워 있습니다. 한 손은 문고리를 쥔 모양으로 허공에 들려 있습니다. 「[smile]왔구나. 늦었구나. 다들 늦지. 괜찮다.[/smile]」 | `bruna`, `voice`, `why` |
| [bruna](../04_Dialogue_Database/olune_last.md#node-bruna) | `greet` 1번 | 여신이 브루나에게 손을 내밀려 하지만, 문고리를 쥔 손가락이 펴지지 않습니다. 「[sad]브루나. 종 닦던 아이. 네 노래 들었다. 무덤가 것까지. 다 들었다. [slow]대답을 못 했구나. 미안하다.[/slow][/sad]」 브루나는 아무 말도 못 하고 소매로 코를 훔칩니다. | `voice`, `why` |
| [why](../04_Dialogue_Database/olune_last.md#node-why) | `greet` 2번; `bruna` 1번 | 「[tired]나는 하루를 닫는 손이다. 해가 안 진다. 닫을 하루가 없다. 열다섯 해, 문고리만 잡고 있었다. 이제 손이 안 펴진다. 끝맺는 신이 못 끝나면, 그냥 이렇게 된다.[/tired]」 | `tl_seed`, `voice` |
| [voice](../04_Dialogue_Database/olune_last.md#node-voice) | `greet` 3번; `bruna` 2번; `why` 1번; `cost` 1번; `tl_seed` 1번 | 「늙은 왕이다. 내 자리에 앉고 싶어 한다. 나쁜 아이는 아니다. 장례를 너무 많이 봤지. 문을 영영 열어 둘 셈이다. 아무도 못 나가게.」<br>— [동행: bruna]일 때: 「늙은 왕이다. 내 자리에 앉고 싶어 한다. 나쁜 아이는 아니다. 장례를 너무 많이 봤지.」 그러면서 여신은 브루나를 바라봅니다. 「너처럼. 그 아이는 문을 영영 열어 둘 셈이다. 아무도 못 나가게.」 | `cost`, `embraced`, `mantle`, `o_given`, `o_released`, `released` |
| [cost](../04_Dialogue_Database/olune_last.md#node-cost) | `voice` 4번 | 「열다섯 해 치 끝이 한꺼번에 온다. 끝은 하루에 하나씩 오는 거다. 한꺼번에 오면 못 버틴다. 절반쯤은.」 여신은 허공에 들린 제 손을 올려다봅니다. 「[tired]나라면 천천히 닫는다. 이 손으로는 못 한다. 누가 내 손을 이으면 모를까.[/tired]」 | `voice` |
| [released](../04_Dialogue_Database/olune_last.md#node-released) | `voice` 1번 | 브루나가 허리의 종을 풀어 [gold]한 번 칩니다.[/gold] 15년 만에 울리는 종입니다. 그러자 여신의 손가락이 펴지고, 여신은 숨을 길게 내쉬더니 빛이 됩니다. 브루나는 비어 버린 자리에 대고 노래를 끝까지 부릅니다. 브루나: 「[sad]…끝까지 안 틀렸다. 들었어? [tremble]안 틀렸다고.[/tremble][/sad]」 | 끝 |
| [mantle](../04_Dialogue_Database/olune_last.md#node-mantle) | `voice` 2번 | 「[sad]미안하다, 브루나. 너는 양조장이 하고 싶었지.[/sad]」 여신의 손가락이 펴지고, 쥐고 있던 빛이 브루나의 손등으로 흘러듭니다. 거기 있던 반원이 [gold]금빛[/gold]으로 바뀝니다. 브루나: 「[sad]난 양조장 하고 싶었는데. 이런 염— …[tremble]하고 싶었는데.[/tremble][/sad]」 | 끝 |
| [embraced](../04_Dialogue_Database/olune_last.md#node-embraced) | `voice` 3번 | 브루나가 여신의 손을 놓습니다. 그러자 사원 어딘가에서 [wave]다정한 목소리[/wave]가 크게 대답하고, 브루나의 손등이 호박빛으로 타오릅니다. 브루나: 「[sad]미안해요, 어머니. 저는… 대답해 주는 쪽이 좋아요. [whisper]무덤가는 너무 조용했어요.[/whisper][/sad]」 브루나는 그대로 돌아서 나갑니다. 당신 쪽도, 여신 쪽도 돌아보지 않습니다. | 끝 |
| [o_released](../04_Dialogue_Database/olune_last.md#node-o_released) | `voice` 5번 | 당신은 허공에 들린 손을 잡아 천천히 내려 줍니다. 굳어 있던 손가락이 하나씩 펴집니다. 「[smile][slow]문 닫아라, 얘야.[/slow] 바람 든다.[/smile]」 여신은 숨을 내쉬고 빛이 됩니다. 건드린 사람도 없는데, [gold]사원의 종 하나가 울립니다.[/gold] | 끝 |
| [o_given](../04_Dialogue_Database/olune_last.md#node-o_given) | `voice` 6번 | 여신의 눈이 당신에게 잠시 머뭅니다. 「[tired]…[slow]그래. 누군가는 앉아야겠지.[/slow][/tired]」 문고리를 쥐고 있던 손이 툭 떨어집니다. 여신의 빛은 동쪽으로, 칼레단 쪽으로 흘러갑니다. 닫을 사람이 없어진 문은 그대로 열려 있습니다. | 끝 |
| [tl_seed](../04_Dialogue_Database/olune_last.md#node-tl_seed) | `why` 2번 | 여신이 당신의 손을, 손톱 밑에 낀 흙을 봅니다. 「[smile]그래. 너는 아는구나. 닫는 손이 있어야 여는 손도 있다. 왕에게 말해 주렴. 나한테 들었다고는 하지 말고.[/smile]」 | `voice` |

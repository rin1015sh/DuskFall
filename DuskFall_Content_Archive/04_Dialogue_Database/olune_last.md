# olune_last — 올루네

| 항목 | 내용 |
|---|---|
| 화자 | 올루네 / Olune |
| 인물 | [올루네](../03_NPC_Database/olune.md) |
| 상태 | **구현 완료** |
| 맵 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 15(조건 5, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 10/11 방문 |
| 원본 | `data/dialogues/olune_last.json` |
| 기획 메모(원본 note_ko) | [C-브루나-2]·[2-14] 올루네 사원 지성소. 죽지 못하는 여신(진실 9의 반쪽 — 목소리의 정체). B2-3: 보내 드림·빛을 받음·목소리 수락 / 브루나 없으면 주인공이. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 구역 「sanctum_heart」(`sanctum_heart`) · 조건이 맞는 동안 되풀이 · 우선순위 9 | 꺼짐(`bruna_goddess_released`) 그리고 꺼짐(`bruna_mantle_taken`) 그리고 꺼짐(`bruna_voice_embraced`) 그리고 꺼짐(`olune_released`) 그리고 꺼짐(`olune_given_to_king`) | `data/dialogues/olune_last.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/olune_last.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>지성소 안에는 늙은 여인이 해 질 녘 빛…"]
  n1["bruna<br/>여신이 브루나에게 손을 내밀려 하지만, …"]
  n2["why<br/>「나는 하루를 닫는 손이다. 해가 안 진…"]
  n3["voice<br/>「늙은 왕이다. 내 자리에 앉고 싶어 한…<br/>⚑knows_vesperon_goal"]
  n4["cost<br/>「열다섯 해 치 끝이 한꺼번에 온다. 끝…<br/>⚑knows_sunset_cost"]
  n5(["released<br/>브루나가 허리의 종을 풀어 한 번 칩니다…<br/>⚑bruna_goddess_released"])
  class n5 fin
  n6(["mantle<br/>「미안하다, 브루나. 너는 양조장이 하고…<br/>⚑bruna_mantle_taken"])
  class n6 fin
  n7(["embraced<br/>브루나가 여신의 손을 놓습니다. 그러자 …<br/>⚑bruna_voice_embraced<br/>－동료"])
  class n7 fin
  n8(["o_released<br/>당신은 허공에 들린 손을 잡아 천천히 내…<br/>⚑olune_released"])
  class n8 fin
  n9(["o_given<br/>여신의 눈이 당신에게 잠시 머뭅니다. 「…<br/>⚑olune_given_to_king"])
  class n9 fin
  n10["tl_seed<br/>여신이 당신의 손을, 손톱 밑에 낀 흙을…<br/>⚑tl_seed_said<br/>⚑olune_seed_told"]
  n0 -->|"🔒1.  브루나  (한 걸음 나가 무릎을…"| n1
  n0 -->|"2. 왜 아직 못 떠나셨어요?"| n2
  n0 -->|"3. 사제들한테 대답한 목소리, 당신은…"| n3
  n1 -->|"1. 손은 왜 그래요? 그래서 못 떠나…"| n2
  n1 -->|"2. 그럼 브루나한테 대답한 목소리는 …"| n3
  n2 -->|"1. 사제들한테 대답한 그 목소리는요?"| n3
  n2 -->|"🔒2. 씨앗도 저물어야 싹이 나요. 문을…"| n10
  n3 -->|"🔒1. 편히 보내 드려요, 브루나. 당신…"| n5
  n3 -->|"🔒2. 마지막 빛을 받아요, 브루나. 누…"| n6
  n3 -->|"🔒3. 그 목소리는 대답이라도 해 줬잖아…"| n7
  n3 -->|"4. 이대로 해가 지면 어떻게 돼요?"| n4
  n3 -->|"5. 내가 손을 잡을게요. 이제 쉬세요…"| n8
  n3 -->|"6. 그 자리, 왕에게 넘겨요. 당신은…"| n9
  n4 -->|"1. 절반이나요."| n3
  n10 -->|"1. 전할게요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/olune_last.json:11` · 화자 올루네

> 지성소 안에는 늙은 여인이 해 질 녘 빛 속에 누워 있습니다. 한 손은 문고리를 쥔 모양으로 허공에 들려 있습니다. 「[smile]왔구나. 늦었구나. 다들 늦지. 괜찮다.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [브루나] (한 걸음 나가 무릎을 꿇는다) | [동행: bruna] | → [bruna](#node-bruna) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat) · 엔진 실행 | `12` |
| 2 | 왜 아직 못 떠나셨어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(solo, talk) · 엔진 실행 | `13` |
| 3 | 사제들한테 대답한 목소리, 당신은 아니죠. 누구예요? | — | → [voice](#node-voice) | 구현 완료 — 줄거리 시뮬레이션(alt, leave, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node bruna

`data/dialogues/olune_last.json:16` · 화자 올루네

> 여신이 브루나에게 손을 내밀려 하지만, 문고리를 쥔 손가락이 펴지지 않습니다. 「[sad]브루나. 종 닦던 아이. 네 노래 들었다. 무덤가 것까지. 다 들었다. [slow]대답을 못 했구나. 미안하다.[/slow][/sad]」 브루나는 아무 말도 못 하고 소매로 코를 훔칩니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손은 왜 그래요? 그래서 못 떠나신 거예요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat) · 엔진 실행 | `17` |
| 2 | 그럼 브루나한테 대답한 목소리는 누구예요? | — | → [voice](#node-voice) | 구현 완료 — 엔진 실행 | `18` |

### node why

`data/dialogues/olune_last.json:20` · 화자 올루네

> 「[tired]나는 하루를 닫는 손이다. 해가 안 진다. 닫을 하루가 없다. 열다섯 해, 문고리만 잡고 있었다. 이제 손이 안 펴진다. 끝맺는 신이 못 끝나면, 그냥 이렇게 된다.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사제들한테 대답한 그 목소리는요? | — | → [voice](#node-voice) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat, solo, talk) · 엔진 실행 | `21` |
| 2 | 씨앗도 저물어야 싹이 나요. 문을 닫는 건 끝내는 게 아니에요. | ([직업: druid] 또는 [직업: ranger] 또는 [직업: monk]) 그리고 꺼짐(`tl_seed_said`) | → [tl_seed](#node-tl_seed) | 구현 완료 — 엔진 실행 | `22` |

### node voice

`data/dialogues/olune_last.json:24` · 화자 올루네

> 「늙은 왕이다. 내 자리에 앉고 싶어 한다. 나쁜 아이는 아니다. 장례를 너무 많이 봤지. 문을 영영 열어 둘 셈이다. 아무도 못 나가게.」

조건부 대사 — [동행: bruna]일 때 위 글 대신:

> 「늙은 왕이다. 내 자리에 앉고 싶어 한다. 나쁜 아이는 아니다. 장례를 너무 많이 봤지.」 그러면서 여신은 브루나를 바라봅니다. 「너처럼. 그 아이는 문을 영영 열어 둘 셈이다. 아무도 못 나가게.」

도착 효과: 깃발 켬: [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 편히 보내 드려요, 브루나. 당신 일이잖아요. | [동행: bruna] | → [released](#node-released) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat) · 엔진 실행 | `25` |
| 2 | 마지막 빛을 받아요, 브루나. 누군가는 이어야 해요. | [동행: bruna] | → [mantle](#node-mantle) | 구현 완료 — 줄거리 시뮬레이션(alt, x_rite) · 엔진 실행 | `26` |
| 3 | 그 목소리는 대답이라도 해 줬잖아요. 받아들여요, 브루나. | [동행: bruna] 그리고 `bruna_voice_answered` | → [embraced](#node-embraced) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `27` |
| 4 | 이대로 해가 지면 어떻게 돼요? | — | → [cost](#node-cost) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat, solo, talk) · 엔진 실행 | `28` |
| 5 | 내가 손을 잡을게요. 이제 쉬세요. | — | → [o_released](#node-o_released) | 구현 완료 — 줄거리 시뮬레이션(leave, solo, talk) · 엔진 실행 | `29` |
| 6 | 그 자리, 왕에게 넘겨요. 당신은 이제 못 닫잖아요. | — | → [o_given](#node-o_given) | 구현 완료 — 줄거리 시뮬레이션(x_erase) · 엔진 실행 | `30` |

### node cost

`data/dialogues/olune_last.json:32` · 화자 올루네

> 「열다섯 해 치 끝이 한꺼번에 온다. 끝은 하루에 하나씩 오는 거다. 한꺼번에 오면 못 버틴다. 절반쯤은.」 여신은 허공에 들린 제 손을 올려다봅니다. 「[tired]나라면 천천히 닫는다. 이 손으로는 못 한다. 누가 내 손을 이으면 모를까.[/tired]」

도착 효과: 깃발 켬: [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 절반이나요. | — | → [voice](#node-voice) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat, solo, talk) · 엔진 실행 | `33` |

### node released

`data/dialogues/olune_last.json:35` · 화자 올루네 · **대화 끝**

> 브루나가 허리의 종을 풀어 [gold]한 번 칩니다.[/gold] 15년 만에 울리는 종입니다. 그러자 여신의 손가락이 펴지고, 여신은 숨을 길게 내쉬더니 빛이 됩니다. 브루나는 비어 버린 자리에 대고 노래를 끝까지 부릅니다. 브루나: 「[sad]…끝까지 안 틀렸다. 들었어? [tremble]안 틀렸다고.[/tremble][/sad]」

도착 효과: 깃발 켬: [`bruna_goddess_released`](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released) / 경험치 +300(맵별 배율 적용)

### node mantle

`data/dialogues/olune_last.json:36` · 화자 올루네 · **대화 끝**

> 「[sad]미안하다, 브루나. 너는 양조장이 하고 싶었지.[/sad]」 여신의 손가락이 펴지고, 쥐고 있던 빛이 브루나의 손등으로 흘러듭니다. 거기 있던 반원이 [gold]금빛[/gold]으로 바뀝니다. 브루나: 「[sad]난 양조장 하고 싶었는데. 이런 염— …[tremble]하고 싶었는데.[/tremble][/sad]」

도착 효과: 깃발 켬: [`bruna_mantle_taken`](../10_World_State_and_Flags/flags_abc.md#bruna_mantle_taken) / 경험치 +300(맵별 배율 적용)

### node embraced

`data/dialogues/olune_last.json:37` · 화자 올루네 · **대화 끝**

> 브루나가 여신의 손을 놓습니다. 그러자 사원 어딘가에서 [wave]다정한 목소리[/wave]가 크게 대답하고, 브루나의 손등이 호박빛으로 타오릅니다. 브루나: 「[sad]미안해요, 어머니. 저는… 대답해 주는 쪽이 좋아요. [whisper]무덤가는 너무 조용했어요.[/whisper][/sad]」 브루나는 그대로 돌아서 나갑니다. 당신 쪽도, 여신 쪽도 돌아보지 않습니다.

도착 효과: 깃발 켬: [`bruna_voice_embraced`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced) / 파티 이탈: 브루나 오스케

### node o_released

`data/dialogues/olune_last.json:38` · 화자 올루네 · **대화 끝**

> 당신은 허공에 들린 손을 잡아 천천히 내려 줍니다. 굳어 있던 손가락이 하나씩 펴집니다. 「[smile][slow]문 닫아라, 얘야.[/slow] 바람 든다.[/smile]」 여신은 숨을 내쉬고 빛이 됩니다. 건드린 사람도 없는데, [gold]사원의 종 하나가 울립니다.[/gold]

도착 효과: 깃발 켬: [`olune_released`](../10_World_State_and_Flags/flags_opqr.md#olune_released) / 경험치 +200(맵별 배율 적용)

### node o_given

`data/dialogues/olune_last.json:39` · 화자 올루네 · **대화 끝**

> 여신의 눈이 당신에게 잠시 머뭅니다. 「[tired]…[slow]그래. 누군가는 앉아야겠지.[/slow][/tired]」 문고리를 쥐고 있던 손이 툭 떨어집니다. 여신의 빛은 동쪽으로, 칼레단 쪽으로 흘러갑니다. 닫을 사람이 없어진 문은 그대로 열려 있습니다.

도착 효과: 깃발 켬: [`olune_given_to_king`](../10_World_State_and_Flags/flags_opqr.md#olune_given_to_king)

### node tl_seed

`data/dialogues/olune_last.json:40` · 화자 올루네

> 여신이 당신의 손을, 손톱 밑에 낀 흙을 봅니다. 「[smile]그래. 너는 아는구나. 닫는 손이 있어야 여는 손도 있다. 왕에게 말해 주렴. 나한테 들었다고는 하지 말고.[/smile]」

도착 효과: 깃발 켬: [`tl_seed_said`](../10_World_State_and_Flags/flags_stuv.md#tl_seed_said) / 깃발 켬: [`olune_seed_told`](../10_World_State_and_Flags/flags_opqr.md#olune_seed_told)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 전할게요. | — | → [voice](#node-voice) | 구현 완료 — 엔진 실행 | `41` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [released](#node-released) | greet「사제들한테 대답한 목소리, 당신은 아니죠. 누구…」 → voice「편히 보내 드려요, 브루나. 당신 일이잖아요.」 | 깃발 켬: [`bruna_goddess_released`](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released)<br>경험치 +300(맵별 배율 적용) |
| [mantle](#node-mantle) | greet「사제들한테 대답한 목소리, 당신은 아니죠. 누구…」 → voice「마지막 빛을 받아요, 브루나. 누군가는 이어야 …」 | 깃발 켬: [`bruna_mantle_taken`](../10_World_State_and_Flags/flags_abc.md#bruna_mantle_taken)<br>경험치 +300(맵별 배율 적용) |
| [embraced](#node-embraced) | greet「사제들한테 대답한 목소리, 당신은 아니죠. 누구…」 → voice「그 목소리는 대답이라도 해 줬잖아요. 받아들여요…」 | 깃발 켬: [`bruna_voice_embraced`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced)<br>파티 이탈: 브루나 오스케 |
| [o_released](#node-o_released) | greet「사제들한테 대답한 목소리, 당신은 아니죠. 누구…」 → voice「내가 손을 잡을게요. 이제 쉬세요.」 | 깃발 켬: [`olune_released`](../10_World_State_and_Flags/flags_opqr.md#olune_released)<br>경험치 +200(맵별 배율 적용) |
| [o_given](#node-o_given) | greet「사제들한테 대답한 목소리, 당신은 아니죠. 누구…」 → voice「그 자리, 왕에게 넘겨요. 당신은 이제 못 닫잖…」 | 깃발 켬: [`olune_given_to_king`](../10_World_State_and_Flags/flags_opqr.md#olune_given_to_king) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal) | 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)<br>대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(bruna)<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 goal |
| [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 cost |
| [`bruna_goddess_released`](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released) | 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 캠프 대화 조건<br>대화 [camp_bruna_act2/greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_rest)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mood1` — 빛과 색이 바뀜<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남<br>컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건(꺼져 있어야 함)<br>컷신 `olune_rest`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 released<br>종 `bell_5` — 종이 울리는 조건<br>종 `bell_5` — 종소식 조건<br>사건 장부 `d_bruna_goddess_released` — 사건 장부<br>동료끼리의 말 `banter_god_invoice` — 동료끼리의 말 |
| [`bruna_mantle_taken`](../10_World_State_and_Flags/flags_abc.md#bruna_mantle_taken) | 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 캠프 대화 조건<br>대화 [camp_bruna_act2/greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 6 — 선택지 조건<br>대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_mantle)<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 7 — 선택지 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남<br>컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 mantle<br>에필로그 `bruna/bruna_1` — 에필로그 장면<br>에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함)<br>종 `bell_5` — 종이 울리는 조건<br>종 `bell_5` — 종소식 조건 |
| [`bruna_voice_embraced`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced) | 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 캠프 대화 조건<br>대화 [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) — 구역 진입 대화 조건<br>대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_given)<br>[해시계탑](../02_World_and_Maps/gnomon.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`high_priest_bruna`) — 인물·적 등장 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_0.md)(`chapel_brother_0`) — 인물·적 등장 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md)(`chapel_brother_1`) — 인물·적 등장 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md)(`chapel_brother_2`) — 인물·적 등장 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남<br>컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 voice<br>에필로그 `bruna/bruna_2` — 에필로그 장면<br>에필로그 `bruna/bruna_3` — 에필로그 장면<br>종 `bell_5` — 종이 울리는 조건<br>종 `bell_5` — 종소식 조건 |
| [`olune_released`](../10_World_State_and_Flags/flags_opqr.md#olune_released) | 대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_rest)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mood1` — 빛과 색이 바뀜<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남<br>컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건(꺼져 있어야 함)<br>컷신 `olune_rest`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건<br>종 `bell_5` — 종이 울리는 조건<br>종 `bell_5` — 종소식 조건<br>사건 장부 `d_olune_released` — 사건 장부 |
| [`olune_given_to_king`](../10_World_State_and_Flags/flags_opqr.md#olune_given_to_king) | 대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_given)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남<br>컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건(꺼져 있어야 함)<br>종 `bell_5` — 종이 울리는 조건<br>종 `bell_5` — 종소식 조건<br>사건 장부 `d_olune_given_to_king` — 사건 장부 |
| [`tl_seed_said`](../10_World_State_and_Flags/flags_stuv.md#tl_seed_said) | 이 대화 안에서만 쓰임 |
| [`olune_seed_told`](../10_World_State_and_Flags/flags_opqr.md#olune_seed_told) | ⚠ 쓰는 곳 없음 |

# recruit_bruna — 브루나 오스케

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 오스케 / Bruna Oske |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 22 · 선택지 45(조건 17, 판정 3) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 45/45 실행, 줄거리 시뮬레이션이 노드 14/22 방문 |
| 원본 | `data/dialogues/recruit_bruna.json` |
| 기획 메모(원본 note_ko) | [1-10] 잿개울 길가 사당(옛 브리엔 자리)의 장례 사제 브루나. 낙인 = '저녁 손자국'(진실 2), 저녁의 집 소문. 노래나 싸움으로 무덤을 재워도 바로 합류하지 않는다 — '무덤을 두고는 못 가요'(bruna_asked). 여섯 사람의 이름(bruna_names_found — 다리 통행세 판)이나 무덤을 봐 줄 사람(goblins_resettled)이 있어야 떠난다. 마음이 상했으면 바르탄 캠프로(recruit_bruna_camp). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)에게 말 걸기(칸 64,112) | 꺼짐(`bruna_at_march`) | `data/maps/ashbrook_vale.json:102` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `bruna_asked` | [waiting](#node-waiting) | `data/dialogues/recruit_bruna.json:8` |
| 2 | (`bruna_graves_laid` 또는 `bruna_song_sung`) | [laid](#node-laid) | `data/dialogues/recruit_bruna.json:8` |
| 3 | `bruna_fight_together` | [still_up](#node-still_up) | `data/dialogues/recruit_bruna.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_bruna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" bruna_asked "| n16
  S -->|"( bruna_graves_laid  또는  bruna_song_sung…"| n11
  S -->|" bruna_fight_together "| n10
  n0["greet<br/>「거기, 거기 멈춰요, 무덤 밟지 말고.…<br/>⚑bruna_met"]
  n1["mark<br/>브루나가 흙 묻은 손으로 당신의 손을 잡…<br/>⚑knows_dusk_handprint"]
  n2["who<br/>「경계 앞 바르탄 영지에 저녁의 집 사람…<br/>⚑heard_house_rumor"]
  n3["hermark<br/>「…있어요. 어젯밤에요. 웃기죠, 남의 …"]
  n4["graves<br/>「피난민들이에요. 경계 쪽에서 걸어오다 …"]
  n5["help<br/>「오늘 밤에 또 일어날 거예요. 여섯, …"]
  n6(["fight_prep<br/>「고마워요, 진짜로. 무덤 사이에 서지 …<br/>⚑bruna_fight_together<br/>⚔ 전투"])
  class n6 fight
  n7["song_offer<br/>같이 부르자는 말에 브루나의 눈이 커집니…"]
  n8["song_success<br/>두 사람의 노래가 무덤 위로 낮게 깔립니…<br/>⚑bruna_song_sung"]
  n9(["song_fail<br/>노래가 엇나가고, 흙 아래에서 손 하나가…<br/>⚑bruna_fight_together<br/>⚔ 전투"])
  class n9 fight
  n10(["still_up<br/>「아직이에요! 저기 아직 서 있잖아요. …"])
  class n10 fin
  n11["laid<br/>브루나가 삽자루에 기대서 무덤을 하나씩 …"]
  n12["sleep<br/>브루나에게서 웃음이 새어 나옵니다. 「잠…"]
  n13["early<br/>「어디를요? 여기 여섯 분을 두고요?」 …"]
  n14["ask<br/>브루나가 삽을 내려놓으려다가 도로 집어 …<br/>⚑bruna_asked"]
  n15["terms<br/>「…진짜로요?」 브루나가 무덤 여섯을 한…"]
  n16["waiting<br/>브루나가 무덤 하나하나의 흙을 삽등으로 …"]
  n17["names<br/>당신이 여섯 이름을 불러 줍니다. 메르타…<br/>⚑bruna_names_given"]
  n18(["names_cold<br/>브루나는 이름 여섯을 다 받아 적고, 한…<br/>⚑bruna_names_given"])
  class n18 fin
  n19["keeper<br/>「고블린이요? 무덤을?」 브루나가 웃으려…<br/>⚑bruna_graves_minded"]
  n20(["join<br/>브루나가 무덤을 한 번, 길을 한 번 봅…<br/>⚑bruna_recruited<br/>＋동료"])
  class n20 fin
  n21(["leave<br/>「조심해요. 해 진 뒤엔… 아, 해가 안…"])
  class n21 fin
  n0 -->|"1. 치유사를 찾고 있어요. 이 손등의…"| n1
  n0 -->|"2. 무덤이 많네요. 이걸 다 혼자 묻…"| n4
  n0 -->|"🔒3. 올루네의 사제시죠? 그 노래, 저…"| n7
  n0 -->|"🔒4. 다 눕혔어요. 이제 삽 내려놔도 …"| n14
  n0 -->|"🔒5. 손이 모자라 보이는데, 도울 일 …"| n5
  n0 -->|"🔒6. 좀 자야겠어요. 무덤 주인들보다 …"| n12
  n0 -->|"🔒7. 같이 갈래요? 혼자 할 일이 아닌…"| n13
  n0 -->|"8. 산 사람은 이만 비켜 드릴게요."| n21
  n1 -->|"🔒1. 방금 소매 내렸죠. 거기도 있는 …"| n3
  n1 -->|"2. 그럼 누가 고칠 수 있어요?"| n2
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"🔒2. 거긴 나중에요. 당신은 오늘 밤이…"| n5
  n3 -->|"1. 사제도 못 고치면, 누구한테 가야…"| n2
  n4 -->|"🔒1. 안 누워 있다니, 오늘 밤도 일어…"| n5
  n4 -->|"2. (다른 걸 묻는다)"| n0
  n5 -->|"1. 같이 막을게요."| n6
  n5 -->|"2. 성공: 장례 노래를 다시 불러 주면 누워…  종교 지능 DC 13 "| n7
  n5 -.->|"2. 실패: 장례 노래를 다시 불러 주면 누워…"| n9
  n5 -->|"3. 무덤 일은 무덤지기가 알아서 해요…"| n21
  n7 -->|"1. 성공: (노래를 따라 부른다)  종교 지능 DC 13 "| n8
  n7 -.->|"1. 실패: (노래를 따라 부른다)"| n9
  n7 -->|"2. 성공: 가사는 몰라도 음은 맞출게요.  공연 매력 DC 15 "| n8
  n7 -.->|"2. 실패: 가사는 몰라도 음은 맞출게요."| n9
  n8 -->|"1. 노래가 두 사람 몫이라면서요. 같…"| n14
  n8 -->|"2. 잘 자요, 다들. 우린 갈게요."| n21
  n11 -->|"1. 여섯 맞아요. 이제 삽 내려놔도 …"| n14
  n11 -->|"🔒2. 치유사를 찾고 있었어요. 이 손등…"| n1
  n11 -->|"3. 다시 세 보세요. 우린 갈게요."| n21
  n12 -->|"1. (다른 걸 묻는다)"| n0
  n13 -->|"1. 그럼 오늘 밤은 같이 눕혀요."| n5
  n13 -->|"2. (다른 걸 묻는다)"| n0
  n14 -->|"1. 이름을 알아 오면요?"| n15
  n14 -->|"2. 무덤을 봐 줄 사람이 있으면 되는…"| n15
  n14 -->|"🔒3. 이름은 벌써 봤어요. 여섯 다."| n17
  n14 -->|"4. 그럼 여기 계세요."| n21
  n15 -->|"🔒1. 이름은 벌써 봤어요. 여섯 다."| n17
  n15 -->|"🔒2. 아랫마을 농가에 그런 할머니가 있…"| n19
  n15 -->|"3. 찾아볼게요."| n21
  n16 -->|"🔒1. 이제 갈 수 있겠어요?"| n20
  n16 -->|"🔒2. 이름을 찾았어요. 다리 통행세 판…"| n17
  n16 -->|"🔒3. 이름을 찾았어요. 다리 통행세 판…"| n18
  n16 -->|"🔒4. 농가에 고블린 할머니가 들어왔어요…"| n19
  n16 -->|"🔒5. 치유사를 찾고 있었어요. 이 손등…"| n1
  n16 -->|"6. 아직이에요. 더 찾아볼게요."| n21
  n17 -->|"1. 이제 끝난 장례예요?"| n20
  n17 -->|"2. 좋은 이름으로 지어 줘요. 우린 …"| n21
  n19 -->|"1. 그럼 삽은 할머니한테 맡기고 가요…"| n20
  n19 -->|"2. 잘 부탁한다고 전할게요."| n21
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_bruna.json:10` · 화자 브루나 오스케

> 「[surprise]거기, 거기 멈춰요, 무덤 밟지 말고. …산 사람이네. 아이고, 다행이다. 오늘 밤엔 산 사람까지 묻을 힘은 없거든요.[/surprise]」

자동 판정(숨은 굴림) 종교 DC 12 성공 → 태그 [`knows_olune`](../10_World_State_and_Flags/flags_klmn.md#knows_olune), 덧붙는 글:

> 당신은 사제복의 재 무늬를 알아봅니다. 해넘이의 여신 올루네를 섬기는 장례 사제입니다.

자동 판정(숨은 굴림) 통찰 DC 10 성공 → 태그 [`bruna_exhausted`](../10_World_State_and_Flags/flags_abc.md#bruna_exhausted), 덧붙는 글:

> 브루나의 눈 밑이 삽으로 파낸 것처럼 꺼져 있습니다. 말하는 사이에도 두 번이나 선 채로 고개가 떨어집니다. 분명 며칠은 제대로 못 잤을 겁니다.

도착 효과: 깃발 켬: [`bruna_met`](../10_World_State_and_Flags/flags_abc.md#bruna_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 치유사를 찾고 있어요. 이 손등의 낙인 때문에. | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 무덤이 많네요. 이걸 다 혼자 묻었어요? | — | → [graves](#node-graves) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 올루네의 사제시죠? 그 노래, 저도 같이 부를게요. | `knows_olune` 그리고 꺼짐(`bruna_fight_together`) | → [song_offer](#node-song_offer) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 다 눕혔어요. 이제 삽 내려놔도 돼요. | `bruna_graves_laid` | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 손이 모자라 보이는데, 도울 일 있어요? | 꺼짐(`bruna_fight_together`) | → [help](#node-help) | 구현 완료 — 줄거리 시뮬레이션(min_fight, side_fight) · 엔진 실행 | `15` |
| 6 | 좀 자야겠어요. 무덤 주인들보다 안색이 나빠요. | `bruna_exhausted` | → [sleep](#node-sleep) | 구현 완료 — 엔진 실행 | `16` |
| 7 | 같이 갈래요? 혼자 할 일이 아닌 것 같은데요. | 꺼짐(`bruna_graves_laid`) 그리고 꺼짐(`bruna_song_sung`) | → [early](#node-early) | 구현 완료 — 엔진 실행 | `17` |
| 8 | 산 사람은 이만 비켜 드릴게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(min, side) · 엔진 실행 | `18` |

### node mark

`data/dialogues/recruit_bruna.json:20` · 화자 브루나 오스케

> 브루나가 흙 묻은 손으로 당신의 손을 잡고 이리저리 뒤집어 봅니다. 「[sad]…[gold]저녁 손자국[/gold]이네. 경계 쪽에서 가끔 이런 게 묻어 와요, 죽은 사람 몸에. 산 사람한테 생긴 건 못 봤는데. 나도 못 고쳐요. 미안해요.[/sad]」 그렇게 말하면서 브루나는 자기 소매를 손목까지 끌어내립니다.

자동 판정(숨은 굴림) 통찰 DC 13 성공 → 태그 [`bruna_hides_mark`](../10_World_State_and_Flags/flags_abc.md#bruna_hides_mark), 덧붙는 글:

> 산 사람한테 생긴 건 못 봤다고 말하면서, 브루나는 제 손목부터 가렸습니다. 거기에 보이고 싶지 않은 것이 있는 모양입니다.

도착 효과: 깃발 켬: [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 방금 소매 내렸죠. 거기도 있는 거예요? | `bruna_hides_mark` | → [hermark](#node-hermark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |
| 2 | 그럼 누가 고칠 수 있어요? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `22` |

### node who

`data/dialogues/recruit_bruna.json:24` · 화자 브루나 오스케

> 「경계 앞 바르탄 영지에 저녁의 집 사람들이 와 있대요. 거긴 뭐든 고친다고들, 아주 그냥 용하다고들 하더라고요. 이런 염—」 브루나는 무덤 쪽을 흘끗 보더니 얼른 입을 닦습니다. 「[surprise]아니, 죄송해요. 올루네께서 들으시면 혼나요.[/surprise]」

도착 효과: 깃발 켬: [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `25` |
| 2 | 거긴 나중에요. 당신은 오늘 밤이 급해 보여요. | 꺼짐(`bruna_fight_together`) | → [help](#node-help) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `26` |

### node hermark

`data/dialogues/recruit_bruna.json:28` · 화자 브루나 오스케

> 「[sad]…있어요. 어젯밤에요. 웃기죠, 남의 손자국 닦아 주던 사람한테 이게 묻었으니. 여신께 여쭤는 봤는데, 대답이 없으시네. 요즘 좀 바쁘신가 봐요.[/sad]」 브루나는 웃어 보이려 하지만, 웃음이 끝까지 가지 못합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사제도 못 고치면, 누구한테 가야 해요? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `29` |

### node graves

`data/dialogues/recruit_bruna.json:31` · 화자 브루나 오스케

> 「[sad]피난민들이에요. 경계 쪽에서 걸어오다 여기서 멈춘 사람들. 신발 보면 알아요, 밑창이 없어. 내가 묻었죠. 근데 요즘은 묻어도 잘 안 누워 있어요. 해가 안 지면 하루가 안 끝나고, 하루가 안 끝나니까… 다 끝난 줄을 모르나 봐요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 누워 있다니, 오늘 밤도 일어나요? | 꺼짐(`bruna_fight_together`) | → [help](#node-help) | 구현 완료 — 엔진 실행 | `32` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `33` |

### node help

`data/dialogues/recruit_bruna.json:35` · 화자 브루나 오스케

> 「[tired]오늘 밤에 또 일어날 거예요. 여섯, 일곱. 혼자 막을 수는 있는데요, 삽도 있고, 기름도 있고… [slow]사실 못 해요.[/slow] 거짓말했네. 사제가.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 막을게요. | — | → [fight_prep](#node-fight_prep) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, min_fight, side_fight, x_erase) · 엔진 실행 | `36` |
| 2 | 장례 노래를 다시 불러 주면 누워 있지 않을까요? | 🎲 종교(지능) DC 13 | 성공 → [song_offer](#node-song_offer)<br>실패 → [song_fail](#node-song_fail)<br>실패 대답: 브루나가 고개를 끄덕이고 첫 줄을 부르기 시작합니다. 그런데 목이 다 쉬어서 소리가 갈라지고, 흙 아래에서 손 하나가 불쑥 올라옵니다. 「[surprise]아이고, 형씨, 누워. 누우라니까! …안 눕네. 묻을 때 불러 준 노래라, 이제 안 속나 봐. [shout]칼 들어요![/shout][/surprise]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, talk, x_walk) · 엔진 실행 | `37` |
| 3 | 무덤 일은 무덤지기가 알아서 해요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `38` |

### node fight_prep

`data/dialogues/recruit_bruna.json:40` · 화자 브루나 오스케 · **대화 끝**

> 「고마워요, 진짜로. 무덤 사이에 서지 말고 길 쪽에서 받아요, 발목 잡히니까. 기름 등잔은 내 거니까 깨도 돼요. 저 사람들도 불은 싫어하거든요. …아이고, 양반은 못 되네. 저기, 벌써 흙이.」

도착 효과: 깃발 켬: [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) / **전투 시작/적대**: 세력 `restless_dead`

### node song_offer

`data/dialogues/recruit_bruna.json:41` · 화자 브루나 오스케

> 같이 부르자는 말에 브루나의 눈이 커집니다. 「[surprise]같이요? …올루네 노래는요, 혼자 부르면 기도고 둘이 부르면 장례예요. 근데 [whisper]여태 나 혼자였거든요.[/whisper] 해 볼래요?[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (노래를 따라 부른다) | 🎲 종교(지능) DC 13 | 성공 → [song_success](#node-song_success)<br>실패 → [song_fail](#node-song_fail) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, talk, x_walk)* · 엔진 실행 | `42` |
| 2 | 가사는 몰라도 음은 맞출게요. | 🎲 공연(매력) DC 15 | 성공 → [song_success](#node-song_success)<br>실패 → [song_fail](#node-song_fail) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, talk, x_walk)* · 엔진 실행 | `43` |

### node song_success

`data/dialogues/recruit_bruna.json:45` · 화자 브루나 오스케

> 두 사람의 [wave]노래[/wave]가 무덤 위로 낮게 깔립니다. 들썩이던 흙이 천천히 가라앉습니다. 브루나는 끝줄을 부르다 말고 소매로 얼굴을 문지릅니다. 「[sad]…미안해요, 흙이 들어가서. 저 봐요, 그냥 누워 있네. 형씨들, 잘 자.[/sad]」

도착 효과: 깃발 켬: [`bruna_song_sung`](../10_World_State_and_Flags/flags_abc.md#bruna_song_sung) / 경험치 +100(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 노래가 두 사람 몫이라면서요. 같이 가요. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, talk, x_walk) · 엔진 실행 | `46` |
| 2 | 잘 자요, 다들. 우린 갈게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `47` |

### node song_fail

`data/dialogues/recruit_bruna.json:49` · 화자 브루나 오스케 · **대화 끝**

> 노래가 엇나가고, 흙 아래에서 손 하나가 불쑥 올라옵니다. 「[surprise]아이고, 형씨, 누워. 누우라니까! …안 눕네. 괜찮아요, 원래 다 이래요. [shout]칼 들어요![/shout][/surprise]」

도착 효과: 깃발 켬: [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) / **전투 시작/적대**: 세력 `restless_dead`

### node still_up

`data/dialogues/recruit_bruna.json:50` · 화자 브루나 오스케 · **대화 끝**

> 「[shout]아직이에요![/shout] 저기 아직 서 있잖아요. 얘기는 다 눕히고 해요, 다 눕히고.」

### node laid

`data/dialogues/recruit_bruna.json:51` · 화자 브루나 오스케

> 브루나가 삽자루에 기대서 무덤을 하나씩 손가락으로 짚어 셉니다. 「[tired]…넷, 다섯, 여섯. 여섯 맞죠? 눈이 침침해서 자꾸 하나가 남아.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여섯 맞아요. 이제 삽 내려놔도 돼요. 같이 가요. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `52` |
| 2 | 치유사를 찾고 있었어요. 이 손등의 낙인 때문에. | 꺼짐(`knows_dusk_handprint`) | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `53` |
| 3 | 다시 세 보세요. 우린 갈게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(min_fight, side_fight) · 엔진 실행 | `54` |

### node sleep

`data/dialogues/recruit_bruna.json:56` · 화자 브루나 오스케

> 브루나에게서 웃음이 새어 나옵니다. 「[smile]잠이요? 그건 산 사람들 일이죠. 난 요즘 이분들 시간에 맞춰 살아서, 낮도 밤도 없고 술만 네 종류 있어요. …고마워요. 그런 거 물어봐 준 사람, 오랜만이네.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `57` |

### node early

`data/dialogues/recruit_bruna.json:59` · 화자 브루나 오스케

> 「[smile]어디를요? 여기 여섯 분을 두고요?[/smile]」 브루나가 삽자루를 두 손으로 고쳐 쥡니다. 「무덤을 두고는 못 가요. 묻은 사람이 가 버리면요, 이분들은 누가 눕혀요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 오늘 밤은 같이 눕혀요. | — | → [help](#node-help) | 구현 완료 — 엔진 실행 | `60` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `61` |

### node ask

`data/dialogues/recruit_bruna.json:63` · 화자 브루나 오스케

> 브루나가 삽을 내려놓으려다가 도로 집어 듭니다. 「가고 싶죠. 나도 신발 멀쩡할 때 좀 걷고 싶어요. 근데 무덤을 두고는 못 가요. 내일이면 또 일어나요, 이분들. [sad]이름을 못 불러 줬거든요.[/sad] 신발도 없이 온 사람들이라 뭘 알 수가 있어야지. [b]다리에서 통행세 대신 벗겨 갔대요, 그걸.[/b] 이런 염—」

도착 효과: 깃발 켬: [`bruna_asked`](../10_World_State_and_Flags/flags_abc.md#bruna_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이름을 알아 오면요? | — | → [terms](#node-terms) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_walk)* · 엔진 실행 | `64` |
| 2 | 무덤을 봐 줄 사람이 있으면 되는 거죠? | — | → [terms](#node-terms) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_walk)* · 엔진 실행 | `65` |
| 3 | 이름은 벌써 봤어요. 여섯 다. | `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) | → [names](#node-names) | 구현 완료 — 엔진 실행 | `66` |
| 4 | 그럼 여기 계세요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `67` |

### node terms

`data/dialogues/recruit_bruna.json:69` · 화자 브루나 오스케

> 「[surprise]…진짜로요?[/surprise]」 브루나가 무덤 여섯을 한 번 돌아봅니다. 「이름만 있으면 돼요. 이름을 부르고 닫아 주면, 그건 끝난 장례예요. 아니면 여기 눌러앉아 줄 사람. 땅 파는 거 안 싫어하고, 죽은 사람 안 무서워하는. [smile]그런 사람이 있으면 나도 좀 만나게 해 줘요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이름은 벌써 봤어요. 여섯 다. | `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) | → [names](#node-names) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_walk) · 엔진 실행 | `70` |
| 2 | 아랫마을 농가에 그런 할머니가 있어요. | `goblins_resettled` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) | → [keeper](#node-keeper) | 구현 완료 — 엔진 실행 | `71` |
| 3 | 찾아볼게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `72` |

### node waiting

`data/dialogues/recruit_bruna.json:74` · 화자 브루나 오스케

> 브루나가 무덤 하나하나의 흙을 삽등으로 두드려 다지고 있습니다. 「[tired]아직은 누워 있어요. 아직은. 혹시 뭐 좀 알아냈어요?[/tired]」

조건부 대사 — `bruna_names_given`일 때 위 글 대신:

> 브루나가 무덤 앞에 쪼그려 앉아 있습니다. 나무패 여섯 개에 이름이 하나씩 적혀 있습니다. 「조용하죠. 이름 하나에 이렇게 조용해지네, 사람이.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 갈 수 있겠어요? | (`bruna_names_given` 또는 `bruna_graves_minded`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) | → [join](#node-join) | 구현 완료 — 엔진 실행 | `75` |
| 2 | 이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다. | `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐(`bruna_graves_minded`) | → [names](#node-names) | 구현 완료 — 엔진 실행 | `76` |
| 3 | 이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다. | `bruna_names_found` 그리고 [마음이 상함(호감 0 미만): bruna] 그리고 꺼짐(`bruna_names_given`) | → [names_cold](#node-names_cold) | 구현 완료 — 엔진 실행 | `77` |
| 4 | 농가에 고블린 할머니가 들어왔어요. 무덤을 봐 줄 수 있대요. | `goblins_resettled` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐(`bruna_graves_minded`) | → [keeper](#node-keeper) | 구현 완료 — 엔진 실행 | `78` |
| 5 | 치유사를 찾고 있었어요. 이 손등의 낙인 때문에. | 꺼짐(`knows_dusk_handprint`) | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `79` |
| 6 | 아직이에요. 더 찾아볼게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `80` |

### node names

`data/dialogues/recruit_bruna.json:82` · 화자 브루나 오스케

> 당신이 여섯 이름을 불러 줍니다. 메르타, 콜, 하니, 늙은 도브, 윈, 그리고 윈의 동생. 브루나는 무덤 앞에 한 사람씩 서서 그 이름을 다시 부르고, 삽등으로 흙을 한 번 눌러 줍니다. 마지막 이름에서 목이 멥니다. 「[sad]…동생은 이름도 안 적었네. 걔 이름은 내가 지어 줄게요.[/sad]」

도착 효과: 깃발 켬: [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) / 경험치 +50(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 끝난 장례예요? | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_walk) · 엔진 실행 | `83` |
| 2 | 좋은 이름으로 지어 줘요. 우린 갈게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `84` |

### node names_cold

`data/dialogues/recruit_bruna.json:86` · 화자 브루나 오스케 · **대화 끝**

> 브루나는 이름 여섯을 다 받아 적고, 한 사람씩 불러 줍니다. 다 끝나고 나서야 당신을 봅니다. 「[sad]고마워요. 이건 진심이에요. 근데 같이는 못 가겠네. 길에서 들은 얘기가 있어요, 당신 얘기. …묻을 사람을 만들고 다니는 사람하고는, 내가 좀 그래요.[/sad] 난 바르탄 캠프로 갈까 봐요. 거기가 더 급하대서.」

도착 효과: 깃발 켬: [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) / 경험치 +50(맵별 배율 적용)

### node keeper

`data/dialogues/recruit_bruna.json:87` · 화자 브루나 오스케

> 「[surprise]고블린이요? 무덤을?[/surprise]」 브루나가 웃으려다가 맙니다. 「…이야기를 통째로 외우고 다닌다는 그 할매요? 아기들도 꼭 두 번씩 센다면서요. 그런 사람이 지키면, 그럼 되지. 나보다 낫네. 난 자꾸 하나가 남는데.」

도착 효과: 깃발 켬: [`bruna_graves_minded`](../10_World_State_and_Flags/flags_abc.md#bruna_graves_minded)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 삽은 할머니한테 맡기고 가요. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `88` |
| 2 | 잘 부탁한다고 전할게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `89` |

### node join

`data/dialogues/recruit_bruna.json:91` · 화자 브루나 오스케 · **대화 끝**

> 브루나가 무덤을 한 번, 길을 한 번 봅니다. 그러고는 허리에 찬 종이 울리지 않게 손으로 꼭 쥐고 일어섭니다. 「[smile]…네. 끝났네요. 그럼 나, 가도 되는 거네. 삽은 두고 갈까 하다가, 가져가요. 길에도 사람은 있으니까.[/smile]」

도착 효과: 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) / 동료 영입: 브루나 오스케

### node leave

`data/dialogues/recruit_bruna.json:92` · 화자 브루나 오스케 · **대화 끝**

> 「조심해요. 해 진 뒤엔… 아, 해가 안 지지. 하여튼 조심해요. 발밑도요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [fight_prep](#node-fight_prep) ⚔ | greet「손이 모자라 보이는데, 도울 일 있어요?」 → help「같이 막을게요.」 | 깃발 켬: [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together)<br>**전투 시작/적대**: 세력 `restless_dead` |
| [song_fail](#node-song_fail) ⚔ | greet「올루네의 사제시죠? 그 노래, 저도 같이 부를게…」 → song_offer「(노래를 따라 부른다)」(실패) | 깃발 켬: [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together)<br>**전투 시작/적대**: 세력 `restless_dead` |
| [still_up](#node-still_up) | 바로 | 변화 없음 |
| [names_cold](#node-names_cold) | waiting「이름을 찾았어요. 다리 통행세 판에 적혀 있었어…」 | 깃발 켬: [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given)<br>경험치 +50(맵별 배율 적용) |
| [join](#node-join) | waiting「이제 갈 수 있겠어요?」 | 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited)<br>동료 영입: 브루나 오스케 |
| [leave](#node-leave) | waiting「아직이에요. 더 찾아볼게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bruna_met`](../10_World_State_and_Flags/flags_abc.md#bruna_met) | ⚠ 쓰는 곳 없음 |
| [`knows_olune`](../10_World_State_and_Flags/flags_klmn.md#knows_olune) | 이 대화 안에서만 쓰임 |
| [`bruna_exhausted`](../10_World_State_and_Flags/flags_abc.md#bruna_exhausted) | 이 대화 안에서만 쓰임 |
| [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) | 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint_record<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met (완료)<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met_record (완료)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작 |
| [`bruna_hides_mark`](../10_World_State_and_Flags/flags_abc.md#bruna_hides_mark) | 이 대화 안에서만 쓰임 |
| [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 rumor<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 시작<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 rumor<br>마을 사람 말 `gossip_vartan_march_3` — 마을 사람 말 |
| [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_b`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_c`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_d`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_e`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_f`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story4` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story5` — 바닥 이야기 장면이 나타남<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story6` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story7` — 바닥 이야기 장면이 나타남<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story8` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story9` — 바닥 이야기 장면이 나타남<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story10` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story11` — 바닥 이야기 장면이 나타남<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story12` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story13` — 바닥 이야기 장면이 나타남<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story14` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story15` — 바닥 이야기 장면이 나타남<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 아군 참전 `shrine` — 아군 참전 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 길가 사당 — 구역 정리로 세는 조건<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 fight<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 laid (완료) |
| [`bruna_song_sung`](../10_World_State_and_Flags/flags_abc.md#bruna_song_sung) | 대화 [cloister_song/greet](../04_Dialogue_Database/cloister_song.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [cloister_song/greet](../04_Dialogue_Database/cloister_song.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 song (완료)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 laid (완료)(꺼져 있어야 함) |
| [`bruna_asked`](../10_World_State_and_Flags/flags_abc.md#bruna_asked) | 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) — 조건부 대사<br>대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 2 — 선택지 조건<br>퀘스트 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) — 퀘스트 시작 |
| [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) | 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) — 조건부 대사<br>대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) — 퀘스트 단계 named |
| [`bruna_graves_minded`](../10_World_State_and_Flags/flags_abc.md#bruna_graves_minded) | 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) — 조건부 대사<br>퀘스트 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) — 퀘스트 단계 minded |
| [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_b`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_c`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_d`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_e`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_f`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 laid (완료)<br>퀘스트 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) — 퀘스트 단계 joined (완료)<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 시작<br>에필로그 `bruna` — 에필로그 묶음 bruna |

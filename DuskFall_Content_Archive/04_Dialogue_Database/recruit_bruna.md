# recruit_bruna — 브루나 오스케

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 오스케 / Bruna Oske |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 13 · 선택지 20(조건 4, 판정 3) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 20/20 실행, 줄거리 시뮬레이션이 노드 8/13 방문 |
| 원본 | `data/dialogues/recruit_bruna.json` |
| 기획 메모(원본 note_ko) | [1-10] 잿개울 길가 사당(옛 브리엔 자리)의 장례 사제 브루나. 낙인 = '저녁 손자국'(진실 2), 저녁의 집 소문. 장례 노래 판정으로 전투 없이 무덤을 눕히거나 함께 싸운 뒤 영입. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)에게 말 걸기(칸 64,112) | 조건 없음(항상) | `data/maps/ashbrook_vale.json:95` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)에게 말 걸기(칸 52,95) | 꺼짐(`bruna_recruited`) 그리고 꺼짐(`dead_bruna`) | `data/maps/vartan_march.json:330` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_bruna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「거기, 거기 멈춰요, 무덤 밟지 말고.…"]
  n1["mark<br/>브루나가 흙 묻은 손으로 당신의 손을 잡…<br/>⚑knows_dusk_handprint"]
  n2["who<br/>「경계 앞 바르탄 영지에 저녁의 집 사람…<br/>⚑heard_house_rumor"]
  n3["hermark<br/>「…있어요. 어젯밤에요. 웃기죠, 남의 …"]
  n4["graves<br/>「피난민들이에요. 경계 쪽에서 걸어오다 …"]
  n5["help<br/>「오늘 밤에 또 일어날 거예요. 여섯, …"]
  n6(["fight_prep<br/>「고마워요, 진짜로. 무덤 사이에 서지 …<br/>⚑bruna_fight_together"])
  class n6 fin
  n7["song_offer<br/>같이 부르자는 말에 브루나의 눈이 커집니…"]
  n8(["song_success<br/>두 사람의 노래가 무덤 위로 낮게 깔립니…<br/>⚑bruna_song_sung<br/>⚑bruna_recruited<br/>＋동료"])
  class n8 fin
  n9(["song_fail<br/>노래가 엇나가고, 흙 아래에서 손 하나가…<br/>⚑bruna_fight_together"])
  class n9 fin
  n10(["after_fight<br/>브루나가 흙투성이 얼굴로 웃습니다. 「고…<br/>⚑bruna_recruited<br/>＋동료"])
  class n10 fin
  n11["sleep<br/>브루나에게서 웃음이 새어 나옵니다. 「잠…"]
  n12(["leave<br/>「조심해요. 해 진 뒤엔… 아, 해가 안…"])
  class n12 fin
  n0 -->|"1. 치유사를 찾고 있어요. 이 손등의…"| n1
  n0 -->|"2. 무덤이 많네요. 이걸 다 혼자 묻…"| n4
  n0 -->|"🔒3. 올루네의 사제시죠? 그 노래, 저…"| n7
  n0 -->|"🔒4. 다 눕혔어요. 이제 삽 내려놔도 …"| n10
  n0 -->|"5. 손이 모자라 보이는데, 도울 일 …"| n5
  n0 -->|"🔒6. 좀 자야겠어요. 무덤 주인들보다 …"| n11
  n0 -->|"7. 산 사람은 이만 비켜 드릴게요."| n12
  n1 -->|"🔒1. 방금 소매 내렸죠. 거기도 있는 …"| n3
  n1 -->|"2. 그럼 누가 고칠 수 있어요?"| n2
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"2. 거긴 나중에요. 당신은 오늘 밤이…"| n5
  n3 -->|"1. 사제도 못 고치면, 누구한테 가야…"| n2
  n4 -->|"1. 안 누워 있다니, 오늘 밤도 일어…"| n5
  n4 -->|"2. (다른 걸 묻는다)"| n0
  n5 -->|"1. 같이 막을게요."| n6
  n5 -->|"2. 성공: 장례 노래를 다시 불러 주면 누워…  종교 지능 DC 13 "| n7
  n5 -.->|"2. 실패: 장례 노래를 다시 불러 주면 누워…"| n9
  n5 -->|"3. 무덤 일은 무덤지기가 알아서 해요…"| n12
  n7 -->|"1. 성공: (노래를 따라 부른다)  종교 지능 DC 13 "| n8
  n7 -.->|"1. 실패: (노래를 따라 부른다)"| n9
  n7 -->|"2. 성공: 가사는 몰라도 음은 맞출게요.  공연 매력 DC 15 "| n8
  n7 -.->|"2. 실패: 가사는 몰라도 음은 맞출게요."| n9
  n11 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_bruna.json:13` · 화자 브루나 오스케

> 「[surprise]거기, 거기 멈춰요, 무덤 밟지 말고. …산 사람이네. 아이고, 다행이다. 오늘 밤엔 산 사람까지 묻을 힘은 없거든요.[/surprise]」

자동 판정(숨은 굴림) 종교 DC 12 성공 → 태그 [`knows_olune`](../10_World_State_and_Flags/flags_klmn.md#knows_olune), 덧붙는 글:

> 당신은 사제복의 재 무늬를 알아봅니다. 해넘이의 여신 올루네를 섬기는 장례 사제입니다.

자동 판정(숨은 굴림) 통찰 DC 10 성공 → 태그 [`bruna_exhausted`](../10_World_State_and_Flags/flags_abc.md#bruna_exhausted), 덧붙는 글:

> 브루나의 눈 밑이 삽으로 파낸 것처럼 꺼져 있습니다. 말하는 사이에도 두 번이나 선 채로 고개가 떨어집니다. 분명 며칠은 제대로 못 잤을 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 치유사를 찾고 있어요. 이 손등의 낙인 때문에. | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `42` |
| 2 | 무덤이 많네요. 이걸 다 혼자 묻었어요? | — | → [graves](#node-graves) | 구현 완료 — 엔진 실행 | `49` |
| 3 | 올루네의 사제시죠? 그 노래, 저도 같이 부를게요. | `knows_olune` | → [song_offer](#node-song_offer) | 구현 완료 — 엔진 실행 | `56` |
| 4 | 다 눕혔어요. 이제 삽 내려놔도 돼요. | `bruna_fight_together` | → [after_fight](#node-after_fight) | 구현 완료 — 엔진 실행 | `66` |
| 5 | 손이 모자라 보이는데, 도울 일 있어요? | — | → [help](#node-help) | 구현 완료 — 엔진 실행 | `76` |
| 6 | 좀 자야겠어요. 무덤 주인들보다 안색이 나빠요. | `bruna_exhausted` | → [sleep](#node-sleep) | 구현 완료 — 엔진 실행 | `83` |
| 7 | 산 사람은 이만 비켜 드릴게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `93` |

### node mark

`data/dialogues/recruit_bruna.json:102` · 화자 브루나 오스케

> 브루나가 흙 묻은 손으로 당신의 손을 잡고 이리저리 뒤집어 봅니다. 「[sad]…[gold]저녁 손자국[/gold]이네. 경계 쪽에서 가끔 이런 게 묻어 와요, 죽은 사람 몸에. 산 사람한테 생긴 건 못 봤는데. 나도 못 고쳐요. 미안해요.[/sad]」 그렇게 말하면서 브루나는 자기 소매를 손목까지 끌어내립니다.

자동 판정(숨은 굴림) 통찰 DC 13 성공 → 태그 [`bruna_hides_mark`](../10_World_State_and_Flags/flags_abc.md#bruna_hides_mark), 덧붙는 글:

> 산 사람한테 생긴 건 못 봤다고 말하면서, 브루나는 제 손목부터 가렸습니다. 거기에 보이고 싶지 않은 것이 있는 모양입니다.

도착 효과: 깃발 켬: [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 방금 소매 내렸죠. 거기도 있는 거예요? | `bruna_hides_mark` | → [hermark](#node-hermark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `127` |
| 2 | 그럼 누가 고칠 수 있어요? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `137` |

### node who

`data/dialogues/recruit_bruna.json:146` · 화자 브루나 오스케

> 「경계 앞 바르탄 영지에 저녁의 집 사람들이 와 있대요. 거긴 뭐든 고친다고들, 아주 그냥 용하다고들 하더라고요. 이런 염—」 브루나는 무덤 쪽을 흘끗 보더니 얼른 입을 닦습니다. 「[surprise]아니, 죄송해요. 올루네께서 들으시면 혼나요.[/surprise]」

도착 효과: 깃발 켬: [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `159` |
| 2 | 거긴 나중에요. 당신은 오늘 밤이 급해 보여요. | — | → [help](#node-help) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `166` |

### node hermark

`data/dialogues/recruit_bruna.json:175` · 화자 브루나 오스케

> 「[sad]…있어요. 어젯밤에요. 웃기죠, 남의 손자국 닦아 주던 사람한테 이게 묻었으니. 여신께 여쭤는 봤는데, 대답이 없으시네. 요즘 좀 바쁘신가 봐요.[/sad]」 브루나는 웃어 보이려 하지만, 웃음이 끝까지 가지 못합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사제도 못 고치면, 누구한테 가야 해요? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `182` |

### node graves

`data/dialogues/recruit_bruna.json:191` · 화자 브루나 오스케

> 「[sad]피난민들이에요. 경계 쪽에서 걸어오다 여기서 멈춘 사람들. 신발 보면 알아요, 밑창이 없어. 내가 묻었죠. 근데 요즘은 묻어도 잘 안 누워 있어요. 해가 안 지면 하루가 안 끝나고, 하루가 안 끝나니까… 다 끝난 줄을 모르나 봐요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 누워 있다니, 오늘 밤도 일어나요? | — | → [help](#node-help) | 구현 완료 — 엔진 실행 | `198` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `205` |

### node help

`data/dialogues/recruit_bruna.json:214` · 화자 브루나 오스케

> 「[tired]오늘 밤에 또 일어날 거예요. 여섯, 일곱. 혼자 막을 수는 있는데요, 삽도 있고, 기름도 있고… [slow]사실 못 해요.[/slow] 거짓말했네. 사제가.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 막을게요. | — | → [fight_prep](#node-fight_prep) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `221` |
| 2 | 장례 노래를 다시 불러 주면 누워 있지 않을까요? | 🎲 종교(지능) DC 13 | 성공 → [song_offer](#node-song_offer)<br>실패 → [song_fail](#node-song_fail)<br>실패 대답: 브루나가 고개를 끄덕이고 첫 줄을 부르기 시작합니다. 그런데 목이 다 쉬어서 소리가 갈라지고, 흙 아래에서 손 하나가 불쑥 올라옵니다. 「[surprise]아이고, 형씨, 누워. 누우라니까! …안 눕네. 묻을 때 불러 준 노래라, 이제 안 속나 봐. [shout]칼 들어요![/shout][/surprise]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `228` |
| 3 | 무덤 일은 무덤지기가 알아서 해요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `241` |

### node fight_prep

`data/dialogues/recruit_bruna.json:250` · 화자 브루나 오스케 · **대화 끝**

> 「고마워요, 진짜로. 무덤 사이에 서지 말고 길 쪽에서 받아요, 발목 잡히니까. 기름 등잔은 내 거니까 깨도 돼요. 저 사람들도 불은 싫어하거든요.」

도착 효과: 깃발 켬: [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together)

### node song_offer

`data/dialogues/recruit_bruna.json:264` · 화자 브루나 오스케

> 같이 부르자는 말에 브루나의 눈이 커집니다. 「[surprise]같이요? …올루네 노래는요, 혼자 부르면 기도고 둘이 부르면 장례예요. 근데 [whisper]여태 나 혼자였거든요.[/whisper] 해 볼래요?[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (노래를 따라 부른다) | 🎲 종교(지능) DC 13 | 성공 → [song_success](#node-song_success)<br>실패 → [song_fail](#node-song_fail) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `271` |
| 2 | 가사는 몰라도 음은 맞출게요. | 🎲 공연(매력) DC 15 | 성공 → [song_success](#node-song_success)<br>실패 → [song_fail](#node-song_fail) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `284` |

### node song_success

`data/dialogues/recruit_bruna.json:299` · 화자 브루나 오스케 · **대화 끝**

> 두 사람의 [wave]노래[/wave]가 무덤 위로 낮게 깔립니다. 들썩이던 흙이 천천히 가라앉습니다. 브루나는 끝줄을 부르다 말고 소매로 얼굴을 문지릅니다. 「[sad]…미안해요, 흙이 들어가서. 저 봐요, 그냥 누워 있네. 형씨들, 잘 자. …[whisper]같이 가도 돼요?[/whisper] 어디든요. 노래가 두 사람 몫이라서.[/sad]」

도착 효과: 깃발 켬: [`bruna_song_sung`](../10_World_State_and_Flags/flags_abc.md#bruna_song_sung) / 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) / 동료 영입: 브루나 오스케 / 경험치 +100(맵별 배율 적용)

### node song_fail

`data/dialogues/recruit_bruna.json:324` · 화자 브루나 오스케 · **대화 끝**

> 노래가 엇나가고, 흙 아래에서 손 하나가 불쑥 올라옵니다. 「[surprise]아이고, 형씨, 누워. 누우라니까! …안 눕네. 괜찮아요, 원래 다 이래요. [shout]칼 들어요![/shout][/surprise]」

도착 효과: 깃발 켬: [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together)

### node after_fight

`data/dialogues/recruit_bruna.json:338` · 화자 브루나 오스케 · **대화 끝**

> 브루나가 흙투성이 얼굴로 웃습니다. 「[smile]고마워요, 진짜로. …저도 같이 가면 안 돼요? 혼자 무덤 지키는 것도 이제 좀 지쳐서요. 그 손도 계속 봐야겠고. 사제로서요, 사제로서.[/smile]」

도착 효과: 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) / 동료 영입: 브루나 오스케

### node sleep

`data/dialogues/recruit_bruna.json:355` · 화자 브루나 오스케

> 브루나에게서 웃음이 새어 나옵니다. 「[smile]잠이요? 그건 산 사람들 일이죠. 난 요즘 이분들 시간에 맞춰 살아서, 낮도 밤도 없고 술만 네 종류 있어요. …고마워요. 그런 거 물어봐 준 사람, 오랜만이네.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `362` |

### node leave

`data/dialogues/recruit_bruna.json:371` · 화자 브루나 오스케 · **대화 끝**

> 「조심해요. 해 진 뒤엔… 아, 해가 안 지지. 하여튼 조심해요. 발밑도요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [fight_prep](#node-fight_prep) | greet「손이 모자라 보이는데, 도울 일 있어요?」 → help「같이 막을게요.」 | 깃발 켬: [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) |
| [song_success](#node-song_success) | greet「올루네의 사제시죠? 그 노래, 저도 같이 부를게…」 → song_offer「(노래를 따라 부른다)」(성공) | 깃발 켬: [`bruna_song_sung`](../10_World_State_and_Flags/flags_abc.md#bruna_song_sung)<br>깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited)<br>동료 영입: 브루나 오스케<br>경험치 +100(맵별 배율 적용) |
| [song_fail](#node-song_fail) | greet「올루네의 사제시죠? 그 노래, 저도 같이 부를게…」 → song_offer「(노래를 따라 부른다)」(실패) | 깃발 켬: [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) |
| [after_fight](#node-after_fight) | greet「다 눕혔어요. 이제 삽 내려놔도 돼요.」 | 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited)<br>동료 영입: 브루나 오스케 |
| [leave](#node-leave) | greet「산 사람은 이만 비켜 드릴게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`knows_olune`](../10_World_State_and_Flags/flags_klmn.md#knows_olune) | 이 대화 안에서만 쓰임 |
| [`bruna_exhausted`](../10_World_State_and_Flags/flags_abc.md#bruna_exhausted) | 이 대화 안에서만 쓰임 |
| [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint_record<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met (완료)<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met_record (완료)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작 |
| [`bruna_hides_mark`](../10_World_State_and_Flags/flags_abc.md#bruna_hides_mark) | 이 대화 안에서만 쓰임 |
| [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 rumor<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 시작<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 rumor<br>마을 사람 말 `gossip_vartan_march_3` — 마을 사람 말 |
| [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) | 퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 fight<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 laid (완료) |
| [`bruna_song_sung`](../10_World_State_and_Flags/flags_abc.md#bruna_song_sung) | 대화 [cloister_song/greet](../04_Dialogue_Database/cloister_song.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [cloister_song/greet](../04_Dialogue_Database/cloister_song.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 song (완료)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 laid (완료)(꺼져 있어야 함) |
| [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 laid (완료)<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 시작<br>에필로그 `bruna` — 에필로그 묶음 bruna |

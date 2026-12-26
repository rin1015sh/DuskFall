# recruit_bruna_camp — 브루나 오스케

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 오스케 / Bruna Oske |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 14(조건 6, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 5/9 방문 |
| 원본 | `data/dialogues/recruit_bruna_camp.json` |
| 기획 메모(원본 note_ko) | [1-14] 피난민 캠프의 장례 천막 — 브루나의 1막 마지막 기회. 사당에서 함께 떠나지 않았으면 여기 있다(bruna_at_march — 사당에서는 사라짐). 여섯 이름을 가져왔거나 장례를 거들면 합류. 마음이 상했으면 변명하지 않아야 받아 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)에게 말 걸기(칸 52,95) | 꺼짐(`bruna_recruited`) 그리고 꺼짐(`dead_bruna`) | `data/maps/vartan_march.json:330` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_bruna_camp.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>브루나가 천막 앞에 누운 사람의 얼굴을 …<br/>⚑bruna_met<br/>⚑bruna_at_march"]
  n1["names<br/>브루나가 젖은 천을 든 채로 이름 여섯을…<br/>⚑bruna_names_given"]
  n2["mark<br/>브루나가 천을 내려놓고 당신 손을 뒤집어…<br/>⚑knows_dusk_handprint<br/>⚑heard_house_rumor"]
  n3["carry<br/>둘이서 사람을 옮기고, 흙을 덮고, 다음…"]
  n4["sung<br/>마지막 흙을 덮고 나서야 브루나가 허리를…<br/>⚑bruna_camp_funeral"]
  n5(["cold<br/>브루나는 한참 동안 손톱 밑의 흙만 파냅…<br/>⚑bruna_recruited<br/>＋동료"])
  class n5 fin
  n6(["excuse<br/>「그렇겠죠. 다들 있더라고요, 사정이.」…"])
  class n6 fin
  n7(["join<br/>「삽은 내 거예요. 대신 다른 거 드세요…<br/>⚑bruna_recruited<br/>＋동료"])
  class n7 fin
  n8(["leave<br/>「조심히 가요. 발밑도 보고.」"])
  class n8 fin
  n0 -->|"🔒1. 치유사를 찾고 있어요. 이 손등의…"| n2
  n0 -->|"🔒2. 사당의 여섯 사람, 이름을 찾았어…"| n1
  n0 -->|"3. 발 쪽을 들게요. 어디로 모셔요?"| n3
  n0 -->|"4. 바쁘신 것 같네요. 다음에 올게요…"| n8
  n1 -->|"1. 이제 같이 가요."| n7
  n1 -->|"2. 여기 일도 바쁘겠네요. 다음에 올…"| n8
  n2 -->|"1. 발 쪽을 들게요. 어디로 모셔요?"| n3
  n2 -->|"2. (인사하고 물러난다)"| n8
  n3 -->|"1. (끊기는 자리를 이어 부른다)"| n4
  n3 -->|"2. (말없이 흙을 덮는다)"| n4
  n4 -->|"🔒1. 같이 가요. 삽은 제가 들게요."| n7
  n4 -->|"🔒2. 맞아요. 내가 했어요. 변명은 안…"| n5
  n4 -->|"🔒3. 다 사정이 있었어요."| n6
  n4 -->|"🔒4. 여기 사람들이 더 급해 보여요."| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_bruna_camp.json:9` · 화자 브루나 오스케

> 브루나가 천막 앞에 누운 사람의 얼굴을 젖은 천으로 닦고 있습니다. 「[tired]잠깐만요. 이분 귀 뒤까지만 닦고. …사당은 비웠어요. 올 사람들이 다 여기서 멈추길래, 내가 이리로 왔죠.[/tired]」

조건부 대사 — (`bruna_names_given` 또는 `bruna_graves_minded`)일 때 위 글 대신:

> 브루나가 천막 앞에 누운 사람의 얼굴을 젖은 천으로 닦고 있습니다. 「[tired]잠깐만요. 이분 귀 뒤까지만 닦고. …사당 여섯 분은 잘 누워 있어요. 덕분에요. 그래서 이리로 왔죠, 여기가 더 급하대서.[/tired]」

조건부 대사 — `bruna_asked`일 때 위 글 대신:

> 브루나가 천막 앞에 누운 사람의 얼굴을 젖은 천으로 닦고 있습니다. 「[tired]잠깐만요. 이분 귀 뒤까지만 닦고. …무덤 두고는 못 간다고 해 놓고, 왔죠. 사흘 밤을 지켜봤는데 안 일어나더라고요. 그리고 올 사람들이 다 여기서 멈춘대서.[/tired]」

도착 효과: 깃발 켬: [`bruna_met`](../10_World_State_and_Flags/flags_abc.md#bruna_met) / 깃발 켬: [`bruna_at_march`](../10_World_State_and_Flags/flags_abc.md#bruna_at_march)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 치유사를 찾고 있어요. 이 손등의 낙인 때문에. | 꺼짐(`knows_dusk_handprint`) | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 사당의 여섯 사람, 이름을 찾았어요. | `bruna_names_found` 그리고 `bruna_asked` 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) | → [names](#node-names) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 발 쪽을 들게요. 어디로 모셔요? | — | → [carry](#node-carry) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight, solo, x_rite) · 엔진 실행 | `12` |
| 4 | 바쁘신 것 같네요. 다음에 올게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node names

`data/dialogues/recruit_bruna_camp.json:15` · 화자 브루나 오스케

> 브루나가 젖은 천을 든 채로 이름 여섯을 듣습니다. 메르타, 콜, 하니, 늙은 도브, 윈, 윈의 동생. 다 듣고 나서 사당 쪽을 보고 하나씩 도로 불러 줍니다. 「[sad]들렸을 거예요. 해가 안 지면 소리가 멀리 가요. …찾아 줬네, 진짜로.[/sad]」

도착 효과: 깃발 켬: [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) / 경험치 +50(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 같이 가요. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 여기 일도 바쁘겠네요. 다음에 올게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |

### node mark

`data/dialogues/recruit_bruna_camp.json:19` · 화자 브루나 오스케

> 브루나가 천을 내려놓고 당신 손을 뒤집어 봅니다. 「[sad]…[gold]저녁 손자국[/gold]이네. 죽은 사람 몸에는 가끔 묻어 와요. 산 사람 건 처음 보고. 난 못 고쳐요. 미안해요.[/sad] 저기 흰 천막, 저녁의 집 사람들은 뭐든 고친다던데. 난 거기서 걸어 나온 사람을 못 봤지만.」

도착 효과: 깃발 켬: [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) / 깃발 켬: [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 발 쪽을 들게요. 어디로 모셔요? | — | → [carry](#node-carry) | 구현 완료 — 엔진 실행 | `20` |
| 2 | (인사하고 물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `21` |

### node carry

`data/dialogues/recruit_bruna_camp.json:23` · 화자 브루나 오스케

> 둘이서 사람을 옮기고, 흙을 덮고, 다음 사람을 옮깁니다. 넷째쯤에서 브루나가 노래를 부르기 시작합니다. 목이 쉬어서 자꾸 끊깁니다. 「[whisper]올루네의 노래는요, 원래 둘이 불러야 장례가 되거든요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (끊기는 자리를 이어 부른다) | — | → [sung](#node-sung) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight, solo, x_rite)* · 엔진 실행 | `24` |
| 2 | (말없이 흙을 덮는다) | — | → [sung](#node-sung) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight, solo, x_rite)* · 엔진 실행 | `25` |

### node sung

`data/dialogues/recruit_bruna_camp.json:27` · 화자 브루나 오스케

> 마지막 흙을 덮고 나서야 브루나가 허리를 폅니다. 「[sad]…고마워요. 이름을 다 못 물어봤네, 오늘은.[/sad] 저기, 어디로 가는지는 모르겠는데요. 가는 길에도 묻을 사람은 있을 거잖아요. [whisper]같이 가도 돼요?[/whisper]」

조건부 대사 — [마음이 상함(호감 0 미만): bruna]일 때 위 글 대신:

> 마지막 흙을 덮고 나서야 브루나가 허리를 폅니다. 「[sad]…고마워요. 이름을 다 못 물어봤네, 오늘은.[/sad] 원래 여기서 같이 가도 되냐고 물으려고 했거든요. 근데 들은 얘기가 있어서, 그 말이 잘 안 나오네. 당신이 한 일이요.」

도착 효과: 깃발 켬: [`bruna_camp_funeral`](../10_World_State_and_Flags/flags_abc.md#bruna_camp_funeral)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 가요. 삽은 제가 들게요. | 꺼짐([마음이 상함(호감 0 미만): bruna]) | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight, x_rite) · 엔진 실행 | `28` |
| 2 | 맞아요. 내가 했어요. 변명은 안 할게요. | [마음이 상함(호감 0 미만): bruna] | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `29` |
| 3 | 다 사정이 있었어요. | [마음이 상함(호감 0 미만): bruna] | → [excuse](#node-excuse) | 구현 완료 — 엔진 실행 | `30` |
| 4 | 여기 사람들이 더 급해 보여요. | 꺼짐([마음이 상함(호감 0 미만): bruna]) | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `31` |

### node cold

`data/dialogues/recruit_bruna_camp.json:33` · 화자 브루나 오스케 · **대화 끝**

> 브루나는 한참 동안 손톱 밑의 흙만 파냅니다. 「…그럼 됐어요. 아니, 된 건 아니고요. 그런 일 뒤에도 묻을 사람은 남잖아요. 그건 내가 할게요. [stern]근데 또 그러면, 나 종만 들고 갈 거예요. 말도 안 하고.[/stern]」

도착 효과: 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) / 동료 영입: 브루나 오스케

### node excuse

`data/dialogues/recruit_bruna_camp.json:34` · 화자 브루나 오스케 · **대화 끝**

> 「[sad]그렇겠죠. 다들 있더라고요, 사정이.[/sad]」 브루나가 다음 사람의 얼굴에 젖은 천을 얹습니다. 「여기 분들도 있었어요. 못 물어봤지만.」

### node join

`data/dialogues/recruit_bruna_camp.json:35` · 화자 브루나 오스케 · **대화 끝**

> 「[smile]삽은 내 거예요. 대신 다른 거 드세요. 무거운 거 많아요.[/smile]」 브루나는 천막 안에 대고 누군가에게 인사를 하고, 한참 만에 짐을 메고 나옵니다.

도착 효과: 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) / 동료 영입: 브루나 오스케

### node leave

`data/dialogues/recruit_bruna_camp.json:36` · 화자 브루나 오스케 · **대화 끝**

> 「조심히 가요. 발밑도 보고.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [cold](#node-cold) | greet「발 쪽을 들게요. 어디로 모셔요?」 → carry「(끊기는 자리를 이어 부른다)」 → sung「맞아요. 내가 했어요. 변명은 안 할게요.」 | 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited)<br>동료 영입: 브루나 오스케 |
| [excuse](#node-excuse) | greet「발 쪽을 들게요. 어디로 모셔요?」 → carry「(끊기는 자리를 이어 부른다)」 → sung「다 사정이 있었어요.」 | 변화 없음 |
| [join](#node-join) | greet「사당의 여섯 사람, 이름을 찾았어요.」 → names「이제 같이 가요.」 | 깃발 켬: [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited)<br>동료 영입: 브루나 오스케 |
| [leave](#node-leave) | greet「바쁘신 것 같네요. 다음에 올게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bruna_met`](../10_World_State_and_Flags/flags_abc.md#bruna_met) | ⚠ 쓰는 곳 없음 |
| [`bruna_at_march`](../10_World_State_and_Flags/flags_abc.md#bruna_at_march) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) — 퀘스트 단계 march |
| [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) | 대화 [recruit_bruna/ask](../04_Dialogue_Database/recruit_bruna.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) — 조건부 대사<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 1 — 선택지 조건<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) — 퀘스트 단계 named |
| [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) | 대화 [recruit_bruna/laid](../04_Dialogue_Database/recruit_bruna.md#node-laid) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint_record<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met (완료)<br>퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met_record (완료)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작 |
| [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 rumor<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 시작<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 rumor<br>마을 사람 말 `gossip_vartan_march_3` — 마을 사람 말 |
| [`bruna_camp_funeral`](../10_World_State_and_Flags/flags_abc.md#bruna_camp_funeral) | 퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 moved (완료) |
| [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_b`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_c`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_d`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_e`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_f`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 laid (완료)<br>퀘스트 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) — 퀘스트 단계 joined (완료)<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 시작<br>에필로그 `bruna` — 에필로그 묶음 bruna |

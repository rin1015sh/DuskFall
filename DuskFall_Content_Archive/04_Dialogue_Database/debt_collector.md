# debt_collector — 수금 수사 페넬

| 항목 | 내용 |
|---|---|
| 화자 | 수금 수사 페넬 / Brother Fennel, Collector |
| 인물 | [수금 수사 페넬](../03_NPC_Database/fenel.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 5(조건 2, 판정 2) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 3/6 방문 |
| 원본 | `data/dialogues/debt_collector.json` |
| 기획 메모(원본 note_ko) | [2-S02] 기회주의 루트 — 저녁의 집 수금 수사 페넬이 '미뤄진 헌납'을 받으러 옴. 영주에게 돌리기·위조 영수증·오르소를 넘기기(orso_given_to_house)·전투. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)에게 말 걸기(칸 48,90) | `act1_odric_blackmailed` | `data/maps/amber_fields.json:1169` |
| 구역 진입: [호박 평원](../02_World_and_Maps/amber_fields.md) 구역 「debt_ambush」(`debt_ambush`) · 필요한 인물 `fenel` | `act1_odric_blackmailed` | `data/dialogues/debt_collector.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house`) | [settled](#node-settled) | `data/dialogues/debt_collector.json:20` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/debt_collector.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( debt_shifted_to_odric  또는  debt_forged…"| n5
  n0["greet<br/>「바르탄 영주님이 올해 헌납을 미루셨지요…"]
  n1(["odric<br/>「…맞는 말씀이네요. 서명은 영주님 것이…<br/>⚑debt_shifted_to_odric<br/>☮ 평화"])
  class n1 fin
  n2(["forged<br/>페넬이 영수증을 등불에 비춰 봅니다. 그…<br/>⚑debt_forged<br/>☮ 평화"])
  class n2 fin
  n3(["give_orso<br/>오르소의 얼굴에서 웃음이 굳습니다. 오르…<br/>⚑orso_given_to_house<br/>☮ 평화<br/>－동료"])
  class n3 fin
  n4(["fight<br/>페넬은 읽던 쪽에 끈을 끼우고 조용히 장…<br/>⚔ 전투"])
  class n4 fight
  n5(["settled<br/>「장부는 닫았어요. 저녁은 기다린답니다.…"])
  class n5 fin
  n0 -->|"1. 성공: 빚은 영주가 졌잖아요. 서명한 사…  설득 매력 DC 16 "| n1
  n0 -.->|"1. 실패: 빚은 영주가 졌잖아요. 서명한 사…"| n4
  n0 -->|"2. 성공: 여기 영수증이에요. 영주가 벌써 …  기만 매력 DC 15 "| n2
  n0 -.->|"2. 실패: 여기 영수증이에요. 영주가 벌써 …"| n4
  n0 -->|"🔒3.  오르소  이 사람으로 하죠. 오…"| n3
  n0 -->|"4. 장부 내려놔. 한 명도 못 데려가…"| n4
  n0 -->|"🔒5. 서명한 사람 앞으로 달아 두는 게…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/debt_collector.json:29` · 화자 수금 수사 페넬

> 「[smile]바르탄 영주님이 올해 헌납을 미루셨지요. 여러분 덕분에요. 저녁은 기다리지만 장부는 기다리지 않아요. 비어 있는 게 일흔 명분인데, 반쪽 해를 지닌 분이면 한 분으로도 남아요. 어느 분으로 적을까요?[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요. | 🎲 설득(매력) DC 16 | 성공 → [odric](#node-odric)<br>실패 → [fight](#node-fight)<br>실패 대답: 「서명은 영주님이 하셨지요. 그런데 미뤄진 건 여러분 때문이에요. 장부에는 미루게 한 분도 적는답니다.」 페넬이 읽던 쪽에 끈을 끼우고 장부를 덮습니다. 「[stern]'징수 곤란.' 이제 저녁이 직접 받으러 와요.[/stern]」 | 구현 완료 — 줄거리 시뮬레이션(black)* · 엔진 실행 | `36` |
| 2 | 여기 영수증이에요. 영주가 벌써 치렀어요. | 🎲 기만(매력) DC 15 | 성공 → [forged](#node-forged)<br>실패 → [fight](#node-fight)<br>실패 대답: 페넬은 영수증을 끝까지 읽더니 반듯하게 접어 당신에게 돌려줍니다. 「잘 쓰셨네요. 그런데 영수증은 저희가 드리는 거예요. 저는 이걸 써 드린 적이 없고요. '징수 곤란.' [slow]이제 저녁이 직접 받으러 와요.[/slow]」 | 구현 완료 — 엔진 실행 | `50` |
| 3 | [오르소] 이 사람으로 하죠. 오르소요. 반쪽 해도 있어요. | [동행: orso] | → [give_orso](#node-give_orso) | 구현 완료 — 엔진 실행 | `64` |
| 4 | 장부 내려놔. 한 명도 못 데려가. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `76` |
| 5 | 서명한 사람 앞으로 달아 두는 게 장부가 깔끔하지 않겠어요? | `suggested` | → [odric](#node-odric) | 구현 완료 — 줄거리 시뮬레이션(black)* · 엔진 실행 | `84` |

### node odric

`data/dialogues/debt_collector.json:87` · 화자 수금 수사 페넬 · **대화 끝**

> 「…맞는 말씀이네요. 서명은 영주님 것이니까요.」 페넬이 장부에서 한 줄을 긋고, 다른 쪽에 그대로 옮겨 적습니다. 「영주님 앞으로 일흔 명분, 이월. 다음 헌납을 서두르셔야겠어요.」

도착 효과: 깃발 켬: [`debt_shifted_to_odric`](../10_World_State_and_Flags/flags_def.md#debt_shifted_to_odric) / 평화: 수금 수사 페넬이(가) 중립이 됨

### node forged

`data/dialogues/debt_collector.json:104` · 화자 수금 수사 페넬 · **대화 끝**

> 페넬이 영수증을 등불에 비춰 봅니다. 그러고는 뒤집어서 한 번 더 비춰 봅니다. 「[wary]…서명이 조금 떨렸네요. 연세가 있으시니까요. 좋아요. 받은 걸로 적을게요.[/wary]」

도착 효과: 깃발 켬: [`debt_forged`](../10_World_State_and_Flags/flags_def.md#debt_forged) / 평화: 수금 수사 페넬이(가) 중립이 됨

### node give_orso

`data/dialogues/debt_collector.json:121` · 화자 수금 수사 페넬 · **대화 끝**

> 오르소의 얼굴에서 웃음이 굳습니다. 오르소: 「[surprise]…뭐? 하. 그래, 거래지. 나라도 그랬을 거야. [fade]아마.[/fade][/surprise]」 페넬은 그사이 벌써 적고 있습니다. 「낙인 있는 분, 한 분. 일흔 명분 완납.」 오르소가 메고 있던 류트를 당신에게 건넵니다. 오르소: 「[sad]이건 팔지 마. [slow]반음 낮은 줄 하나는 원래 그런 거야.[/slow][/sad]」

도착 효과: 깃발 켬: [`orso_given_to_house`](../10_World_State_and_Flags/flags_opqr.md#orso_given_to_house) / 평화: 수금 수사 페넬이(가) 중립이 됨 / 파티 이탈: 오르소 케인

### node fight

`data/dialogues/debt_collector.json:142` · 화자 수금 수사 페넬 · **대화 끝**

> 페넬은 읽던 쪽에 끈을 끼우고 조용히 장부를 덮습니다. 「[stern]'징수 곤란.' 이렇게 적으면 다음 칸은 제 소관이 아니에요. [slow]저녁이 직접 받으러 오거든요.[/slow][/stern]」

도착 효과: **전투 시작/적대**: 수금 수사 페넬와 그 세력

### node settled

`data/dialogues/debt_collector.json:155` · 화자 수금 수사 페넬 · **대화 끝**

> 「장부는 닫았어요. 저녁은 기다린답니다. 좋은 저녁 되세요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [odric](#node-odric) | greet「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받…」(성공) | 깃발 켬: [`debt_shifted_to_odric`](../10_World_State_and_Flags/flags_def.md#debt_shifted_to_odric)<br>평화: 수금 수사 페넬이(가) 중립이 됨 |
| [forged](#node-forged) | greet「여기 영수증이에요. 영주가 벌써 치렀어요.」(성공) | 깃발 켬: [`debt_forged`](../10_World_State_and_Flags/flags_def.md#debt_forged)<br>평화: 수금 수사 페넬이(가) 중립이 됨 |
| [give_orso](#node-give_orso) | greet「 오르소  이 사람으로 하죠. 오르소요. 반쪽 …」 | 깃발 켬: [`orso_given_to_house`](../10_World_State_and_Flags/flags_opqr.md#orso_given_to_house)<br>평화: 수금 수사 페넬이(가) 중립이 됨<br>파티 이탈: 오르소 케인 |
| [fight](#node-fight) ⚔ | greet「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받…」(실패) | **전투 시작/적대**: 수금 수사 페넬와 그 세력 |
| [settled](#node-settled) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`debt_shifted_to_odric`](../10_World_State_and_Flags/flags_def.md#debt_shifted_to_odric) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건<br>퀘스트 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) — 퀘스트 단계 odric (완료) |
| [`debt_forged`](../10_World_State_and_Flags/flags_def.md#debt_forged) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건<br>퀘스트 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) — 퀘스트 단계 forged (완료) |
| [`orso_given_to_house`](../10_World_State_and_Flags/flags_opqr.md#orso_given_to_house) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건<br>퀘스트 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) — 퀘스트 단계 orso (완료)<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 given (완료)<br>에필로그 `orso/orso_1` — 에필로그 장면<br>에필로그 `orso/orso_2` — 에필로그 장면<br>에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함) |

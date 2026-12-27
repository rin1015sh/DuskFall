# torvan_gate — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 6(조건 4, 판정 3) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/torvan_gate.json` |
| 기획 메모(원본 note_ko) | [C-토르방-3] 마지막 야영. 토르방이 관문을 지키러 가겠다 함. 보내기(torvan_held_gate) / 붙잡기(torvan_stayed_with_rine). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 50 | `last_night_seen` 그리고 꺼짐(`torvan_held_gate`) 그리고 꺼짐(`torvan_stayed_with_rine`) | `data/dialogues/torvan_gate.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/torvan_gate.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>토르방이 갑옷 끈을 확인합니다. 늘 두 …"]
  n1["bargain<br/>「…다섯 살 그대로. 아프지 않고. 영원…"]
  n2(["held<br/>「고맙다는 말은 살아서 돌아온 다음에 하…<br/>⚑torvan_held_gate<br/>－동료"])
  class n2 fin
  n3(["held_sorry<br/>「…맞는 말이다. 그래도 간다. 이번엔 …<br/>⚑torvan_held_gate<br/>－동료"])
  class n3 fin
  n4(["stayed<br/>토르방이 갑옷 끈을 하나 풀고, 또 하나…<br/>⚑torvan_stayed_with_rine"])
  class n4 fin
  n5(["stayed_party<br/>「…그래. 그 애 곁에 있으려면 꼭대기에…<br/>⚑torvan_stayed_with_rine"])
  class n5 fin
  n0 -->|"🔒1. 정원에서 왕이 한 약속, 아직 생…"| n1
  n0 -->|"2. 문은 맡길게요. 가요, 토르방."| n2
  n0 -->|"🔒3. 성공: 문 앞에는 다른 사람도 설 수 있…  설득 매력 DC 18 "| n4
  n0 -.->|"🔒3. 실패: 문 앞에는 다른 사람도 설 수 있…"| n3
  n0 -->|"🔒4. 성공: 묶인 사람들도 같이 풀어 줬잖아요…  설득 매력 DC 14 "| n4
  n0 -.->|"🔒4. 실패: 묶인 사람들도 같이 풀어 줬잖아요…"| n3
  n0 -->|"🔒5. 성공: 리네 곁에 있으려면 해를 잡는 손…  설득 매력 DC 16 "| n5
  n0 -.->|"🔒5. 실패: 리네 곁에 있으려면 해를 잡는 손…"| n3
  n1 -->|"1. 그 대답이면 됐어요."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/torvan_gate.json:22` · 화자 토르방 하르크

> 토르방이 갑옷 끈을 확인합니다. 늘 두 번이면 끝내던 사람이 오늘은 세 번째로 확인합니다. 「[stern]해가 지면 저 안 사람들이 다 한꺼번에 깬다. 관문으로 몰려들겠지. 15년 전처럼. …이번엔 문 앞에 누가 있어야 한다. [b]열어 두고[/b] 지키는 놈이.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 정원에서 왕이 한 약속, 아직 생각나요? | `bargain_for_torvan` | → [bargain](#node-bargain) | 구현 완료 — 엔진 실행 | `29` |
| 2 | 문은 맡길게요. 가요, 토르방. | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `39` |
| 3 | 문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이에요. | 꺼짐(`torvan_trusts_party`)<br>🎲 설득(매력) DC 18 | 성공 → [stayed](#node-stayed)<br>실패 → [held_sorry](#node-held_sorry)<br>실패 대답: 「다른 놈을 세우면, 겁날 때 닫는다. 나도 그랬으니까. 난 두 번은 안 닫는다. …이번엔 [b]내가[/b] 정한다.」 토르방이 끈을 당겨 보고, 같은 끈을 한 번 더 당겨 봅니다. 그러고는 자리에서 일어섭니다. 「됐다. …됐다. 고맙다는 말은 살아서 돌아온 다음에.」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, side, side_fight, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `48` |
| 4 | 묶인 사람들도 같이 풀어 줬잖아요. 한 번만 더 내 말 듣고, 리네한테 가요. | `torvan_trusts_party`<br>🎲 설득(매력) DC 14 | 성공 → [stayed](#node-stayed)<br>실패 → [held_sorry](#node-held_sorry)<br>실패 대답: 「그래. 그 줄은 같이 끊었지. 그래서 간다. 이번엔 더 많이 나온다. 막아서는 놈이 없어야 하고. …이번엔 [b]내가[/b] 정한다.」 토르방이 끈을 당겨 보고, 같은 끈을 한 번 더 당겨 봅니다. 그러고는 자리에서 일어섭니다. 「됐다. …됐다. 고맙다는 말은 살아서 돌아온 다음에.」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, side, side_fight, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `61` |
| 5 | 리네 곁에 있으려면 해를 잡는 손부터 막아야죠. 같이 올라가요. | `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`)<br>🎲 설득(매력) DC 16 | 성공 → [stayed_party](#node-stayed_party)<br>실패 → [held_sorry](#node-held_sorry)<br>실패 대답: 「해는 너희가 맡아라. 그 애는 관문 안에 있다. 깨면 문으로 뛸 거다. 그때 문이 [b]열려 있어야[/b] 한다. …이번엔 내가 정한다.」 토르방이 끈을 당겨 보고, 같은 끈을 한 번 더 당겨 봅니다. 그러고는 자리에서 일어섭니다. 「됐다. …됐다. 고맙다는 말은 살아서 돌아온 다음에.」 | 구현 완료 — 엔진 실행 | `78` |

### node bargain

`data/dialogues/torvan_gate.json:98` · 화자 토르방 하르크

> 「[sad]…다섯 살 그대로. 아프지 않고. [wave]영원히.[/wave][/sad]」 토르방이 칼을 꽉 쥡니다. 「[sad]밤마다 그 말을 듣는다. 깨면 싫다고 한다. 애는 [b]커야[/b] 한다. 이도 빠지고. 내가 늙는 것도 보고.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 대답이면 됐어요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「그래. 됐다.」 토르방이 고개를 끄덕이고 칼에서 손을 뗍니다. 「그럼 관문 얘기다. 해가 지면 다 한꺼번에 몰려나온다. 문 앞에 누가 있어야 한다. 열어 두고 지키는 놈이.」 | 구현 완료 — 엔진 실행 | `105` |

### node held

`data/dialogues/torvan_gate.json:114` · 화자 토르방 하르크 · **대화 끝**

> 「고맙다는 말은 살아서 돌아온 다음에 하지.」 토르방이 당신 손에 나무 말을 쥐여 줍니다. 「[smile]다리 네 개. [b]다 깎았다.[/b][/smile]」

조건부 대사 — `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`)일 때 위 글 대신:

> 「고맙다는 말은 살아서 돌아온 다음에 하지.」 토르방이 빈 주머니를 두드립니다. 나무 말을 넣고 다니던 자리입니다. 「[sad]다리 하나 남았다. 돌아와서 깎는다. …먼저 깨면 말해 줘라. [slow]문 앞에 있다고.[/slow][/sad]」

조건부 대사 — `torvan_daughter_woken`일 때 위 글 대신:

> 「고맙다는 말은 살아서 돌아온 다음에 하지.」 토르방이 리네의 손에 나무 말을 쥐여 줍니다. 「[smile]다리 네 개. [b]다 깎았다.[/b][/smile]」

도착 효과: 깃발 켬: [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate) / 파티 이탈: 토르방 하르크

### node held_sorry

`data/dialogues/torvan_gate.json:132` · 화자 토르방 하르크 · **대화 끝**

> 「[stern]…맞는 말이다. 그래도 간다. 이번엔 [b]내가[/b] 정한다.[/stern]」 토르방이 끈을 당겨 보고, 같은 끈을 한 번 더 당겨 봅니다. 그러고는 자리에서 일어섭니다. 「됐다. …됐다. 고맙다는 말은 살아서 돌아온 다음에.」

도착 효과: 깃발 켬: [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate) / 파티 이탈: 토르방 하르크

### node stayed

`data/dialogues/torvan_gate.json:150` · 화자 토르방 하르크 · **대화 끝**

> 토르방이 갑옷 끈을 하나 풀고, 또 하나를 풉니다. 손에는 나무 말이 들려 있습니다. 「[tired]…그래. 15년을 문만 지켰다. 하루쯤 안 지켜도 되겠지.[/tired]」

조건부 대사 — `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`)일 때 위 글 대신:

> 토르방이 가만히 불을 봅니다. 손은 비어 있습니다. 나무 말은 관문 마을에 있는 리네가 쥐고 있으니까요. 「…그래. 15년을 문만 지켰다. 하루쯤은 애 곁에 있어도 되겠지.」

조건부 대사 — `torvan_daughter_woken`일 때 위 글 대신:

> 갑옷 끈을 풀던 토르방의 손이 멈춥니다. 리네가 그의 무릎에 기대 잠들어 있습니다. 「…그래. 15년을 문만 지켰다. 하루쯤은 애 곁에 있어도 되겠지. [whisper]깨우지 마라.[/whisper]」

도착 효과: 깃발 켬: [`torvan_stayed_with_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_stayed_with_rine)

### node stayed_party

`data/dialogues/torvan_gate.json:164` · 화자 토르방 하르크 · **대화 끝**

> 「…그래. 그 애 곁에 있으려면 꼭대기에 가야지.」 관문 쪽만 보고 있던 토르방이 당신 쪽으로 몸을 돌립니다. 「가자. [b]칼 들고.[/b]」

도착 효과: 깃발 켬: [`torvan_stayed_with_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_stayed_with_rine)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [held](#node-held) | greet「문은 맡길게요. 가요, 토르방.」 | 깃발 켬: [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate)<br>파티 이탈: 토르방 하르크 |
| [held_sorry](#node-held_sorry) | greet「문 앞에는 다른 사람도 설 수 있어요. 아이 곁…」(실패) | 깃발 켬: [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate)<br>파티 이탈: 토르방 하르크 |
| [stayed](#node-stayed) | greet「문 앞에는 다른 사람도 설 수 있어요. 아이 곁…」(성공) | 깃발 켬: [`torvan_stayed_with_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_stayed_with_rine) |
| [stayed_party](#node-stayed_party) | greet「리네 곁에 있으려면 해를 잡는 손부터 막아야죠.…」(성공) | 깃발 켬: [`torvan_stayed_with_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_stayed_with_rine) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_held_gate`](../10_World_State_and_Flags/flags_stuv.md#torvan_held_gate) | 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 horse<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 held (완료)<br>에필로그 `torvan/torvan_3` — 에필로그 장면<br>에필로그 `torvan/torvan_4` — 에필로그 장면<br>에필로그 `torvan/torvan_5` — 에필로그 장면<br>에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함) |
| [`torvan_stayed_with_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_stayed_with_rine) | 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 stayed (완료)<br>에필로그 `torvan/torvan_6` — 에필로그 장면<br>에필로그 `torvan/torvan_7` — 에필로그 장면 |

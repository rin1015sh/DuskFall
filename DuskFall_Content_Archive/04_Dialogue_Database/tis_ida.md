# tis_ida — 과부 이다

| 항목 | 내용 |
|---|---|
| 화자 | 과부 이다 / Ida the Widow |
| 인물 | [과부 이다](../03_NPC_Database/ida.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 5(조건 2, 판정 0) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 5/8 방문 |
| 원본 | `data/dialogues/tis_ida.json` |
| 기획 메모(원본 note_ko) | [C-티스-1] 바르탄 캠프의 과부 이다. 티스가 예전에 '남편 목소리'를 팔았던 사람. 고백(tis_widow_told) 또는 한 번 더(tis_widow_voiced — 표식이 진짜 목소리를 끌어옴). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [과부 이다](../03_NPC_Database/ida.md)에게 말 걸기(칸 58,104) | 조건 없음(항상) | `data/maps/vartan_march.json:308` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tis_widow_told` | [after_told](#node-after_told) | `data/dialogues/tis_ida.json:12` |
| 2 | `tis_widow_voiced` | [after_voiced](#node-after_voiced) | `data/dialogues/tis_ida.json:18` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tis_ida.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" tis_widow_told "| n6
  S -->|" tis_widow_voiced "| n7
  n0["greet<br/>이다가 티스를 알아보고 두 손을 덥석 잡…"]
  n1["tis<br/>티스: 「…아, 네. 그랬죠.」 티스가 …"]
  n2(["told<br/>티스: 「그거… 저였어요. 제 목소리요.…<br/>⚑tis_widow_told<br/>금화-50"])
  class n2 fin
  n3(["knew<br/>이다가 순순히 웃습니다. 「네. 알아요.…<br/>⚑tis_widow_told"])
  class n3 fin
  n4(["voiced<br/>티스가 눈을 감고 숨을 고릅니다. 다음 …<br/>⚑tis_widow_voiced<br/>금화+20"])
  class n4 fin
  n5(["leave<br/>「아… 미안해요. 닮은 사람을.」"])
  class n5 fin
  n6(["after_told<br/>「티스 씨한테 안부 전해 줘요. 진짜 이…"])
  class n6 fin
  n7(["after_voiced<br/>이다가 젖은 눈으로 허공을 보며 웃고 있…"])
  class n7 fin
  n0 -->|"🔒1.  티스  (티스의 손이 굳는다)"| n1
  n0 -->|"2. 사람을 잘못 보셨어요."| n5
  n1 -->|"1. 티스, 이분한테는 사실대로 말해."| n2
  n1 -->|"🔒2. 이다 씨. 그 목소리가 누구 건지…"| n3
  n1 -->|"3. 티스, 해 드려. 한 번만 더."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tis_ida.json:27` · 화자 과부 이다

> 이다가 티스를 알아보고 두 손을 덥석 잡습니다. 「[smile]어머, 그때 그분이죠? 우리 바렌 목소리 들려준 분! 덕분에 일 년을 버텼어요. 정말로요.[/smile]」

자동 판정(숨은 굴림) 통찰 DC 14 성공 → 태그 [`ida_knows`](../10_World_State_and_Flags/flags_ghij.md#ida_knows), 덧붙는 글:

> 그런데 이다가 보는 곳은 티스의 얼굴이 아닙니다. 아까부터 티스의 목을, 목소리가 나오는 데를 보고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [티스] (티스의 손이 굳는다) | [동행: tis] | → [tis](#node-tis) | 구현 완료 — 줄거리 시뮬레이션(alt, black, x_erase) · 엔진 실행 | `46` |
| 2 | 사람을 잘못 보셨어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `56` |

### node tis

`data/dialogues/tis_ida.json:65` · 화자 과부 이다

> 티스: 「[smile]…아, 네. 그랬죠.[/smile]」 티스가 웃기는 하는데 반 박자 늦습니다. 이다는 잡은 손을 놓지 않습니다. 「염치없지만 한 번만 더 해 주실래요? 여기 떠나기 전에. 그 사람이 '이다야' 하고 부르는 거, [whisper]한 번만.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 티스, 이분한테는 사실대로 말해. | — | → [told](#node-told) | 구현 완료 — 엔진 실행 | `72` |
| 2 | 이다 씨. 그 목소리가 누구 건지, 이미 알고 계셨죠? | `ida_knows` | → [knew](#node-knew) | 구현 완료 — 줄거리 시뮬레이션(alt, black, x_erase) · 엔진 실행 | `79` |
| 3 | 티스, 해 드려. 한 번만 더. | — | → [voiced](#node-voiced) | 구현 완료 — 엔진 실행 | `89` |

### node told

`data/dialogues/tis_ida.json:98` · 화자 과부 이다 · **대화 끝**

> 티스: 「[sad]그거… 저였어요. 제 목소리요. 바렌 씨 목소리는 몰라요. 동네 사람들한테 말버릇 물어보고 흉내 낸 거예요. 돈은 돌려드릴게요.[/sad]」 티스가 주머니를 털어 돈을 내밀자, 이다는 그 손을 도로 감싸 쥡니다. 「[smile][b]알고 있었어요.[/b] 그 사람은 '이다야'라고 안 했거든요. '이다' 했지. 그래도 고마웠어요. 일 년을 살았으니까.[/smile]」

도착 효과: 깃발 켬: [`tis_widow_told`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_told) / 금화 -50

### node knew

`data/dialogues/tis_ida.json:116` · 화자 과부 이다 · **대화 끝**

> 이다가 순순히 웃습니다. 「[smile]네. 알아요. 거짓말이면 어때요, 듣는 동안은 부엌이 안 조용했는데.[/smile]」 티스가 뭐라고 말하려다 못 합니다. 농담도 나오지 않는 모양입니다. 「돈은 됐어요. 대신 진짜 이름 알려 줘요.」 티스: 「…티스예요. [slow]티스 마르로우.[/slow]」

도착 효과: 깃발 켬: [`tis_widow_told`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_told) / 경험치 +100(맵별 배율 적용)

### node voiced

`data/dialogues/tis_ida.json:117` · 화자 과부 이다 · **대화 끝**

> 티스가 눈을 감고 숨을 고릅니다. 다음 순간 티스의 입에서 낮은 남자 목소리가 나옵니다. 티스: 「'[wave]이다. 결혼식 날 내가 넘어졌을 때, 당신이 웃어서 다행이었어. 지금도 웃어.[/wave]'」 이다가 그 자리에 주저앉습니다. 「[surprise]그건… 누구한테도 말 안 한 건데.[/surprise]」 눈을 뜬 티스의 얼굴이 하얗게 질려 있습니다. 티스: 「[tremble]나 그런 말 준비 안 했어요.[/tremble]」 당신은 티스의 장갑 밑에서 호박빛이 천천히 식어 가는 것을 봅니다.

도착 효과: 깃발 켬: [`tis_widow_voiced`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_voiced) / 금화 +20

### node leave

`data/dialogues/tis_ida.json:135` · 화자 과부 이다 · **대화 끝**

> 「[sad]아… 미안해요. 닮은 사람을.[/sad]」

### node after_told

`data/dialogues/tis_ida.json:143` · 화자 과부 이다 · **대화 끝**

> 「티스 씨한테 안부 전해 줘요. 진짜 이름으로요.」

### node after_voiced

`data/dialogues/tis_ida.json:151` · 화자 과부 이다 · **대화 끝**

> 이다가 젖은 눈으로 허공을 보며 웃고 있습니다. 당신이 불러도 돌아보지 않습니다. 아직 그 목소리를 듣고 있는 모양입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [told](#node-told) | greet「 티스  (티스의 손이 굳는다)」 → tis「티스, 이분한테는 사실대로 말해.」 | 깃발 켬: [`tis_widow_told`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_told)<br>금화 -50 |
| [knew](#node-knew) | greet「 티스  (티스의 손이 굳는다)」 → tis「이다 씨. 그 목소리가 누구 건지, 이미 알고 …」 | 깃발 켬: [`tis_widow_told`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_told)<br>경험치 +100(맵별 배율 적용) |
| [voiced](#node-voiced) | greet「 티스  (티스의 손이 굳는다)」 → tis「티스, 해 드려. 한 번만 더.」 | 깃발 켬: [`tis_widow_voiced`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_voiced)<br>금화 +20 |
| [leave](#node-leave) | greet「사람을 잘못 보셨어요.」 | 변화 없음 |
| [after_told](#node-after_told) | 바로 | 변화 없음 |
| [after_voiced](#node-after_voiced) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ida_knows`](../10_World_State_and_Flags/flags_ghij.md#ida_knows) | 이 대화 안에서만 쓰임 |
| [`tis_widow_told`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_told) | 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 told |
| [`tis_widow_voiced`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_voiced) | 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 2 — 선택지 조건<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 voiced |

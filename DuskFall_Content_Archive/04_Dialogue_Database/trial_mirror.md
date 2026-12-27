# trial_mirror — 거울 속의 나

| 항목 | 내용 |
|---|---|
| 화자 | 거울 속의 나 / The One in the Mirror |
| 인물 | [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md) |
| 상태 | **구현 완료** |
| 맵 | [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 15(조건 2, 판정 1) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 0/10 방문 |
| 원본 | `data/dialogues/trial_mirror.json` |
| 기획 메모(원본 note_ko) | 해 없는 시험 넷째 방 — 무기를 내려놓거나(tl_mirror_done) 싸운다. 싸움은 한 라운드 동안 때리지 않으면 끝난다(trials.gd). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)에게 말 걸기(칸 39,36) | `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`) | `data/maps/sunless_trial.json:17` |
| 구역 진입: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 구역 「거울 앞의 나」(`tl_mirror`) · 조건이 맞는 동안 되풀이 · 우선순위 20 | 꺼짐(`tl_mirror_done`) | `data/dialogues/trial_mirror.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/trial_mirror.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>거울 앞에 당신이 서 있습니다. 같은 얼…"]
  n1["who<br/>「넌 누구야?」 당신의 목소리입니다. 대…"]
  n2["who2<br/>「내가 먼저 물었어.」 둘 다 조금 웃었…"]
  n3["me<br/>그가 따라 하지 않습니다. 당신의 손을 …<br/>⚑tl_mirror_read"]
  n4["copy<br/>발을 구르면 발을 구르고, 주먹을 쥐면 …<br/>⚑tl_mirror_read"]
  n5["blind<br/>눈을 마주 보고 있으니 어지럽습니다. 누…"]
  n6["again<br/>그가 당신을 기다립니다. 정확히는, 당신…"]
  n7(["lay<br/>쇠가 돌바닥에 닿는 소리가 두 번 납니다…<br/>⚑tl_mirror_done"])
  class n7 fin
  n8(["fight<br/>당신이 무기를 뽑습니다. 그도 같은 무기…<br/>⚑tl_mirror_seen<br/>⚑tl_mirror_fought<br/>⚔ 전투"])
  class n8 fight
  n9(["leave<br/>당신이 물러서자 그도 물러섭니다. 거울은…"])
  class n9 fin
  n0 -->|"1. 넌 누구야?"| n1
  n0 -->|"2. 성공: (어디까지 따라 하는지 지켜본다)  통찰 지혜 DC 13 "| n4
  n0 -.->|"2. 실패: (어디까지 따라 하는지 지켜본다)"| n5
  n0 -->|"🔒3. (무기를 바닥에 내려놓는다)"| n7
  n0 -->|"4. (무기를 뽑는다)"| n8
  n0 -->|"5. (거울에서 물러난다)"| n9
  n1 -->|"1. 내가 먼저 물었어."| n2
  n1 -->|"2. 너는 나야."| n3
  n1 -->|"3. (다른 방법을 찾는다)"| n6
  n2 -->|"1. (다른 방법을 찾는다)"| n6
  n3 -->|"1. (다른 방법을 찾는다)"| n6
  n4 -->|"1. (그럼 다시 해 보자)"| n6
  n5 -->|"1. (고개를 젓고 물러난다)"| n9
  n6 -->|"🔒1. (무기를 바닥에 내려놓는다)"| n7
  n6 -->|"2. (무기를 뽑는다)"| n8
  n6 -->|"3. (거울에서 물러난다)"| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/trial_mirror.json:10` · 화자 거울 속의 나

> 거울 앞에 당신이 서 있습니다. 같은 얼굴에 같은 상처까지 있습니다. 당신이 고개를 기울이자 그도 기울입니다. 딱 한 박자 늦게.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 넌 누구야? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (어디까지 따라 하는지 지켜본다) | 🎲 통찰(지혜) DC 13 | 성공 → [copy](#node-copy)<br>실패 → [blind](#node-blind) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (무기를 바닥에 내려놓는다) | (`tl_verse_four` 또는 `tl_mirror_fought` 또는 `tl_mirror_read`) | → [lay](#node-lay) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (무기를 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `10` |
| 5 | (거울에서 물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node who

`data/dialogues/trial_mirror.json:11` · 화자 거울 속의 나

> 「넌 누구야?」 당신의 목소리입니다. 대답을 기다리는 표정까지 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내가 먼저 물었어. | — | → [who2](#node-who2) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 너는 나야. | — | → [me](#node-me) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (다른 방법을 찾는다) | — | → [again](#node-again) | 구현 완료 — 엔진 실행 | `11` |

### node who2

`data/dialogues/trial_mirror.json:12` · 화자 거울 속의 나

> 「내가 먼저 물었어.」 [grin]둘 다 조금 웃었습니다.[/grin] 누가 먼저였는지는 모르겠습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 방법을 찾는다) | — | → [again](#node-again) | 구현 완료 — 엔진 실행 | `12` |

### node me

`data/dialogues/trial_mirror.json:13` · 화자 거울 속의 나

> 그가 따라 하지 않습니다. 당신의 손을 봅니다. 무기를 쥔 손을.

도착 효과: 깃발 켬: [`tl_mirror_read`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_read)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 방법을 찾는다) | — | → [again](#node-again) | 구현 완료 — 엔진 실행 | `13` |

### node copy

`data/dialogues/trial_mirror.json:14` · 화자 거울 속의 나

> 발을 구르면 발을 구르고, 주먹을 쥐면 주먹을 쥡니다. 당신이 하지 않은 일은 하나도 하지 않습니다. 그렇다면 [b]먼저 때릴 리도 없습니다.[/b]

도착 효과: 깃발 켬: [`tl_mirror_read`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_read)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그럼 다시 해 보자) | — | → [again](#node-again) | 구현 완료 — 엔진 실행 | `14` |

### node blind

`data/dialogues/trial_mirror.json:15` · 화자 거울 속의 나

> 눈을 마주 보고 있으니 어지럽습니다. 누가 누구를 따라 하는지 헷갈리기 시작합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 젓고 물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node again

`data/dialogues/trial_mirror.json:16` · 화자 거울 속의 나

> 그가 당신을 기다립니다. 정확히는, 당신이 무엇을 할지를 기다립니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (무기를 바닥에 내려놓는다) | (`tl_verse_four` 또는 `tl_mirror_fought` 또는 `tl_mirror_read`) | → [lay](#node-lay) | 구현 완료 — 엔진 실행 | `16` |
| 2 | (무기를 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `16` |
| 3 | (거울에서 물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `16` |

### node lay

`data/dialogues/trial_mirror.json:17` · 화자 거울 속의 나 · **대화 끝**

> 쇠가 돌바닥에 닿는 소리가 두 번 납니다. 그가 빈손을 내밀고, 당신도 내밉니다. 손끝이 닿은 자리는 차가운 유리입니다. 거울에는 이제 당신 혼자 있고, 등 뒤에서 빛 조각이 켜집니다.

도착 효과: 깃발 켬: [`tl_mirror_done`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_done) / 경험치 +300(맵별 배율 적용) / 동료 관계(본 일의 표식): 자비(`mercy`)

### node fight

`data/dialogues/trial_mirror.json:18` · 화자 거울 속의 나 · **대화 끝**

> 당신이 무기를 뽑습니다. 그도 같은 무기를, 같은 손으로 뽑습니다. [drop]이번에는 늦지 않았습니다.[/drop]

도착 효과: 깃발 켬: [`tl_mirror_seen`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_seen) / 깃발 켬: [`tl_mirror_fought`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_fought) / **전투 시작/적대**: 세력 `tl_mirror`

### node leave

`data/dialogues/trial_mirror.json:19` · 화자 거울 속의 나 · **대화 끝**

> 당신이 물러서자 그도 물러섭니다. 거울은 급할 것이 없습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [lay](#node-lay) | greet「(무기를 바닥에 내려놓는다)」 | 깃발 켬: [`tl_mirror_done`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_done)<br>경험치 +300(맵별 배율 적용)<br>동료 관계(본 일의 표식): 자비(`mercy`) |
| [fight](#node-fight) ⚔ | greet「(무기를 뽑는다)」 | 깃발 켬: [`tl_mirror_seen`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_seen)<br>깃발 켬: [`tl_mirror_fought`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_fought)<br>**전투 시작/적대**: 세력 `tl_mirror` |
| [leave](#node-leave) | greet「(거울에서 물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tl_mirror_read`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_read) | 이 대화 안에서만 쓰임 |
| [`tl_mirror_done`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_done) | [해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)(`tl_reflection`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` — 장치 사용 조건 |
| [`tl_mirror_seen`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_seen) | [해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)(`tl_reflection`) — 인물·적 등장 조건 |
| [`tl_mirror_fought`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_fought) | 이 대화 안에서만 쓰임 |

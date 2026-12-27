# sayra_gate — 사이라 벨

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 벨 / Sayra Bell |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/sayra_gate.json` |
| 기획 메모(원본 note_ko) | [C-사이라-2] 일곱째 관문 광장. 굳은 리네 앞 — 15년 전 그 아이의 손을 놓은 것이 사이라. 토르방에게 고백할지. 리네가 이미 깨어났으면 greet_empty(아이가 서 있던 자리)에서 시작. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 구역 「rine_spot」(`rine_spot`) · 필요한 인물 `sayra` | [동행: sayra] 그리고 꺼짐(`sayra_let_go_revealed`) | `data/dialogues/sayra_gate.json:184` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`torvan_daughter_woken` 또는 `seventh_anchor_cut`) | [greet_empty](#node-greet_empty) | `data/dialogues/sayra_gate.json:194` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sayra_gate.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( torvan_daughter_woken  또는  seventh_anc…"| n1
  n0["greet<br/>관문 광장에 굳은 아이가 하나 서 있습니…"]
  n1["greet_empty<br/>관문 광장을 지나던 사이라가 아무것도 없…"]
  n2["know<br/>「옆집 애야. 다섯 살. 그날 저녁에 해…<br/>⚑sayra_let_go_revealed"]
  n3["torvan<br/>갑옷 끈을 만지던 토르방의 손이 멎어 있…"]
  n4(["forgive<br/>토르방이 문을 봅니다. 그러고 나서 사이…<br/>⚑sayra_confessed_torvan<br/>⚑sayra_forgiven"])
  class n4 fin
  n5(["cold<br/>토르방: 「…문은 내가 닫았다. 그건 안…<br/>⚑sayra_confessed_torvan"])
  class n5 fin
  n6(["comfort<br/>「다들 그래. 근데 놓는 순간을 내 손이…<br/>⚑sayra_confessed_player"])
  class n6 fin
  n7(["kept<br/>「고마워. …아니. 이건 고마워하면 안 …<br/>⚑sayra_kept_rine_secret"])
  class n7 fin
  n0 -->|"1. 아는 애야?"| n2
  n1 -->|"1. 아는 애야?"| n2
  n2 -->|"🔒1. (토르방이 사이라를 본다)"| n3
  n2 -->|"2. 네 잘못 아니야."| n6
  n2 -->|"3. 아무한테도 말 안 할게."| n7
  n3 -->|"1. 성공: 토르방, 그 손을 놓게 만든 건 …  설득 매력 DC 14 "| n4
  n3 -.->|"1. 실패: 토르방, 그 손을 놓게 만든 건 …"| n5
  n3 -->|"2. (두 사람을 둔다)"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sayra_gate.json:13` · 화자 사이라 벨

> 관문 광장에 굳은 아이가 하나 서 있습니다. 그 앞에서 걸음을 멈춘 사이라의 손에서 활이 미끄러져 떨어집니다. 「[surprise][whisper]…리네.[/whisper] 리네잖아. 손이 아직… [tremble]뻗고 있어.[/tremble][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아는 애야? | — | → [know](#node-know) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `20` |

### node greet_empty

`data/dialogues/sayra_gate.json:29` · 화자 사이라 벨

> 관문 광장을 지나던 사이라가 아무것도 없는 자리 앞에서 멈춥니다. 자세히 보니 먼지 위에 작은 발자국 둘이 문 쪽을 향해 나 있습니다. 사이라의 손에서 활이 미끄러져 떨어집니다. 「…여기였어. 리네가 여기 서 있었어. 15년을, [fade]손을 뻗고…[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아는 애야? | — | → [know](#node-know) | 구현 완료 — 엔진 실행 | `36` |

### node know

`data/dialogues/sayra_gate.json:45` · 화자 사이라 벨

> 「옆집 애야. 다섯 살. 그날 저녁에 해가 이상해져서 다들 관문으로 뛰는데, 내가 손을 잡고 뛰었어. 난 열네 살이었고. 문이 닫히고 있었어. 틈이 [fade]딱 한 사람…[/fade]」 사이라가 숨을 들이쉽니다. 「[sad][drop]놨어.[/drop] 시발, 내가 놨어. 그래서 나는 나갔고, 리네는 여기 남았어.[/sad]」

도착 효과: 깃발 켬: [`sayra_let_go_revealed`](../10_World_State_and_Flags/flags_stuv.md#sayra_let_go_revealed)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방이 사이라를 본다) | [동행: torvan] | → [torvan](#node-torvan) | 구현 완료 — 엔진 실행 | `58` |
| 2 | 네 잘못 아니야. | — | → [comfort](#node-comfort) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `68` |
| 3 | 아무한테도 말 안 할게. | — | → [kept](#node-kept) | 구현 완료 — 엔진 실행 | `77` |

### node torvan

`data/dialogues/sayra_gate.json:88` · 화자 사이라 벨

> 갑옷 끈을 만지던 토르방의 손이 멎어 있습니다. 토르방: 「[stern]그 틈. 내가 닫던 문이다. [b]그 애는 내 딸이다.[/b][/stern]」 사이라의 얼굴에서 핏기가 싹 가십니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 토르방, 그 손을 놓게 만든 건 당신이 닫던 문이에요. | 🎲 설득(매력) DC 14 | 성공 → [forgive](#node-forgive)<br>실패 → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `95` |
| 2 | (두 사람을 둔다) | — | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `110` |

### node forgive

`data/dialogues/sayra_gate.json:119` · 화자 사이라 벨 · **대화 끝**

> 토르방이 문을 봅니다. 그러고 나서 사이라를 봅니다. 토르방: 「손을 놓은 건 네가 아니다. [b]문을 닫은 건 나다.[/b] 열네 살짜리가 문보다 무거운 걸 들 순 없지.」 그 말에 사이라가 무릎을 꿇습니다. 토르방이 떨어진 활을 주워 건넵니다. 토르방: 「[stern]일어서라.[/stern]」

도착 효과: 깃발 켬: [`sayra_confessed_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_torvan) / 깃발 켬: [`sayra_forgiven`](../10_World_State_and_Flags/flags_stuv.md#sayra_forgiven) / 경험치 +200(맵별 배율 적용)

### node cold

`data/dialogues/sayra_gate.json:141` · 화자 사이라 벨 · **대화 끝**

> 토르방: 「[stern]…문은 내가 닫았다. 그건 안다. [slow]지금은 그 말밖에 못 하겠다.[/slow][/stern]」 토르방이 돌아섭니다. 사이라는 떨어진 활을 줍지 않습니다.

도착 효과: 깃발 켬: [`sayra_confessed_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_torvan)

### node comfort

`data/dialogues/sayra_gate.json:155` · 화자 사이라 벨 · **대화 끝**

> 「[sad]다들 그래. 근데 놓는 순간을 내 손이 기억해. 그건 못 지워. …그래도 말은 했네. 15년 만에.[/sad]」 사이라가 왼손 장갑을 고쳐 낍니다.

도착 효과: 깃발 켬: [`sayra_confessed_player`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_player)

### node kept

`data/dialogues/sayra_gate.json:169` · 화자 사이라 벨 · **대화 끝**

> 「[sad]고마워. …아니. 이건 고마워하면 안 되는 거잖아.[/sad]」 사이라가 떨어뜨렸던 활을 줍습니다.

도착 효과: 깃발 켬: [`sayra_kept_rine_secret`](../10_World_State_and_Flags/flags_stuv.md#sayra_kept_rine_secret)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [forgive](#node-forgive) | greet_empty「아는 애야?」 → know「(토르방이 사이라를 본다)」 → torvan「토르방, 그 손을 놓게 만든 건 당신이 닫던 문…」(성공) | 깃발 켬: [`sayra_confessed_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_torvan)<br>깃발 켬: [`sayra_forgiven`](../10_World_State_and_Flags/flags_stuv.md#sayra_forgiven)<br>경험치 +200(맵별 배율 적용) |
| [cold](#node-cold) | greet_empty「아는 애야?」 → know「(토르방이 사이라를 본다)」 → torvan「토르방, 그 손을 놓게 만든 건 당신이 닫던 문…」(실패) | 깃발 켬: [`sayra_confessed_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_torvan) |
| [comfort](#node-comfort) | greet_empty「아는 애야?」 → know「네 잘못 아니야.」 | 깃발 켬: [`sayra_confessed_player`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_player) |
| [kept](#node-kept) | greet_empty「아는 애야?」 → know「아무한테도 말 안 할게.」 | 깃발 켬: [`sayra_kept_rine_secret`](../10_World_State_and_Flags/flags_stuv.md#sayra_kept_rine_secret) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sayra_let_go_revealed`](../10_World_State_and_Flags/flags_stuv.md#sayra_let_go_revealed) | 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건<br>대화 [sayra_last/greet](../04_Dialogue_Database/sayra_last.md#node-greet) 선택지 2 — 선택지 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 let_go |
| [`sayra_confessed_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_torvan) | 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건<br>대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 told_torvan |
| [`sayra_forgiven`](../10_World_State_and_Flags/flags_stuv.md#sayra_forgiven) | 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건<br>대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 2 — 선택지 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 forgiven<br>에필로그 `sayra/sayra_3` — 에필로그 장면 |
| [`sayra_confessed_player`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_player) | 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 told_me |
| [`sayra_kept_rine_secret`](../10_World_State_and_Flags/flags_stuv.md#sayra_kept_rine_secret) | 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 4 — 선택지 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 kept_rine |

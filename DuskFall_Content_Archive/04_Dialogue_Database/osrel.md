# osrel — 부원장 오스렐

| 항목 | 내용 |
|---|---|
| 화자 | 부원장 오스렐 / Vice-Director Osrel |
| 인물 | [천문원장 오스렐](../03_NPC_Database/osrel.md) |
| 상태 | **구현 완료** |
| 맵 | [옛 천문관](../02_World_and_Maps/old_observatory.md) |
| 태도 | hostile |
| 규모 | 노드 3 · 선택지 4(조건 1, 판정 2) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/osrel.json` |
| 기획 메모(원본 note_ko) | [2-09] 계산실의 부원장 오스렐. 이세른이 기억을 되찾았을 때만 말이 통한다. 역사·비전 DC 15 — 성공하면 물러남(osrel_withdrew), 실패하면 전투. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [옛 천문관](../02_World_and_Maps/old_observatory.md) 구역 「calc_room」(`calc_room`) · 필요한 인물 `osrel` · 우선순위 5 | `isern_memory_restored` 그리고 [동행: isern] 그리고 꺼짐(`dead_osrel`) | `data/dialogues/osrel.json:12` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/osrel.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>벽을 긁던 분필 소리가 멎습니다. 벽을 …"]
  n1(["yield<br/>이세른: 「오스렐. 네 셈은 맞았어. 틀…<br/>⚑osrel_withdrew<br/>☮ 평화"])
  class n1 fin
  n2(["refuse<br/>「아니야. 아니야! 넌 이세른이 아니야.…<br/>⚔ 전투"])
  class n2 fight
  n0 -->|"1. 성공: 그날 일곱 점을 잰 기록을 봤어요…  역사 지능 DC 15 "| n1
  n0 -.->|"1. 실패: 그날 일곱 점을 잰 기록을 봤어요…"| n2
  n0 -->|"2. 성공: 두려운 건 식이 아니라 답이잖아요…  비전학 지능 DC 15 "| n1
  n0 -.->|"2. 실패: 두려운 건 식이 아니라 답이잖아요…"| n2
  n0 -->|"3. 분필 내려놔. (무기를 뽑는다)"| n2
  n0 -->|"🔒4. (벽의 옛 글을 소리 내어 끝까지…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/osrel.json:24` · 화자 부원장 오스렐

> 벽을 긁던 분필 소리가 멎습니다. 벽을 보고 있던 엘프가 천천히 돌아섭니다. 얼마나 썼는지 손끝이 온통 하얗습니다. 「[surprise]…이세른? 계산이 틀렸어. [tremble]틀렸다고.[/tremble] 15년째 다시 하고 있는데, 답이 같아.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그날 일곱 점을 잰 기록을 봤어요. 당신 셈은 처음부터 맞았어요. | 🎲 역사(지능) DC 15 | 성공 → [yield](#node-yield)<br>실패 → [refuse](#node-refuse)<br>실패 대답: 「맞았다고? 처음부터? [tremble]그럼 그 답도 맞다는 거잖아.[/tremble] 아니야. 넌 이세른이 아니야. 이세른이라면 틀렸다고 했을 거야.」 벽의 숫자들이 황혼빛으로 타오릅니다. 「[shout]지우지 마! 거의 다 됐어![/shout]」 | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `31` |
| 2 | 두려운 건 식이 아니라 답이잖아요. 절반이라는 답. | 🎲 비전학(지능) DC 15 | 성공 → [yield](#node-yield)<br>실패 → [refuse](#node-refuse)<br>실패 대답: 절반이라는 말에 오스렐이 두 귀를 막습니다. 귓가에 분필 가루가 하얗게 묻습니다. 「[fear][shake]그 숫자 말하지 마.[/shake] 한 번만 더 하면 다르게 나와. 이세른이라면 틀렸다고 했을 거야. 넌 이세른이 아니야![/fear]」 벽의 숫자들이 황혼빛으로 타오릅니다. 「[shout]지우지 마! 거의 다 됐어![/shout]」 | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `46` |
| 3 | 분필 내려놔. (무기를 뽑는다) | — | → [refuse](#node-refuse)<br>대답(도착 글 대신): 오스렐이 분필을 가슴에 끌어안고 벽을 막아섭니다. 「이걸 놓으면 누가 마저 풀어. [tremble]아니야. 아니야![/tremble] 이세른이라면 그런 말 안 해.」 등 뒤에서 벽의 숫자들이 황혼빛으로 타오릅니다. 「[shout]지우지 마! 거의 다 됐어![/shout]」 | 구현 완료 — 줄거리 시뮬레이션(fight, x_erase)* · 엔진 실행 | `60` |
| 4 | (벽의 옛 글을 소리 내어 끝까지 읽는다) …여기까지, 틀린 데가 없어요. | (`ancient_text` 또는 `any_creature`) | → [yield](#node-yield) | 구현 완료 — 줄거리 시뮬레이션(king, leave, seat, talk, x_rite, x_walk)* · 엔진 실행 | `68` |

### node yield

`data/dialogues/osrel.json:71` · 화자 부원장 오스렐 · **대화 끝**

> 이세른: 「오스렐. 네 셈은 맞았어. [slow]틀린 건 그걸 자랑스러워한 나야.[/slow]」 오스렐이 분필을 떨어뜨리고 소리 없이 웁니다. 다른 마법사들의 손도 하나둘 멎습니다. 「[tired]…그럼 이제, [whisper]그만 써도 되나.[/whisper][/tired]」 그러고는 벽에서 물러나 바닥에 주저앉습니다.

도착 효과: 깃발 켬: [`osrel_withdrew`](../10_World_State_and_Flags/flags_opqr.md#osrel_withdrew) / 평화: 천문원장 오스렐이(가) 중립이 됨

### node refuse

`data/dialogues/osrel.json:88` · 화자 부원장 오스렐 · **대화 끝**

> 「[angry]아니야. [tremble]아니야![/tremble] 넌 이세른이 아니야. 이세른이라면 틀렸다고 했을 거야.[/angry]」 벽의 숫자들이 황혼빛으로 타오릅니다. 「[shout]지우지 마! 거의 다 됐어![/shout]」

도착 효과: **전투 시작/적대**: 천문원장 오스렐와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [yield](#node-yield) | greet「그날 일곱 점을 잰 기록을 봤어요. 당신 셈은 …」(성공) | 깃발 켬: [`osrel_withdrew`](../10_World_State_and_Flags/flags_opqr.md#osrel_withdrew)<br>평화: 천문원장 오스렐이(가) 중립이 됨 |
| [refuse](#node-refuse) ⚔ | greet「그날 일곱 점을 잰 기록을 봤어요. 당신 셈은 …」(실패) | **전투 시작/적대**: 천문원장 오스렐와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`osrel_withdrew`](../10_World_State_and_Flags/flags_opqr.md#osrel_withdrew) | ⚠ 쓰는 곳 없음 |

# gate_villager — 관문 마을 사람

| 항목 | 내용 |
|---|---|
| 화자 | 관문 마을 사람 / Gate Villager |
| 인물 | [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) |
| 상태 | **구현 완료** |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 2(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/gate_villager.json` |
| 기획 메모(원본 note_ko) | [2-13] 깨어난 관문 마을 사람(닻을 끊은 뒤). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)에게 말 걸기(칸 38,55) | `seventh_anchor_cut` | `data/maps/seventh_gate.json:797` |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)에게 말 걸기(칸 42,53) | `seventh_anchor_cut` | `data/maps/seventh_gate.json:809` |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)에게 말 걸기(칸 33,46) | `seventh_anchor_cut` | `data/maps/seventh_gate.json:821` |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)에게 말 걸기(칸 47,46) | `seventh_anchor_cut` | `data/maps/seventh_gate.json:833` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gate_villager.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>마을 사람이 빵을 쪼개 옆 사람에게 나눠…"]
  n1(["go<br/>「문이 열렸으니 나가야죠. 근데 다들 문…"])
  class n1 fin
  n2(["bye<br/>「당신들도요. 손등이 빛나네요. 예쁘다고…"])
  class n2 fin
  n0 -->|"1. 이제 어디로 갈 거예요?"| n1
  n0 -->|"2. 빵 식기 전에 드세요. 몸조심하고…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gate_villager.json:13` · 화자 관문 마을 사람

> 마을 사람이 빵을 쪼개 옆 사람에게 나눠 주다가 당신을 봅니다. 「[smile]빵이 아직 따뜻해요. 15년 됐다는데. 해가 조금 내려갔죠? 나만 그렇게 보이나.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 어디로 갈 거예요? | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `20` |
| 2 | 빵 식기 전에 드세요. 몸조심하고요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `27` |

### node go

`data/dialogues/gate_villager.json:36` · 화자 관문 마을 사람 · **대화 끝**

> 「[sad]문이 열렸으니 나가야죠. 근데 다들 문 앞까지 갔다가 돌아와요. 빵 두고 왔다, 문 안 잠갔다, 하면서요. …밖에서 우리를 기다린 사람이 있을까요?[/sad]」

### node bye

`data/dialogues/gate_villager.json:44` · 화자 관문 마을 사람 · **대화 끝**

> 「당신들도요. 손등이 빛나네요. 예쁘다고 하면 안 되는 거죠?」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [go](#node-go) | greet「이제 어디로 갈 거예요?」 | 변화 없음 |
| [bye](#node-bye) | greet「빵 식기 전에 드세요. 몸조심하고요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

# gd_ruo — 루오

| 항목 | 내용 |
|---|---|
| 화자 | 루오 / Ruo |
| 인물 | [루오](../03_NPC_Database/amber_fields__gd_ruo.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 3(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/gd_ruo.json` |
| 기획 메모(원본 note_ko) | 문을 닫은 날에 먼저 나간 사람 — 뒤에 할머니가 있던 아이. 스물둘이 됐다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [루오](../03_NPC_Database/amber_fields__gd_ruo.md)에게 말 걸기(칸 151,134) | `gd_out_ruo` | `data/maps/amber_fields.json:1491` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `seventh_anchor_cut` | [open](#node-open) | `data/dialogues/gd_ruo.json:13` |
| 2 | [동행: torvan] | [torvan](#node-torvan) | `data/dialogues/gd_ruo.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gd_ruo.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" seventh_anchor_cut "| n4
  S -->|" 동행: torvan "| n2
  n0["greet<br/>젊은 남자가 관문 쪽 길을 보며 앉아 있…"]
  n1(["how<br/>「하사 아저씨가 저를 옆구리에 끼고 뛰었…"])
  class n1 fin
  n2["torvan<br/>길가에 앉은 젊은 남자가 토르방을 올려다…"]
  n3(["torvan2<br/>토르방이 그 옆에 앉습니다. 둘 다 길을…"])
  class n3 fin
  n4(["open<br/>루오 옆에 회색 숄을 두른 할머니가 앉아…"])
  class n4 fin
  n0 -->|"1. 어떻게 헤어졌어요?"| n1
  n2 -->|"1. (기다린다)"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gd_ruo.json:27` · 화자 루오

> 젊은 남자가 관문 쪽 길을 보며 앉아 있습니다. 「할머니 기다려요. 일곱 살 때 헤어졌는데, 저 길로밖에 못 나오시거든요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어떻게 헤어졌어요? | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `34` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `41` |

### node how

`data/dialogues/gd_ruo.json:49` · 화자 루오 · **대화 끝**

> 「하사 아저씨가 저를 옆구리에 끼고 뛰었어요. 할머니가 뒤에 있다고 세 번 말했는데, 세 번 다 '알았다'고 했어요.」

### node torvan

`data/dialogues/gd_ruo.json:57` · 화자 루오

> 길가에 앉은 젊은 남자가 토르방을 올려다봅니다. 루오: 「할머니가 뒤에 있다고 했잖아요.」 인사도 없습니다. 루오: 「세 번 말했어요.」 토르방: 「…알았다고 했지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (기다린다) | — | → [torvan2](#node-torvan2) | 구현 완료 — 엔진 실행 | `64` |

### node torvan2

`data/dialogues/gd_ruo.json:73` · 화자 루오 · **대화 끝**

> 토르방이 그 옆에 앉습니다. 둘 다 길을 봅니다. 루오: 「회색 숄이에요. 나오시면요.」 토르방: 「회색. 알았다.」 이번에는 한 번 더 말합니다. 토르방: 「회색 숄.」

### node open

`data/dialogues/gd_ruo.json:81` · 화자 루오 · **대화 끝**

> 루오 옆에 회색 숄을 두른 할머니가 앉아 사과를 깎고 있습니다. 할머니: 「루오 아버지인가? 우리 루오 못 봤수?」 루오가 사과 한 쪽을 받아 듭니다. 루오: 「…조금 있으면 와요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [how](#node-how) | greet「어떻게 헤어졌어요?」 | 변화 없음 |
| [torvan2](#node-torvan2) | torvan「(기다린다)」 | 변화 없음 |
| [open](#node-open) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

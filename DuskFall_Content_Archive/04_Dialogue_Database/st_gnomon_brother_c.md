# st_gnomon_brother_c — 저녁의 수사

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 수사 / Brother of Evening |
| 인물 | [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_gnomon_brother_c.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md)에게 말 걸기(칸 152,10) | `bruna_voice_embraced` | `data/maps/gnomon.json:652` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_gnomon_brother_c.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「노래를 안 하십니다. 그분이요. 쉼터에…"]
  n1["q0<br/>제단 앞의 등이 아주 조금 움직입니다. …"]
  n0 -->|"1. (한 소절 흥얼거린다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_gnomon_brother_c.json:12` · 화자 저녁의 수사

> 「노래를 안 하십니다. 그분이요. 쉼터에서는 설거지할 때도 하셨는데. 저희 셋이 돌아가면서 흥얼거려 보는데, 따라 부르지를 않으세요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (한 소절 흥얼거린다) | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_gnomon_brother_c.json:39` · 화자 저녁의 수사

> 제단 앞의 등이 아주 조금 움직입니다. 수사가 숨을 멈춥니다. 「[whisper]…보셨지요. 방금 보셨지요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

# st_novice — 어린 수련자

| 항목 | 내용 |
|---|---|
| 화자 | 어린 수련자 / Young Novice |
| 인물 | [어린 수련자](../03_NPC_Database/house_of_evening__novice_0.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_novice.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [어린 수련자](../03_NPC_Database/house_of_evening__novice_0.md)에게 말 걸기(칸 71,70) | 조건 없음(항상) | `data/maps/house_of_evening.json:157` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_novice.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「저 키 컸어요? 봐 주세요. 유트 형은…"]
  n1["q0<br/>「그렇죠! 저 매일 담 바깥에 한 시간씩…"]
  n0 -->|"1. (머리 위에 손을 대 본다) 컸네…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_novice.json:12` · 화자 어린 수련자

> 「저 키 컸어요? 봐 주세요. 유트 형은 안 컸다는데 형은 맨날 그래요. 여기선 원래 안 크는 거라면서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (머리 위에 손을 대 본다) 컸네. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_novice.json:39` · 화자 어린 수련자

> 「[grin]그렇죠! 저 매일 담 바깥에 한 시간씩 나가 있거든요. 비밀이에요.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

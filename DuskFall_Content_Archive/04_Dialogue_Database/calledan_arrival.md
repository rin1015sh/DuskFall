# calledan_arrival — 칼레단 성문 마당

| 항목 | 내용 |
|---|---|
| 화자 | 칼레단 성문 마당 / Calledan Gate Yard |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 1(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/calledan_arrival.json` |
| 기획 메모(원본 note_ko) | [3-01] 칼레단 첫 장면 — 세 번째 종, 멈춘 축제. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [왕도 칼레단](../02_World_and_Maps/calledan.md) 구역 「arrival_talk」(`arrival_talk`) | 조건 없음(항상) | `data/dialogues/calledan_arrival.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_arrival.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>종이 웁니다. 온 도시에 울리는 소리인데…"]
  n1(["shade<br/>해시계탑 그림자가 덮은 쪽 사람들만 고개…"])
  class n1 fin
  n0 -->|"1. (거리 서쪽 그늘에서 움직인 것을…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_arrival.json:47` · 화자 칼레단 성문 마당

> [gold]종[/gold]이 웁니다. 온 도시에 울리는 소리인데도 움직이는 사람이 없습니다. 꽃을 던지던 손도, 웃던 입도, 공중에 뜬 꽃잎까지도 그대로 멈춰 있습니다. 15년 전 오늘, 이 나라는 죽은 이들을 보내는 축제를 하고 있었습니다. 지붕들 너머로 해시계탑의 바늘이 금방이라도 해에 닿을 것처럼 솟아 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (거리 서쪽 그늘에서 움직인 것을 눈으로 좇는다) | — | → [shade](#node-shade) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `54` |

### node shade

`data/dialogues/calledan_arrival.json:63` · 화자 칼레단 성문 마당 · **대화 끝**

> 해시계탑 그림자가 덮은 쪽 사람들만 고개가 돌아가 있습니다. [slow]전부 당신들을 보고 있습니다.[/slow] 밝은 쪽 사람들은 아직도 허공을 보며 웃고 있고요. 그리고 거리 왼쪽에 창에 불이 켜진 집이 하나 보입니다. 여관입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [shade](#node-shade) | greet「(거리 서쪽 그늘에서 움직인 것을 눈으로 좇는다…」 | 변화 없음 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 오르소 케인 | 조건 없음(항상) | …우리 엄마가 저 거리 어딘가에 있어. 흰 꽃을 들고. | `data/dialogues/calledan_arrival.json:10` |
| 브루나 오스케 | 조건 없음(항상) | 장례에 웃음소리가 났던 나라예요. 난 그게 좋았어요. | `data/dialogues/calledan_arrival.json:17` |
| 이세른 몰라스 | 조건 없음(항상) | 저 그림자 각도는 내가 계산한 거야. 한 눈금도 안 틀렸네. | `data/dialogues/calledan_arrival.json:24` |
| 토르방 하르크 | 조건 없음(항상) | 문이 닫혔군. 이번엔 우리가 안쪽이다. | `data/dialogues/calledan_arrival.json:31` |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

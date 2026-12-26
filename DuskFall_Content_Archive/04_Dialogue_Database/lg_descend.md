# lg_descend — 우물 바닥

| 항목 | 내용 |
|---|---|
| 화자 | 우물 바닥 / The Bottom of the Well |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 2(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/lg_descend.json` |
| 기획 메모(원본 note_ko) | 우물 바닥에 처음 서면 한 번 — 지역 규칙(등불·어둠)을 보여 준다. 규칙은 무단 침입·은신 그대로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 구역 「우물 바닥」(`well_bottom`) | 꺼짐(`lg_gate_up`) | `data/dialogues/lg_descend.json:8` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [start](#node-start) | `data/dialogues/lg_descend.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["start<br/>발을 디뎌 보니 우물 바닥에는 물이 없습…"]
  n1["watch<br/>간수는 돌부리를 스치고, 물웅덩이를 첨벙…"]
  n0 -->|"1. (지켜본다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node start

`data/dialogues/lg_descend.json:11` · 화자 우물 바닥

> 발을 디뎌 보니 우물 바닥에는 물이 없습니다. 벽에 뚫린 굴을 지나자 어둠 속에 돌로 지은 감옥이 서 있습니다. 멀리서 등불 하나가 지나갑니다. 그런데 걸음이 이상합니다. 사람이 등불을 든 것이 아니라, [b]등불이 사람을 끌고 가는[/b] 것처럼 보입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지켜본다) | — | → [watch](#node-watch) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node watch

`data/dialogues/lg_descend.json:12` · 화자 우물 바닥

> 간수는 돌부리를 스치고, 물웅덩이를 첨벙 밟고, 쓰러진 수레를 빙 돌아갑니다. 그러는 동안 불빛 밖으로는 고개를 한 번도 돌리지 않습니다. 아무래도 [b]등불이 비춘 것만[/b] 보이는 모양입니다. 그러니 당신이 불을 들면, 그때는 당신도 보일 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (불을 낮춘다) | — | 깃발 켬: [`lg_rule`](../10_World_State_and_Flags/flags_klmn.md#lg_rule) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 티스 마르로우 | 조건 없음(항상) | 등만 끄면 우린 없는 사람이네. 익숙한 일이야. | `data/dialogues/lg_descend.json:9` |
| 브루나 오스케 | 조건 없음(항상) | 해가 한 번도 안 든 데라 저녁도 반밖에 못 들어왔나 봐요. 그래서 걷는 거예요. 자지도 깨지도 못하고. | `data/dialogues/lg_descend.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_rule`](../10_World_State_and_Flags/flags_klmn.md#lg_rule) | 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 시작<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 rule |

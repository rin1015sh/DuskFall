# orel_house_shop — 오렐 수사

| 항목 | 내용 |
|---|---|
| 화자 | 오렐 수사 / Brother Orel |
| 인물 | [오렐 수사](../03_NPC_Database/orel.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 3(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/4 방문 |
| 원본 | `data/dialogues/orel_house_shop.json` |
| 기획 메모(원본 note_ko) | [2-02] 악 루트 거점 출장 수도원 — 오렐 수사. 상점 shop_house(마비·수면 계열). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)에게 말 걸기(칸 20,46) | `act1_refugees_given` 그리고 꺼짐(`dead_orel`) | `data/maps/amber_fields.json:580` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/orel_house_shop.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「다시 뵙네요. 저녁은 기다린다고 말씀드…"]
  n1(["shop<br/>「천천히 고르십시오. 저녁의 집은 누구도…"])
  class n1 fin
  n2(["revived<br/>「돌아오셨군요. 저녁이 함께하시기를. ……"])
  class n2 fin
  n3(["bye<br/>「저녁은 기다립니다. 저녁이 함께하시기를…"])
  class n3 fin
  n0 -->|"1. 물건 좀 볼게요."| n1
  n0 -->|"2. (금화 200닢) 쓰러진 동료를 …"| n2
  n0 -->|"3. 가 볼게요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/orel_house_shop.json:13` · 화자 오렐 수사

> 「[smile]다시 뵙네요. 저녁은 기다린다고 말씀드렸지요. 필요한 것은 모두 갖추어 두었습니다. 잠이 필요하시면, [slow]잠도요.[/slow] …병에 담긴 거지만요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 물건 좀 볼게요. | — | → [shop](#node-shop)<br>상점 열기: 저녁의 집 물품 | 구현 완료 — 엔진 실행 | `20` |
| 2 | (금화 200닢) 쓰러진 동료를 깨워 주세요. | 금화 200 필요 | → [revived](#node-revived)<br>쓰러진 동료를 되살림(캠프지기) | 구현 완료 — 엔진 실행 | `33` |
| 3 | 가 볼게요. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `46` |

### node shop

`data/dialogues/orel_house_shop.json:55` · 화자 오렐 수사 · **대화 끝**

> 「천천히 고르십시오. 저녁의 집은 누구도 서두르게 하지 않습니다.」

### node revived

`data/dialogues/orel_house_shop.json:63` · 화자 오렐 수사 · **대화 끝**

> 「돌아오셨군요. 저녁이 함께하시기를. …더 주무셔도 되는데요.」

### node bye

`data/dialogues/orel_house_shop.json:71` · 화자 오렐 수사 · **대화 끝**

> 「저녁은 기다립니다. 저녁이 함께하시기를.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [shop](#node-shop) | greet「물건 좀 볼게요.」 | 변화 없음 |
| [revived](#node-revived) | greet「(금화 200닢) 쓰러진 동료를 깨워 주세요.」 | 변화 없음 |
| [bye](#node-bye) | greet「가 볼게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.

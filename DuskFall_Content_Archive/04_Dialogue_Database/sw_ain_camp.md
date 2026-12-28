# sw_ain_camp — 항해사 아인

| 항목 | 내용 |
|---|---|
| 화자 | 항해사 아인 / Ain the Navigator |
| 인물 | [항해사 아인](../03_NPC_Database/ain.md) |
| 상태 | **구현 완료** |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 5(조건 1, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/sw_ain_camp.json` |
| 기획 메모(원본 note_ko) | 내려온 아인. 이렌의 쪽지 → 외투. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)에게 말 걸기(칸 37,41) | `sw_ain_ashore` 그리고 꺼짐(`dead_ain`) | `data/maps/starwreck.json:107` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sw_ain_camp.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>아인이 불가에 앉아 두 손으로 그릇을 감…"]
  n1["where<br/>아인의 손이 습관처럼 나침반이 있던 자리…"]
  n2["note<br/>아인은 쪽지를 두 번 읽고 접었다가, 도…"]
  n0 -->|"1. 이제 어디로 가실 거예요?"| n1
  n0 -->|"🔒2. (이렌의 쪽지를 건넨다)"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sw_ain_camp.json:9` · 화자 항해사 아인

> 아인이 불가에 앉아 두 손으로 그릇을 감싸고 있습니다. 옆에서 유그가 뭐라고 투덜거리면서도 한 국자를 더 퍼 줍니다. 「여기 하늘은 안 움직이네요. 항해사한테는 쉬운 하늘이에요. 재미는 없고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 어디로 가실 거예요? | — | → [where](#node-where) | 구현 완료 — 엔진 실행 | `9` |
| 2 | (이렌의 쪽지를 건넨다) | `sw_survivors` 그리고 꺼짐(`sw_note_given`) | → [note](#node-note)<br>아이템 잃음: [이렌 콜의 쪽지](../07_Item_and_Equipment_Database/item_misc.md#kols_letter) ×1 / 깃발 켬: [`sw_note_given`](../10_World_State_and_Flags/flags_stuv.md#sw_note_given) | 구현 완료 — 엔진 실행 | `9` |
| 3 | 푹 쉬어요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node where

`data/dialogues/sw_ain_camp.json:10` · 화자 항해사 아인

> 아인의 손이 습관처럼 나침반이 있던 자리를 더듬습니다. 「북쪽 굴에요. 돌무더기에 이름을 새로 새겨야 해요. 피오 자리가 비었거든요. 그다음은 [gold]해가 지면[/gold] 정할래요. 밤하늘을 보고 정하는 게 버릇이라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 곧 보게 될 거예요. 밤하늘. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node note

`data/dialogues/sw_ain_camp.json:11` · 화자 항해사 아인

> 아인은 쪽지를 두 번 읽고 접었다가, 도로 펴서 한 번 더 읽습니다. 「[smile][whisper]글씨는 여전히 못 쓰네.[/whisper][/smile]」 그러고는 외투를 벗어 당신의 어깨에 걸쳐 줍니다. 「심부름 값이에요. 저는 이제 불이 있으니까요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워요. 따뜻하네요. | — | 아이템 얻음: [항해사의 외투](../07_Item_and_Equipment_Database/magic_accessories.md#navigators_coat) ×1 / 경험치 +80(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sw_note_given`](../10_World_State_and_Flags/flags_stuv.md#sw_note_given) | 이 대화 안에서만 쓰임 |

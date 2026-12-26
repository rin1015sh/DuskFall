# sw_warden — 별심장 파수

| 항목 | 내용 |
|---|---|
| 화자 | 별심장 파수 / Warden of the Starheart |
| 인물 | [별심장 파수](../03_NPC_Database/heart_warden.md) |
| 상태 | **구현 완료** |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 태도 | hostile |
| 규모 | 노드 4 · 선택지 6(조건 1, 판정 1) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/sw_warden.json` |
| 기획 메모(원본 note_ko) | 우두머리. 암호(아인)·속임수로 물러나거나 싸움. 기둥 둘 = 비전 14. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별심장 파수](../03_NPC_Database/heart_warden.md)에게 말 걸기(칸 41,18) | 조건 없음(항상) | `data/maps/starwreck.json:130` |
| 구역 진입: [별배 무덤](../02_World_and_Maps/starwreck.md) 구역 「별심장 방」(`heart_hold`) · 필요한 인물 `heart_warden` | 꺼짐(`sw_warden_stood`) 그리고 꺼짐(`sw_warden_down`) | `data/dialogues/sw_warden.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `sw_warden_stood` | [idle](#node-idle) | `data/dialogues/sw_warden.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sw_warden.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" sw_warden_stood "| n2
  n0["greet<br/>쇠로 된 거인이 푸른 구슬 앞을 막고 서…"]
  n1["stand<br/>거인의 눈에서 빛이 두 번 깜박입니다. …"]
  n2["idle<br/>거인은 아직도 무릎을 꿇고 있습니다. 하…"]
  n3(["fight<br/>「암호 불일치. 침입자. 심장을 지킨다.…<br/>⚔ 전투"])
  class n3 fight
  n0 -->|"🔒1. 하늘이 부르면, 우리가 간다."| n1
  n0 -->|"2. 성공: 암호는 오늘 바뀌었다. 확인해 봐…  기만 매력 DC 18 "| n1
  n0 -.->|"2. 실패: 암호는 오늘 바뀌었다. 확인해 봐…"| n3
  n0 -->|"4. 비켜. 고철로 만들어 버리기 전에…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sw_warden.json:11` · 화자 별심장 파수

> 쇠로 된 거인이 [gold]푸른 구슬[/gold] 앞을 막고 서 있습니다. 입은 움직이지 않는데, 가슴 속에서 녹슨 목소리가 갈려 나옵니다. 「[slow]심장실. 승무원만. 암호.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하늘이 부르면, 우리가 간다. | `sw_watchword` | → [stand](#node-stand) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `11` |
| 2 | 암호는 오늘 바뀌었다. 확인해 봐. | 🎲 기만(매력) DC 18 | 성공 → [stand](#node-stand)<br>실패 → [fight](#node-fight)<br>실패 대답: 거인의 눈에서 빛이 빠르게 깜박입니다. 무언가를 뒤지는 모양인데, 곧 멎습니다. 「[calm][slow]변경 기록. 없음. 마지막 명령. 스무 해 전. 거짓. 침입자.[/slow] 심장을 지킨다. [fade]심장을….[/fade][/calm]」 양쪽의 기둥 둘이 환하게 밝아집니다. | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `11` |
| 3 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |
| 4 | 비켜. 고철로 만들어 버리기 전에. | — | → [fight](#node-fight)<br>대답(도착 글 대신): 거인은 화를 내지도, 물러서지도 않습니다. 가슴 속에서 톱니가 한 번 헛도는 소리가 날 뿐입니다. 「[calm][slow]위협 확인. 승무원 아님. 침입자.[/slow] 심장을 지킨다. 심장을 지킨다. [fade]심장을….[/fade][/calm]」 양쪽의 기둥 둘이 환하게 밝아집니다. | 구현 완료 — 줄거리 시뮬레이션(side_fight)* · 엔진 실행 | `11` |

### node stand

`data/dialogues/sw_warden.json:12` · 화자 별심장 파수

> 거인의 눈에서 빛이 두 번 깜박입니다. 「[slow]승무원 확인. 스무 해. …늦은 교대.[/slow]」 거인이 무릎을 꿇고 팔을 내리는데, 한쪽 팔이 어깨에서 떨어져 나와 바닥에 [b]쿵[/b] 꽂힙니다. 스무 해를 버티는 동안 이음매가 닳아 칼날처럼 갈려 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (별쇠를 뽑아 든다) | — | 평화: 세력 `sw_heart` 전체이(가) 중립이 됨 / 깃발 켬: [`sw_warden_stood`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_stood) / 아이템 얻음: [별쇠 장검](../07_Item_and_Equipment_Database/magic_weapons.md#star_iron_blade) ×1 / 경험치 +150(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node idle

`data/dialogues/sw_warden.json:13` · 화자 별심장 파수

> 거인은 아직도 무릎을 꿇고 있습니다. 하나 남은 팔은 구슬을 가려 주려는 듯 들려 있습니다. 「[slow]교대. 확인. …쉬어.[/slow]」 아무래도 자기 자신에게 하는 말 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node fight

`data/dialogues/sw_warden.json:14` · 화자 별심장 파수 · **대화 끝**

> 「[calm][slow]암호 불일치. 침입자.[/slow] 심장을 지킨다. 심장을 지킨다. [fade]심장을….[/fade][/calm]」 같은 말이 뚝 끊기더니, 양쪽의 기둥 둘이 환하게 밝아집니다.

도착 효과: **전투 시작/적대**: 세력 `sw_heart` / 대화 끝

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [fight](#node-fight) ⚔ | greet「암호는 오늘 바뀌었다. 확인해 봐.」(실패) | **전투 시작/적대**: 세력 `sw_heart`<br>대화 끝 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sw_warden_stood`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_stood) | 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4 — 선택지 조건(꺼져 있어야 함) |

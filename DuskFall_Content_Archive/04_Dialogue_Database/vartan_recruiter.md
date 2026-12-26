# vartan_recruiter — 감독관 브렉

| 항목 | 내용 |
|---|---|
| 화자 | 감독관 브렉 / Overseer Brek |
| 인물 | [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 1, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 4/5 방문 |
| 원본 | `data/dialogues/vartan_recruiter.json` |
| 기획 메모(원본 note_ko) | [1-08] 잿개울 농가 길목의 바르탄 광산 감독관. 고블린을 노역꾼으로 팔 수 있다는 정보(B1-2의 세 번째 갈래 열쇠). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md)에게 말 걸기(칸 44,88) | 조건 없음(항상) | `data/maps/ashbrook_vale.json:100` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/vartan_recruiter.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「일꾼 구하오. 바르탄 영지 광산. 먹여…"]
  n1["gob<br/>「움푹 땅에 고블린 한 무리가 있다 들었…<br/>⚑vartan_recruiter_met"]
  n2["estate<br/>「경계 바로 앞인데 경계가 안 넘어오는 …"]
  n3(["leave<br/>「마음 바뀌면 오시오. 나는 여기 있으니…"])
  class n3 fin
  n4["tl_chains<br/>브렉이 허리춤에 달린 고리를 얼른 손으로…<br/>⚑tl_chains_said<br/>⚑vartan_recruiter_met"]
  n0 -->|"1. 사람이 아니어도 된다고요?"| n1
  n0 -->|"2. 바르탄 영지는 어떤 곳이에요?"| n2
  n0 -->|"3. 관심 없어요. 광산은 어두워서요."| n3
  n0 -->|"🔒4. '상관없다'는 말, 저도 여러 번…"| n4
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. 지금이라도 물어봐요."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/vartan_recruiter.json:9` · 화자 감독관 브렉

> 「일꾼 구하오. 바르탄 영지 광산. 먹여 주고 재워 주오. 사람이든 아니든 상관없소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사람이 아니어도 된다고요? | — | → [gob](#node-gob) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 바르탄 영지는 어떤 곳이에요? | — | → [estate](#node-estate) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 3 | 관심 없어요. 광산은 어두워서요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 4 | '상관없다'는 말, 저도 여러 번 들어 봤어요. 그다음엔 늘 사슬이 나오던데요. | ([종족: half_orc] 또는 [종족: tiefling] 또는 [종족: drow] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_chains_said`) | → [tl_chains](#node-tl_chains) | 구현 완료 — 엔진 실행 | `13` |

### node gob

`data/dialogues/vartan_recruiter.json:15` · 화자 감독관 브렉

> 「움푹 땅에 고블린 한 무리가 있다 들었소. 데려오면 머릿수대로 쳐 주겠소. 사슬은 우리 쪽에서 준비하고.」 브렉은 무슨 말을 더 하려다가 그만둡니다. 당신이 묻지 않은 이야기인 모양입니다. 「…밥은 진짜로 나오오.」

도착 효과: 깃발 켬: [`vartan_recruiter_met`](../10_World_State_and_Flags/flags_stuv.md#vartan_recruiter_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `16` |

### node estate

`data/dialogues/vartan_recruiter.json:18` · 화자 감독관 브렉

> 「[wary]경계 바로 앞인데 경계가 안 넘어오는 땅이오. 영주님 덕이라고들 하오. 어떻게 하시는지는… [whisper]나는 광산 일만 보오.[/whisper][/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |

### node leave

`data/dialogues/vartan_recruiter.json:21` · 화자 감독관 브렉 · **대화 끝**

> 「마음 바뀌면 오시오. 나는 여기 있으니.」

### node tl_chains

`data/dialogues/vartan_recruiter.json:22` · 화자 감독관 브렉

> 브렉이 허리춤에 달린 고리를 얼른 손으로 덮습니다. 그래도 당신은 [b]열두 개[/b]까지 셌습니다. 「…머릿수당이오. 내 머리도 세고 있소. 올해는 광산이 아니라 서쪽으로 보낸다 하오. [whisper]왜냐고는, 안 물었소.[/whisper]」

도착 효과: 깃발 켬: [`tl_chains_said`](../10_World_State_and_Flags/flags_stuv.md#tl_chains_said) / 깃발 켬: [`vartan_recruiter_met`](../10_World_State_and_Flags/flags_stuv.md#vartan_recruiter_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 지금이라도 물어봐요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `23` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「관심 없어요. 광산은 어두워서요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`vartan_recruiter_met`](../10_World_State_and_Flags/flags_stuv.md#vartan_recruiter_met) | 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 7 — 선택지 조건<br>퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 단계 buyer |
| [`tl_chains_said`](../10_World_State_and_Flags/flags_stuv.md#tl_chains_said) | 이 대화 안에서만 쓰임 |

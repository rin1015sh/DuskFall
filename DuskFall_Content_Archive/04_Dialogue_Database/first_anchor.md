# first_anchor — 닻 테반 루크

| 항목 | 내용 |
|---|---|
| 화자 | 닻 테반 루크 / Teven Luk, the Anchor |
| 인물 | [테반 루크](../03_NPC_Database/teven.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 4(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/first_anchor.json` |
| 기획 메모(원본 note_ko) | [3-S01] 칼레단 서쪽 망루 — 첫째 닻 테반 루크(궁정 마법사). seventh_anchor_cut이면 이미 무너져 없음. 선택 지역. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)에게 말 걸기(칸 209,78) | 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) | `data/maps/calledan.json:1110` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/first_anchor.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>망루 꼭대기에 늙은 마법사가 빛줄기에 묶…"]
  n1["why<br/>「왕이 울었거든. 140년 왕 노릇에 처…<br/>⚑knows_teven_why"]
  n2(["cut<br/>빛줄기가 끊어지고, 종이 웁니다. 테반이…<br/>⚑first_anchor_cut"])
  class n2 fin
  n3(["keep<br/>테반이 지팡이를 고쳐 쥡니다. 「그러지.…<br/>⚑first_anchor_kept"])
  class n3 fin
  n0 -->|"1. 비슷해요. 당신을 끊으러 왔어요."| n2
  n0 -->|"2. 장의사는 아니에요. 왜 이 자리에…"| n1
  n0 -->|"3. 줄자는 다음에요. 조금만 더 붙들…"| n3
  n1 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/first_anchor.json:13` · 화자 닻 테반 루크

> 망루 꼭대기에 늙은 마법사가 빛줄기에 묶여 있습니다. 그런 채로도 지팡이는 손에서 놓지 않았습니다. 「[tired]손님이 다 오는군. 15년 만에. 마지막에 오는 손님은 대개 장의사지. …줄자는 가져왔나?[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 비슷해요. 당신을 끊으러 왔어요. | — | → [cut](#node-cut) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `20` |
| 2 | 장의사는 아니에요. 왜 이 자리에 자원했어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `28` |
| 3 | 줄자는 다음에요. 조금만 더 붙들고 계세요. | — | → [keep](#node-keep) | 구현 완료 — 엔진 실행 | `35` |

### node why

`data/dialogues/first_anchor.json:44` · 화자 닻 테반 루크

> 「왕이 울었거든. 140년 왕 노릇에 처음이었네. 리세아 왕비 기일이었지. 그 늙은이가 코까지 푸는 걸 보니, 이 사람이 다시 안 울 수만 있다면 해 하나쯤이야 싶더군.」 테반이 웃다가 기침을 합니다. 「[smile]틀렸지. [slow]그래도 그땐 맞았네.[/slow][/smile]」

도착 효과: 깃발 켬: [`knows_teven_why`](../10_World_State_and_Flags/flags_klmn.md#knows_teven_why)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `57` |

### node cut

`data/dialogues/first_anchor.json:66` · 화자 닻 테반 루크 · **대화 끝**

> 빛줄기가 끊어지고, [gold]종이 웁니다.[/gold] 테반이 지팡이에 몸을 기댄 채 웃습니다. 「[smile]고맙네. 관은 작은 걸로 하게. 서 있는 동안 좀 줄었어. …왕한테 전하게. [fade]울어도 된다고.[/fade][/smile]」

도착 효과: 깃발 켬: [`first_anchor_cut`](../10_World_State_and_Flags/flags_def.md#first_anchor_cut) / 경험치 +500(맵별 배율 적용)

### node keep

`data/dialogues/first_anchor.json:84` · 화자 닻 테반 루크 · **대화 끝**

> 테반이 지팡이를 고쳐 쥡니다. 「그러지. 붙들고 안 놓는 건 늙은이들이 잘하네. 장의사한테는 내일 오라고 하게. 여긴 내일이 없으니까.」

도착 효과: 깃발 켬: [`first_anchor_kept`](../10_World_State_and_Flags/flags_def.md#first_anchor_kept)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [cut](#node-cut) | greet「비슷해요. 당신을 끊으러 왔어요.」 | 깃발 켬: [`first_anchor_cut`](../10_World_State_and_Flags/flags_def.md#first_anchor_cut)<br>경험치 +500(맵별 배율 적용) |
| [keep](#node-keep) | greet「줄자는 다음에요. 조금만 더 붙들고 계세요.」 | 깃발 켬: [`first_anchor_kept`](../10_World_State_and_Flags/flags_def.md#first_anchor_kept) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`knows_teven_why`](../10_World_State_and_Flags/flags_klmn.md#knows_teven_why) | 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 why<br>종 `bell_4` — 종소식 조건 |
| [`first_anchor_cut`](../10_World_State_and_Flags/flags_def.md#first_anchor_cut) | 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건<br>대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_rest` — 굳은 사람·장면 인물 등장 조건<br>퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 cut (완료) |
| [`first_anchor_kept`](../10_World_State_and_Flags/flags_def.md#first_anchor_kept) | 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 단계 end_kept (완료) |

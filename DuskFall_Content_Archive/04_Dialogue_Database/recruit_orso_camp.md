# recruit_orso_camp — 오르소 케인

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 케인 / Orso Kane |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md) |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 15(조건 2, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 3/10 방문 |
| 원본 | `data/dialogues/recruit_orso_camp.json` |
| 기획 메모(원본 note_ko) | [1-S06 뒤] 풀려난 오르소가 그날 밤 야영지로 찾아온다(유물을 어떻게 했는지에 따라 첫마디가 다르다). '얼마면 나를 팔 거야?' — 마음이 상했으면(cool) 하룻밤 신발을 신고 잔다(wait_orso). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp.json:318` |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp_amber.json:323` |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp_ash.json:317` |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp_cave.json:309` |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp_city.json:284` |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp_crag.json:337` |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp_march.json:337` |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp_marsh.json:312` |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 17,26) | `orso_freed` | `data/maps/camp_snow.json:318` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wait_orso` | [sleeping](#node-sleeping) | `data/dialogues/recruit_orso_camp.json:8` |
| 2 | `orso_slept` | [morning](#node-morning) | `data/dialogues/recruit_orso_camp.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_orso_camp.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wait_orso "| n6
  S -->|" orso_slept "| n7
  n0["greet<br/>모닥불 앞 제일 좋은 자리에 오르소가 앉…<br/>⚑orso_came"]
  n1["how<br/>「연기, 냄새, 그리고 코 고는 소리. …"]
  n2["sold<br/>오르소가 냄비를 내려놓습니다. 웃고 있지…"]
  n3(["heard<br/>「대사는 좋은데, 네 다른 공연 얘기를 …<br/>⚑wait_orso<br/>⚑orso_slept"])
  class n3 fin
  n4["joke<br/>「와, 상처!」 오르소가 가슴을 움켜쥐고…"]
  n5["honest<br/>오르소가 눈을 껌뻑입니다. 「…보통은 거…"]
  n6(["sleeping<br/>오르소가 신발을 신은 채 누워 있습니다.…"])
  class n6 fin
  n7["morning<br/>오르소가 앉아서 자기 두 손을 뒤집어 봅…"]
  n8(["join<br/>「거래! 아니, 거래 말고. 뭐라고 하지…<br/>⚑orso_recruited<br/>＋동료"])
  class n8 fin
  n9(["leave<br/>「그래, 그래. 난 안 움직여. 이 자리…"])
  class n9 fin
  n0 -->|"1. 여긴 어떻게 알고 왔어?"| n1
  n0 -->|"2. 같이 가자. 이번엔 '대신' 없어…"| n2
  n0 -->|"3. 노래나 한 곡 하고 가."| n9
  n1 -->|"1. 같이 가자. 이번엔 '대신' 없어…"| n2
  n1 -->|"2. 노래나 한 곡 하고 가."| n9
  n2 -->|"🔒1. 안 팔아."| n8
  n2 -->|"🔒2. 안 팔아."| n3
  n2 -->|"3. 솔직히, 들어는 볼 것 같아."| n5
  n2 -->|"4. 너 같은 걸 누가 사."| n4
  n4 -->|"1. 그럼 같이 가는 거지?"| n8
  n4 -->|"2. 냄비는 씻어 놔."| n9
  n5 -->|"1. 약속할게."| n8
  n5 -->|"2. 그건 못 하겠어."| n9
  n7 -->|"1. 그럼 같이 가는 거지?"| n8
  n7 -->|"2. 아침이나 먹고 얘기해."| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_orso_camp.json:10` · 화자 오르소 케인

> 모닥불 앞 제일 좋은 자리에 오르소가 앉아 있습니다. 당신 냄비에서 당신 숟가락으로 스튜를 먹는 중입니다. 「[grin][shout]오, 주인장![/shout] 문이 열려 있길래. 아, 문이 없구나, 여긴. 더 좋네.[/grin]」

조건부 대사 — `orso_returned_relics`일 때 위 글 대신:

> 모닥불 앞 제일 좋은 자리에 오르소가 앉아 있습니다. 당신 냄비를 안고 있는데 먹지는 않습니다. 「[grin]오, 주인장![/grin] 상자를 다 돌렸어. 한 집에 하나씩. …박수를 치는 사람이 없더라고. [slow]다들 손에 뭘 쥐고 있어서.[/slow] 그런 객석은 처음이라, 어디 말할 데가 있어야지.」

조건부 대사 — `orso_took_loot`일 때 위 글 대신:

> 모닥불 앞 제일 좋은 자리에 오르소가 앉아 있습니다. 당신 냄비에서 당신 숟가락으로 스튜를 먹는 중입니다. 「[grin]오, 동업자! 정산하러 왔지. 250을 혼자 다 들고 가는 건 어느 업계 관행이야?[/grin]」 농담인데, 눈은 당신 짐을 보고 있습니다. 「…편지 상자. 그거 설마 태웠어?」

도착 효과: 깃발 켬: [`orso_came`](../10_World_State_and_Flags/flags_opqr.md#orso_came)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여긴 어떻게 알고 왔어? | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 같이 가자. 이번엔 '대신' 없어. | — | → [sold](#node-sold) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `12` |
| 3 | 노래나 한 곡 하고 가. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node how

`data/dialogues/recruit_orso_camp.json:15` · 화자 오르소 케인

> 「[grin]연기, 냄새, 그리고 코 고는 소리. 특히 코. B플랫이야.[/grin]」 오르소가 숟가락으로 박자를 맞추다가 멈춥니다. 「[tired]…영주네 개들이 길에 나와 있더라. 낙인자는 비싸다며. 혼자 걷는 낙인자는 더 싸게 잡히고.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 가자. 이번엔 '대신' 없어. | — | → [sold](#node-sold) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 노래나 한 곡 하고 가. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |

### node sold

`data/dialogues/recruit_orso_camp.json:19` · 화자 오르소 케인

> 오르소가 냄비를 내려놓습니다. 웃고 있지 않습니다. 「하나만 묻자. 농담 빼고. 저녁의 집에서 나를 얼마에 사겠다고 하면, [slow]너희는 얼마부터 생각해 볼 거야?[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 팔아. | 꺼짐([마음이 상함(호감 0 미만): orso]) | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `20` |
| 2 | 안 팔아. | [마음이 상함(호감 0 미만): orso] | → [heard](#node-heard) | 구현 완료 — 엔진 실행 | `21` |
| 3 | 솔직히, 들어는 볼 것 같아. | — | → [honest](#node-honest) | 구현 완료 — 엔진 실행 | `22` |
| 4 | 너 같은 걸 누가 사. | — | → [joke](#node-joke) | 구현 완료 — 엔진 실행 | `23` |

### node heard

`data/dialogues/recruit_orso_camp.json:25` · 화자 오르소 케인 · **대화 끝**

> 「[wary]대사는 좋은데, 네 다른 공연 얘기를 좀 들었거든. 거기선 팔더라, 사람을.[/wary]」 오르소가 불을 한참 봅니다. 「…오늘 밤만 잘게. 신발 신고. 아침에 내가 여기 그대로 있으면, 그럼 믿어 볼게.」

도착 효과: 깃발 켬: [`wait_orso`](../10_World_State_and_Flags/flags_wxyz.md#wait_orso) / 깃발 켬: [`orso_slept`](../10_World_State_and_Flags/flags_opqr.md#orso_slept)

### node joke

`data/dialogues/recruit_orso_camp.json:26` · 화자 오르소 케인

> 「[grin]와, 상처![/grin]」 오르소가 가슴을 움켜쥐고 쓰러지는 시늉을 합니다. 그러고는 정말로 웃습니다. 「[smile]그래, 그 대답이 제일 낫네. 값을 안 부르잖아.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 같이 가는 거지? | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `27` |
| 2 | 냄비는 씻어 놔. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `28` |

### node honest

`data/dialogues/recruit_orso_camp.json:30` · 화자 오르소 케인

> 오르소가 눈을 껌뻑입니다. 「[surprise]…보통은 거기서 거짓말을 하는데.[/surprise] 이상하네. '안 팔아'보다 덜 무서워.」 그가 숟가락을 당신에게 돌려줍니다. 「그럼 약속 하나만. 들어 본 다음에, [b]나한테 먼저 말해.[/b]」

도착 효과: 동료 관계(본 일의 표식): 정직(`honesty`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 약속할게. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `31` |
| 2 | 그건 못 하겠어. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `32` |

### node sleeping

`data/dialogues/recruit_orso_camp.json:34` · 화자 오르소 케인 · **대화 끝**

> 오르소가 신발을 신은 채 누워 있습니다. 눈은 감았는데, 콧노래가 너무 정확합니다. 「[whisper]자는 중이야.[/whisper]」

### node morning

`data/dialogues/recruit_orso_camp.json:35` · 화자 오르소 케인

> 오르소가 앉아서 자기 두 손을 뒤집어 봅니다. 「[surprise]있네. 나 그대로 있네. 신발도 있고.[/surprise]」 그러고는 신발을 벗어 불가에 나란히 놓습니다. 「[grin]좋아. 이 극장, 마음에 들어.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 같이 가는 거지? | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `36` |
| 2 | 아침이나 먹고 얘기해. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `37` |

### node join

`data/dialogues/recruit_orso_camp.json:39` · 화자 오르소 케인 · **대화 끝**

> 「[grin]거래! 아니, 거래 말고. 뭐라고 하지, 이런 건? 아무튼 그거![/grin] 나는 목청을 대고, 너희는 불을 대고. 앞자리는 늘 내 거야.」 오르소는 벌써 류트 줄을 고르고 있습니다. 한 줄이 반음 낮습니다.

도착 효과: 깃발 켬: [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited) / 동료 영입: 오르소 케인

### node leave

`data/dialogues/recruit_orso_camp.json:40` · 화자 오르소 케인 · **대화 끝**

> 「[grin]그래, 그래. 난 안 움직여. 이 자리 따뜻하거든.[/grin]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [heard](#node-heard) | greet「같이 가자. 이번엔 '대신' 없어.」 → sold「안 팔아.」 | 깃발 켬: [`wait_orso`](../10_World_State_and_Flags/flags_wxyz.md#wait_orso)<br>깃발 켬: [`orso_slept`](../10_World_State_and_Flags/flags_opqr.md#orso_slept) |
| [sleeping](#node-sleeping) | 바로 | 변화 없음 |
| [join](#node-join) | morning「그럼 같이 가는 거지?」 | 깃발 켬: [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited)<br>동료 영입: 오르소 케인 |
| [leave](#node-leave) | morning「아침이나 먹고 얘기해.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orso_came`](../10_World_State_and_Flags/flags_opqr.md#orso_came) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`wait_orso`](../10_World_State_and_Flags/flags_wxyz.md#wait_orso) | 이 대화 안에서만 쓰임 |
| [`orso_slept`](../10_World_State_and_Flags/flags_opqr.md#orso_slept) | 이 대화 안에서만 쓰임 |
| [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 시작<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 end_unvisited (완료)<br>에필로그 `orso` — 에필로그 묶음 orso |

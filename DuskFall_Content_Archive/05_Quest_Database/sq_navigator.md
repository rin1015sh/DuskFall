# 마지막 항해사 (sq_navigator)

> 키를 잡은 채 스무 해를 떨어진 항해사 아인이 깨어났다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Last Navigator |
| 영어 설명 | Ain, the navigator who fell for twenty years with both hands on the helm, is awake. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [항해사 아인](../03_NPC_Database/ain.md) |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 끝나는 단계 | `line`, `isern`, `ashore` |
| 실패 단계 | `dead_ain` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/starwreck_quests.json:6` |

일지는 저장된 진행 번호가 아니라 깃발에서 그때그때 만들어진다. 그래서 단계에는 순서가 없고, 조건이 맞는 단계가 모두 적힌다. 완료 표시가 있는 단계가 하나라도 맞으면 끝난 일이 된다.

## 흐름도

초록은 완료, 빨강은 실패, 노랑은 켜는 곳이 없는 조건이다. 점선은 앞 단계의 깃발이 있어야 열리는 길이다.

```mermaid
flowchart TD
  classDef done fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef fail fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef bad fill:#fff2b8,stroke:#b08a00,stroke-dasharray:4 3,color:#111;
  classDef next fill:#e8def5,stroke:#6a4a9a,color:#111;
  Q(["퀘스트 시작<br/>마지막 항해사"])
  p1["별배 무덤 물체·장치  starheart <br/>물체 부숨"]:::src
  p2["별배 무덤 물체·장치  hour_table <br/>장치 작동(순서 1.0/4.0번째)"]:::src
  p3["별배 무덤 물체·장치  hour_heart <br/>장치 작동(순서 4.0/4.0번째)"]:::src
  p4["별배 무덤 물체·장치  loop_cut <br/>장치 작동"]:::src
  ms_sw_loop_broken["그 밖의 시작 2곳"]:::src
  s_survivors["북쪽 굴에 살아남은 이들의 돌무더기와 이렌 콜의 글씨가 있다."]
  p5["별배 무덤 살펴보기 돌무더기 여덟  eleven_stones "]:::src
  s_word["파수의 암호: 「하늘이 부르면, 우리가 간다.」"]
  p6["항해사 아인<br/>대화 sw_ain/word 1번<br/>상냥하게요. 그럴게요."]:::src
  s_iren["이렌과 아인이 스무 해 만에 만났다."]
  p7["항해사 아인<br/>대화 sw_ain/iren 1번<br/>(기다린다)"]:::src
  s_line(["완료<br/>아인이 하늘에 별빛 닻줄을 걸었다. 해를 쥔 손이 약해질 것이…"]):::done
  p8["항해사 아인<br/>대화 sw_ain/signal 1번<br/>(외투를 받아 든다)"]:::src
  s_isern(["완료<br/>별판의 기록을 이세른이 맡았다. 아인은 배에서 내려왔다."]):::done
  p9["항해사 아인<br/>대화 sw_ain/isern 1번<br/>(이세른이 두 손으로 받는다)"]:::src
  s_ashore(["완료<br/>아인이 키를 놓고 배에서 내려왔다."]):::done
  p10["항해사 아인<br/>대화 sw_ain/ashore 1번<br/>(같이 사다리를 내려간다)"]:::src
  n_sw_to_isern{{"sw_to_isern 꺼져 있음"}}
  s_dead_ain(["실패<br/>아인이 죽었다. 별판을 읽을 수 있던 마지막 사람이었다."]):::fail
  p11["별배 무덤의 항해사 아인( ain )<br/> ain  죽음"]:::src
  p12["별배 무덤의 항해사 아인( ain_camp )<br/> ain_camp  죽음"]:::src
  Q -. "sw_loop_broken" .-> p10
  Q -. "sw_loop_broken" .-> p11
  Q -. "sw_loop_broken" .-> p6
  Q -. "sw_loop_broken" .-> p7
  Q -. "sw_loop_broken" .-> p8
  Q -. "sw_loop_broken" .-> p9
  Q -.-> p5
  ms_sw_loop_broken --> Q
  n_sw_to_isern --> s_ashore
  p1 --> Q
  p10 --> s_ashore
  p11 --> s_dead_ain
  p12 --> s_dead_ain
  p2 --> Q
  p3 --> Q
  p4 --> Q
  p5 --> s_survivors
  p6 --> s_word
  p7 --> s_iren
  p8 --> s_line
  p9 --> s_ashore
  p9 --> s_isern
  s_ashore -. "sw_ain_ashore" .-> p12
```

## 시작 조건

**`sw_loop_broken`**

- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `starheart` (물체 부숨) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_table` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 1.0/4.0번째)) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_heart` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 4.0/4.0번째)) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `loop_cut` (조건 `sw_loop_math` 그리고 꺼짐(`sw_loop_broken`); 장치 작동) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_bell` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 2.0/4.0번째)) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_sail` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 3.0/4.0번째)) · `data/maps/starwreck.json:359`

## 단계와 풀이 길

### survivors

일지 글: 북쪽 굴에 살아남은 이들의 돌무더기와 이렌 콜의 글씨가 있다.

영어: In the northern cave are the survivors' cairns, and Iren Kol's handwriting.

조건: 대화 태그 `sw_survivors`

- [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 돌무더기 여덟 `eleven_stones` (살펴보기 성공) → [`sw_survivors`](../10_World_State_and_Flags/flags_stuv.md#sw_survivors) · `data/maps/starwreck.json:244`

### word

일지 글: 파수의 암호: 「하늘이 부르면, 우리가 간다.」

영어: The Warden's watchword: "When the sky calls, we go."

조건: 깃발 `sw_watchword`

- 대화 [sw_ain/word](../04_Dialogue_Database/sw_ain.md#node-word) 선택지 1 「상냥하게요. 그럴게요.」 (조건 꺼짐(`sw_warden_down`) 그리고 꺼짐(`sw_warden_stood`) 그리고 꺼짐(`sw_watchword`)) → [`sw_watchword`](../10_World_State_and_Flags/flags_stuv.md#sw_watchword) · `data/dialogues/sw_ain.json:37`

### iren

일지 글: 이렌과 아인이 스무 해 만에 만났다.

영어: Iren and Ain met again after twenty years.

조건: 깃발 `sw_iren_met_ain`

- 대화 [sw_ain/iren](../04_Dialogue_Database/sw_ain.md#node-iren) 선택지 1 「(기다린다)」 (조건 [동행: iren]) → [`sw_iren_met_ain`](../10_World_State_and_Flags/flags_stuv.md#sw_iren_met_ain) · `data/dialogues/sw_ain.json:28`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +80(맵별 배율 적용)

### line — 완료

일지 글: 아인이 하늘에 별빛 닻줄을 걸었다. 해를 쥔 손이 약해질 것이다.

영어: Ain has cast a line of starlight into the sky. It will loosen the grip on the sun.

조건: 깃발 `sw_line_lit`

- 대화 [sw_ain/signal](../04_Dialogue_Database/sw_ain.md#node-signal) 선택지 1 「(외투를 받아 든다)」 (조건 꺼짐(`sw_heart_broken`)) → [`sw_line_lit`](../10_World_State_and_Flags/flags_stuv.md#sw_line_lit) · `data/dialogues/sw_ain.json:40`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 별빛 나침반 ×1; 아이템 얻음: 항해사의 외투 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### isern — 완료

일지 글: 별판의 기록을 이세른이 맡았다. 아인은 배에서 내려왔다.

영어: Isern took the star table's records. Ain has come ashore.

조건: 깃발 `sw_to_isern`

- 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 「(이세른이 두 손으로 받는다)」 (조건 [동행: isern] 그리고 꺼짐(`sw_heart_broken`)) → [`sw_to_isern`](../10_World_State_and_Flags/flags_stuv.md#sw_to_isern) · `data/dialogues/sw_ain.json:46`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 별빛 나침반 ×1; 아이템 얻음: 별심장 조각 ×1

### ashore — 완료

일지 글: 아인이 키를 놓고 배에서 내려왔다.

영어: Ain let go of the helm and came ashore.

조건: (깃발 `sw_ain_ashore` 그리고 아님 깃발 `sw_to_isern`)

- 대화 [sw_ain/ashore](../04_Dialogue_Database/sw_ain.md#node-ashore) 선택지 1 「(같이 사다리를 내려간다)」 → [`sw_ain_ashore`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_ashore) · `data/dialogues/sw_ain.json:43`
- 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 「(이세른이 두 손으로 받는다)」 (조건 [동행: isern] 그리고 꺼짐(`sw_heart_broken`)) → [`sw_ain_ashore`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_ashore) · `data/dialogues/sw_ain.json:46`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 별빛 나침반 ×1; 아이템 얻음: 별심장 조각 ×1
- `sw_to_isern`이(가) 꺼져 있어야 한다

### dead_ain — 실패

일지 글: 아인이 죽었다. 별판을 읽을 수 있던 마지막 사람이었다.

영어: Ain is dead, the last who could read the star table.

조건: 깃발 `dead_ain`

- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) (조건 `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`); `ain` 죽음) → [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain) · `data/maps/starwreck.json:83`
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) (조건 `sw_ain_ashore` 그리고 꺼짐(`dead_ain`); `ain_camp` 죽음) → [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain) · `data/maps/starwreck.json:107`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain) | `sw_ain_ashore`, `sw_iren_met_ain`, `sw_line_lit`, `sw_to_isern`, `sw_watchword` |
| [`sw_ain_ashore`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_ashore) | `sw_iren_met_ain`, `sw_line_lit`, `sw_to_isern`, `sw_watchword` |
| [`sw_heart_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_heart_broken) | `sw_line_lit`, `sw_to_isern` |
| [`sw_warden_down`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_down) | `sw_watchword` |
| [`sw_warden_stood`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_stood) | `sw_watchword` |

## 결과가 바꾸는 것

**`sw_survivors`** (단계 survivors)

- 대화 [sw_ain/years](../04_Dialogue_Database/sw_ain.md#node-years) 선택지 1 — 선택지 조건
- 대화 [sw_ain_camp/greet](../04_Dialogue_Database/sw_ain_camp.md#node-greet) 선택지 2 — 선택지 조건

**`sw_watchword`** (단계 word)

- 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [sw_warden/greet](../04_Dialogue_Database/sw_warden.md#node-greet) 선택지 1 — 선택지 조건

**`sw_line_lit`** (단계 line)

- 대화 [sw_ain](../04_Dialogue_Database/sw_ain.md) — 시작 노드 갈림(hold)
- 대화 [sw_ain](../04_Dialogue_Database/sw_ain.md) — 대화 뒤 한마디 조건(leonic)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 화면 `mover2_star_line` — 움직이는 배경이 나타남
- 에필로그 `byroads/sw_line` — 에필로그 장면
- 조우 `gn_top_echoes` — 증원·도움 조건

**`sw_ain_ashore`** (단계 ashore)

- 대화 [sw_ain](../04_Dialogue_Database/sw_ain.md) — 대화 뒤 한마디 조건(leonic)
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) — 인물·적 등장 조건
- 에필로그 `byroads/sw_ashore` — 에필로그 장면
- 사건 장부 `d_sw_ain_ashore` — 사건 장부

**`dead_ain`** (단계 dead_ain)

- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `ain` — 이름의 책에 적힘

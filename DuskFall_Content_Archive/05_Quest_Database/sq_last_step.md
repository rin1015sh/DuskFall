# 마지막 단 (sq_last_step)

> 바위 거인이 멈춘 해까지 계단을 쌓는다. 맨 위의 세 단은 쌓을 때마다 무너진다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Last Step |
| 영어 설명 | A stone giant is building a stair to the stopped sun. Every time he lays the top three steps, they come down. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [보룬](../03_NPC_Database/gs_borun.md), [측량사 위다](../03_NPC_Database/gs_wida.md), [베스나](../03_NPC_Database/gs_vesna.md) |
| 관련 인물 | [보룬](../03_NPC_Database/gs_borun.md), [측량사 위다](../03_NPC_Database/gs_wida.md), [베스나](../03_NPC_Database/gs_vesna.md), [세 입](../03_NPC_Database/gs_three.md), [하나 더](../03_NPC_Database/gs_golem.md) |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 끝나는 단계 | `met`, `alone`, `stopped` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/giant_stair_quests.json:5` |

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
  Q(["퀘스트 시작<br/>마지막 단"])
  p1["보룬<br/>대화 gs_borun/greet"]:::src
  p2["측량사 위다<br/>대화 gs_wida/greet"]:::src
  p3["베스나<br/>대화 gs_vesna/greet"]:::src
  s_borun["보룬은 해를 밀어서 다시 뜨게 하려 한다. 바람이 자꾸 위 세…"]
  s_pushed["바람이 아니다. 누군가 위에서 두 손으로 밀었다."]
  p4["거인의 돌계단 살펴보기 떨어진 세 단  pushed_steps…"]:::src
  s_rope["동쪽 벼랑에 줄이 걸렸다. 꼭대기로 오를 수 있다."]
  p5["보룬<br/>대화 gs_borun/belt<br/>벼랑으로 올라가 보고 싶어요. 줄이 있을까요…"]:::src
  p6["세 입<br/>대화 gs_chimera/pass<br/>그럼 표결합시다."]:::src
  p7["거인의 돌계단의 세 입( three_mouths )<br/> three_mouths  죽음(death_…"]:::src
  p8["거인의 돌계단 지름길  42.0,22.0-40.0,18.0 <br/>빗장·밧줄을 풂(a쪽 끝에서)"]:::src
  s_vesna["꼭대기에 폭풍 거인 베스나가 숨어 있다. 단을 민 것은 베스나…"]
  s_vesna_yes["베스나가 이번 한 번은 단을 밀지 않기로 했다. 골렘에게 제대…"]
  p9["베스나<br/>대화 gs_vesna/yes<br/>오늘 하루만 밀지 말아요. 올라오게."]:::src
  s_laid["세 단이 놓였다. 보룬에게 알린다."]
  p10["하나 더<br/>대화 gs_golem/laid<br/>(지켜본다)"]:::src
  s_met(["완료<br/>보룬과 베스나가 마지막 단에 나란히 앉았다."]):::done
  p11["보룬<br/>대화 gs_borun/up<br/>아무 말 말고, 옆에 앉아요."]:::src
  p12["보룬<br/>대화 gs_borun/up_alone"]:::src
  n_dead_gs_vesna{{"dead_gs_vesna 꺼져 있음"}}
  s_alone(["완료<br/>보룬이 꼭대기에 올랐다. 거기에는 아무도 없었다."]):::done
  p13["거인의 돌계단의 베스나( vesna )<br/> vesna  죽음"]:::src
  s_stopped(["완료<br/>보룬이 끌을 내려놓았다. 계단은 여기까지다."]):::done
  p14["보룬<br/>대화 gs_borun/stop2<br/>(함께 해를 본다)"]:::src
  s_lost(["실패<br/>보룬이 죽었다. 골렘은 아직 돌을 나른다."]):::fail
  p15["거인의 돌계단의 보룬( borun )<br/> borun  죽음"]:::src
  p16["거인의 돌계단의 보룬( borun_top )<br/> borun_top  죽음"]:::src
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  n_dead_gs_vesna --> s_met
  p1 --> Q
  p1 --> s_borun
  p10 --> s_laid
  p11 --> s_alone
  p11 --> s_met
  p12 --> s_alone
  p12 --> s_met
  p13 --> s_alone
  p14 --> s_stopped
  p15 --> s_lost
  p16 --> s_lost
  p2 --> Q
  p3 --> Q
  p3 --> s_vesna
  p4 --> s_pushed
  p5 --> s_rope
  p6 --> s_rope
  p7 --> s_rope
  p8 --> s_rope
  p9 --> s_vesna_yes
  s_met -. "dead_gs_vesna" .-> p10
  s_met -. "gs_met" .-> p16
  s_vesna_yes -. "gs_vesna_yes" .-> p10
```

## 시작 조건

**`gs_borun_met`**

- 대화 [gs_borun/greet](../04_Dialogue_Database/gs_borun.md#node-greet) · `data/dialogues/gs_borun.json:10`

**`gs_wida_met`**

- 대화 [gs_wida/greet](../04_Dialogue_Database/gs_wida.md#node-greet) · `data/dialogues/gs_wida.json:10`

**`gs_vesna_met`**

- 대화 [gs_vesna/greet](../04_Dialogue_Database/gs_vesna.md#node-greet) · `data/dialogues/gs_vesna.json:10`

## 단계와 풀이 길

### borun

일지 글: 보룬은 해를 밀어서 다시 뜨게 하려 한다. 바람이 자꾸 위 세 단을 무너뜨린다고 믿는다.

영어: Borun means to push the sun until it rises again. He believes the wind keeps knocking down the top three steps.

조건: 깃발 `gs_borun_met`

- 대화 [gs_borun/greet](../04_Dialogue_Database/gs_borun.md#node-greet) → [`gs_borun_met`](../10_World_State_and_Flags/flags_ghij.md#gs_borun_met) · `data/dialogues/gs_borun.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### pushed

일지 글: 바람이 아니다. 누군가 위에서 두 손으로 밀었다.

영어: It isn't the wind. Someone pushed them from above, with both hands.

조건: 대화 태그 `gs_pushed`

- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 살펴보기 떨어진 세 단 `pushed_steps` (살펴보기 성공) → [`gs_pushed`](../10_World_State_and_Flags/flags_ghij.md#gs_pushed) · `data/maps/giant_stair.json:211`

### rope

일지 글: 동쪽 벼랑에 줄이 걸렸다. 꼭대기로 오를 수 있다.

영어: There's a line on the eastern cliff now. You can climb to the top.

조건: 깃발 `gs_rope`

- 대화 [gs_borun/belt](../04_Dialogue_Database/gs_borun.md#node-belt) 「벼랑으로 올라가 보고 싶어요. 줄이 있을까요?」 (조건 꺼짐(`gs_rope`)) → [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) · `data/dialogues/gs_borun.json:19`
- 대화 [gs_chimera/pass](../04_Dialogue_Database/gs_chimera.md#node-pass) 「그럼 표결합시다.」 (조건 `gs_vote_lion` 그리고 `gs_vote_goat`) → [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) · `data/dialogues/gs_chimera.json:22`
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)(`three_mouths`) (조건 꺼짐(`dead_gs_three`); `three_mouths` 죽음(death_flags)) → [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) · `data/maps/giant_stair.json:120`
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 지름길 `42.0,22.0-40.0,18.0` (빗장·밧줄을 풂(a쪽 끝에서)) → [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) · `data/maps/giant_stair.json:332`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### vesna

일지 글: 꼭대기에 폭풍 거인 베스나가 숨어 있다. 단을 민 것은 베스나다.

영어: Vesna, a storm giant, is hiding at the top. She's the one who pushes the steps down.

조건: 깃발 `gs_vesna_met`

- 대화 [gs_vesna/greet](../04_Dialogue_Database/gs_vesna.md#node-greet) → [`gs_vesna_met`](../10_World_State_and_Flags/flags_ghij.md#gs_vesna_met) · `data/dialogues/gs_vesna.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### vesna_yes

일지 글: 베스나가 이번 한 번은 단을 밀지 않기로 했다. 골렘에게 제대로 된 말로 시킨다.

영어: Vesna has agreed to leave the steps alone, just this once. Now to give the golem the right order.

조건: 깃발 `gs_vesna_yes`

- 대화 [gs_vesna/yes](../04_Dialogue_Database/gs_vesna.md#node-yes) 「오늘 하루만 밀지 말아요. 올라오게.」 (조건 `gs_borun_why`) → [`gs_vesna_yes`](../10_World_State_and_Flags/flags_ghij.md#gs_vesna_yes) · `data/dialogues/gs_vesna.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +125(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### laid

일지 글: 세 단이 놓였다. 보룬에게 알린다.

영어: The three steps are in place. Tell Borun.

조건: 깃발 `gs_laid`

- 대화 [gs_golem/laid](../04_Dialogue_Database/gs_golem.md#node-laid) 「(지켜본다)」 (조건 (`gs_order` 또는 `gs_borun_knows`) 그리고 (`gs_vesna_yes` 또는 `dead_gs_vesna`)) → [`gs_laid`](../10_World_State_and_Flags/flags_ghij.md#gs_laid) · `data/dialogues/gs_golem.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### met — 완료

일지 글: 보룬과 베스나가 마지막 단에 나란히 앉았다.

영어: Borun and Vesna are sitting side by side on the last step.

조건: (깃발 `gs_met` 그리고 아님 깃발 `dead_gs_vesna`)

- 대화 [gs_borun/up](../04_Dialogue_Database/gs_borun.md#node-up) 「아무 말 말고, 옆에 앉아요.」 → [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met) · `data/dialogues/gs_borun.json:32`
- 대화 [gs_borun/up_alone](../04_Dialogue_Database/gs_borun.md#node-up_alone) → [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met) · `data/dialogues/gs_borun.json:33`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +250(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- `dead_gs_vesna`이(가) 꺼져 있어야 한다

### alone — 완료

일지 글: 보룬이 꼭대기에 올랐다. 거기에는 아무도 없었다.

영어: Borun reached the top. There was no one there.

조건: (깃발 `gs_met` 그리고 깃발 `dead_gs_vesna`)

- 대화 [gs_borun/up](../04_Dialogue_Database/gs_borun.md#node-up) 「아무 말 말고, 옆에 앉아요.」 → [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met) · `data/dialogues/gs_borun.json:32`
- 대화 [gs_borun/up_alone](../04_Dialogue_Database/gs_borun.md#node-up_alone) → [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met) · `data/dialogues/gs_borun.json:33`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +250(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [베스나](../03_NPC_Database/gs_vesna.md)(`vesna`) (조건 꺼짐(`dead_gs_vesna`); `vesna` 죽음) → [`dead_gs_vesna`](../10_World_State_and_Flags/flags_def.md#dead_gs_vesna) · `data/maps/giant_stair.json:73`

### stopped — 완료

일지 글: 보룬이 끌을 내려놓았다. 계단은 여기까지다.

영어: Borun has put down his chisel. The stair ends here.

조건: 깃발 `gs_stopped`

- 대화 [gs_borun/stop2](../04_Dialogue_Database/gs_borun.md#node-stop2) 「(함께 해를 본다)」 (조건 `gs_needle`) → [`gs_stopped`](../10_World_State_and_Flags/flags_ghij.md#gs_stopped) · `data/dialogues/gs_borun.json:27`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 돌아오는 돌망치 ×1

### lost — 실패

일지 글: 보룬이 죽었다. 골렘은 아직 돌을 나른다.

영어: Borun is dead. The golem is still hauling stone.

조건: 깃발 `dead_gs_borun`

- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) (조건 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`); `borun` 죽음) → [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun) · `data/maps/giant_stair.json:49`
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) (조건 `gs_met` 그리고 꺼짐(`dead_gs_borun`); `borun_top` 죽음) → [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun) · `data/maps/giant_stair.json:61`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun) | `gs_borun_met`, `gs_met`, `gs_stopped` |
| [`dead_gs_golem`](../10_World_State_and_Flags/flags_def.md#dead_gs_golem) | `gs_laid` |
| [`dead_gs_vesna`](../10_World_State_and_Flags/flags_def.md#dead_gs_vesna) | `gs_vesna_met`, `gs_vesna_yes` |
| [`dead_gs_wida`](../10_World_State_and_Flags/flags_def.md#dead_gs_wida) | `gs_wida_met` |

## 결과가 바꾸는 것

**`gs_borun_met`** (단계 borun)

- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(again)

**`gs_pushed`** (단계 pushed)

- 대화 [gs_borun/wind](../04_Dialogue_Database/gs_borun.md#node-wind) 선택지 2 — 선택지 조건
- 대화 [gs_vesna/down](../04_Dialogue_Database/gs_vesna.md#node-down) 선택지 2 — 선택지 조건
- 대화 [gs_vesna/again](../04_Dialogue_Database/gs_vesna.md#node-again) 선택지 2 — 선택지 조건

**`gs_rope`** (단계 rope)

- 대화 [gs_borun/wind](../04_Dialogue_Database/gs_borun.md#node-wind) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_borun/golem](../04_Dialogue_Database/gs_borun.md#node-golem) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_borun/pushed](../04_Dialogue_Database/gs_borun.md#node-pushed) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_borun/knew](../04_Dialogue_Database/gs_borun.md#node-knew) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_borun/stopped](../04_Dialogue_Database/gs_borun.md#node-stopped) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_wida/who](../04_Dialogue_Database/gs_wida.md#node-who) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_wida/sums](../04_Dialogue_Database/gs_wida.md#node-sums) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_wida/tell](../04_Dialogue_Database/gs_wida.md#node-tell) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_wida/kind](../04_Dialogue_Database/gs_wida.md#node-kind) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건
- 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 지름길 `42.0,22.0-40.0,18.0` — 지름길 열림

**`gs_vesna_met`** (단계 vesna)

- 대화 [gs_borun/whom](../04_Dialogue_Database/gs_borun.md#node-whom) 선택지 2 — 선택지 조건
- 대화 [gs_borun/wind](../04_Dialogue_Database/gs_borun.md#node-wind) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_borun/again](../04_Dialogue_Database/gs_borun.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_borun/again](../04_Dialogue_Database/gs_borun.md#node-again) 선택지 3 — 선택지 조건
- 대화 [gs_borun/stop](../04_Dialogue_Database/gs_borun.md#node-stop) 선택지 1 — 선택지 조건
- 대화 [gs_borun/stopped](../04_Dialogue_Database/gs_borun.md#node-stopped) 선택지 1 — 선택지 조건
- 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(again)
- 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 2 — 선택지 조건

**`gs_vesna_yes`** (단계 vesna_yes)

- 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1 — 선택지 조건
- 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(wait)

**`gs_laid`** (단계 laid)

- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(up_alone)
- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(ready)
- 대화 [gs_golem](../04_Dialogue_Database/gs_golem.md) — 시작 노드 갈림(done)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more`) — 인물·적 등장 조건(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more_top`) — 인물·적 등장 조건
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 물 `last_three` — 물이 빠지는 조건
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story0` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story1` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story2` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story3` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story4` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)

**`gs_met`** (단계 met)

- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(top_alone)
- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(top)
- 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(top)
- 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(alone)
- 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(met)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) — 인물·적 등장 조건(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) — 인물·적 등장 조건
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story5` — 바닥 이야기 장면이 나타남
- 에필로그 `byroads/gs_sunrise` — 에필로그 장면
- 에필로그 `byroads/gs_empty_seat` — 에필로그 장면
- 에필로그 `byroads/gs_rested` — 에필로그 장면(꺼져 있어야 함)

**`dead_gs_vesna`** (단계 met)

- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(top_alone)
- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(up_alone)
- 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1 — 선택지 조건
- 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(alone)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [베스나](../03_NPC_Database/gs_vesna.md)(`vesna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/gs_sunrise` — 에필로그 장면(꺼져 있어야 함)
- 에필로그 `byroads/gs_empty_seat` — 에필로그 장면

**`gs_met`** (단계 alone)

- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(top_alone)
- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(top)
- 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(top)
- 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(alone)
- 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(met)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) — 인물·적 등장 조건(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) — 인물·적 등장 조건
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story5` — 바닥 이야기 장면이 나타남
- 에필로그 `byroads/gs_sunrise` — 에필로그 장면
- 에필로그 `byroads/gs_empty_seat` — 에필로그 장면
- 에필로그 `byroads/gs_rested` — 에필로그 장면(꺼져 있어야 함)

**`dead_gs_vesna`** (단계 alone)

- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(top_alone)
- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(up_alone)
- 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1 — 선택지 조건
- 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(alone)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [베스나](../03_NPC_Database/gs_vesna.md)(`vesna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/gs_sunrise` — 에필로그 장면(꺼져 있어야 함)
- 에필로그 `byroads/gs_empty_seat` — 에필로그 장면

**`gs_stopped`** (단계 stopped)

- 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(stopped)
- 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(stopped)
- 에필로그 `byroads/gs_rested` — 에필로그 장면

**`dead_gs_borun`** (단계 lost)

- 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md) — 시작 노드 갈림(dead)
- 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md) — 시작 노드 갈림(dead)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) — 인물·적 등장 조건(꺼져 있어야 함)
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/gs_sunrise` — 에필로그 장면(꺼져 있어야 함)
- 에필로그 `byroads/gs_empty_seat` — 에필로그 장면(꺼져 있어야 함)
- 에필로그 `byroads/gs_rested` — 에필로그 장면(꺼져 있어야 함)

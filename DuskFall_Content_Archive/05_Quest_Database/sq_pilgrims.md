# 사라진 순례자 (sq_pilgrims)

> 표식을 태우러 한낮 수도원에 오른 사람들이 내려오지 않는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Missing Pilgrims |
| 영어 설명 | Those who climb to Noonhold to have their marks burned away do not come down. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [헤스타 하른](../03_NPC_Database/hesta_harn.md), [치유사 유니](../03_NPC_Database/nh_yuni.md), [욜 하른](../03_NPC_Database/yol_harn.md) |
| 관련 인물 | [헤스타 하른](../03_NPC_Database/hesta_harn.md), [치유사 유니](../03_NPC_Database/nh_yuni.md), [욜 하른](../03_NPC_Database/yol_harn.md), [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md), [원장 하룬 벨](../03_NPC_Database/harun_vell.md), [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md), [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md), [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md), [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md), [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md) |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md), [언덕길](../02_World_and_Maps/ember_road.md) |
| 끝나는 단계 | `reunited`, `told_truth`, `lied` |
| 실패 단계 | `dead_hesta` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/noonhold_quests.json:5` |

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
  Q(["퀘스트 시작<br/>사라진 순례자"])
  p1["헤스타 하른<br/>대화 nh_hesta/greet 3번<br/>찾아볼게요."]:::src
  p2["헤스타 하른<br/>대화 nh_hesta/down 1번<br/>안 되죠. 가서 볼게요."]:::src
  p3["헤스타 하른<br/>대화 nh_hesta/mark 1번<br/>욜 하른이라고 했죠. 찾아볼게요."]:::src
  p4["헤스타 하른<br/>대화 nh_hesta/bye<br/>아직 찾는 중이에요."]:::src
  p5["한낮 수도원 살펴보기 계단에 놓인 신발  stair_shoes…"]:::src
  p6["한낮 수도원 살펴보기 계단에 놓인 신발  stair_shoes…"]:::src
  p7["한낮 수도원 살펴보기 협곡에 쌓인 재  gorge_ash "]:::src
  p8["한낮 수도원 살펴보기 협곡에 쌓인 재  gorge_ash "]:::src
  p9["한낮 수도원 살펴보기 재 더미  ash_heap "]:::src
  p10["한낮 수도원 살펴보기 재 더미  ash_heap "]:::src
  p11["한낮 수도원 살펴보기 순례 명부  pilgrim_registe…"]:::src
  p12["한낮 수도원 살펴보기 순례 명부  pilgrim_registe…"]:::src
  p13["언덕길 살펴보기 해를 새긴 이정표  noon_milestone…"]:::src
  p14["치유사 유니<br/>대화 nh_yuni/wait<br/>아직이야. 조금만 더 기다려."]:::src
  p15["치유사 유니<br/>대화 nh_yuni/free 1번<br/>처마에서 보자."]:::src
  p16["욜 하른<br/>대화 nh_yol/hesta 1번<br/>많이요. 지하에 재 버리는 구멍이 있어요. …"]:::src
  p17["욜 하른<br/>대화 nh_yol/proof 1번<br/>지하에 재 버리는 구멍이 있어요. 그리로 나…"]:::src
  p18["욜 하른<br/>대화 nh_yol/no<br/>거기서 나온 사람은 하나도 없어요. 같이 내…<br/>판정 설득(매력) DC 13 실패"]:::src
  p19["욜 하른<br/>대화 nh_yol/leave<br/>타고 싶으면 타세요. 안 말려요."]:::src
  s_shoes["계단에 놓인 신발은 앞코가 아래를 본다. 누가 돌아가라고 놓았…"]
  s_yol["헤스타의 짝 욜 하른이 엿새 전에 올라갔다."]
  s_register["명부에 스물둘이 「정오에 듦」. 나간 사람은 없다."]
  s_ash["재 속에 단추와 죔쇠가 있다."]
  s_truth["표식만 태우는 법은 없다. 빛은 표식에서 멈추지 않는다."]
  p20["옛 원장 에드빈<br/>대화 nh_edwin/free 1번<br/>정오의 방에서 봬요."]:::src
  p21["원장 하룬 벨<br/>대화 nh_harun/yield 1번<br/>(일으켜 세워 데리고 나간다)<br/>판정 설득(매력) DC 14 성공"]:::src
  p22["한낮의 파수 수사<br/>대화 nh_monk/told 1번<br/>문을 열어 주세요. 아직 갇힌 사람이 있어요…<br/>판정 설득(매력) DC 12 성공"]:::src
  p23["치유사 유니<br/>대화 nh_yuni/noon 1번<br/>나가자. 문은 열려 있어."]:::src
  m_nh_brand_truth["그 밖의 1곳"]:::src
  s_told["수사들에게 알렸다. 창을 내려놓고 문을 열었다."]
  s_yuni["신발을 놓은 견습 유니를 풀어 주었다."]
  s_yol_free["욜이 마음을 돌렸다. 처마로 내려갔다."]
  s_reunited(["완료<br/>헤스타가 욜의 손을 잡았다. 표식 있는 손을."]):::done
  p24["헤스타 하른<br/>대화 nh_hesta/home 1번<br/>(샌들을 받는다)"]:::src
  s_told_truth(["완료<br/>욜은 정오에 들었다. 헤스타에게 사실대로 말했다."]):::done
  p25["헤스타 하른<br/>대화 nh_hesta/truth 1번<br/>(곁에 앉아 있는다)"]:::src
  s_lied(["완료<br/>욜은 정오에 들었다. 헤스타에게는 나아서 동쪽으로 갔다고 했다…"]):::done
  p26["헤스타 하른<br/>대화 nh_hesta/lie 1번<br/>(보낸다)<br/>판정 기만(매력) DC 13 성공"]:::src
  s_dead_hesta(["실패<br/>헤스타가 죽었다. 욜의 소식을 기다릴 사람이 없다."]):::fail
  p27["한낮 수도원의 헤스타 하른( hesta )<br/> hesta  죽음"]:::src
  Q -. "nh_ash_seen" .-> p17
  Q -. "nh_ash_seen" .-> p22
  Q -. "nh_hesta_met" .-> p16
  Q -. "nh_register" .-> p17
  Q -. "nh_register" .-> p21
  Q -. "nh_register" .-> p22
  Q -.-> p20
  Q -.-> p23
  Q -.-> p24
  Q -.-> p25
  Q -.-> p26
  Q -.-> p27
  m_nh_brand_truth --> s_truth
  p1 --> Q
  p1 --> s_yol
  p10 --> Q
  p10 --> s_ash
  p11 --> Q
  p11 --> s_register
  p12 --> Q
  p12 --> s_register
  p13 --> Q
  p14 --> Q
  p15 --> Q
  p15 --> s_yuni
  p16 --> Q
  p16 --> s_yol_free
  p17 --> Q
  p17 --> s_yol_free
  p18 --> Q
  p19 --> Q
  p2 --> Q
  p2 --> s_yol
  p20 --> s_truth
  p21 --> s_truth
  p22 --> s_told
  p22 --> s_truth
  p23 --> s_truth
  p24 --> s_reunited
  p25 --> s_told_truth
  p26 --> s_lied
  p27 --> s_dead_hesta
  p3 --> Q
  p3 --> s_yol
  p4 --> Q
  p4 --> s_yol
  p5 --> Q
  p5 --> s_shoes
  p6 --> Q
  p6 --> s_shoes
  p7 --> Q
  p7 --> s_ash
  p8 --> Q
  p8 --> s_ash
  p9 --> Q
  p9 --> s_ash
```

## 시작 조건

**`nh_hesta_met`**

- 대화 [nh_hesta/greet](../04_Dialogue_Database/nh_hesta.md#node-greet) 선택지 3 「찾아볼게요.」 · `data/dialogues/nh_hesta.json:14`
- 대화 [nh_hesta/down](../04_Dialogue_Database/nh_hesta.md#node-down) 선택지 1 「안 되죠. 가서 볼게요.」 · `data/dialogues/nh_hesta.json:18`
- 대화 [nh_hesta/mark](../04_Dialogue_Database/nh_hesta.md#node-mark) 선택지 1 「욜 하른이라고 했죠. 찾아볼게요.」 · `data/dialogues/nh_hesta.json:21`
- 대화 [nh_hesta/bye](../04_Dialogue_Database/nh_hesta.md#node-bye) 「아직 찾는 중이에요.」 · `data/dialogues/nh_hesta.json:52`

**대화 태그 `nh_shoes_stair`**

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 계단에 놓인 신발 `stair_shoes` (살펴보기 성공) · `data/maps/noonhold.json:591`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 계단에 놓인 신발 `stair_shoes` (살펴보기 실패) · `data/maps/noonhold.json:591`

**대화 태그 `nh_ash_seen`**

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 협곡에 쌓인 재 `gorge_ash` (살펴보기 성공) · `data/maps/noonhold.json:627`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 협곡에 쌓인 재 `gorge_ash` (살펴보기 실패) · `data/maps/noonhold.json:627`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 재 더미 `ash_heap` (살펴보기 성공) · `data/maps/noonhold.json:1531`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 재 더미 `ash_heap` (살펴보기 실패) · `data/maps/noonhold.json:1531`

**대화 태그 `nh_register`**

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 순례 명부 `pilgrim_register` (살펴보기 성공) · `data/maps/noonhold.json:1273`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 순례 명부 `pilgrim_register` (살펴보기 실패) · `data/maps/noonhold.json:1273`

**대화 태그 `nh_heard_road`**

- [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 해를 새긴 이정표 `noon_milestone` (살펴보기 성공) · `data/maps/ember_road.json:507`

**`nh_yuni_met`**

- 대화 [nh_yuni/wait](../04_Dialogue_Database/nh_yuni.md#node-wait) 「아직이야. 조금만 더 기다려.」 · `data/dialogues/nh_yuni.json:15`
- 대화 [nh_yuni/free](../04_Dialogue_Database/nh_yuni.md#node-free) 선택지 1 「처마에서 보자.」 · `data/dialogues/nh_yuni.json:16`

**`nh_yuni_free`**

- 대화 [nh_yuni/free](../04_Dialogue_Database/nh_yuni.md#node-free) 선택지 1 「처마에서 보자.」 · `data/dialogues/nh_yuni.json:16`

**`nh_yol_met`**

- 대화 [nh_yol/hesta](../04_Dialogue_Database/nh_yol.md#node-hesta) 선택지 1 「많이요. 지하에 재 버리는 구멍이 있어요. 그리로 나가요.」 (조건 `nh_hesta_met`) · `data/dialogues/nh_yol.json:11`
- 대화 [nh_yol/proof](../04_Dialogue_Database/nh_yol.md#node-proof) 선택지 1 「지하에 재 버리는 구멍이 있어요. 그리로 나가면 돼요.」 (조건 `nh_register` 그리고 `nh_ash_seen`) · `data/dialogues/nh_yol.json:12`
- 대화 [nh_yol/no](../04_Dialogue_Database/nh_yol.md#node-no) 「거기서 나온 사람은 하나도 없어요. 같이 내려가요.」 (설득(매력) DC 13 실패) · `data/dialogues/nh_yol.json:13`
- 대화 [nh_yol/leave](../04_Dialogue_Database/nh_yol.md#node-leave) 「타고 싶으면 타세요. 안 말려요.」 · `data/dialogues/nh_yol.json:14`

## 단계와 풀이 길

### shoes

일지 글: 계단에 놓인 신발은 앞코가 아래를 본다. 누가 돌아가라고 놓았다.

영어: The shoes on the stair point down. Someone set them there to say: go back.

조건: 대화 태그 `nh_shoes_stair`

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 계단에 놓인 신발 `stair_shoes` (살펴보기 성공) → [`nh_shoes_stair`](../10_World_State_and_Flags/flags_klmn.md#nh_shoes_stair) · `data/maps/noonhold.json:591`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 계단에 놓인 신발 `stair_shoes` (살펴보기 실패) → [`nh_shoes_stair`](../10_World_State_and_Flags/flags_klmn.md#nh_shoes_stair) · `data/maps/noonhold.json:591`

### yol

일지 글: 헤스타의 짝 욜 하른이 엿새 전에 올라갔다.

영어: Hesta's partner, Yol Harn, went up six days ago.

조건: 깃발 `nh_hesta_met`

- 대화 [nh_hesta/greet](../04_Dialogue_Database/nh_hesta.md#node-greet) 선택지 3 「찾아볼게요.」 → [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) · `data/dialogues/nh_hesta.json:14`
- 대화 [nh_hesta/down](../04_Dialogue_Database/nh_hesta.md#node-down) 선택지 1 「안 되죠. 가서 볼게요.」 → [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) · `data/dialogues/nh_hesta.json:18`
- 대화 [nh_hesta/mark](../04_Dialogue_Database/nh_hesta.md#node-mark) 선택지 1 「욜 하른이라고 했죠. 찾아볼게요.」 → [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) · `data/dialogues/nh_hesta.json:21`
- 대화 [nh_hesta/bye](../04_Dialogue_Database/nh_hesta.md#node-bye) 「아직 찾는 중이에요.」 → [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) · `data/dialogues/nh_hesta.json:52`
- 시뮬레이션에서 켜짐: side, side_fight

### register

일지 글: 명부에 스물둘이 「정오에 듦」. 나간 사람은 없다.

영어: Twenty-two in the register "entered noon." No one ever left.

조건: 대화 태그 `nh_register`

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 순례 명부 `pilgrim_register` (살펴보기 성공) → [`nh_register`](../10_World_State_and_Flags/flags_klmn.md#nh_register) · `data/maps/noonhold.json:1273`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 순례 명부 `pilgrim_register` (살펴보기 실패) → [`nh_register`](../10_World_State_and_Flags/flags_klmn.md#nh_register) · `data/maps/noonhold.json:1273`

### ash

일지 글: 재 속에 단추와 죔쇠가 있다.

영어: There are buttons and buckles in the ash.

조건: 대화 태그 `nh_ash_seen`

- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 협곡에 쌓인 재 `gorge_ash` (살펴보기 성공) → [`nh_ash_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_ash_seen) · `data/maps/noonhold.json:627`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 협곡에 쌓인 재 `gorge_ash` (살펴보기 실패) → [`nh_ash_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_ash_seen) · `data/maps/noonhold.json:627`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 재 더미 `ash_heap` (살펴보기 성공) → [`nh_ash_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_ash_seen) · `data/maps/noonhold.json:1531`
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 살펴보기 재 더미 `ash_heap` (살펴보기 실패) → [`nh_ash_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_ash_seen) · `data/maps/noonhold.json:1531`

### truth

일지 글: 표식만 태우는 법은 없다. 빛은 표식에서 멈추지 않는다.

영어: There is no way to burn only the mark. The light doesn't stop there.

조건: 깃발 `nh_brand_truth`

- 대화 [nh_edwin/free](../04_Dialogue_Database/nh_edwin.md#node-free) 선택지 1 「정오의 방에서 봬요.」 → [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) · `data/dialogues/nh_edwin.json:12`
- 대화 [nh_harun/yield](../04_Dialogue_Database/nh_harun.md#node-yield) 선택지 1 「(일으켜 세워 데리고 나간다)」 (조건 `nh_altar_hands` 그리고 `nh_register`; 설득(매력) DC 14 성공) → [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) · `data/dialogues/nh_harun.json:34`
- 대화 [nh_monk/told](../04_Dialogue_Database/nh_monk.md#node-told) 선택지 1 「문을 열어 주세요. 아직 갇힌 사람이 있어요.」 (조건 `nh_register` 그리고 `nh_ash_seen`; 설득(매력) DC 12 성공) → [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) · `data/dialogues/nh_monk.json:13`
- 대화 [nh_yuni/noon](../04_Dialogue_Database/nh_yuni.md#node-noon) 선택지 1 「나가자. 문은 열려 있어.」 → [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) · `data/dialogues/nh_yuni.json:13`
- 대화 [nh_yuni/noon](../04_Dialogue_Database/nh_yuni.md#node-noon) 선택지 2 「조금만 더 숨어 있어. 다시 올게.」 → [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) · `data/dialogues/nh_yuni.json:13`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +110(맵별 배율 적용); 경험치 +45(맵별 배율 적용); 경험치 +75(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### told

일지 글: 수사들에게 알렸다. 창을 내려놓고 문을 열었다.

영어: We told the monks. They laid down their spears and opened the doors.

조건: 깃발 `nh_monks_told`

- 대화 [nh_monk/told](../04_Dialogue_Database/nh_monk.md#node-told) 선택지 1 「문을 열어 주세요. 아직 갇힌 사람이 있어요.」 (조건 `nh_register` 그리고 `nh_ash_seen`; 설득(매력) DC 12 성공) → [`nh_monks_told`](../10_World_State_and_Flags/flags_klmn.md#nh_monks_told) · `data/dialogues/nh_monk.json:13`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용)

### yuni

일지 글: 신발을 놓은 견습 유니를 풀어 주었다.

영어: We freed Yuni, the novice who set out the shoes.

조건: 깃발 `nh_yuni_free`

- 대화 [nh_yuni/free](../04_Dialogue_Database/nh_yuni.md#node-free) 선택지 1 「처마에서 보자.」 → [`nh_yuni_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_free) · `data/dialogues/nh_yuni.json:16`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### yol_free

일지 글: 욜이 마음을 돌렸다. 처마로 내려갔다.

영어: Yol changed his mind and went down to the eaves.

조건: 깃발 `nh_yol_free`

- 대화 [nh_yol/hesta](../04_Dialogue_Database/nh_yol.md#node-hesta) 선택지 1 「많이요. 지하에 재 버리는 구멍이 있어요. 그리로 나가요.」 (조건 `nh_hesta_met`) → [`nh_yol_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_free) · `data/dialogues/nh_yol.json:11`
- 대화 [nh_yol/proof](../04_Dialogue_Database/nh_yol.md#node-proof) 선택지 1 「지하에 재 버리는 구멍이 있어요. 그리로 나가면 돼요.」 (조건 `nh_register` 그리고 `nh_ash_seen`) → [`nh_yol_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_free) · `data/dialogues/nh_yol.json:12`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### reunited — 완료

일지 글: 헤스타가 욜의 손을 잡았다. 표식 있는 손을.

영어: Hesta took Yol's hand, the one with the mark.

조건: 깃발 `nh_hesta_reunited`

- 대화 [nh_hesta/home](../04_Dialogue_Database/nh_hesta.md#node-home) 선택지 1 「(샌들을 받는다)」 → [`nh_hesta_reunited`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_reunited) · `data/dialogues/nh_hesta.json:31`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용); 아이템 얻음: 천 계단 샌들 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### told_truth — 완료

일지 글: 욜은 정오에 들었다. 헤스타에게 사실대로 말했다.

영어: Yol entered noon. We told Hesta the truth.

조건: 깃발 `nh_hesta_truth`

- 대화 [nh_hesta/truth](../04_Dialogue_Database/nh_hesta.md#node-truth) 선택지 1 「(곁에 앉아 있는다)」 → [`nh_hesta_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_truth) · `data/dialogues/nh_hesta.json:38`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +45(맵별 배율 적용); 아이템 얻음: 재 유리구슬 ×1

### lied — 완료

일지 글: 욜은 정오에 들었다. 헤스타에게는 나아서 동쪽으로 갔다고 했다.

영어: Yol entered noon. We told Hesta he was cured and had gone east.

조건: 깃발 `nh_hesta_lie`

- 대화 [nh_hesta/lie](../04_Dialogue_Database/nh_hesta.md#node-lie) 선택지 1 「(보낸다)」 (기만(매력) DC 13 성공) → [`nh_hesta_lie`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_lie) · `data/dialogues/nh_hesta.json:44`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +30(맵별 배율 적용)

### dead_hesta — 실패

일지 글: 헤스타가 죽었다. 욜의 소식을 기다릴 사람이 없다.

영어: Hesta is dead. There is no one left waiting for word of Yol.

조건: 깃발 `dead_hesta_harn`

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) (조건 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`); `hesta` 죽음) → [`dead_hesta_harn`](../10_World_State_and_Flags/flags_def.md#dead_hesta_harn) · `data/maps/noonhold.json:26`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_hesta_harn`](../10_World_State_and_Flags/flags_def.md#dead_hesta_harn) | `nh_hesta_lie`, `nh_hesta_met`, `nh_hesta_reunited`, `nh_hesta_truth` |
| [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni) | `nh_yuni_free`, `nh_yuni_met` |
| [`dead_yol_harn`](../10_World_State_and_Flags/flags_def.md#dead_yol_harn) | `nh_yol_free`, `nh_yol_met` |
| [`nh_hesta_lie`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_lie) | `dead_hesta_harn`, `nh_hesta_met`, `nh_hesta_reunited`, `nh_hesta_truth` |

## 결과가 바꾸는 것

**`nh_shoes_stair`** (단계 shoes)

- 대화 [nh_gav/greet](../04_Dialogue_Database/nh_gav.md#node-greet) 선택지 3 — 선택지 조건

**`nh_hesta_met`** (단계 yol)

- 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(again)
- 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 대화 뒤 한마디 조건(sayra)
- 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 1 — 선택지 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_hesta_met` — 맵 변화: mark

**`nh_register`** (단계 register)

- 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 1 — 선택지 조건
- 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 2 — 선택지 조건

**`nh_ash_seen`** (단계 ash)

- 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [nh_monk/greet](../04_Dialogue_Database/nh_monk.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 2 — 선택지 조건

**`nh_brand_truth`** (단계 truth)

- 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 대화 뒤 한마디 조건(isern)

**`nh_monks_told`** (단계 told)

- 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 1 — 선택지 조건
- 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(after)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)(`dorm_monk`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_2)(`abbot_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_monks_told` — 맵 변화: unlock
- [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건

**`nh_yuni_free`** (단계 yuni)

- 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 시작 노드 갈림(eaves)
- 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 대화 뒤 한마디 조건(bruna)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) — 인물·적 등장 조건(꺼져 있어야 함)

**`nh_yol_free`** (단계 yol_free)

- 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(home)
- 대화 [nh_hesta/again](../04_Dialogue_Database/nh_hesta.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nh_yol](../04_Dialogue_Database/nh_yol.md) — 시작 노드 갈림(home)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) — 인물·적 등장 조건
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) — 인물·적 등장 조건(꺼져 있어야 함)
- 사건 장부 `d_nh_yol_free` — 사건 장부

**`nh_hesta_reunited`** (단계 reunited)

- 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(after)

**`nh_hesta_truth`** (단계 told_truth)

- 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(after_truth)
- 사건 장부 `d_nh_hesta_truth` — 사건 장부

**`nh_hesta_lie`** (단계 lied)

- 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 대화 뒤 한마디 조건(tis)
- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) — 인물·적 등장 조건(꺼져 있어야 함)
- 사건 장부 `d_nh_hesta_lie` — 사건 장부

**`dead_hesta_harn`** (단계 dead_hesta)

- [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `hesta_harn` — 이름의 책에 적힘

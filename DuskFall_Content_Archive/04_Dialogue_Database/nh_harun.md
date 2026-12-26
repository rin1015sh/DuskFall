# nh_harun — 원장 하룬 벨

| 항목 | 내용 |
|---|---|
| 화자 | 원장 하룬 벨 / Harun Vell, the Abbot |
| 인물 | [원장 하룬 벨](../03_NPC_Database/harun_vell.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | hostile |
| 규모 | 노드 11 · 선택지 21(조건 8, 판정 4) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 4/11 방문 |
| 원본 | `data/dialogues/nh_harun.json` |
| 기획 메모(원본 note_ko) | 보스. 증거·수사들의 침묵·아이들 이야기로 멈추게 하거나, 손잡거나, 싸운다. 아이들 이야기(에드빈을 풀어 준 뒤)는 판정이 없다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)에게 말 걸기(칸 174,35) | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) | `data/maps/noonhold.json:259` |
| 구역 진입: [한낮 수도원](../02_World_and_Maps/noonhold.md) 구역 「정오의 방」(`noon_room`) · 필요한 인물 `abbot_harun` | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_harun_kept`) | `data/dialogues/nh_harun.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nh_harun_kept` | [after](#node-after) | `data/dialogues/nh_harun.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_harun.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nh_harun_kept "| n8
  n0["greet<br/>방 한가운데로 빛이 쏟아지고, 돌판 앞에…"]
  n1["count<br/>하룬의 웃음이 얼굴에 그대로 굳어 버립니…"]
  n2["supper<br/>하룬이 손으로 돌판을 짚습니다. 그러지 …"]
  n3["yield<br/>하룬이 쥐고 있던 거울 끈을 놓습니다. …"]
  n4["deal_yol<br/>하룬이 종을 한 번 치자, 욜이 신을 벗…"]
  n5["deal<br/>하룬은 안을 보지도 않고 서랍을 통째로 …"]
  n6(["rage<br/>하룬이 거울 끈을 주먹에 감아쥡니다. 「…<br/>⚔ 전투"])
  class n6 fight
  n7(["back<br/>「기다릴게요. 천천히 와요. 나는 여기 …"])
  class n7 fin
  n8["after<br/>하룬은 거울을 닦고 있습니다. 그림자 하…"]
  n9["tl_own_light<br/>하룬이 당신의 빛 위에 손을 올립니다. …<br/>⚑tl_own_light_said"]
  n10["tl_counting<br/>하룬이 소리 없이 입술만 움직입니다. 이…<br/>⚑tl_counting_said"]
  n0 -->|"1. 스물두 번 다 그렇게 말했어요?"| n1
  n0 -->|"🔒2. 성공: 돌판에 탄 손이 스물둘이에요. 나…  설득 매력 DC 14 "| n3
  n0 -.->|"🔒2. 실패: 돌판에 탄 손이 스물둘이에요. 나…"| n6
  n0 -->|"🔒3. 성공: 아래 수사들이 창을 내려놨어요. …  설득 매력 DC 11 "| n3
  n0 -.->|"🔒3. 실패: 아래 수사들이 창을 내려놨어요. …"| n6
  n0 -->|"🔒4. 욜 하른을 부르세요. 우린 문 쪽…"| n4
  n0 -->|"🔒5. 수도원 일엔 참견 안 할게요. 대…"| n5
  n0 -->|"6. (칼을 뽑는다)"| n6
  n0 -->|"7. (물러난다)"| n7
  n0 -->|"🔒8. 성공: (손바닥에 작은 빛을 켠다. 뜨겁…  비전학 지능 DC 14 "| n9
  n0 -.->|"🔒8. 실패: (손바닥에 작은 빛을 켠다. 뜨겁…"| n6
  n1 -->|"🔒1. 성공: 그만둬도 돼요. 지금 끈만 놓으면…  설득 매력 DC 14 "| n3
  n1 -.->|"🔒1. 실패: 그만둬도 돼요. 지금 끈만 놓으면…"| n6
  n1 -->|"🔒2. 아이들이 저녁을 못 먹었죠."| n2
  n1 -->|"3. (칼을 뽑는다)"| n6
  n1 -->|"4. (물러난다)"| n7
  n1 -->|"🔒5. 세면 더 못 자요. 저도 해 봤어…"| n10
  n2 -->|"1. 당신이 불러서 해가 진 게 아니에…"| n3
  n2 -->|"2. 그래서 스물둘을 태웠어? 지금 그…"| n6
  n9 -->|"1. (그가 손을 뗄 때까지 빛을 켜 …"| n3
  n10 -->|"1. …당신도 아이가 있었어요?"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_harun.json:12` · 화자 원장 하룬 벨

> 방 한가운데로 빛이 쏟아지고, 돌판 앞에 선 사람이 당신을 보며 웃습니다. 눈 밑이 검은 것을 보니 오랫동안 못 잔 것이 분명합니다. 「[smile]왔군요. 겁먹지 말고, 손을 여기 올려 봐요. 왼손. 옳지. [b]이번에는[/b] 멈출 거예요. 이번에는 거울을 반 뼘 뒤로 물렸거든요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 스물두 번 다 그렇게 말했어요? | — | → [count](#node-count) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 돌판에 탄 손이 스물둘이에요. 나간 사람은 없고요. 그만하세요. | `nh_altar_hands` 그리고 `nh_register`<br>🎲 설득(매력) DC 14 | 성공 → [yield](#node-yield)<br>실패 → [rage](#node-rage)<br>실패 대답: 하룬은 돌판의 손자국을 내려다보면서도 거울 끈을 놓지 않습니다. 「[angry]알아요. 스물둘. 그러니까 더 못 멈춰요. 여기서 그만두면 [tremble]그 사람들은 그냥 탄 게 되잖아요.[/tremble] 한 번만 더 하면 돼요. [shout]손 올려요![/shout][/angry]」 거울 일곱 장이 한꺼번에 당신 쪽으로 돌아갑니다. | 구현 완료 — 엔진 실행 | `14` |
| 3 | 아래 수사들이 창을 내려놨어요. 이제 다들 알아요. | `nh_monks_told`<br>🎲 설득(매력) DC 11 | 성공 → [yield](#node-yield)<br>실패 → [rage](#node-rage)<br>실패 대답: 하룬은 아래층 쪽으로 귀를 기울이다가 고개를 젓습니다. 「눈이 아파서 그래요. 다들 잠깐 아파서. 해만 안 지면 다시 들 거예요. 그러니까 내가 잡고 있어야죠. [shake]나라도.[/shake] [shout]비켜요, 빛 가리지 말고![/shout]」 그가 끈을 당기자 거울 일곱 장이 당신 쪽으로 돌아갑니다. | 구현 완료 — 엔진 실행 | `15` |
| 4 | 욜 하른을 부르세요. 우린 문 쪽을 보고 있을게요. | 꺼짐(`nh_yol_free`) 그리고 `nh_yol_met` | → [deal_yol](#node-deal_yol) | 구현 완료 — 엔진 실행 | `16` |
| 5 | 수도원 일엔 참견 안 할게요. 대신 값은 쳐 주셔야죠. | `nh_yol_free` | → [deal](#node-deal) | 구현 완료 — 엔진 실행 | `17` |
| 6 | (칼을 뽑는다) | — | → [rage](#node-rage) | 구현 완료 — 엔진 실행 | `18` |
| 7 | (물러난다) | — | → [back](#node-back) | 구현 완료 — 엔진 실행 | `19` |
| 8 | (손바닥에 작은 빛을 켠다. 뜨겁지 않은 빛이다) 빛이 꼭 태우지는 않아요. 봐요. 여기에 손을 올려 봐요. | ([직업: sorcerer] 또는 [종족: astran] 또는 [직업: paladin]) 그리고 꺼짐(`tl_own_light_said`)<br>🎲 비전학(지능) DC 14 | 성공 → [tl_own_light](#node-tl_own_light)<br>실패 → [rage](#node-rage)<br>실패 대답: 당신의 손바닥에 켠 빛은 이 방의 빛에 묻혀 보이지도 않습니다. 하룬이 눈을 가늘게 뜨고 한참 들여다봅니다. 「…아무것도 없는데요. 그렇게 약한 걸로는 해를 못 붙잡아요. [shake]장난하지 마세요.[/shake] [shout]저걸 보라고! 고개 들어![/shout]」 거울 일곱 장이 한꺼번에 당신 쪽으로 돌아갑니다. | 구현 완료 — 엔진 실행 | `20` |

### node count

`data/dialogues/nh_harun.json:22` · 화자 원장 하룬 벨

> 하룬의 웃음이 얼굴에 그대로 굳어 버립니다. 「[sad]…세고 있었어요? 나도 세요. 자려고 누우면. [tremble]그런데 여기선 아무도 못 자요. 밝아서.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그만둬도 돼요. 지금 끈만 놓으면 돼요. | (`nh_altar_hands` 또는 `nh_register` 또는 `nh_monks_told`)<br>🎲 설득(매력) DC 14 | 성공 → [yield](#node-yield)<br>실패 → [rage](#node-rage)<br>실패 대답: 끈을 쥔 하룬의 손가락이 풀릴 듯하다가 도로 오므라듭니다. 「놓으면 져요. 지면 캄캄해지고, 캄캄하면 [tremble]다 보일 거 아니에요. 스물두 명이.[/tremble] 안 돼요. [shout]안 놔! 못 놔![/shout]」 거울 일곱 장이 한꺼번에 당신 쪽으로 돌아갑니다. | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `23` |
| 2 | 아이들이 저녁을 못 먹었죠. | `nh_edwin_free` | → [supper](#node-supper) | 구현 완료 — 엔진 실행 | `24` |
| 3 | (칼을 뽑는다) | — | → [rage](#node-rage) | 구현 완료 — 줄거리 시뮬레이션(side_fight)* · 엔진 실행 | `25` |
| 4 | (물러난다) | — | → [back](#node-back) | 구현 완료 — 엔진 실행 | `26` |
| 5 | 세면 더 못 자요. 저도 해 봤어요. 이름으로 불러 봐요. | ([직업: monk] 또는 [배경: haunted]) 그리고 꺼짐(`tl_counting_said`) | → [tl_counting](#node-tl_counting) | 구현 완료 — 엔진 실행 | `27` |

### node supper

`data/dialogues/nh_harun.json:29` · 화자 원장 하룬 벨

> 하룬이 손으로 돌판을 짚습니다. 그러지 않으면 서 있기 힘든 것 같습니다. 「[sad]내가 불렀어요. 들어오라고. [slow]저녁이라고.[/slow] 그 말만 안 했으면 아직 낮이었을 거예요. 아직 밭에 있을 거고요. [tremble]흙투성이로.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신이 불러서 해가 진 게 아니에요. | — | → [yield](#node-yield) | 구현 완료 — 엔진 실행 | `30` |
| 2 | 그래서 스물둘을 태웠어? 지금 그걸 핑계라고 대? | — | → [rage](#node-rage)<br>대답(도착 글 대신): 하룬이 뺨을 맞은 사람처럼 당신을 봅니다. 돌판을 짚었던 손이 거울 끈으로 옮겨 갑니다. 「핑계 아니에요. 낫게 해 주려던 거예요. 해만 안 지면, 아무도 안 불러도 되니까. [shake]아무도 안 잃으니까.[/shake] [shout]보라고! 아직 낮이잖아![/shout]」 거울 일곱 장이 한꺼번에 당신 쪽으로 돌아갑니다. | 구현 완료 — 엔진 실행 | `31` |

### node yield

`data/dialogues/nh_harun.json:33` · 화자 원장 하룬 벨

> 하룬이 쥐고 있던 거울 끈을 놓습니다. 빛이 반 뼘쯤 비껴 나가 애꿎은 벽을 데웁니다. 그는 돌판 앞에 무릎을 꿇고, 타 버린 손자국 하나에 제 손을 맞춰 봅니다. 크기가 다르자, [slow]그 옆의 것에도 맞춰 봅니다.[/slow]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (일으켜 세워 데리고 나간다) | — | 평화: 세력 `noon_abbot` 전체이(가) 중립이 됨 / 깃발 켬: [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) / 깃발 켬: [`nh_harun_yielded`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_yielded) / 깃발 켬: [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) / 경험치 +110(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `34` |

### node deal_yol

`data/dialogues/nh_harun.json:36` · 화자 원장 하룬 벨

> 하룬이 종을 한 번 치자, 욜이 신을 벗고 제 발로 걸어 올라옵니다. 그는 당신을 보고 고개를 숙입니다. 고맙다는 뜻인 모양입니다. 당신은 약속대로 문 쪽을 보고 서 있습니다. [red]빛은 이번에도 표식에서 멈추지 않습니다.[/red] 등 뒤에서 하룬이 거울을 반 뼘 더 물리는 소리가 들립니다. 「[whisper]다음에는.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (값을 받는다) | — | 깃발 켬: [`nh_harun_kept`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_kept) / 깃발 켬: [`nh_mirrors_bright`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_bright) / 깃발 켬: [`nh_yol_burned`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_burned) / 아이템 얻음: [원장의 볕 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#abbots_sun_gloves) ×1 / 금화 +150 / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `37` |

### node deal

`data/dialogues/nh_harun.json:39` · 화자 원장 하룬 벨

> 하룬은 안을 보지도 않고 서랍을 통째로 빼서 내밉니다. 「[smile]값이라. 가져가요. 여기선 돈 쓸 저녁이 없으니까. 거울을 여섯 장 더 주문할 거예요. 산 아래까지 비치게. [slow]다들 무섭지 않게.[/slow][/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (서랍을 비운다) | — | 깃발 켬: [`nh_harun_kept`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_kept) / 깃발 켬: [`nh_mirrors_bright`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_bright) / 아이템 얻음: [원장의 볕 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#abbots_sun_gloves) ×1 / 금화 +150 / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `40` |

### node rage

`data/dialogues/nh_harun.json:42` · 화자 원장 하룬 벨 · **대화 끝**

> 하룬이 거울 끈을 주먹에 감아쥡니다. 「그만두면 해가 져요. 눈 돌리지 마세요. 보고 있으면 안 져요. 보고 있으면— [shake]보라고.[/shake] [shout]보라니까! 고개 들어![/shout]」 거울 일곱 장이 한꺼번에 당신 쪽으로 돌아갑니다.

도착 효과: **전투 시작/적대**: 세력 `noon_abbot` / 대화 끝

### node back

`data/dialogues/nh_harun.json:43` · 화자 원장 하룬 벨 · **대화 끝**

> 「[smile]기다릴게요. 천천히 와요. 나는 여기 있을게요. [slow]늘 낮이니까.[/slow][/smile]」

도착 효과: 대화 끝

### node after

`data/dialogues/nh_harun.json:44` · 화자 원장 하룬 벨

> 하룬은 거울을 닦고 있습니다. 그림자 하나 없이 환한 방인데, 이상하게도 그 사람만 흐릿해 보입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돌아선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `45` |

### node tl_own_light

`data/dialogues/nh_harun.json:47` · 화자 원장 하룬 벨

> 하룬이 당신의 빛 위에 손을 올립니다. 데지 않습니다. 그는 제 손바닥을 뒤집어 보고, 돌판에 타 버린 손자국 스물두 개를 봅니다. 「[sad]…[slow]안 뜨거울 수도 있었군요.[/slow][/sad]」

도착 효과: 깃발 켬: [`tl_own_light_said`](../10_World_State_and_Flags/flags_stuv.md#tl_own_light_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그가 손을 뗄 때까지 빛을 켜 둔다) | — | → [yield](#node-yield) | 구현 완료 — 엔진 실행 | `48` |

### node tl_counting

`data/dialogues/nh_harun.json:50` · 화자 원장 하룬 벨

> 하룬이 소리 없이 입술만 움직입니다. 이름을 하나씩 불러 보는 모양인데, 열일곱에서 멈춥니다. 「[sad]…다섯은 모르겠어요. 물어본 적이 없어요. [tremble]아이들이었는데.[/tremble][/sad]」

도착 효과: 깃발 켬: [`tl_counting_said`](../10_World_State_and_Flags/flags_stuv.md#tl_counting_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …당신도 아이가 있었어요? | — | → [supper](#node-supper) | 구현 완료 — 엔진 실행 | `51` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rage](#node-rage) ⚔ | greet「돌판에 탄 손이 스물둘이에요. 나간 사람은 없고…」(실패) | **전투 시작/적대**: 세력 `noon_abbot`<br>대화 끝 |
| [back](#node-back) | greet「(물러난다)」 | 대화 끝 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 레오닉 바르탄 | `nh_harun_yielded` | 사악한 분을 뵐 각오로 계단을 올랐습니다만, 꼭대기에 계신 분은 그저 아이들을 부르던 아버지셨습니다. …차라리 사악하셨으면 했습니다. | `data/dialogues/nh_harun.json:10` |
| 토르방 하르크 | `nh_harun_kept` | 값은 받았다. 은화에서 탄내가 난다. 씻어도 날 거다. | `data/dialogues/nh_harun.json:10` |
| 이렌 콜 | `nh_harun_down` | 끝나는 게 무서워서… 남들을 먼저 끝냈네요. 저는 저분이 하나도 낯설지 않아요. | `data/dialogues/nh_harun.json:10` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) | 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 4 — 선택지 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_2)(`abbot_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_harun_down` — 맵 변화: unlock<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 시작<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 choose |
| [`nh_harun_yielded`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_yielded) | 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 yielded |
| [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) | 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 대화 뒤 한마디 조건(isern)<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 truth |
| [`nh_harun_kept`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_kept) | [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 시작<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 bright (완료)<br>에필로그 `byroads/nh_bright` — 에필로그 장면<br>사건 장부 `d_nh_harun_kept` — 사건 장부 |
| [`nh_mirrors_bright`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_bright) | 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(bright)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건 |
| [`nh_yol_burned`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_burned) | 대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(ash)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) — 인물·적 등장 조건(꺼져 있어야 함)<br>사건 장부 `d_nh_yol_burned` — 사건 장부 |
| [`tl_own_light_said`](../10_World_State_and_Flags/flags_stuv.md#tl_own_light_said) | 이 대화 안에서만 쓰임 |
| [`tl_counting_said`](../10_World_State_and_Flags/flags_stuv.md#tl_counting_said) | 이 대화 안에서만 쓰임 |

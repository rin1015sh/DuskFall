# seventh_anchor — 닻 카스 엘스

| 항목 | 내용 |
|---|---|
| 화자 | 닻 카스 엘스 / Kas Els, the Anchor |
| 인물 | [카스 엘스](../03_NPC_Database/kas.md) |
| 상태 | **구현 완료** |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 7(조건 2, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 5/5 방문 |
| 원본 | `data/dialogues/seventh_anchor.json` |
| 기획 메모(원본 note_ko) | [2-12] 일곱째 관문 탑 꼭대기의 닻 카스 엘스. B2-2 끊기/지키기. 어느 쪽이든 '끊으면 해넘이가 빨라진다'(진실 10·반전 2). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)에게 말 걸기(칸 129,54) | 꺼짐(`seventh_anchor_cut`) | `data/maps/seventh_gate.json:429` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/seventh_anchor.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>관문 탑 꼭대기에 젊은 기사가 한 사람 …"]
  n1["father<br/>카스가 웃습니다. 놀란 얼굴은 아닙니다.…<br/>⚑knows_cut_hastens"]
  n2["want<br/>「…그걸 물어보신 분은 처음입니다.」 카…"]
  n3(["cut<br/>「고맙습니다. 아버지께… 아니, 됐습니다…<br/>⚑seventh_anchor_cut<br/>⚑knows_cut_hastens"])
  class n3 fin
  n4(["kept<br/>「예. 그럼 계속 붙들고 있겠습니다. 제…<br/>⚑seventh_anchor_kept<br/>⚑knows_cut_hastens"])
  class n4 fin
  n0 -->|"🔒1. 마로크가 보냈어요. 당신을 끊어 …"| n1
  n0 -->|"2. 아버지 말고 당신은요? 끝내고 싶…"| n2
  n0 -->|"3. 끊을게요. 전할 말 있어요?"| n3
  n0 -->|"4. 아직은 못 끊어요. 더 버텨 줘요…"| n4
  n0 -->|"🔒5. 아버지라는 분은 만난 적이 없어요…"| n1
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/seventh_anchor.json:13` · 화자 닻 카스 엘스

> 관문 탑 꼭대기에 젊은 기사가 한 사람 있습니다. 몸은 반쯤 [gold]호박빛[/gold]으로 굳었고, 하늘의 해에서 내려온 빛줄기에 묶여 있습니다. 「…사람이군요. 15년 만입니다. 일어서서 맞지 못해 죄송합니다. 혹시, 아버지가 보내셨습니까?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 마로크가 보냈어요. 당신을 끊어 달라고. | (`marok_asked_cut` 또는 `knows_marok_order`) | → [father](#node-father) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk)* · 엔진 실행 | `20` |
| 2 | 아버지 말고 당신은요? 끝내고 싶어요? | — | → [want](#node-want) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `27` |
| 3 | 끊을게요. 전할 말 있어요? | — | → [cut](#node-cut) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `34` |
| 4 | 아직은 못 끊어요. 더 버텨 줘요. | — | → [kept](#node-kept) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `41` |
| 5 | 아버지라는 분은 만난 적이 없어요. 우리가 스스로 올라왔어요. | 꺼짐(`marok_asked_cut`) 그리고 꺼짐(`knows_marok_order`) | → [father](#node-father)<br>대답(도착 글 대신): 「…그렇습니까.」 카스의 시선이 계단 쪽에 조금 더 머물다가 당신에게 돌아옵니다. 「마로크 엘스. 재망토의 단장입니다. 저를 묶으라는 명을 전하신 분이고, 끊고 싶어 하시는 분입니다. 끊으시면 저는 끝납니다. 그건 괜찮습니다. 문제는 [b]해가 빨리 진다는 겁니다.[/b] 왕은 그날을 기다립니다. 지는 해를 잡으려고요. 닻이 빨리 끊길수록 그날도 빨리 옵니다.」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk)* · 엔진 실행 | `48` |

### node father

`data/dialogues/seventh_anchor.json:51` · 화자 닻 카스 엘스

> 카스가 웃습니다. 놀란 얼굴은 아닙니다. 「[smile]그분답습니다. 직접은 못 오시고. 끊으시면 저는 끝납니다. 그건 괜찮습니다. 문제는 [b]해가 빨리 진다는 겁니다.[/b] 아버지는 그걸 해방이라고 믿으십니다. 왕은 그날을 기다립니다. 지는 해를 잡으려고요. 닻이 빨리 끊길수록 그날도 빨리 옵니다.[/smile]」

도착 효과: 깃발 켬: [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `64` |

### node want

`data/dialogues/seventh_anchor.json:73` · 화자 닻 카스 엘스

> 「[surprise]…그걸 물어보신 분은 처음입니다.[/surprise]」 카스는 한동안 대답을 찾지 못합니다. 「[slow]끝내고 싶습니다.[/slow] 근무가 이렇게 길 줄은 몰랐습니다. 하지만 원하는 것과 해야 하는 건 다릅니다. 아버지도 그걸 아셔서 못 올라오시는 겁니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `80` |

### node cut

`data/dialogues/seventh_anchor.json:89` · 화자 닻 카스 엘스 · **대화 끝**

> 「고맙습니다. 아버지께… 아니, 됐습니다. [slow]말 안 해도 아실 겁니다.[/slow]」 빛줄기가 끊어집니다. 하늘이 손가락 한 마디만큼 내려앉고, 멀리서 [gold]종이 한 번 웁니다.[/gold] 탑 아래 관문 마을에서 누군가 막혔던 숨을 몰아쉽니다. 이어서 또 한 사람이 숨을 쉽니다. 카스의 얼굴에서 호박빛이 빠져나갑니다. 그는 15년 전의 젊은 얼굴 그대로 눈을 감습니다.

도착 효과: 깃발 켬: [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) / 깃발 켬: [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) / 경험치 +300(맵별 배율 적용)

### node kept

`data/dialogues/seventh_anchor.json:111` · 화자 닻 카스 엘스 · **대화 끝**

> 「예. 그럼 계속 붙들고 있겠습니다. 제 근무니까요.」 카스가 굳은 어깨를 펴 보려 하지만 잘 되지 않습니다. 「다만 알아 두십시오. 끊으면 [b]해가 빨리 집니다.[/b] 왕이 기다리는 게 그겁니다. 끊으실 땐 그걸 알고 끊으십시오.」

도착 효과: 깃발 켬: [`seventh_anchor_kept`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_kept) / 깃발 켬: [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [cut](#node-cut) | greet「끊을게요. 전할 말 있어요?」 | 깃발 켬: [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut)<br>깃발 켬: [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens)<br>경험치 +300(맵별 배율 적용) |
| [kept](#node-kept) | greet「아직은 못 끊어요. 더 버텨 줘요.」 | 깃발 켬: [`seventh_anchor_kept`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_kept)<br>깃발 켬: [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 hastens<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 hastens |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [gd_ruo](../04_Dialogue_Database/gd_ruo.md) — 시작 노드 갈림(open)<br>대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(awake)<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 8 — 선택지 조건<br>대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)<br>대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md) — 구역 진입 대화 조건<br>대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건<br>대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 시작 노드 갈림(greet_cut)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 무너진 망루 `tower_shut` — 살펴보기 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4)(`square_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_0`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_1`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_2`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_3`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `mother` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `carter` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `baker` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `clothseller` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_w` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_e` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_0` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_1` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_2` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_mira` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_osk` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_ruo` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_jon` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_nella` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_dell` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_teo` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `kas_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `kas_rest` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 손을 뻗은 아이 `rine_frozen` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 미라 `gd_look_mira` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 오스크 영감 `gd_look_osk` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 루오 `gd_look_ruo` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 대장간 욘 `gd_look_jon` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 산파 넬라 `gd_look_nella` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 우편꾼 델 `gd_look_dell` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 병사 테오 `gd_look_teo` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 해까지 이어진 빛 `anchor_sun` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mood0` — 빛과 색이 바뀜<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover2_weight_w` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover3_weight_chain_w` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover4_weight_down_w` — 움직이는 배경이 나타남<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover7_weight_e` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover8_weight_chain_e` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover9_weight_down_e` — 움직이는 배경이 나타남<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover12_chain_square` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover13_heap_a` — 움직이는 배경이 나타남<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover14_heap_b` — 움직이는 배경이 나타남<br>컷신 `seventh_falls`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건<br>컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 cut<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 kept(꺼져 있어야 함)<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 end_cut (완료)<br>에필로그 `regions/gate_village` — 에필로그 장면<br>에필로그 `regions/gate_evening` — 에필로그 장면(꺼져 있어야 함)<br>종 `bell_4` — 종이 울리는 조건<br>종 `bell_4` — 종소식 조건<br>종 `bell_4` — 종소식 조건(꺼져 있어야 함)<br>사건 장부 `d_seventh_anchor_cut` — 사건 장부 |
| [`seventh_anchor_kept`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_kept) | [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `seventh_anchor_kept` — 맵 변화: break<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 kept<br>퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 시작<br>에필로그 `regions/gate_evening` — 에필로그 장면<br>종 `bell_4` — 종이 울리는 조건<br>종 `bell_4` — 종소식 조건<br>사건 장부 `d_seventh_anchor_kept` — 사건 장부 |

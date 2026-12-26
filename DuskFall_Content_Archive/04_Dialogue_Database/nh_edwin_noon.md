# nh_edwin_noon — 옛 원장 에드빈

| 항목 | 내용 |
|---|---|
| 화자 | 옛 원장 에드빈 / Edwin, the Old Abbot |
| 인물 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 5(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/nh_edwin_noon.json` |
| 기획 메모(원본 note_ko) | 두 원장의 끝 — 거울을 덮거나(수도원에 저녁) 깨뜨린다(수도원이 빈다). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)에게 말 걸기(칸 172,37) | `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`) | `data/maps/noonhold.json:156` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_edwin_noon.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>에드빈이 팔에 담요를 걸친 채 큰 거울 …"]
  n1["cover<br/>담요가 거울을 덮자 창이 붉게 물듭니다.…"]
  n2["smash<br/>거울이 깨지는데, 유리가 아니라 물이 깨…"]
  n0 -->|"1. (담요를 같이 덮는다. 수도원은 …"| n1
  n0 -->|"2. 거울을 깨요. 다음 하룬이 못 켜…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_edwin_noon.json:10` · 화자 옛 원장 에드빈

> 에드빈이 팔에 담요를 걸친 채 큰 거울 앞에 서 있습니다. 아직 마음을 정하지 못한 모양입니다. 「[wary]덮으면 저녁이 와. 이 집 애들은 겁을 낼 거야. 나도 좀 무섭고. 깨면 다시는 켤 수 없지. 켤 마음도 없어지고. 나는 늙어서 어느 쪽이 나은지 모르겠네.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (담요를 같이 덮는다. 수도원은 에드빈에게 맡긴다) | — | → [cover](#node-cover) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 거울을 깨요. 다음 하룬이 못 켜게. | — | → [smash](#node-smash) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (좀 더 생각한다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node cover

`data/dialogues/nh_edwin_noon.json:11` · 화자 옛 원장 에드빈

> 담요가 거울을 덮자 창이 [red]붉게[/red] 물듭니다. 아래층에서 누가 비명을 지르다가 그칩니다. 에드빈은 종 방망이를 찾아 들고 가서 녹슨 밥 종을 세 번 칩니다. 그러고는 그 방망이를 당신에게 내밉니다. 「[smile]나는 숟가락으로 쳐도 돼.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받아 든다) | — | 깃발 켬: [`nh_mirrors_dark`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_dark) / 아이템 얻음: [저녁밥 전곤](../07_Item_and_Equipment_Database/magic_weapons.md#supper_mace) ×1 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node smash

`data/dialogues/nh_edwin_noon.json:12` · 화자 옛 원장 에드빈

> 거울이 깨지는데, 유리가 아니라 물이 깨지는 것 같은 소리가 납니다. 빛은 바닥에 쏟아졌다가 그대로 스며들어 [fade]사라집니다.[/fade] 수사들이 하나씩 올라와 맨 벽을 보고 가더니, 그날로 짐을 쌉니다. 이곳에 남기는 것은 유니가 외우던 이름들뿐이라, 모두 돌판에 새겨 두었습니다. 맨 나중에 내려가는 사람은 담요를 두른 에드빈입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (조각 하나를 집는다) | — | 깃발 켬: [`nh_mirror_broken`](../10_World_State_and_Flags/flags_klmn.md#nh_mirror_broken) / 아이템 얻음: [깨진 정오](../07_Item_and_Equipment_Database/magic_weapons.md#shard_of_noon) ×1 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 브루나 오스케 | `nh_mirrors_dark` | 저 종, 음이 틀렸어요. …아, 고치지 마요. 냅둬요. 밥 먹으라는 종이 예쁘게 울려서 뭐 해요. | `data/dialogues/nh_edwin_noon.json:8` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_mirrors_dark`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_dark) | 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(dusk)<br>대화 [nh_nona](../04_Dialogue_Database/nh_nona.md) — 시작 노드 갈림(bell)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)(`gate_warden_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_0`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_1`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood2` — 빛과 색이 바뀜<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 choose(꺼져 있어야 함)<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 dark (완료)<br>에필로그 `byroads/nh_dark` — 에필로그 장면<br>에필로그 `byroads/nh_bright` — 에필로그 장면(꺼져 있어야 함)<br>마을 사람 말 `gossip_noonhold_14` — 마을 사람 말(꺼져 있어야 함)<br>마을 사람 말 `gossip_noonhold_15` — 마을 사람 말 |
| [`nh_mirror_broken`](../10_World_State_and_Flags/flags_klmn.md#nh_mirror_broken) | 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) — 시작 노드 갈림(dusk)<br>대화 [nh_nona](../04_Dialogue_Database/nh_nona.md) — 시작 노드 갈림(dark)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)(`gate_warden_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)(`gate_warden_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)(`nave_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)(`nave_monk_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)(`dorm_monk`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_0`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)(`dusk_monk_1`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 화면 `mood2` — 빛과 색이 바뀜<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 choose(꺼져 있어야 함)<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 broken (완료)<br>에필로그 `byroads/nh_bright` — 에필로그 장면(꺼져 있어야 함) |

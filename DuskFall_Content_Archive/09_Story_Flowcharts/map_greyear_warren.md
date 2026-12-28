# 흐름도: 회색귀 옛 굴

[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 58개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"회색귀 두목 그루샥<br/>gw_grushak_well"}:::dlg
  n1(["greyear_tunnel_map"]):::flag
  n2["회색귀 옛 굴 살펴보기 벽의 손톱 글씨  niv_claw <br/>살펴보기 성공"]:::dlg
  n3(["회색귀의 옛 굴<br/>시작"]):::quest
  n4(["gw_kids_moved"]):::flag
  n5{"잠든 채 걷는 핍<br/>gw_pib"}:::dlg
  n6(["어미버섯<br/>시작"]):::quest
  n7(["에필로그<br/>byroads/gw_kids_wake"]):::epi
  n8["회색귀 옛 굴의 어미버섯( mother_cap )<br/> mother_cap  죽음(death_…"]:::fight
  n9(["gw_mother_burned"]):::flag
  n10(["에필로그<br/>byroads/gw_kids_worn"]):::epi
  n11{"어미버섯<br/>gw_mother"}:::dlg
  n12(["gw_mother_asleep"]):::flag
  n13(["gw_mother_spared"]):::flag
  n14(["gw_brother_told"]):::flag
  n15{"회색귀 두목 그루샥<br/>gw_grushak"}:::dlg
  n16(["gw_know_kids"]):::flag
  n17["회색귀 옛 굴 살펴보기 닳지 않은 새끼들  unworn_kid…<br/>살펴보기 성공"]:::dlg
  n18["회색귀 옛 굴 물체·장치  root_knot_a <br/>장치 작동(gw_knots 3개 모두)"]:::dlg
  n19(["gw_roots_cut"]):::flag
  n20["회색귀 옛 굴 물체·장치  root_knot_b <br/>장치 작동(gw_knots 3개 모두)"]:::dlg
  n21["회색귀 옛 굴 물체·장치  root_knot_c <br/>장치 작동(gw_knots 3개 모두)"]:::dlg
  n22(["gw_dreams_running_out"]):::flag
  n23["회색귀 옛 굴의 회색귀 두목 그루샥( grushak )<br/> grushak  죽음"]:::fight
  n24(["dead_grushak"]):::flag
  n25["회색귀 옛 굴의 회색귀 두목 그루샥( grushak_well …<br/> grushak_well  죽음"]:::fight
  n26(["남쪽 길의 고블린<br/>시작"]):::quest
  n27(["gw_grushak_guides"]):::flag
  n28(["gw_shortcut_open"]):::flag
  n29["회색귀 옛 굴 물체·장치  shortcut_lever <br/>장치 작동"]:::dlg
  n30(["gw_heard_mother"]):::flag
  n31["회색귀 옛 굴 살펴보기 굶어 쓰러진 자리  starved_ca…<br/>살펴보기 성공"]:::dlg
  n32(["gw_starved"]):::flag
  n33["회색귀 옛 굴 살펴보기 우물가의 늙은 고블린  frozen_b…<br/>살펴보기 성공"]:::dlg
  n34(["gw_brother_seen"]):::flag
  n35["회색귀 옛 굴 구역 버섯밭 계단<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n36(["zone_cleared:warren"]):::flag
  n37(["gw_claw_read"]):::flag
  n38(["gw_grushak_home"]):::flag
  n39(["에필로그<br/>byroads/grushak_home"]):::epi
  n0 -->|"(지도를 받는다)"| n1
  n2 --> n1
  n1 --> n3
  n0 -->|"(장갑을 받는다)"| n4
  n5 -->|"(우물방에 줄을 세워 눕힌다)"| n4
  n4 --> n6
  n4 --> n7
  n8 --> n9
  n9 -.->|"조건"| n0
  n9 --> n6
  n9 --> n10
  n11 -->|"(심지를 거둔다) 판정 위협(매력) DC 17"| n12
  n12 -.->|"조건"| n0
  n12 --> n6
  n11 -->|"(갓을 집어 든다)"| n13
  n13 -.->|"조건"| n0
  n13 --> n6
  n0 -->|"들으셨을 거야."| n14
  n14 --> n3
  n15 -->|"그래서 온 거구나. 부르러."| n16
  n15 -->|"앞장서 줘."| n16
  n15 -->|"우리는 정면으로 갈게. 너는 우물방에…"| n16
  n0 -->|"끊고 올게."| n16
  n5 -->|"아니야. 더 자."| n16
  n5 -->|"꿈이 다 없어지면 어떻게 되니?"| n16
  n5 -->|"그럼 나머지 반도 좀 자."| n16
  n17 --> n16
  n16 --> n6
  n18 --> n19
  n20 --> n19
  n21 --> n19
  n19 -.->|"조건"| n0
  n19 -.->|"조건"| n5
  n19 --> n6
  n11 -->|"뿌리 끝이 하얗게 말랐네. 배부른 게…"| n22
  n5 -->|"…데리러 올게."| n22
  n22 --> n6
  n23 --> n24
  n25 --> n24
  n24 --> n26
  n15 -->|"앞장서 줘."| n27
  n15 -->|"우리는 정면으로 갈게. 너는 우물방에…"| n27
  n27 --> n3
  n15 -->|"앞장서 줘."| n28
  n29 --> n28
  n28 --> n3
  n5 -->|"꿈이 다 없어지면 어떻게 되니?"| n30
  n30 --> n6
  n31 --> n32
  n32 --> n3
  n33 --> n34
  n34 --> n3
  n35 --> n36
  n36 --> n3
  n2 --> n37
  n37 --> n3
  n0 -->|"조심해서 가."| n38
  n38 --> n39
```

## 이 그림의 대화

[gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md), [gw_pib](../04_Dialogue_Database/gw_pib.md), [gw_mother](../04_Dialogue_Database/gw_mother.md), [gw_grushak](../04_Dialogue_Database/gw_grushak.md)

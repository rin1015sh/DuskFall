# 흐름도: 하루장터

[하루장터](../02_World_and_Maps/lent_market.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 94개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"자동 장면<br/>lm_rally_talk"}:::dlg
  n1(["lm_market_freed"]):::flag
  n2["하루장터의 조합장 살로메 바인( salome_plaza )<br/> salome_plaza  죽음(deat…"]:::fight
  n3["하루장터의 조합장 살로메 바인( salome_sift )<br/> salome_sift  죽음(death…"]:::fight
  n4(["시간 금고<br/>시작"]):::quest
  n5(["모래의 출처<br/>시작"]):::quest
  n6(["에필로그<br/>byroads/lm_free"]):::epi
  n7["하루장터 물체·장치  sift_furnace <br/>장치 작동"]:::dlg
  n8(["lm_sand_burned"]):::flag
  n9{"다리야<br/>lm_dariya"}:::dlg
  n10(["lm_dariya_met"]):::flag
  n11(["빌린 하루<br/>시작"]):::quest
  n12{"조합장 살로메 바인<br/>lm_salome"}:::dlg
  n13(["lm_dariya_lost"]):::flag
  n14(["lm_share"]):::flag
  n15{"체질꾼 베른<br/>lm_bern"}:::dlg
  n16(["lm_bern_told"]):::flag
  n17["하루장터 살펴보기 깨진 모래등  broken_lamp <br/>살펴보기 성공"]:::dlg
  n18(["lm_nail"]):::flag
  n19["하루장터 살펴보기 체질하는 상  sift_tables <br/>살펴보기 성공"]:::dlg
  n20(["lm_sift_seen"]):::flag
  n21(["lm_bern_witness"]):::flag
  n22["하루장터 살펴보기 빚 장부  debt_ledger <br/>살펴보기 성공"]:::dlg
  n23(["lm_ledger"]):::flag
  n24["하루장터 물체·장치  market_bell <br/>장치 작동"]:::dlg
  n25(["lm_rally"]):::flag
  n26["하루장터 살펴보기 빌린 하루의 계약서  lent_contrac…<br/>살펴보기 성공"]:::dlg
  n27(["lm_loophole"]):::flag
  n28["하루장터 물체·장치  first_hour_stand <br/>장치 작동"]:::dlg
  n29(["lm_first_hour"]):::flag
  n30{"거간꾼 트릭<br/>lm_trick"}:::dlg
  n31(["lm_heist_known"]):::flag
  n32{"저울지기 벨로<br/>lm_vello"}:::dlg
  n33(["lm_heist_returned"]):::flag
  n34(["lm_heist_kept"]):::flag
  n35(["lm_heist_sold"]):::flag
  n36["하루장터의 다리야( dariya )<br/> dariya  죽음"]:::fight
  n37(["dead_dariya"]):::flag
  n38(["lm_trick_gone"]):::flag
  n39["하루장터의 거간꾼 트릭( trick )<br/> trick  죽음(death_flags…"]:::fight
  n40["하루장터 물체·장치  glass_black <br/>장치 작동 — 순서 틀림"]:::dlg
  n41(["lm_alarm"]):::flag
  n42["하루장터 물체·장치  glass_red <br/>장치 작동 — 순서 틀림"]:::dlg
  n43["하루장터 물체·장치  glass_white <br/>장치 작동 — 순서 틀림"]:::dlg
  n44["하루장터의 저울 골렘( vault_golem )<br/> vault_golem  죽음(death…"]:::fight
  n45(["lm_golem_down"]):::flag
  n46(["lm_crowd_won"]):::flag
  n47(["lm_vault_open"]):::flag
  n48{"다리야<br/>lm_arrive"}:::dlg
  n49(["lm_seen_carry"]):::flag
  n50{"여인숙 주인 오르벤<br/>lm_orven"}:::dlg
  n51(["lm_dariya_paid"]):::flag
  n52(["lm_dariya_loophole"]):::flag
  n53(["lm_dariya_stolen"]):::flag
  n54{"투기장 주인 베르게<br/>lm_berge"}:::dlg
  n55(["lm_dariya_won"]):::flag
  n56(["lm_dariya_voided"]):::flag
  n57{"뱃사공 핌<br/>lm_pim"}:::dlg
  n58(["lm_pim_told"]):::flag
  n0 -->|"(보낸다) 판정 설득(매력) DC 12"| n1
  n2 --> n1
  n3 --> n1
  n1 --> n4
  n1 --> n5
  n1 --> n6
  n7 --> n8
  n8 --> n5
  n9 -->|"무슨 일이 있었어요?"| n10
  n9 -->|"금방 올게요."| n10
  n10 --> n11
  n12 -->|"(금화를 챙긴다)"| n13
  n13 --> n11
  n12 -->|"(인장을 목에 건다)"| n14
  n14 --> n5
  n15 -->|"(손톱을 보인다) 이런 걸 옮기시죠."| n16
  n16 -.->|"조건"| n9
  n16 -.->|"조건"| n12
  n16 --> n5
  n17 --> n18
  n18 -.->|"조건"| n15
  n18 -.->|"조건"| n9
  n18 -.->|"조건"| n0
  n18 -.->|"조건"| n12
  n18 --> n5
  n19 --> n20
  n20 -.->|"조건"| n15
  n20 -.->|"조건"| n9
  n20 -.->|"조건"| n0
  n20 -.->|"조건"| n12
  n20 --> n5
  n15 -->|"고마워요. 판정 설득(매력) DC 13"| n21
  n21 -.->|"조건"| n0
  n21 --> n5
  n22 --> n23
  n23 -.->|"조건"| n9
  n23 -.->|"조건"| n0
  n23 --> n11
  n24 --> n25
  n25 -.->|"조건"| n0
  n25 --> n5
  n26 --> n27
  n27 -.->|"조건"| n0
  n27 -.->|"조건"| n12
  n27 --> n11
  n28 --> n29
  n29 -.->|"조건"| n12
  n29 --> n4
  n30 -->|"할게요."| n31
  n30 -->|"…금고 일, 할게요."| n31
  n32 -->|"뭘요? 저 아무것도 못 들었는데요."| n31
  n31 -.->|"조건"| n12
  n31 --> n4
  n30 -->|"(골목을 떠난다)"| n33
  n30 -->|"(받는다) 판정 통찰(지혜) DC 13"| n33
  n33 --> n4
  n30 -->|"(골목을 떠난다) 판정 위협(매력) DC 15"| n34
  n30 -->|"조합이 이 골목을 알면 곤란할 텐데.… 판정 위협(매력) DC 15 실패"| n34
  n34 --> n4
  n12 -->|"(받는다)"| n35
  n35 --> n4
  n36 --> n37
  n37 --> n11
  n12 -->|"(받는다)"| n38
  n39 --> n38
  n38 --> n4
  n40 --> n41
  n42 --> n41
  n43 --> n41
  n41 --> n4
  n44 --> n45
  n45 --> n4
  n0 -->|"체질장에 상이 열두 개 있어요. 셋은… 판정 설득(매력) DC 12"| n46
  n46 --> n5
  n40 --> n47
  n42 --> n47
  n43 --> n47
  n47 --> n4
  n48 -->|"(여인숙을 눈여겨봐 둔다)"| n49
  n50 -->|"제가 들여다볼게요."| n49
  n49 --> n11
  n12 -->|"(등을 받아 다리야에게 보낸다)"| n51
  n51 --> n11
  n12 -->|"(받아들인다)"| n52
  n12 -->|"조용히 있겠다고는 안 했어요."| n52
  n52 --> n11
  n9 -->|"(빚 장부를 건넨다)"| n53
  n53 --> n11
  n54 -->|"관중석이 다 들었어요. 딴말하기 없기…"| n55
  n55 --> n11
  n9 --> n56
  n56 --> n11
  n57 -->|"잘 셌어."| n58
  n58 --> n5
```

## 이 그림의 대화

[lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md), [lm_dariya](../04_Dialogue_Database/lm_dariya.md), [lm_salome](../04_Dialogue_Database/lm_salome.md), [lm_bern](../04_Dialogue_Database/lm_bern.md), [lm_trick](../04_Dialogue_Database/lm_trick.md), [lm_vello](../04_Dialogue_Database/lm_vello.md), [lm_arrive](../04_Dialogue_Database/lm_arrive.md), [lm_orven](../04_Dialogue_Database/lm_orven.md), [lm_berge](../04_Dialogue_Database/lm_berge.md), [lm_pim](../04_Dialogue_Database/lm_pim.md)

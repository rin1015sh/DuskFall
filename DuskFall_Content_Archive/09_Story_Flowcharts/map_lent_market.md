# 흐름도: 하루장터

[하루장터](../02_World_and_Maps/lent_market.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 177개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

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
  n36{"자동 장면<br/>sd_wall"}:::dlg
  n37(["sd_bottle"]):::flag
  n38(["팔아 버린 하루<br/>시작"]):::quest
  n39(["sd_sold"]):::flag
  n40{"밥집 주인<br/>sd_ama"}:::dlg
  n41(["sd_c_ama"]):::flag
  n42{"보미<br/>sd_bomi"}:::dlg
  n43(["sd_given_kaya"]):::flag
  n44(["sd_given_guild"]):::flag
  n45{"하를<br/>sd_harl"}:::dlg
  n46(["sd_given_harl"]):::flag
  n47(["sd_c_bomi"]):::flag
  n48(["sd_c_harl"]):::flag
  n49(["sd_c_vello"]):::flag
  n50{"느린 일꾼<br/>sq_duncan"}:::dlg
  n51(["dn_done"]):::flag
  n52(["받지 못한 품삯<br/>시작"]):::quest
  n53{"오데트<br/>sq_odette"}:::dlg
  n54(["rw_sent"]):::flag
  n55(["열어 보지 마시오<br/>시작"]):::quest
  n56{"그릇 장수 밀라<br/>sq_mila"}:::dlg
  n57(["ct_done"]):::flag
  n58(["고양이 회의<br/>시작"]):::quest
  n59(["ct_asked"]):::flag
  n60{"후추<br/>sq_pepper"}:::dlg
  n61(["ct_truth"]):::flag
  n62(["rw_shut"]):::flag
  n63{"조합 가게 점원<br/>lm_stall"}:::dlg
  n64(["bx_sold"]):::flag
  n65(["dn_asked"]):::flag
  n66{"감독 바스코<br/>sq_vasco"}:::dlg
  n67(["dn_won"]):::flag
  n68["하루장터의 다리야( dariya )<br/> dariya  죽음"]:::fight
  n69(["dead_dariya"]):::flag
  n70["하루장터의 뱃사공 핌( pim_runner )<br/> pim_runner  죽음"]:::fight
  n71(["dead_pim"]):::flag
  n72(["물 밑의 종<br/>시작"]):::quest
  n73["하루장터의 그릇 장수 밀라( mila )<br/> mila  죽음"]:::fight
  n74(["dead_mila"]):::flag
  n75["하루장터의 느린 일꾼( duncan )<br/> duncan  죽음"]:::fight
  n76(["dead_duncan"]):::flag
  n77(["lm_trick_gone"]):::flag
  n78["하루장터의 거간꾼 트릭( trick )<br/> trick  죽음(death_flags…"]:::fight
  n79["하루장터 물체·장치  glass_black <br/>장치 작동 — 순서 틀림"]:::dlg
  n80(["lm_alarm"]):::flag
  n81["하루장터 물체·장치  glass_red <br/>장치 작동 — 순서 틀림"]:::dlg
  n82["하루장터 물체·장치  glass_white <br/>장치 작동 — 순서 틀림"]:::dlg
  n83["하루장터의 저울 골렘( vault_golem )<br/> vault_golem  죽음(death…"]:::fight
  n84(["lm_golem_down"]):::flag
  n85(["lm_crowd_won"]):::flag
  n86(["lm_vault_open"]):::flag
  n87{"버터<br/>sq_cat_butter"}:::dlg
  n88(["ct_roof"]):::flag
  n89{"잠꾸러기<br/>sq_cat_dozy"}:::dlg
  n90{"할멈<br/>sq_cat_granny"}:::dlg
  n91{"반장갑<br/>sq_cat_mittens"}:::dlg
  n92{"세모<br/>sq_cat_patch"}:::dlg
  n93{"까망이<br/>sq_cat_soot"}:::dlg
  n94{"다리야<br/>lm_arrive"}:::dlg
  n95(["lm_seen_carry"]):::flag
  n96{"여인숙 주인 오르벤<br/>lm_orven"}:::dlg
  n97(["lm_dariya_paid"]):::flag
  n98(["lm_dariya_loophole"]):::flag
  n99(["lm_dariya_stolen"]):::flag
  n100{"투기장 주인 베르게<br/>lm_berge"}:::dlg
  n101(["lm_dariya_won"]):::flag
  n102(["lm_dariya_voided"]):::flag
  n103{"뱃사공 핌<br/>lm_pim"}:::dlg
  n104(["lm_pim_told"]):::flag
  n105{"자동 장면<br/>sd_wake"}:::dlg
  n106(["sd_note"]):::flag
  n107(["bx_heard<br/>언덕길에서"]):::flag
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
  n36 -->|"(병을 챙긴다)"| n37
  n37 -.->|"조건"| n32
  n37 --> n38
  n32 -->|"(병을 본다)"| n39
  n39 -.->|"조건"| n36
  n39 --> n38
  n40 -->|"(금화 한 닢을 준다) 판정 금화 1 지불"| n41
  n41 -.->|"조건"| n36
  n41 --> n38
  n42 -->|"(병을 준다)"| n43
  n43 --> n38
  n32 -->|"(카야의 모래병을 올려놓는다)"| n44
  n44 -.->|"조건"| n42
  n44 --> n38
  n45 -->|"(카야의 모래병을 준다)"| n46
  n46 -.->|"조건"| n42
  n46 --> n38
  n42 -->|"미안. 어제 일이 기억 안 나."| n47
  n47 --> n38
  n45 -->|"제가 뭘 했는지 말해 주세요."| n48
  n48 -.->|"조건"| n36
  n48 --> n38
  n32 -->|"어제 제가 뭘 했어요?"| n49
  n49 -.->|"조건"| n36
  n49 --> n38
  n50 -->|"(모래병을 건넨다) 당신 하루예요."| n51
  n50 -->|"(봉한 상자를 건넨다) 당신 하루가 …"| n51
  n50 --> n51
  n51 --> n52
  n53 -->|"둔칸이요. 하루치 품삯을 못 받았어요…"| n54
  n53 -->|"전할게요. 이번에도 열지 않고."| n54
  n53 -->|"당신이 써요. 그 아침은 당신 거예요…"| n54
  n53 -->|"흰색이요. 새가 스무 마리쯤 날아갔어…"| n54
  n53 -->|"미안해요. 값은 치를게요. (금화 1… 판정 금화 100 지불"| n54
  n53 -->|"상자는 팔았어요. 조합에."| n54
  n54 --> n55
  n56 -->|"되사 와요. 돈은 내가 보탤게요. 판정 금화 35 지불"| n57
  n56 -->|"체질꾼이 고양이한테서 산 거면, 계약… 판정 역사(지능) DC 14"| n57
  n56 -->|"고양이들한테 직접 사과해요."| n57
  n56 -->|"앞으로도 필요하면 조금씩 팔아요. 들…"| n57
  n57 --> n58
  n56 -->|"찾아볼게요."| n59
  n59 --> n58
  n60 -->|"네가 대장이야?"| n61
  n60 -->|"(고양이처럼 둥글게 앉는다)"| n61
  n61 -.->|"조건"| n56
  n61 --> n58
  n53 -->|"별거 없었어요."| n62
  n53 -->|"상자는 길에서 잃어버렸어요."| n62
  n62 --> n55
  n63 -->|"팔게요."| n64
  n64 -.->|"조건"| n53
  n64 --> n55
  n50 -->|"하루치라뇨?"| n65
  n50 -->|"누가 안 줬어요?"| n65
  n65 -.->|"조건"| n53
  n65 --> n52
  n66 -->|"두 명이요? 열이 되면 조합이 물어볼… 판정 설득(매력) DC 14"| n67
  n66 -->|"둔칸의 하루. 그리고 그동안 빼돌린 …"| n67
  n66 -->|"하루하고, 입 다무는 값으로 금화 마…"| n67
  n67 --> n52
  n68 --> n69
  n69 --> n11
  n70 --> n71
  n71 --> n72
  n73 --> n74
  n74 --> n58
  n75 --> n76
  n76 --> n52
  n12 -->|"(받는다)"| n77
  n78 --> n77
  n77 --> n4
  n79 --> n80
  n81 --> n80
  n82 --> n80
  n80 --> n4
  n83 --> n84
  n84 --> n4
  n0 -->|"체질장에 상이 열두 개 있어요. 셋은… 판정 설득(매력) DC 12"| n85
  n85 --> n5
  n79 --> n86
  n81 --> n86
  n82 --> n86
  n86 --> n4
  n87 -->|"누가 그랬는데?"| n88
  n87 -->|"(물고기를 하나 내민다)"| n88
  n89 -->|"누가 그랬는데?"| n88
  n89 -->|"(물고기를 하나 내민다)"| n88
  n90 -->|"누가 그랬는데?"| n88
  n90 -->|"(물고기를 하나 내민다)"| n88
  n91 -->|"누가 그랬는데?"| n88
  n91 -->|"(물고기를 하나 내민다)"| n88
  n92 -->|"누가 그랬는데?"| n88
  n92 -->|"(물고기를 하나 내민다)"| n88
  n93 -->|"누가 그랬는데?"| n88
  n93 -->|"(물고기를 하나 내민다)"| n88
  n88 --> n58
  n94 -->|"(여인숙을 눈여겨봐 둔다)"| n95
  n96 -->|"제가 들여다볼게요."| n95
  n95 --> n11
  n12 -->|"(등을 받아 다리야에게 보낸다)"| n97
  n97 --> n11
  n12 -->|"(받아들인다)"| n98
  n12 -->|"조용히 있겠다고는 안 했어요."| n98
  n98 --> n11
  n9 -->|"(빚 장부를 건넨다)"| n99
  n99 --> n11
  n100 -->|"관중석이 다 들었어요. 딴말하기 없기…"| n101
  n101 --> n11
  n9 --> n102
  n102 --> n11
  n103 -->|"잘 셌어."| n104
  n104 --> n5
  n105 -->|"(쪽지를 접어 넣는다)"| n106
  n106 --> n38
  n107 -.->|"조건"| n53
```

## 이 그림의 대화

[lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md), [lm_dariya](../04_Dialogue_Database/lm_dariya.md), [lm_salome](../04_Dialogue_Database/lm_salome.md), [lm_bern](../04_Dialogue_Database/lm_bern.md), [lm_trick](../04_Dialogue_Database/lm_trick.md), [lm_vello](../04_Dialogue_Database/lm_vello.md), [sd_wall](../04_Dialogue_Database/sd_wall.md), [sd_ama](../04_Dialogue_Database/sd_ama.md), [sd_bomi](../04_Dialogue_Database/sd_bomi.md), [sd_harl](../04_Dialogue_Database/sd_harl.md), [sq_duncan](../04_Dialogue_Database/sq_duncan.md), [sq_odette](../04_Dialogue_Database/sq_odette.md), [sq_mila](../04_Dialogue_Database/sq_mila.md), [sq_pepper](../04_Dialogue_Database/sq_pepper.md), [lm_stall](../04_Dialogue_Database/lm_stall.md), [sq_vasco](../04_Dialogue_Database/sq_vasco.md), [sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md), [sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md), [sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md), [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md), [sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md), [sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md), [lm_arrive](../04_Dialogue_Database/lm_arrive.md), [lm_orven](../04_Dialogue_Database/lm_orven.md), [lm_berge](../04_Dialogue_Database/lm_berge.md), [lm_pim](../04_Dialogue_Database/lm_pim.md), [sd_wake](../04_Dialogue_Database/sd_wake.md)

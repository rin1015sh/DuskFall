# 흐름도: 왕도 칼레단

[왕도 칼레단](../02_World_and_Maps/calledan.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 102개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0["왕도 칼레단의 재망토 단장 마로크( marok_square )<br/> marok_square  죽음"]:::fight
  n1(["dead_marok"]):::flag
  n2(["재 망토<br/>시작"]):::quest
  n3["왕도 칼레단의 원장 세레이 담( serei_square )<br/> serei_square  죽음"]:::fight
  n4(["dead_serei"]):::flag
  n5["왕도 칼레단의 원장 세레이 담( block_serei )<br/> block_serei  죽음"]:::fight
  n6(["저녁의 집<br/>시작"]):::quest
  n7{"점등인 카일렌 모르<br/>gnomon_gate"}:::dlg
  n8(["leonic_opened_land"]):::flag
  n9(["등불 값<br/>시작"]):::quest
  n10(["에필로그<br/>leonic/leonic_3"]):::epi
  n11(["에필로그<br/>leonic/leonic_4"]):::epi
  n12{"오드릭 바르탄<br/>calledan_odric"}:::dlg
  n13(["odric_page_returned"]):::flag
  n14(["등을 켜 둔 집<br/>시작"]):::quest
  n15{"자동 장면<br/>calledan_factions"}:::dlg
  n16(["act3_alone"]):::flag
  n17(["해시계탑<br/>시작"]):::quest
  n18(["act3_with_ashcloak"]):::flag
  n19(["act3_with_house"]):::flag
  n20{"오르소 케인<br/>orso_mother"}:::dlg
  n21(["orso_sang_for_mother"]):::flag
  n22(["입장료<br/>시작"]):::quest
  n23(["에필로그<br/>orso/orso_3"]):::epi
  n24(["orso_took_ring"]):::flag
  n25(["에필로그<br/>orso/orso_4"]):::epi
  n26(["leonic_lamp_out"]):::flag
  n27(["에필로그<br/>leonic/leonic_1"]):::epi
  n28(["에필로그<br/>leonic/leonic_2"]):::epi
  n29{"자동 장면<br/>lg_after"}:::dlg
  n30(["lg_home"]):::flag
  n31(["등불 없는 탈출<br/>시작"]):::quest
  n32(["왕을 재판한 사람<br/>시작"]):::quest
  n33(["마지막 형<br/>시작"]):::quest
  n34(["에필로그<br/>byroads/lg_home"]):::epi
  n35(["lg_vera_stayed"]):::flag
  n36{"테반 루크<br/>first_anchor"}:::dlg
  n37(["first_anchor_cut"]):::flag
  n38(["서쪽 망루의 닻<br/>시작"]):::quest
  n39(["observatory_calmed"]):::flag
  n40["왕도 칼레단의 다리야( dariya_square )<br/> dariya_square  죽음"]:::fight
  n41(["dead_dariya"]):::flag
  n42["왕도 칼레단의 다리야( dariya_gate )<br/> dariya_gate  죽음"]:::fight
  n43(["빌린 하루<br/>시작"]):::quest
  n44["왕도 칼레단의 테반 루크( teven )<br/> teven  죽음"]:::fight
  n45(["dead_teven"]):::flag
  n46(["lamplighter_yielded"]):::flag
  n47(["knows_teven_why"]):::flag
  n48(["first_anchor_kept"]):::flag
  n49(["leonic_kept_tithe"]):::flag
  n50(["에필로그<br/>leonic/leonic_5"]):::epi
  n51(["에필로그<br/>leonic/leonic_6"]):::epi
  n52{"자동 장면<br/>lg_well"}:::dlg
  n53(["lg_knock"]):::flag
  n54["왕도 칼레단 살펴보기 탑 마당의 마른 우물  gaol_well…<br/>살펴보기 성공"]:::dlg
  n55{"수금 수사 페넬<br/>fenel_last"}:::dlg
  n56(["fenel_mother_woke"]):::flag
  n57(["에필로그<br/>byroads/fenel_mother"]):::epi
  n58(["fenel_named"]):::flag
  n59(["에필로그<br/>byroads/fenel_name"]):::epi
  n60{"오렐 수사<br/>calledan_inn_orel"}:::dlg
  n61(["orel_turned"]):::flag
  n62(["에필로그<br/>byroads/orel_beds"]):::epi
  n63(["greyear_tunnel_map<br/>회색귀 옛 굴에서"]):::flag
  n64(["act1_refugees_given<br/>바르탄 영지에서"]):::flag
  n65(["act1_refugees_saved<br/>바르탄 영지에서"]):::flag
  n66(["act1_odric_blackmailed<br/>바르탄 영지에서"]):::flag
  n67(["vartan_last_page<br/>바르탄, 먹힌 뒤에서"]):::flag
  n68(["vs_lamp_carried<br/>바르탄, 먹힌 뒤에서"]):::flag
  n69(["vartan_mother_letter<br/>바르탄, 먹힌 뒤에서"]):::flag
  n70(["house_protected<br/>저녁의 집 본원에서"]):::flag
  n71(["house_seized<br/>저녁의 집 본원에서"]):::flag
  n72(["ashcloak_allied<br/>호박 평원에서"]):::flag
  n73(["seventh_anchor_cut<br/>일곱째 관문에서"]):::flag
  n74(["isern_memory_restored<br/>옛 천문관에서"]):::flag
  n75(["lg_gate_up<br/>빛 없는 옥에서"]):::flag
  n76(["lg_fled<br/>빛 없는 옥에서"]):::flag
  n77(["lg_free_vera<br/>빛 없는 옥에서"]):::flag
  n78(["lg_saved_3<br/>빛 없는 옥에서"]):::flag
  n79(["lg_saved_6<br/>빛 없는 옥에서"]):::flag
  n80(["lg_saved_1<br/>빛 없는 옥에서"]):::flag
  n81(["house_kept_freed<br/>저녁의 집 본원에서"]):::flag
  n82(["fenel_shared<br/>빛 없는 옥에서"]):::flag
  n83(["fenel_beaten<br/>빛 없는 옥에서"]):::flag
  n84(["fenel_seeks_self<br/>하루장터에서"]):::flag
  n85(["tis_mother_exposed<br/>호박 평원에서"]):::flag
  n86(["goblins_resettled<br/>잿개울 골짜기에서"]):::flag
  n87(["orel_letters_read<br/>저녁의 집 본원에서"]):::flag
  n0 --> n1
  n1 --> n2
  n3 --> n4
  n5 --> n4
  n4 --> n6
  n7 -->|"(오드릭에게) 영지는 레오닉한테 맡기… 판정 설득(매력) DC 16"| n8
  n8 --> n9
  n8 --> n10
  n8 --> n11
  n12 -->|"(장부의 마지막 장을 내민다)"| n13
  n13 --> n14
  n15 -->|"이세른, 저 마법사들 중에 오스렐이 …"| n16
  n15 -->|"어느 쪽 편도 안 들어요. 다들 비켜…"| n16
  n16 --> n2
  n16 --> n17
  n15 -->|"(마로크에게) 약속대로 왔어요. 우리…"| n18
  n15 -->|"(마로크에게) 약속대로 왔어요. 카스…"| n18
  n15 -->|"(재망토 부관들에게) 단장이 한 약속…"| n18
  n18 --> n2
  n18 --> n17
  n15 -->|"(세레이에게) 원장님, 저 문 좀 열…"| n19
  n15 -->|"(수사들에게) 이 집이 누구 말을 듣…"| n19
  n15 -->|"(오렐 수사에게) 원장님 열쇠, 당신…"| n19
  n19 -.->|"조건"| n7
  n19 --> n2
  n19 --> n6
  n19 --> n17
  n20 -->|"노래를 불러 드려."| n21
  n21 --> n22
  n21 --> n23
  n20 -->|"반지, 네가 챙겨."| n24
  n24 --> n22
  n24 --> n25
  n7 -->|"레오닉, 저 등이 당신을 묶은 불이죠…"| n26
  n26 --> n9
  n26 --> n27
  n26 --> n28
  n29 -->|"(받는다) 광장에서 봐요."| n30
  n29 -->|"(반지를 쥔다)"| n30
  n29 -->|"잊지 말아요. 나한테도 알려 주고요."| n30
  n29 -->|"(걷는다)"| n30
  n30 --> n31
  n30 --> n32
  n30 --> n33
  n30 --> n34
  n29 -->|"(반지를 쥔다)"| n35
  n35 --> n31
  n36 -->|"비슷해요. 당신을 끊으러 왔어요."| n37
  n37 --> n38
  n15 -->|"이세른, 저 마법사들 중에 오스렐이 …"| n39
  n39 --> n17
  n40 --> n41
  n42 --> n41
  n41 --> n43
  n44 --> n45
  n45 --> n38
  n7 -->|"카일렌 모르. 궁정 점등관. 해 질 … 판정 설득(매력) DC 20"| n46
  n46 --> n17
  n36 -->|"장의사는 아니에요. 왜 이 자리에 자…"| n47
  n47 --> n38
  n36 -->|"줄자는 다음에요. 조금만 더 붙들고 …"| n48
  n48 --> n38
  n7 -->|"레오닉, 아버지가 하던 대로 해요. …"| n49
  n49 --> n9
  n49 --> n50
  n49 --> n51
  n52 -->|"(밧줄을 살핀다)"| n53
  n54 --> n53
  n53 --> n31
  n55 -->|"첫 줄 사람들, 깨어났어요. 장부엔 …"| n56
  n56 --> n57
  n55 -->|"첫 줄 사람들, 깨어났어요. 장부엔 …"| n58
  n55 -->|"그 줄에 이름을 적어요. 당신 손으로…"| n58
  n58 --> n59
  n60 -->|"그럼 한 통만 더 써 줘요. '아무 …"| n61
  n60 -->|"우리가 쉬기를 바랐죠. 진심으로. 판정 통찰(지혜) DC 12"| n61
  n61 --> n62
  n63 -.->|"조건"| n7
  n64 -.->|"조건"| n12
  n65 -.->|"조건"| n12
  n66 -.->|"조건"| n12
  n67 -.->|"조건"| n12
  n68 -.->|"조건"| n12
  n69 -.->|"조건"| n12
  n70 -.->|"조건"| n15
  n71 -.->|"조건"| n15
  n72 -.->|"조건"| n15
  n73 -.->|"조건"| n15
  n74 -.->|"조건"| n15
  n75 -.->|"조건"| n29
  n76 -.->|"조건"| n29
  n77 -.->|"조건"| n29
  n78 -.->|"조건"| n29
  n79 -.->|"조건"| n29
  n80 -.->|"조건"| n29
  n81 -.->|"조건"| n55
  n82 -.->|"조건"| n55
  n83 -.->|"조건"| n55
  n84 -.->|"조건"| n55
  n85 -.->|"조건"| n60
  n86 -.->|"조건"| n60
  n87 -.->|"조건"| n60
```

## 이 그림의 대화

[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md), [calledan_odric](../04_Dialogue_Database/calledan_odric.md), [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [orso_mother](../04_Dialogue_Database/orso_mother.md), [lg_after](../04_Dialogue_Database/lg_after.md), [first_anchor](../04_Dialogue_Database/first_anchor.md), [lg_well](../04_Dialogue_Database/lg_well.md), [fenel_last](../04_Dialogue_Database/fenel_last.md), [calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md)

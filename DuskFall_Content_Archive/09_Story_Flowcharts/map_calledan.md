# 흐름도: 왕도 칼레단

[왕도 칼레단](../02_World_and_Maps/calledan.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 146개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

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
  n3["왕도 칼레단의 원장 세레이( serei_square )<br/> serei_square  죽음"]:::fight
  n4(["dead_serei"]):::flag
  n5["왕도 칼레단의 원장 세레이( block_serei )<br/> block_serei  죽음"]:::fight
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
  n26["왕도 칼레단의 베 짜는 레나( renna_asks )<br/> renna_asks  죽음"]:::fight
  n27(["dead_renna"]):::flag
  n28(["leonic_lamp_out"]):::flag
  n29(["에필로그<br/>leonic/leonic_1"]):::epi
  n30(["에필로그<br/>leonic/leonic_2"]):::epi
  n31{"자동 장면<br/>lg_after"}:::dlg
  n32(["lg_home"]):::flag
  n33(["등불 없는 탈출<br/>시작"]):::quest
  n34(["왕을 재판한 사람<br/>시작"]):::quest
  n35(["마지막 형<br/>시작"]):::quest
  n36(["에필로그<br/>byroads/lg_home"]):::epi
  n37(["lg_vera_stayed"]):::flag
  n38{"테반 루크<br/>first_anchor"}:::dlg
  n39(["first_anchor_cut"]):::flag
  n40(["서쪽 망루의 닻<br/>시작"]):::quest
  n41{"코빈<br/>sq_corbin"}:::dlg
  n42(["lc_c"]):::flag
  n43(["마지막 손님<br/>시작"]):::quest
  n44{"페렌<br/>sq_feren"}:::dlg
  n45(["lc_b"]):::flag
  n46(["열어 보지 마시오<br/>시작"]):::quest
  n47{"이름 없는 문지기<br/>sq_gatekeeper"}:::dlg
  n48(["lc_d"]):::flag
  n49{"하슬로<br/>sq_haslow"}:::dlg
  n50(["lc_a"]):::flag
  n51{"눈먼 셀마<br/>sq_selma"}:::dlg
  n52(["lc_done"]):::flag
  n53(["lc_met"]):::flag
  n54(["observatory_calmed"]):::flag
  n55["왕도 칼레단의 오드릭 바르탄( odric )<br/> odric  죽음"]:::fight
  n56(["dead_odric"]):::flag
  n57["왕도 칼레단의 다리야( dariya_square )<br/> dariya_square  죽음"]:::fight
  n58(["dead_dariya"]):::flag
  n59["왕도 칼레단의 다리야( dariya_gate )<br/> dariya_gate  죽음"]:::fight
  n60(["빌린 하루<br/>시작"]):::quest
  n61["왕도 칼레단의 눈먼 셀마( lc_selma )<br/> lc_selma  죽음"]:::fight
  n62(["dead_selma"]):::flag
  n63["왕도 칼레단의 테반 루크( teven )<br/> teven  죽음"]:::fight
  n64(["dead_teven"]):::flag
  n65(["lamplighter_yielded"]):::flag
  n66(["knows_teven_why"]):::flag
  n67(["first_anchor_kept"]):::flag
  n68(["leonic_kept_tithe"]):::flag
  n69(["에필로그<br/>leonic/leonic_5"]):::epi
  n70(["에필로그<br/>leonic/leonic_6"]):::epi
  n71(["lc_quest"]):::flag
  n72{"자동 장면<br/>lg_well"}:::dlg
  n73(["lg_knock"]):::flag
  n74["왕도 칼레단 살펴보기 탑 마당의 마른 우물  gaol_well…<br/>살펴보기 성공"]:::dlg
  n75{"수금 수사 페넬<br/>fenel_last"}:::dlg
  n76(["fenel_mother_woke"]):::flag
  n77(["에필로그<br/>byroads/fenel_mother"]):::epi
  n78(["fenel_named"]):::flag
  n79(["에필로그<br/>byroads/fenel_name"]):::epi
  n80{"베 짜는 레나<br/>calledan_renna"}:::dlg
  n81(["renna_told"]):::flag
  n82(["에필로그<br/>byroads/renna_voice"]):::epi
  n83{"오렐 수사<br/>calledan_inn_orel"}:::dlg
  n84(["orel_turned"]):::flag
  n85(["에필로그<br/>byroads/orel_beds"]):::epi
  n86(["greyear_tunnel_map<br/>회색귀 옛 굴에서"]):::flag
  n87(["act1_refugees_given<br/>바르탄 영지에서"]):::flag
  n88(["act1_refugees_saved<br/>바르탄 영지에서"]):::flag
  n89(["act1_odric_blackmailed<br/>바르탄 영지에서"]):::flag
  n90(["vartan_last_page<br/>바르탄, 먹힌 뒤에서"]):::flag
  n91(["vs_lamp_carried<br/>바르탄, 먹힌 뒤에서"]):::flag
  n92(["vartan_mother_letter<br/>바르탄, 먹힌 뒤에서"]):::flag
  n93(["house_protected<br/>저녁의 집 본원에서"]):::flag
  n94(["house_seized<br/>저녁의 집 본원에서"]):::flag
  n95(["isern_memory_restored<br/>옛 천문관에서"]):::flag
  n96(["ashcloak_allied<br/>호박 평원에서"]):::flag
  n97(["seventh_anchor_cut<br/>일곱째 관문에서"]):::flag
  n98(["lg_gate_up<br/>빛 없는 옥에서"]):::flag
  n99(["lg_fled<br/>빛 없는 옥에서"]):::flag
  n100(["lg_free_vera<br/>빛 없는 옥에서"]):::flag
  n101(["lg_saved_3<br/>빛 없는 옥에서"]):::flag
  n102(["lg_saved_6<br/>빛 없는 옥에서"]):::flag
  n103(["lg_saved_1<br/>빛 없는 옥에서"]):::flag
  n104(["dn_bro<br/>하루장터에서"]):::flag
  n105(["dn_done<br/>하루장터에서"]):::flag
  n106(["rw_sent<br/>하루장터에서"]):::flag
  n107(["rw_own<br/>하루장터에서"]):::flag
  n108(["rw_met<br/>하루장터에서"]):::flag
  n109(["rw_told<br/>하루장터에서"]):::flag
  n110(["wn_grandpa<br/>하루장터에서"]):::flag
  n111(["wn_home<br/>잿개울 골짜기에서"]):::flag
  n112(["wn_done<br/>잿개울 골짜기에서"]):::flag
  n113(["house_kept_freed<br/>저녁의 집 본원에서"]):::flag
  n114(["fenel_shared<br/>빛 없는 옥에서"]):::flag
  n115(["fenel_beaten<br/>빛 없는 옥에서"]):::flag
  n116(["fenel_seeks_self<br/>하루장터에서"]):::flag
  n117(["tis_mother_exposed<br/>호박 평원에서"]):::flag
  n118(["goblins_resettled<br/>잿개울 골짜기에서"]):::flag
  n119(["orel_letters_read<br/>저녁의 집 본원에서"]):::flag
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
  n26 --> n27
  n7 -->|"레오닉, 저 등이 당신을 묶은 불이죠…"| n28
  n28 --> n9
  n28 --> n29
  n28 --> n30
  n31 -->|"(받는다) 광장에서 봐요."| n32
  n31 -->|"(반지를 쥔다)"| n32
  n31 -->|"잊지 말아요. 나한테도 알려 주고요."| n32
  n31 -->|"(걷는다)"| n32
  n32 --> n33
  n32 --> n34
  n32 --> n35
  n32 --> n36
  n31 -->|"(반지를 쥔다)"| n37
  n37 --> n33
  n38 -->|"비슷해요. 당신을 끊으러 왔어요."| n39
  n39 --> n40
  n41 -->|"하루장터에서 일해요. 품삯은 받아 줬…"| n42
  n41 -->|"하루장터에서 일해요. 하루치를 못 받…"| n42
  n41 -->|"(류트를 바로 놓고 첫 소절을 뜯는다… 판정 공연(매력) DC 13"| n42
  n41 -->|"끝은 이렇게 하면 어때요. '일어나면… 판정 설득(매력) DC 14"| n42
  n42 --> n43
  n44 -->|"늦은 건 너래요."| n45
  n44 -->|"오데트는 당신을 기다리면서 자기 하루…"| n45
  n44 -->|"(문 쪽 의자에 앉는다) 내가 대신 … 판정 통찰(지혜) DC 14"| n45
  n44 -->|"그 말, 지금 해 봐요. 연습 삼아. 판정 설득(매력) DC 15"| n45
  n44 -->|"(봉한 상자를 건넨다) 오데트가 보냈…"| n45
  n44 -->|"흰 아침이었대요. 새가 스무 마리쯤,…"| n45
  n44 -->|"기다리지 말래요."| n45
  n45 --> n46
  n45 --> n43
  n47 -->|"그럼 그 마흔 명은 살았네요. 당신이…"| n48
  n47 -->|"여관 숙박부에 당신 이야기가 있어요."| n48
  n48 --> n43
  n49 -->|"(잿개울의 빨간 문을 봤다고 말한다)"| n50
  n49 -->|"마리엘이 전해 달래요. 문은 아직 빨…"| n50
  n49 -->|"문이 빨가면 아이도 잘 찾을 거예요.… 판정 설득(매력) DC 15"| n50
  n49 -->|"저도 몰라요. 직접 보러 가요."| n50
  n50 --> n43
  n51 -->|"(잔을 든다) 마지막 손님들을 위해."| n52
  n52 --> n43
  n51 --> n53
  n53 --> n43
  n15 -->|"이세른, 저 마법사들 중에 오스렐이 …"| n54
  n54 --> n17
  n55 --> n56
  n56 --> n14
  n57 --> n58
  n59 --> n58
  n58 --> n60
  n61 --> n62
  n62 --> n43
  n63 --> n64
  n64 --> n40
  n7 -->|"카일렌 모르. 궁정 점등관. 해 질 … 판정 설득(매력) DC 20"| n65
  n65 --> n17
  n38 -->|"장의사는 아니에요. 왜 이 자리에 자…"| n66
  n66 --> n40
  n38 -->|"줄자는 다음에요. 조금만 더 붙들고 …"| n67
  n67 --> n40
  n7 -->|"레오닉, 아버지가 하던 대로 해요. …"| n68
  n68 --> n9
  n68 --> n69
  n68 --> n70
  n51 -->|"저 손님들은 누구라고 했죠?"| n71
  n71 --> n43
  n72 -->|"(밧줄을 살핀다)"| n73
  n74 --> n73
  n73 --> n33
  n75 -->|"첫 줄 사람들, 깨어났어요. 장부엔 …"| n76
  n76 --> n77
  n75 -->|"첫 줄 사람들, 깨어났어요. 장부엔 …"| n78
  n75 -->|"그 줄에 이름을 적어요. 당신 손으로…"| n78
  n78 --> n79
  n80 -->|"수문을 닫은 건 오다예요. 우리는 알…"| n81
  n81 --> n82
  n83 -->|"그럼 한 통만 더 써 줘요. '아무 …"| n84
  n83 -->|"우리가 쉬기를 바랐죠. 진심으로. 판정 통찰(지혜) DC 12"| n84
  n84 --> n85
  n86 -.->|"조건"| n7
  n87 -.->|"조건"| n12
  n88 -.->|"조건"| n12
  n89 -.->|"조건"| n12
  n90 -.->|"조건"| n12
  n91 -.->|"조건"| n12
  n92 -.->|"조건"| n12
  n93 -.->|"조건"| n15
  n94 -.->|"조건"| n15
  n95 -.->|"조건"| n15
  n96 -.->|"조건"| n15
  n97 -.->|"조건"| n15
  n98 -.->|"조건"| n31
  n99 -.->|"조건"| n31
  n100 -.->|"조건"| n31
  n101 -.->|"조건"| n31
  n102 -.->|"조건"| n31
  n103 -.->|"조건"| n31
  n104 -.->|"조건"| n41
  n105 -.->|"조건"| n41
  n106 -.->|"조건"| n44
  n107 -.->|"조건"| n44
  n108 -.->|"조건"| n44
  n109 -.->|"조건"| n44
  n110 -.->|"조건"| n49
  n111 -.->|"조건"| n49
  n112 -.->|"조건"| n49
  n113 -.->|"조건"| n75
  n114 -.->|"조건"| n75
  n115 -.->|"조건"| n75
  n116 -.->|"조건"| n75
  n117 -.->|"조건"| n83
  n118 -.->|"조건"| n83
  n119 -.->|"조건"| n83
```

## 이 그림의 대화

[gnomon_gate](../04_Dialogue_Database/gnomon_gate.md), [calledan_odric](../04_Dialogue_Database/calledan_odric.md), [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [orso_mother](../04_Dialogue_Database/orso_mother.md), [lg_after](../04_Dialogue_Database/lg_after.md), [first_anchor](../04_Dialogue_Database/first_anchor.md), [sq_corbin](../04_Dialogue_Database/sq_corbin.md), [sq_feren](../04_Dialogue_Database/sq_feren.md), [sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md), [sq_haslow](../04_Dialogue_Database/sq_haslow.md), [sq_selma](../04_Dialogue_Database/sq_selma.md), [lg_well](../04_Dialogue_Database/lg_well.md), [fenel_last](../04_Dialogue_Database/fenel_last.md), [calledan_renna](../04_Dialogue_Database/calledan_renna.md), [calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md)

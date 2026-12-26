# 흐름도: 바르탄 영지

[바르탄 영지](../02_World_and_Maps/vartan_march.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 135개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"오렐 수사<br/>house_outpost"}:::dlg
  n1(["house_cure_offered"]):::flag
  n2(["반해 낙인<br/>시작"]):::quest
  n3(["저녁의 집<br/>시작"]):::quest
  n4{"오드릭 바르탄<br/>tithe_night"}:::dlg
  n5(["act1_refugees_given"]):::flag
  n6(["바르탄의 헌납<br/>시작"]):::quest
  n7(["경계를 넘어<br/>시작"]):::quest
  n8{"이렌 콜<br/>iren_convoy"}:::dlg
  n9(["iren_let_one_go"]):::flag
  n10(["멈춘 숨<br/>시작"]):::quest
  n11(["에필로그<br/>iren/iren_6_haskin"]):::epi
  n12(["iren_convoy_complete"]):::flag
  n13{"자동 장면<br/>border_threshold"}:::dlg
  n14(["act2_started"]):::flag
  n15(["act1_refugees_saved"]):::flag
  n16["바르탄 영지의 오드릭 바르탄( odric )<br/> odric  물러남(HP 25%)"]:::fight
  n17(["에필로그<br/>regions/mill"]):::epi
  n18(["act1_odric_blackmailed"]):::flag
  n19(["미뤄진 헌납<br/>시작"]):::quest
  n20{"미오의 어머니<br/>bruna_mio"}:::dlg
  n21(["bruna_voice_answered"]):::flag
  n22(["하루를 닫는 노래<br/>시작"]):::quest
  n23(["bruna_voice_refused"]):::flag
  n24(["leonic_defied_father"]):::flag
  n25(["등불 값<br/>시작"]):::quest
  n26(["leonic_stood_by_father"]):::flag
  n27["바르탄 영지 살펴보기 영주의 장부  tithe_ledger <br/>살펴보기 성공"]:::dlg
  n28(["tithe_ledger_found"]):::flag
  n29["바르탄 영지 살펴보기 맨 아래 서랍  tithe_ledger_…<br/>살펴보기 성공"]:::dlg
  n30{"오르소 케인<br/>orso_relics"}:::dlg
  n31(["orso_returned_relics"]):::flag
  n32(["입장료<br/>시작"]):::quest
  n33(["orso_took_loot"]):::flag
  n34{"과부 이다<br/>tis_ida"}:::dlg
  n35(["tis_widow_voiced"]):::flag
  n36(["마지막 인사<br/>시작"]):::quest
  n37(["tis_widow_told"]):::flag
  n38{"이렌 콜<br/>iren_tithe"}:::dlg
  n39(["iren_withdrew"]):::flag
  n40{"보르스 데일<br/>torvan_bors"}:::dlg
  n41(["knows_marok_order"]):::flag
  n42(["일곱째 관문<br/>시작"]):::quest
  n43{"브루나 오스케<br/>recruit_bruna_camp"}:::dlg
  n44(["knows_dusk_handprint"]):::flag
  n45(["잿개울의 치유사<br/>시작"]):::quest
  n46(["사당의 무덤<br/>시작"]):::quest
  n47(["bruna_names_given"]):::flag
  n48(["여섯 사람의 이름<br/>시작"]):::quest
  n49{"레오닉 바르탄<br/>recruit_leonic"}:::dlg
  n50(["leonic_asked"]):::flag
  n51(["점 찍힌 이름<br/>시작"]):::quest
  n52["바르탄 영지 살펴보기 피난민 명단  camp_roll <br/>살펴보기 성공"]:::dlg
  n53(["camp_roll_seen"]):::flag
  n54(["leonic_secret_kept"]):::flag
  n55(["leonic_secret_told"]):::flag
  n56(["leonic_read_ledger"]):::flag
  n57{"토르방 하르크<br/>recruit_torvan_march"}:::dlg
  n58(["torvan_met"]):::flag
  n59(["열셋<br/>시작"]):::quest
  n60(["torvan_knows_cargo"]):::flag
  n61(["leonic_recruited"]):::flag
  n62(["에필로그<br/>leonic"]):::epi
  n63(["leonic_pact_glimpsed"]):::flag
  n64(["torvan_captain_spared"]):::flag
  n65(["torvan_captain_given"]):::flag
  n66["바르탄 영지의 보르스 데일( bors )<br/> bors  죽음"]:::fight
  n67(["dead_bors"]):::flag
  n68(["torvan_recruited"]):::flag
  n69(["에필로그<br/>torvan"]):::epi
  n70{"티스 마르로우<br/>recruit_tis_camp"}:::dlg
  n71(["tis_recruited"]):::flag
  n72(["다리 통행소의 산적<br/>시작"]):::quest
  n73(["에필로그<br/>tis"]):::epi
  n74(["bruna_at_march"]):::flag
  n75(["bruna_recruited"]):::flag
  n76(["에필로그<br/>bruna"]):::epi
  n77(["torvan_captain_killed"]):::flag
  n78(["heard_house_rumor"]):::flag
  n79(["heard_lord_sends"]):::flag
  n80(["met_iren"]):::flag
  n81(["bruna_camp_funeral"]):::flag
  n82(["iren_told_illness"]):::flag
  n83{"오르소 케인<br/>recruit_orso"}:::dlg
  n84(["knows_relic_trade"]):::flag
  n85(["orso_left_relics"]):::flag
  n86["바르탄 영지 구역 바르탄 장원<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n87(["zone_cleared:manor"]):::flag
  n88(["등을 켜 둔 집<br/>시작"]):::quest
  n89(["torvan_knew_ashcloak<br/>언덕길에서"]):::flag
  n90(["bruna_asked<br/>잿개울 골짜기에서"]):::flag
  n91(["bruna_names_found<br/>잿개울 골짜기에서"]):::flag
  n92(["tc_prisoner<br/>초소 지하 감방에서"]):::flag
  n93(["tis_coerced<br/>잿개울 골짜기에서"]):::flag
  n0 -->|"이 낙인을 고칠 수 있다던데요."| n1
  n1 --> n2
  n1 --> n3
  n4 -->|"좋아요. 이백에 하죠."| n5
  n5 --> n6
  n5 --> n7
  n8 -->|"풀어 줘요. 손녀 보고 싶다잖아요."| n9
  n9 --> n10
  n9 --> n11
  n8 -->|"일으켜요. 일흔 명이라고 했으면 일흔…"| n12
  n12 --> n10
  n13 -->|"넘는다. 남은 일은 여기 두고 간다."| n14
  n14 --> n2
  n14 --> n7
  n4 -->|"레오닉, 당신이 막아요. 당신 땅이기… 판정 설득(매력) DC 12"| n15
  n4 -->|"칸을 하나 더 만들어요. 피난민을 무… 판정 설득(매력) DC 18"| n15
  n4 -->|"그 줄 풀어. 두 번 말 안 해. 전투 뒤"| n15
  n16 --> n15
  n15 -.->|"조건"| n13
  n15 --> n6
  n15 --> n7
  n15 --> n17
  n4 -->|"그 장부, 지금 내 손에 있어. 올해… 판정 위협(매력) DC 14"| n18
  n18 -.->|"조건"| n13
  n18 --> n6
  n18 --> n7
  n18 --> n19
  n20 -->|"불러요, 브루나. 누구든 간에 애부터…"| n21
  n21 --> n22
  n20 -->|"천은 제가 짤게요. 한숨이라도 자 둬… 판정 의학(지혜) DC 14"| n23
  n20 -->|"천은 제가 짤게요. 한숨이라도 자 둬… 판정 의학(지혜) DC 14 실패"| n23
  n23 --> n22
  n4 -->|"레오닉, 당신이 막아요. 당신 땅이기… 판정 설득(매력) DC 12"| n24
  n24 --> n25
  n4 -->|"레오닉, 아버지 말씀대로 해요. 이천…"| n26
  n26 --> n25
  n27 --> n28
  n29 --> n28
  n28 -.->|"조건"| n4
  n28 --> n6
  n30 -->|"피난민 캠프에 돌려주자. 가족이 있을…"| n31
  n31 --> n32
  n30 -->|"다 가져가자. 주인들은 안 돌아와."| n33
  n33 --> n32
  n34 -->|"티스, 해 드려. 한 번만 더."| n35
  n35 --> n36
  n34 -->|"티스, 이분한테는 사실대로 말해."| n37
  n34 -->|"이다 씨. 그 목소리가 누구 건지, …"| n37
  n37 --> n36
  n38 -->|"이 줄에서 몇 분이나 가고 싶어 했어… 판정 설득(매력) DC 16"| n39
  n39 --> n10
  n40 -->|"그날 명령, 누가 내렸어요?"| n41
  n41 --> n42
  n43 -->|"치유사를 찾고 있어요. 이 손등의 낙…"| n44
  n44 --> n2
  n44 --> n45
  n44 --> n46
  n43 -->|"사당의 여섯 사람, 이름을 찾았어요."| n47
  n47 --> n48
  n49 -->|"같이 다닐래요? 손등 얘기할 사람도 …"| n50
  n50 -.->|"조건"| n4
  n50 --> n51
  n52 --> n53
  n53 -.->|"조건"| n49
  n53 --> n51
  n49 -->|"아무한테도 말 안 할게요. 아버지한테…"| n54
  n54 --> n51
  n4 -->|"따님 그림자가 반 박자 늦더라고요. …"| n55
  n55 -.->|"조건"| n49
  n55 --> n51
  n49 -->|"장부예요. 11년 치가 다 적혀 있어…"| n56
  n56 --> n51
  n57 --> n58
  n58 --> n59
  n57 -->|"그중 하나가 나예요."| n60
  n60 --> n59
  n49 -->|"직접 확인해 봐요. 아무한테도 말 안…"| n61
  n49 -->|"아버지한테 직접 물어봐요. 우리가 옆…"| n61
  n49 -->|"그럼 우리랑 가요."| n61
  n49 -->|"내가 또 그런 짓을 하려고 하면, 말…"| n61
  n61 --> n51
  n61 --> n25
  n61 --> n62
  n49 -->|"그림자가 늦게 움직이네요. 당신 것만…"| n63
  n63 -.->|"조건"| n4
  n63 --> n25
  n40 -->|"명령은 위에서 왔어요. 이 사람도 도… 판정 설득(매력) DC 12"| n64
  n40 -->|"명령은 위에서 왔어요. 이 사람도 도… 판정 설득(매력) DC 12 실패"| n64
  n64 --> n42
  n40 -->|"저녁의 집에 가겠다는 사람이에요. 그…"| n65
  n65 --> n42
  n66 --> n67
  n67 --> n42
  n57 -->|"밀가루가 아니라는 거, 우리 둘은 알…"| n68
  n57 -->|"그거면 돼요."| n68
  n68 --> n59
  n68 --> n42
  n68 --> n69
  n70 -->|"그 솥, 다 저으면 같이 가자."| n71
  n71 --> n72
  n71 --> n36
  n71 --> n73
  n43 --> n74
  n74 --> n48
  n43 -->|"맞아요. 내가 했어요. 변명은 안 할…"| n75
  n43 -->|"이제 같이 가요."| n75
  n75 --> n46
  n75 --> n48
  n75 --> n22
  n75 --> n76
  n40 -->|"저 입으로 문을 닫으라고 했어요. 갚…"| n77
  n77 --> n42
  n43 -->|"치유사를 찾고 있어요. 이 손등의 낙…"| n78
  n78 --> n2
  n78 --> n3
  n0 -->|"경계 안으로 사람을 데려간다면서요."| n79
  n79 --> n3
  n79 --> n6
  n0 -->|"입구의 기사는 누구예요?"| n80
  n80 --> n3
  n43 -->|"(끊기는 자리를 이어 부른다)"| n81
  n81 --> n46
  n38 -->|"다정한 사람이 왜 이런 줄 앞에 서 …"| n82
  n82 --> n10
  n83 -->|"뭘 했길래 갇혔어?"| n84
  n84 --> n32
  n30 -->|"손대지 말자. 이름표가 붙어 있잖아."| n85
  n85 --> n32
  n86 --> n87
  n87 --> n88
  n89 -.->|"조건"| n40
  n90 -.->|"조건"| n43
  n91 -.->|"조건"| n43
  n92 -.->|"조건"| n57
  n93 -.->|"조건"| n70
```

## 이 그림의 대화

[house_outpost](../04_Dialogue_Database/house_outpost.md), [tithe_night](../04_Dialogue_Database/tithe_night.md), [iren_convoy](../04_Dialogue_Database/iren_convoy.md), [border_threshold](../04_Dialogue_Database/border_threshold.md), [bruna_mio](../04_Dialogue_Database/bruna_mio.md), [orso_relics](../04_Dialogue_Database/orso_relics.md), [tis_ida](../04_Dialogue_Database/tis_ida.md), [iren_tithe](../04_Dialogue_Database/iren_tithe.md), [torvan_bors](../04_Dialogue_Database/torvan_bors.md), [recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md), [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md), [recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md), [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md), [recruit_orso](../04_Dialogue_Database/recruit_orso.md)

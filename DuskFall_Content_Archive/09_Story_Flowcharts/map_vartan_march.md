# 흐름도: 바르탄 영지

[바르탄 영지](../02_World_and_Maps/vartan_march.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 94개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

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
  n4{"이렌 콜<br/>iren_convoy"}:::dlg
  n5(["iren_recruited"]):::flag
  n6(["멈춘 숨<br/>시작"]):::quest
  n7(["에필로그<br/>iren"]):::epi
  n8(["에필로그<br/>iren/iren_11"]):::epi
  n9{"오드릭 바르탄<br/>tithe_night"}:::dlg
  n10(["act1_refugees_given"]):::flag
  n11(["바르탄의 헌납<br/>시작"]):::quest
  n12(["경계를 넘어<br/>시작"]):::quest
  n13(["iren_let_one_go"]):::flag
  n14(["에필로그<br/>iren/iren_6_haskin"]):::epi
  n15(["iren_convoy_complete"]):::flag
  n16{"자동 장면<br/>border_threshold"}:::dlg
  n17(["act2_started"]):::flag
  n18(["act1_refugees_saved"]):::flag
  n19["바르탄 영지의 오드릭 바르탄( odric )<br/> odric  물러남(HP 25%)"]:::fight
  n20(["에필로그<br/>regions/mill"]):::epi
  n21(["act1_odric_blackmailed"]):::flag
  n22(["미뤄진 헌납<br/>시작"]):::quest
  n23{"미오의 어머니<br/>bruna_mio"}:::dlg
  n24(["bruna_voice_answered"]):::flag
  n25(["하루를 닫는 노래<br/>시작"]):::quest
  n26(["bruna_voice_refused"]):::flag
  n27(["leonic_defied_father"]):::flag
  n28(["등불 값<br/>시작"]):::quest
  n29(["leonic_stood_by_father"]):::flag
  n30["바르탄 영지 살펴보기 영주의 장부  tithe_ledger <br/>살펴보기 성공"]:::dlg
  n31(["tithe_ledger_found"]):::flag
  n32["바르탄 영지 살펴보기 맨 아래 서랍  tithe_ledger_…<br/>살펴보기 성공"]:::dlg
  n33{"오르소 케인<br/>orso_relics"}:::dlg
  n34(["orso_returned_relics"]):::flag
  n35(["입장료<br/>시작"]):::quest
  n36(["orso_took_loot"]):::flag
  n37{"과부 이다<br/>tis_ida"}:::dlg
  n38(["tis_widow_voiced"]):::flag
  n39(["마지막 인사<br/>시작"]):::quest
  n40(["tis_widow_told"]):::flag
  n41{"이렌 콜<br/>iren_tithe"}:::dlg
  n42(["iren_withdrew"]):::flag
  n43{"보르스 데일<br/>torvan_bors"}:::dlg
  n44(["knows_marok_order"]):::flag
  n45(["일곱째 관문<br/>시작"]):::quest
  n46(["torvan_captain_spared"]):::flag
  n47(["torvan_captain_given"]):::flag
  n48["바르탄 영지의 보르스 데일( bors )<br/> bors  죽음"]:::fight
  n49(["dead_bors"]):::flag
  n50{"레오닉 바르탄<br/>recruit_leonic"}:::dlg
  n51(["leonic_recruited"]):::flag
  n52(["에필로그<br/>leonic"]):::epi
  n53{"티스 마르로우<br/>recruit_tis_camp"}:::dlg
  n54(["tis_recruited"]):::flag
  n55(["다리 통행소의 산적<br/>시작"]):::quest
  n56(["에필로그<br/>tis"]):::epi
  n57(["torvan_captain_killed"]):::flag
  n58{"오르소 케인<br/>recruit_orso"}:::dlg
  n59(["orso_recruited"]):::flag
  n60(["에필로그<br/>orso"]):::epi
  n61(["heard_lord_sends"]):::flag
  n62(["met_iren"]):::flag
  n63(["leonic_pact_glimpsed"]):::flag
  n64(["iren_told_illness"]):::flag
  n65(["knows_relic_trade"]):::flag
  n66(["orso_left_relics"]):::flag
  n67["바르탄 영지 구역 바르탄 장원<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n68(["zone_cleared:manor"]):::flag
  n69(["등을 켜 둔 집<br/>시작"]):::quest
  n70(["torvan_knew_ashcloak<br/>언덕길에서"]):::flag
  n0 -->|"이 낙인을 고칠 수 있다던데요."| n1
  n1 --> n2
  n1 --> n3
  n4 -->|"풀어 줘요. 손녀 보고 싶다잖아요."| n5
  n4 -->|"일으켜요. 일흔 명이라고 했으면 일흔…"| n5
  n5 --> n6
  n5 --> n7
  n5 --> n8
  n9 -->|"좋아요. 이백에 하죠."| n10
  n10 -.->|"조건"| n4
  n10 --> n11
  n10 --> n12
  n4 -->|"풀어 줘요. 손녀 보고 싶다잖아요."| n13
  n13 --> n6
  n13 --> n14
  n4 -->|"일으켜요. 일흔 명이라고 했으면 일흔…"| n15
  n15 --> n6
  n16 -->|"넘는다. 남은 일은 여기 두고 간다."| n17
  n17 --> n2
  n17 --> n12
  n9 -->|"레오닉, 당신이 막아요. 당신 땅이기… 판정 설득(매력) DC 12"| n18
  n9 -->|"칸을 하나 더 만들어요. 피난민을 무… 판정 설득(매력) DC 18"| n18
  n9 -->|"그 줄 풀어. 두 번 말 안 해. 전투 뒤"| n18
  n19 --> n18
  n18 -.->|"조건"| n16
  n18 --> n11
  n18 --> n12
  n18 --> n20
  n9 -->|"그 장부, 지금 내 손에 있어. 올해… 판정 위협(매력) DC 14"| n21
  n21 -.->|"조건"| n16
  n21 --> n11
  n21 --> n12
  n21 --> n22
  n23 -->|"불러요, 브루나. 누구든 간에 애부터…"| n24
  n24 --> n25
  n23 -->|"천은 제가 짤게요. 한숨이라도 자 둬… 판정 의학(지혜) DC 14"| n26
  n23 -->|"천은 제가 짤게요. 한숨이라도 자 둬… 판정 의학(지혜) DC 14 실패"| n26
  n26 --> n25
  n9 -->|"레오닉, 당신이 막아요. 당신 땅이기… 판정 설득(매력) DC 12"| n27
  n27 --> n28
  n9 -->|"레오닉, 아버지 말씀대로 해요. 이천…"| n29
  n29 --> n28
  n30 --> n31
  n32 --> n31
  n31 -.->|"조건"| n9
  n31 --> n11
  n33 -->|"피난민 캠프에 돌려주자. 가족이 있을…"| n34
  n34 --> n35
  n33 -->|"다 가져가자. 주인들은 안 돌아와."| n36
  n36 --> n35
  n37 -->|"티스, 해 드려. 한 번만 더."| n38
  n38 --> n39
  n37 -->|"티스, 이분한테는 사실대로 말해."| n40
  n37 -->|"이다 씨. 그 목소리가 누구 건지, …"| n40
  n40 --> n39
  n41 -->|"이 줄에서 몇 분이나 가고 싶어 했어… 판정 설득(매력) DC 16"| n42
  n42 --> n6
  n43 -->|"그날 명령, 누가 내렸어요?"| n44
  n44 --> n45
  n43 -->|"명령은 위에서 왔어요. 이 사람도 도… 판정 설득(매력) DC 12"| n46
  n43 -->|"명령은 위에서 왔어요. 이 사람도 도… 판정 설득(매력) DC 12 실패"| n46
  n46 --> n45
  n43 -->|"저녁의 집에 가겠다는 사람이에요. 그…"| n47
  n47 --> n45
  n48 --> n49
  n49 --> n45
  n50 -->|"같이 다닐래요? 손등 얘기할 사람도 …"| n51
  n51 --> n28
  n51 --> n52
  n53 -->|"무서워서 못 살겠네. 가자."| n54
  n54 --> n55
  n54 --> n39
  n54 --> n56
  n43 -->|"저 입으로 문을 닫으라고 했어요. 갚…"| n57
  n57 --> n45
  n58 -->|"꺼내 줄게. 대신 같이 가자."| n59
  n59 --> n35
  n59 --> n60
  n0 -->|"경계 안으로 사람을 데려간다면서요."| n61
  n61 --> n3
  n61 --> n11
  n0 -->|"입구의 기사는 누구예요?"| n62
  n62 --> n3
  n50 -->|"그림자가 늦게 움직이네요. 당신 것만…"| n63
  n63 --> n28
  n41 -->|"다정한 사람이 왜 이런 줄 앞에 서 …"| n64
  n64 --> n6
  n58 -->|"뭘 했길래 갇혔어?"| n65
  n65 --> n35
  n33 -->|"손대지 말자. 이름표가 붙어 있잖아."| n66
  n66 --> n35
  n67 --> n68
  n68 --> n69
  n70 -.->|"조건"| n43
```

## 이 그림의 대화

[house_outpost](../04_Dialogue_Database/house_outpost.md), [iren_convoy](../04_Dialogue_Database/iren_convoy.md), [tithe_night](../04_Dialogue_Database/tithe_night.md), [border_threshold](../04_Dialogue_Database/border_threshold.md), [bruna_mio](../04_Dialogue_Database/bruna_mio.md), [orso_relics](../04_Dialogue_Database/orso_relics.md), [tis_ida](../04_Dialogue_Database/tis_ida.md), [iren_tithe](../04_Dialogue_Database/iren_tithe.md), [torvan_bors](../04_Dialogue_Database/torvan_bors.md), [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md), [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md), [recruit_orso](../04_Dialogue_Database/recruit_orso.md)

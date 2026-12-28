# 흐름도: 종골

[종골](../02_World_and_Maps/drowned_bells.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 112개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"물에 묻힌 종장이 하겐<br/>db_hagen"}:::dlg
  n1(["db_hagen_done"]):::flag
  n2["종골의 물에 묻힌 종장이 하겐( hagen_rote )<br/> hagen_rote  죽음(death_…"]:::fight
  n3(["물 밑의 종<br/>시작"]):::quest
  n4{"인양꾼 라스코 둔<br/>db_lasko"}:::dlg
  n5(["db_lasko_cleared"]):::flag
  n6(["건져 올린 몫<br/>시작"]):::quest
  n7(["db_salvage_deal"]):::flag
  n8{"촌장 오다 벨름<br/>db_oda"}:::dlg
  n9(["db_oda_exposed"]):::flag
  n10(["수문을 닫은 손<br/>시작"]):::quest
  n11{"뱃사공 핌<br/>db_pim_bell"}:::dlg
  n12(["db_bell_right"]):::flag
  n13(["에필로그<br/>byroads/db_bell"]):::epi
  n14(["db_bell_broken"]):::flag
  n15(["db_hagen_rests"]):::flag
  n16(["db_oda_confessed"]):::flag
  n17["종골 살펴보기 책상 위의 편지  hagen_letter <br/>살펴보기 성공"]:::dlg
  n18(["db_letter"]):::flag
  n19(["db_bell_sold"]):::flag
  n20(["db_handle"]):::flag
  n21["종골의 인양꾼 라스코 둔( lasko )<br/> lasko  죽음(death_flags…"]:::fight
  n22["종골 살펴보기 인양꾼 두목의 궤짝  lasko_locker <br/>살펴보기 성공"]:::dlg
  n23(["db_lasko_met"]):::flag
  n24["종골 살펴보기 수문 장부  sluice_ledger <br/>살펴보기 성공"]:::dlg
  n25(["db_ledger"]):::flag
  n26(["db_met_oda"]):::flag
  n27(["db_oda_done"]):::flag
  n28(["db_oda_covered"]):::flag
  n29["종골 물체·장치  sluice_winch <br/>장치 작동"]:::dlg
  n30(["db_lower_dry"]):::flag
  n31["종골 물체·장치  sluice_gear <br/>장치 작동"]:::dlg
  n32["종골의 베 짜는 레나( renna )<br/> renna  죽음"]:::fight
  n33(["dead_renna"]):::flag
  n34{"자동 장면<br/>db_arrive"}:::dlg
  n35(["db_bell_heard"]):::flag
  n36{"그물 깁는 사람<br/>db_folk"}:::dlg
  n37{"뱃사공 핌<br/>db_pim"}:::dlg
  n38{"젖은 종지기<br/>dead_wet_walker"}:::dlg
  n39{"종지기 그렌<br/>sq_gren"}:::dlg
  n40(["qb_done"]):::flag
  n41(["조용한 종<br/>시작"]):::quest
  n42["종골 물체·장치  supper_bell_d <br/>장치 작동(순서 2.0/4.0번째)"]:::dlg
  n43(["qb_right"]):::flag
  n44["종골 물체·장치  supper_bell_c <br/>장치 작동(순서 4.0/4.0번째)"]:::dlg
  n45["종골 물체·장치  supper_bell_b <br/>장치 작동(순서 1.0/4.0번째)"]:::dlg
  n46["종골 물체·장치  supper_bell_a <br/>장치 작동(순서 3.0/4.0번째)"]:::dlg
  n47(["qb_asked"]):::flag
  n48["종골의 종지기 그렌( gren )<br/> gren  죽음"]:::fight
  n49(["dead_gren"]):::flag
  n50["종골 버티기 전투  belfry <br/>4라운드 버팀 또는 전멸"]:::dlg
  n51(["db_tower_held"]):::flag
  n52["종골의 촌장 오다 벨름( oda )<br/> oda  죽음"]:::fight
  n53(["dead_oda_belm"]):::flag
  n54["종골의 뱃사공 핌( pim )<br/> pim  죽음"]:::fight
  n55(["dead_pim"]):::flag
  n56["종골의 뱃사공 핌( pim_pit )<br/> pim_pit  죽음"]:::fight
  n57["종골의 뱃사공 핌( pim_after )<br/> pim_after  죽음"]:::fight
  n58["종골 물체·장치  tune_cracked <br/>장치 작동(순서 3.0/4.0번째)"]:::dlg
  n59(["db_vault_open"]):::flag
  n60["종골 물체·장치  tune_small <br/>장치 작동(순서 1.0/4.0번째)"]:::dlg
  n61["종골 물체·장치  tune_mute <br/>장치 작동(순서 4.0/4.0번째)"]:::dlg
  n62["종골 물체·장치  tune_great <br/>장치 작동(순서 2.0/4.0번째)"]:::dlg
  n63(["db_salvage_known"]):::flag
  n64["종골 물체·장치  pit_valve <br/>장치 작동"]:::dlg
  n65(["db_pit_dry"]):::flag
  n66(["qb_hint"]):::flag
  n67(["db_pim_rope"]):::flag
  n68["종골 살펴보기 닳은 밧줄 고리  quarry_marks <br/>살펴보기 성공"]:::dlg
  n69{"베 짜는 레나<br/>db_renna"}:::dlg
  n70(["db_renna_witness"]):::flag
  n71(["db_oda_suspect"]):::flag
  n72["종골 살펴보기 마을 공고문  village_notice <br/>살펴보기 성공"]:::dlg
  n73(["db_notice"]):::flag
  n74(["db_salvage_fight"]):::flag
  n75(["db_lasko_dead"]):::flag
  n0 -->|"(눈을 감겨 준다)"| n1
  n2 --> n1
  n1 --> n3
  n4 -->|"손잡이 줘. 같이 열자."| n5
  n4 -->|"당신 아버지 일이야. (글을 보여 준…"| n5
  n5 --> n6
  n4 -->|"(악수한다) 판정 설득(매력) DC 13"| n7
  n4 -->|"손잡이 줘. 같이 열자."| n7
  n7 --> n6
  n8 -->|"(떠나는 뒷모습을 본다)"| n9
  n9 --> n10
  n11 -->|"(이름을 듣는다)"| n12
  n12 --> n3
  n12 --> n13
  n11 -->|"(종추를 집어 든다)"| n14
  n14 --> n3
  n0 -->|"(눈을 감겨 준다)"| n15
  n15 --> n3
  n8 -->|"하겐한테도 전할게요. 판정 설득(매력) DC 13"| n16
  n16 -.->|"조건"| n0
  n16 --> n10
  n17 --> n18
  n18 -.->|"조건"| n0
  n18 -.->|"조건"| n4
  n18 -.->|"조건"| n8
  n18 --> n10
  n11 -->|"(돈을 받는다)"| n19
  n19 -.->|"조건"| n4
  n19 --> n3
  n4 -->|"(악수한다) 판정 설득(매력) DC 13"| n20
  n4 -->|"손잡이 줘. 같이 열자."| n20
  n4 -->|"(손잡이를 받는다) 판정 금화 60 지불"| n20
  n4 -->|"(손잡이를 챙긴다) 판정 위협(매력) DC 14"| n20
  n21 --> n20
  n22 --> n20
  n20 --> n6
  n4 -->|"건진 건 셋으로 나누자. 마을, 너희… 판정 설득(매력) DC 13 실패"| n23
  n4 -->|"(물러난다)"| n23
  n23 --> n6
  n24 --> n25
  n25 -.->|"조건"| n4
  n25 -.->|"조건"| n8
  n25 --> n10
  n8 -->|"다녀올게요."| n26
  n26 --> n3
  n8 -->|"하겐한테도 전할게요. 판정 설득(매력) DC 13"| n27
  n8 -->|"(떠나는 뒷모습을 본다)"| n27
  n8 -->|"(받는다)"| n27
  n27 --> n10
  n8 -->|"(받는다)"| n28
  n28 --> n10
  n29 --> n30
  n31 --> n30
  n30 --> n3
  n30 --> n6
  n32 --> n33
  n34 -->|"(물 밑을 살펴보기로 한다)"| n35
  n36 -->|"(물 쪽을 한 번 돌아본다)"| n35
  n8 -->|"손잡이부터 찾아올게요."| n35
  n37 -->|"아직도 하고 있다고… 그럴 수도 있겠…"| n35
  n38 -->|"왜 물에서 걸어 나왔어요?"| n35
  n35 --> n3
  n39 -->|"다들 듣고 있어요."| n40
  n40 --> n41
  n42 --> n43
  n44 --> n43
  n45 --> n43
  n46 --> n43
  n43 -.->|"조건"| n39
  n43 --> n41
  n39 -->|"(종 앞의 물그릇을 가리킨다) 물결로… 판정 자연(지능) DC 11"| n47
  n39 -->|"해 볼게요."| n47
  n47 --> n41
  n48 --> n49
  n49 --> n41
  n50 --> n51
  n51 --> n3
  n52 --> n53
  n53 --> n10
  n54 --> n55
  n56 --> n55
  n57 --> n55
  n55 --> n3
  n58 --> n59
  n60 --> n59
  n61 --> n59
  n62 --> n59
  n59 --> n3
  n8 -->|"손잡이부터 찾아올게요."| n63
  n8 -->|"그럼 라스코 둔의 아버지네요."| n63
  n37 -->|"고마워. 그물 밑이라 이거지."| n63
  n63 --> n6
  n64 --> n65
  n65 --> n3
  n39 -->|"(종 앞의 물그릇을 가리킨다) 물결로… 판정 자연(지능) DC 11"| n66
  n66 --> n41
  n37 -->|"부두에서 공방으로 가는 밧줄도 네 솜…"| n67
  n37 -->|"너 거길 혼자 올라갔어? 다음엔 어른…"| n67
  n68 --> n67
  n67 --> n3
  n69 -->|"들려줘서 고마워요."| n70
  n69 -->|"아무한테나 옮기진 않을게요."| n70
  n70 --> n10
  n8 -->|"그 손, 뭘 돌리던 손이에요? 판정 통찰(지혜) DC 13"| n71
  n38 -->|"수문은 누가 닫았어요?"| n71
  n71 --> n10
  n72 --> n73
  n73 --> n6
  n4 -->|"(칼을 뽑는다)"| n74
  n74 --> n6
  n21 --> n75
  n75 --> n6
```

## 이 그림의 대화

[db_hagen](../04_Dialogue_Database/db_hagen.md), [db_lasko](../04_Dialogue_Database/db_lasko.md), [db_oda](../04_Dialogue_Database/db_oda.md), [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md), [db_arrive](../04_Dialogue_Database/db_arrive.md), [db_folk](../04_Dialogue_Database/db_folk.md), [db_pim](../04_Dialogue_Database/db_pim.md), [dead_wet_walker](../04_Dialogue_Database/dead_wet_walker.md), [sq_gren](../04_Dialogue_Database/sq_gren.md), [db_renna](../04_Dialogue_Database/db_renna.md)

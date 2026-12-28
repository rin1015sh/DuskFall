# 흐름도: 호박 평원

[호박 평원](../02_World_and_Maps/amber_fields.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 95개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"미오의 어머니<br/>af_mio"}:::dlg
  n1(["mio_keeps_bell"]):::flag
  n2(["에필로그<br/>bruna/bruna_mio"]):::epi
  n3{"페란<br/>orso_toll"}:::dlg
  n4(["orso_confessed"]):::flag
  n5(["입장료<br/>시작"]):::quest
  n6(["에필로그<br/>orso/orso_5"]):::epi
  n7(["orso_lied"]):::flag
  n8(["orso_paid_off"]):::flag
  n9{"재망토 단장 마로크<br/>marok_camp"}:::dlg
  n10(["sayra_exiled"]):::flag
  n11(["놓은 손<br/>시작"]):::quest
  n12(["에필로그<br/>sayra/sayra_6"]):::epi
  n13(["sayra_marok_accepts"]):::flag
  n14(["에필로그<br/>sayra/sayra_4"]):::epi
  n15{"로웨나 마르로우<br/>tis_rowena"}:::dlg
  n16(["tis_mother_let_go"]):::flag
  n17(["마지막 인사<br/>시작"]):::quest
  n18(["에필로그<br/>tis/tis_3"]):::epi
  n19(["tis_mother_tricked"]):::flag
  n20(["tis_mother_exposed"]):::flag
  n21(["ashcloak_allied"]):::flag
  n22(["재 망토<br/>시작"]):::quest
  n23(["에필로그<br/>regions/ashcloaks"]):::epi
  n24["호박 평원의 재망토 단장 마로크( marok )<br/> marok  죽음"]:::fight
  n25(["dead_marok"]):::flag
  n26{"자동 장면<br/>calledan_threshold"}:::dlg
  n27(["act3_started"]):::flag
  n28(["반해 낙인<br/>시작"]):::quest
  n29(["일곱 닻<br/>시작"]):::quest
  n30(["일곱 번의 종<br/>시작"]):::quest
  n31(["새벽 조각<br/>시작"]):::quest
  n32(["해시계탑<br/>시작"]):::quest
  n33{"점등인 카일렌 모르<br/>lamplighter_bells"}:::dlg
  n34(["knows_wick"]):::flag
  n35{"수금 수사 페넬<br/>debt_collector"}:::dlg
  n36(["debt_shifted_to_odric"]):::flag
  n37(["미뤄진 헌납<br/>시작"]):::quest
  n38(["debt_forged"]):::flag
  n39(["orso_given_to_house"]):::flag
  n40(["에필로그<br/>orso/orso_1"]):::epi
  n41(["에필로그<br/>orso/orso_2"]):::epi
  n42(["knows_seven_anchors"]):::flag
  n43(["has_dawn_shard"]):::flag
  n44["호박 평원 살펴보기 유리 흙  fallen_sunshard <br/>살펴보기 성공"]:::dlg
  n45{"간장독 할머니<br/>sq_denna"}:::dlg
  n46(["wl_done"]):::flag
  n47(["우는 우물<br/>시작"]):::quest
  n48(["marok_asked_cut"]):::flag
  n49(["cr_done"]):::flag
  n50(["할머니의 간장독<br/>시작"]):::quest
  n51(["cr_asked"]):::flag
  n52["호박 평원의 간장독 할머니( denna_mill )<br/> denna_mill  죽음"]:::fight
  n53(["dead_denna"]):::flag
  n54["호박 평원의 보르스 데일( bors )<br/> bors  죽음"]:::fight
  n55(["dead_bors"]):::flag
  n56(["일곱째 관문<br/>시작"]):::quest
  n57(["marok_forgave"]):::flag
  n58(["knows_seven_bells"]):::flag
  n59["호박 평원 구역 debt_ambush<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n60(["zone_cleared:debt_ambush"]):::flag
  n61(["cr_seek"]):::flag
  n62["호박 평원 살펴보기 작은 발자국  small_prints <br/>살펴보기 성공"]:::dlg
  n63(["gw_prints"]):::flag
  n64(["회색귀의 옛 굴<br/>시작"]):::quest
  n65["호박 평원 살펴보기 북쪽의 불빛  far_fall <br/>살펴보기 성공"]:::dlg
  n66(["sw_fall_seen"]):::flag
  n67(["스무 해째 추락<br/>시작"]):::quest
  n68(["mio_mother_keeps_bell"]):::flag
  n69(["에필로그<br/>byroads/mio_bell"]):::epi
  n70(["ashcloak_truce<br/>언덕길에서"]):::flag
  n71(["ashcloak_fled<br/>언덕길에서"]):::flag
  n72(["ashcloak_slain<br/>언덕길에서"]):::flag
  n73(["seventh_anchor_cut<br/>일곱째 관문에서"]):::flag
  n74(["knows_marok_order<br/>바르탄 영지에서"]):::flag
  n75(["read_book_of_names<br/>왕도 칼레단에서"]):::flag
  n76(["act1_odric_blackmailed<br/>바르탄 영지에서"]):::flag
  n77(["wl_out<br/>바르탄 영지에서"]):::flag
  n0 -->|"미오가 하면 되겠네요. 끝까지 손을 …"| n1
  n1 --> n2
  n3 -->|"사실대로 말해, 오르소."| n4
  n4 --> n5
  n4 --> n6
  n3 -->|"세상에 가수가 한둘이에요? 다른 사람… 판정 기만(매력) DC 15"| n7
  n7 --> n5
  n3 -->|"보상할게요. 금화 100닢이에요. 판정 금화 100 지불"| n8
  n8 --> n5
  n9 -->|"숨기려면 숨길 수 있었어요. 제 발로… 판정 설득(매력) DC 12 실패"| n10
  n10 --> n11
  n10 --> n12
  n9 -->|"숨기려면 숨길 수 있었어요. 제 발로… 판정 설득(매력) DC 12"| n13
  n13 --> n11
  n13 --> n14
  n15 -->|"티스, 네 엄마야. 네가 정해."| n16
  n16 --> n17
  n16 --> n18
  n15 -->|"티스, 거짓말로라도 데리고 나가자. … 판정 기만(매력) DC 17"| n19
  n19 --> n17
  n15 -->|"그럼 재망토에 이 마을을 알릴게요. …"| n20
  n20 --> n17
  n9 -->|"사이라가 그랬어요. 경계 안에서 당신…"| n21
  n9 -->|"언덕길에선 서로 물러섰잖아요. 이번엔… 판정 설득(매력) DC 17"| n21
  n21 --> n22
  n21 --> n23
  n24 --> n25
  n25 --> n22
  n26 -->|"넘는다. 저녁 들판에는 다시 못 온다…"| n27
  n27 --> n28
  n27 --> n29
  n27 --> n30
  n27 --> n31
  n27 --> n32
  n33 -->|"내 손의 이 점, 뭔지 알아요?"| n34
  n33 -->|"할 말 다 했으면 비켜 줘요. 칼레단…"| n34
  n34 -.->|"조건"| n26
  n34 --> n28
  n34 --> n30
  n35 -->|"빚은 영주가 졌잖아요. 서명한 사람한… 판정 설득(매력) DC 16"| n36
  n36 --> n37
  n35 -->|"여기 영수증이에요. 영주가 벌써 치렀… 판정 기만(매력) DC 15"| n38
  n38 --> n37
  n35 -->|" 오르소  이 사람으로 하죠. 오르소…"| n39
  n39 --> n37
  n39 --> n5
  n39 --> n40
  n39 --> n41
  n9 -->|"닻이 뭐예요?"| n42
  n9 -->|"일곱째 관문에도 닻이 있어요?"| n42
  n42 --> n28
  n42 --> n29
  n9 -->|"사이라가 그랬어요. 경계 안에서 당신…"| n43
  n44 --> n43
  n43 --> n31
  n45 -->|"이 아이를 좀 맡아 주시겠어요?"| n46
  n46 --> n47
  n9 -->|"일곱째 관문에도 닻이 있어요?"| n48
  n48 --> n22
  n48 --> n29
  n45 -->|"(독을 자리에 내려놓는다)"| n49
  n45 -->|"이 독이면 될까요?"| n49
  n45 -->|"(깨진 독을 이어 붙여 내놓는다) 한…"| n49
  n45 -->|"여기요. 그 독이에요. (다른 독을 … 판정 기만(매력) DC 13"| n49
  n45 -->|"(독을 두고 도망치듯 나온다) 판정 기만(매력) DC 13 실패"| n49
  n49 --> n50
  n45 -->|"제가 가져올게요."| n51
  n51 --> n50
  n52 --> n53
  n53 --> n50
  n54 --> n55
  n55 --> n56
  n9 -->|"사이라가 먼저 겨눴어요. 그래도, 미… 판정 설득(매력) DC 20"| n57
  n57 --> n22
  n33 --> n58
  n58 --> n28
  n58 --> n30
  n59 --> n60
  n60 --> n37
  n45 -->|"(캠프에서 빈 독을 찾아본다)"| n61
  n61 --> n50
  n62 --> n63
  n63 --> n64
  n65 --> n66
  n66 --> n67
  n0 -->|"아이한테는 너무 무거운 일이에요. 어…"| n68
  n68 --> n69
  n70 -.->|"조건"| n9
  n71 -.->|"조건"| n9
  n72 -.->|"조건"| n9
  n73 -.->|"조건"| n9
  n74 -.->|"조건"| n9
  n75 -.->|"조건"| n33
  n76 -.->|"조건"| n35
  n77 -.->|"조건"| n45
```

## 이 그림의 대화

[af_mio](../04_Dialogue_Database/af_mio.md), [orso_toll](../04_Dialogue_Database/orso_toll.md), [marok_camp](../04_Dialogue_Database/marok_camp.md), [tis_rowena](../04_Dialogue_Database/tis_rowena.md), [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md), [lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md), [debt_collector](../04_Dialogue_Database/debt_collector.md), [sq_denna](../04_Dialogue_Database/sq_denna.md)

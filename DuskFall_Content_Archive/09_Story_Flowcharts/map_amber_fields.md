# 흐름도: 호박 평원

[호박 평원](../02_World_and_Maps/amber_fields.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 78개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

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
  n3{"재망토 단장 마로크<br/>marok_camp"}:::dlg
  n4(["ashcloak_allied"]):::flag
  n5(["재 망토<br/>시작"]):::quest
  n6(["에필로그<br/>regions/ashcloaks"]):::epi
  n7["호박 평원의 재망토 단장 마로크( marok )<br/> marok  죽음"]:::fight
  n8(["dead_marok"]):::flag
  n9{"로웨나 마르로우<br/>tis_rowena"}:::dlg
  n10(["tis_mother_exposed"]):::flag
  n11(["마지막 인사<br/>시작"]):::quest
  n12{"자동 장면<br/>calledan_threshold"}:::dlg
  n13(["act3_started"]):::flag
  n14(["반해 낙인<br/>시작"]):::quest
  n15(["일곱 닻<br/>시작"]):::quest
  n16(["일곱 번의 종<br/>시작"]):::quest
  n17(["새벽 조각<br/>시작"]):::quest
  n18(["해시계탑<br/>시작"]):::quest
  n19{"점등인 카일렌 모르<br/>lamplighter_bells"}:::dlg
  n20(["knows_wick"]):::flag
  n21{"페란<br/>orso_toll"}:::dlg
  n22(["orso_confessed"]):::flag
  n23(["입장료<br/>시작"]):::quest
  n24(["에필로그<br/>orso/orso_5"]):::epi
  n25(["orso_lied"]):::flag
  n26(["orso_paid_off"]):::flag
  n27(["sayra_exiled"]):::flag
  n28(["놓은 손<br/>시작"]):::quest
  n29(["에필로그<br/>sayra/sayra_6"]):::epi
  n30(["sayra_marok_accepts"]):::flag
  n31(["에필로그<br/>sayra/sayra_4"]):::epi
  n32(["tis_mother_tricked"]):::flag
  n33{"수금 수사 페넬<br/>debt_collector"}:::dlg
  n34(["debt_shifted_to_odric"]):::flag
  n35(["미뤄진 헌납<br/>시작"]):::quest
  n36(["debt_forged"]):::flag
  n37(["orso_given_to_house"]):::flag
  n38(["에필로그<br/>orso/orso_1"]):::epi
  n39(["에필로그<br/>orso/orso_2"]):::epi
  n40(["knows_seven_anchors"]):::flag
  n41(["has_dawn_shard"]):::flag
  n42["호박 평원 살펴보기 유리 흙  fallen_sunshard <br/>살펴보기 성공"]:::dlg
  n43(["marok_asked_cut"]):::flag
  n44(["tis_mother_let_go"]):::flag
  n45(["에필로그<br/>tis/tis_3"]):::epi
  n46["호박 평원의 보르스 데일( bors )<br/> bors  죽음"]:::fight
  n47(["dead_bors"]):::flag
  n48(["일곱째 관문<br/>시작"]):::quest
  n49(["marok_forgave"]):::flag
  n50(["knows_seven_bells"]):::flag
  n51["호박 평원 구역 debt_ambush<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n52(["zone_cleared:debt_ambush"]):::flag
  n53["호박 평원 살펴보기 작은 발자국  small_prints <br/>살펴보기 성공"]:::dlg
  n54(["gw_prints"]):::flag
  n55(["회색귀의 옛 굴<br/>시작"]):::quest
  n56["호박 평원 살펴보기 북쪽의 불빛  far_fall <br/>살펴보기 성공"]:::dlg
  n57(["sw_fall_seen"]):::flag
  n58(["스무 해째 추락<br/>시작"]):::quest
  n59(["ashcloak_truce<br/>언덕길에서"]):::flag
  n60(["ashcloak_fled<br/>언덕길에서"]):::flag
  n61(["ashcloak_slain<br/>언덕길에서"]):::flag
  n62(["seventh_anchor_cut<br/>일곱째 관문에서"]):::flag
  n63(["knows_marok_order<br/>바르탄 영지에서"]):::flag
  n64(["read_book_of_names<br/>왕도 칼레단에서"]):::flag
  n65(["act1_odric_blackmailed<br/>바르탄 영지에서"]):::flag
  n0 -->|"미오가 하면 되겠네요. 끝까지 손을 …"| n1
  n1 --> n2
  n3 -->|"사이라가 그랬어요. 경계 안에서 당신…"| n4
  n3 -->|"언덕길에선 서로 물러섰잖아요. 이번엔… 판정 설득(매력) DC 17"| n4
  n4 --> n5
  n4 --> n6
  n7 --> n8
  n8 --> n5
  n9 -->|"그럼 재망토에 이 마을을 알릴게요. …"| n10
  n10 --> n11
  n12 -->|"넘는다. 저녁 들판에는 다시 못 온다…"| n13
  n13 --> n14
  n13 --> n15
  n13 --> n16
  n13 --> n17
  n13 --> n18
  n19 -->|"내 손의 이 점, 뭔지 알아요?"| n20
  n19 -->|"할 말 다 했으면 비켜 줘요. 칼레단…"| n20
  n20 -.->|"조건"| n12
  n20 --> n14
  n20 --> n16
  n21 -->|"사실대로 말해, 오르소."| n22
  n22 --> n23
  n22 --> n24
  n21 -->|"세상에 가수가 한둘이에요? 다른 사람… 판정 기만(매력) DC 15"| n25
  n25 --> n23
  n21 -->|"보상할게요. 금화 100닢이에요. 판정 금화 100 지불"| n26
  n26 --> n23
  n3 -->|"숨기려면 숨길 수 있었어요. 제 발로… 판정 설득(매력) DC 12 실패"| n27
  n27 --> n28
  n27 --> n29
  n3 -->|"숨기려면 숨길 수 있었어요. 제 발로… 판정 설득(매력) DC 12"| n30
  n30 --> n28
  n30 --> n31
  n9 -->|"티스, 거짓말로라도 데리고 나가자. … 판정 기만(매력) DC 17"| n32
  n32 --> n11
  n33 -->|"빚은 영주가 졌잖아요. 서명한 사람한… 판정 설득(매력) DC 16"| n34
  n34 --> n35
  n33 -->|"여기 영수증이에요. 영주가 벌써 치렀… 판정 기만(매력) DC 15"| n36
  n36 --> n35
  n33 -->|" 오르소  이 사람으로 하죠. 오르소…"| n37
  n37 --> n35
  n37 --> n23
  n37 --> n38
  n37 --> n39
  n3 -->|"닻이 뭐예요?"| n40
  n3 -->|"일곱째 관문에도 닻이 있어요?"| n40
  n40 --> n14
  n40 --> n15
  n3 -->|"사이라가 그랬어요. 경계 안에서 당신…"| n41
  n42 --> n41
  n41 --> n17
  n3 -->|"일곱째 관문에도 닻이 있어요?"| n43
  n43 --> n5
  n43 --> n15
  n9 -->|"티스, 네 엄마야. 네가 정해."| n44
  n44 --> n11
  n44 --> n45
  n46 --> n47
  n47 --> n48
  n3 -->|"사이라가 먼저 겨눴어요. 그래도, 미… 판정 설득(매력) DC 20"| n49
  n49 --> n5
  n19 --> n50
  n50 --> n14
  n50 --> n16
  n51 --> n52
  n52 --> n35
  n53 --> n54
  n54 --> n55
  n56 --> n57
  n57 --> n58
  n59 -.->|"조건"| n3
  n60 -.->|"조건"| n3
  n61 -.->|"조건"| n3
  n62 -.->|"조건"| n3
  n63 -.->|"조건"| n3
  n64 -.->|"조건"| n19
  n65 -.->|"조건"| n33
```

## 이 그림의 대화

[af_mio](../04_Dialogue_Database/af_mio.md), [marok_camp](../04_Dialogue_Database/marok_camp.md), [tis_rowena](../04_Dialogue_Database/tis_rowena.md), [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md), [lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md), [orso_toll](../04_Dialogue_Database/orso_toll.md), [debt_collector](../04_Dialogue_Database/debt_collector.md)

# 흐름도: 티스 마르로우

[티스 마르로우](../03_NPC_Database/tis.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [마지막 인사](../05_Quest_Database/cq_tis.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 33개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"티스 마르로우<br/>recruit_tis"}:::dlg
  n1(["tis_recruited"]):::flag
  n2{"티스 마르로우<br/>recruit_tis_camp"}:::dlg
  n3{"티스 마르로우<br/>camp_tis_act1"}:::dlg
  n4(["tis_told_father"]):::flag
  n5{"과부 이다<br/>tis_ida"}:::dlg
  n6(["tis_widow_told"]):::flag
  n7(["tis_widow_voiced"]):::flag
  n8(["tis_voice_scared"]):::flag
  n9{"로웨나 마르로우<br/>tis_rowena"}:::dlg
  n10(["tis_mother_tricked"]):::flag
  n11(["tis_mother_let_go"]):::flag
  n12(["tis_mother_exposed"]):::flag
  n13{"티스 마르로우<br/>camp_tis_act2"}:::dlg
  n14(["tis_own_voice"]):::flag
  n15(["tis_left"]):::flag
  n16{"티스 마르로우<br/>tis_last_night"}:::dlg
  n17(["tis_curtain_opened"]):::flag
  n18(["tis_last_night_seen"]):::flag
  n19(["tis_family_together"]):::flag
  n20(["tis_last_lie"]):::flag
  n21(["에필로그<br/>tis"]):::epi
  n22(["에필로그<br/>tis/tis_3"]):::epi
  n23(["에필로그<br/>tis/tis_1"]):::epi
  n24(["에필로그<br/>tis/tis_4"]):::epi
  n25(["에필로그<br/>tis/tis_5"]):::epi
  n26(["에필로그<br/>tis/tis_6"]):::epi
  n27(["에필로그<br/>tis/tis_2"]):::epi
  n0 -->|"우리랑 가. 싫으면 지금 여기서 크게… 판정 위협(매력) DC 12"| n1
  n0 -->|"입 다물게. 여기서 언제까지 버틸 거…"| n1
  n0 -->|"사실 나도 저 자루 보고 왔어. 같이… 판정 기만(매력) DC 14"| n1
  n0 -->|"네 장갑 밑에도 있네. 이 표식."| n1
  n2 -->|"무서워서 못 살겠네. 가자."| n1
  n3 -->|"목소리 흉내, 언제부터 했어?"| n4
  n5 -->|"티스, 이분한테는 사실대로 말해."| n6
  n5 -->|"이다 씨. 그 목소리가 누구 건지, …"| n6
  n5 -->|"티스, 해 드려. 한 번만 더."| n7
  n3 -->|"이다 씨 남편 목소리… 그거 뭐였어?"| n8
  n9 -->|"티스, 거짓말로라도 데리고 나가자. … 판정 기만(매력) DC 17"| n10
  n9 -->|"티스, 네 엄마야. 네가 정해."| n11
  n9 -->|"그럼 재망토에 이 마을을 알릴게요. …"| n12
  n13 -->|"엄마 목소리 말고. 네 목소리로 네 … 판정 설득(매력) DC 13"| n14
  n13 -->|"다들 모아 놓고 말할 거야. 네가 그…"| n15
  n16 -->|"엄마 말고 네가 대답해, 티스. 네 … 판정 설득(매력) DC 16"| n17
  n16 -->|"(밖에서 서성이는 로웨나를 들여보낸다…"| n17
  n16 --> n18
  n16 -->|"(밖에서 서성이는 로웨나를 들여보낸다…"| n19
  n16 -->|"(말없이 곁에 선다)"| n20
  n1 --> n21
  n6 -.->|"조건"| n3
  n7 -.->|"조건"| n3
  n10 -.->|"조건"| n13
  n10 -.->|"조건"| n16
  n11 --> n22
  n14 -.->|"조건"| n16
  n15 --> n23
  n17 --> n24
  n17 --> n25
  n17 --> n26
  n19 --> n24
  n20 --> n27
```

## 이 그림의 대화

[recruit_tis](../04_Dialogue_Database/recruit_tis.md), [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md), [camp_tis_act1](../04_Dialogue_Database/camp_tis_act1.md), [tis_ida](../04_Dialogue_Database/tis_ida.md), [tis_rowena](../04_Dialogue_Database/tis_rowena.md), [camp_tis_act2](../04_Dialogue_Database/camp_tis_act2.md), [tis_last_night](../04_Dialogue_Database/tis_last_night.md)

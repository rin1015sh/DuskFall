# 흐름도: 이렌 콜

[이렌 콜](../03_NPC_Database/iren.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [멈춘 숨](../05_Quest_Database/cq_iren.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 38개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"이렌 콜<br/>iren_convoy"}:::dlg
  n1(["iren_recruited"]):::flag
  n2{"이렌 콜<br/>iren_shelter_guard"}:::dlg
  n3(["iren_withdrew"]):::flag
  n4{"이렌 콜<br/>iren_tithe"}:::dlg
  n5(["iren_told_illness"]):::flag
  n6(["iren_let_one_go"]):::flag
  n7(["iren_convoy_complete"]):::flag
  n8{"이렌 콜<br/>camp_iren_act1"}:::dlg
  n9(["iren_mentioned_stars"]):::flag
  n10{"이렌 콜<br/>iren_hospice"}:::dlg
  n11(["iren_faith_kept"]):::flag
  n12(["iren_turned"]):::flag
  n13(["iren_freed_kept"]):::flag
  n14{"베스페론<br/>spare_anchor"}:::dlg
  n15(["iren_made_anchor"]):::flag
  n16{"이렌 콜<br/>iren_last"}:::dlg
  n17(["iren_fought_last"]):::flag
  n18(["iren_chose_end"]):::flag
  n19(["iren_kept_by_king"]):::flag
  n20(["iren_begged_player"]):::flag
  n21(["에필로그<br/>iren"]):::epi
  n22(["에필로그<br/>iren/iren_11"]):::epi
  n23(["에필로그<br/>iren/iren_6_haskin"]):::epi
  n24(["에필로그<br/>iren/iren_9"]):::epi
  n25(["에필로그<br/>iren/iren_10"]):::epi
  n26(["에필로그<br/>iren/iren_1"]):::epi
  n27(["에필로그<br/>iren/iren_2"]):::epi
  n28(["에필로그<br/>iren/iren_8"]):::epi
  n29(["에필로그<br/>iren/iren_6"]):::epi
  n30(["에필로그<br/>iren/iren_7"]):::epi
  n31(["에필로그<br/>iren/iren_3"]):::epi
  n32(["에필로그<br/>iren/iren_4"]):::epi
  n33(["에필로그<br/>iren/iren_5"]):::epi
  n0 -->|"풀어 줘요. 손녀 보고 싶다잖아요."| n1
  n0 -->|"일으켜요. 일흔 명이라고 했으면 일흔…"| n1
  n2 -->|"당신이 데려온 사람들, 지금 닳고 있… 판정 설득(매력) DC 18"| n3
  n4 -->|"이 줄에서 몇 분이나 가고 싶어 했어… 판정 설득(매력) DC 16"| n3
  n4 -->|"다정한 사람이 왜 이런 줄 앞에 서 …"| n5
  n0 -->|"풀어 줘요. 손녀 보고 싶다잖아요."| n6
  n0 -->|"일으켜요. 일흔 명이라고 했으면 일흔…"| n7
  n8 -->|"고향 별은 어떤 곳이에요?"| n9
  n10 -->|"믿음을 지켜요, 이렌."| n11
  n10 -->|"이건 자비가 아니라 저장고예요. 판정 설득(매력) DC 16"| n12
  n10 -->|"깨워요. 당신이 앞장서요."| n13
  n14 -->|" 이렌  이렌. 저 빛 속에 서 줘요…"| n15
  n16 -->|"별을 보고 싶다고 했잖아요. 밤이 와… 판정 설득(매력) DC 18 실패"| n17
  n16 -->|"별을 보고 싶다고 했잖아요. 밤이 와… 판정 설득(매력) DC 18"| n18
  n16 -->|"우리도 왕의 편이에요. 왕의 곁에 서…"| n19
  n16 -->|"해는 내가 잡아요. 말해 봐요. 살고…"| n20
  n1 -.->|"조건"| n10
  n1 --> n21
  n1 --> n22
  n3 -.->|"조건"| n10
  n6 -.->|"조건"| n8
  n6 -.->|"조건"| n10
  n6 -.->|"조건"| n16
  n6 --> n23
  n12 -.->|"조건"| n16
  n12 --> n21
  n12 --> n24
  n13 --> n21
  n13 --> n25
  n15 --> n26
  n15 --> n27
  n17 --> n28
  n18 --> n23
  n18 --> n29
  n18 --> n30
  n19 --> n31
  n20 --> n32
  n20 --> n33
```

## 이 그림의 대화

[iren_convoy](../04_Dialogue_Database/iren_convoy.md), [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md), [iren_tithe](../04_Dialogue_Database/iren_tithe.md), [camp_iren_act1](../04_Dialogue_Database/camp_iren_act1.md), [iren_hospice](../04_Dialogue_Database/iren_hospice.md), [spare_anchor](../04_Dialogue_Database/spare_anchor.md), [iren_last](../04_Dialogue_Database/iren_last.md)

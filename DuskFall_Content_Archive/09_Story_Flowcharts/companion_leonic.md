# 흐름도: 레오닉 바르탄

[레오닉 바르탄](../03_NPC_Database/leonic.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [등불 값](../05_Quest_Database/cq_leonic.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 31개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"레오닉 바르탄<br/>recruit_leonic"}:::dlg
  n1(["leonic_recruited"]):::flag
  n2(["leonic_pact_glimpsed"]):::flag
  n3{"오드릭 바르탄<br/>tithe_night"}:::dlg
  n4(["leonic_defied_father"]):::flag
  n5(["leonic_stood_by_father"]):::flag
  n6{"레오닉 바르탄<br/>camp_leonic_act1"}:::dlg
  n7(["leonic_doubts_father"]):::flag
  n8(["leonic_dark"]):::flag
  n9(["leonic_pact_mentioned"]):::flag
  n10{"점등인 카일렌 모르<br/>lamplighter_bill"}:::dlg
  n11(["leonic_pact_broken"]):::flag
  n12(["leonic_pact_renegotiated"]):::flag
  n13(["leonic_paid_with_ally"]):::flag
  n14{"점등인 카일렌 모르<br/>gnomon_gate"}:::dlg
  n15(["leonic_opened_land"]):::flag
  n16(["leonic_kept_tithe"]):::flag
  n17(["leonic_lamp_out"]):::flag
  n18(["에필로그<br/>leonic"]):::epi
  n19(["에필로그<br/>leonic/leonic_3"]):::epi
  n20(["에필로그<br/>leonic/leonic_4"]):::epi
  n21(["에필로그<br/>leonic/leonic_5"]):::epi
  n22(["에필로그<br/>leonic/leonic_6"]):::epi
  n23(["에필로그<br/>leonic/leonic_1"]):::epi
  n24(["에필로그<br/>leonic/leonic_2"]):::epi
  n0 -->|"직접 확인해 봐요. 아무한테도 말 안…"| n1
  n0 -->|"아버지한테 직접 물어봐요. 우리가 옆…"| n1
  n0 -->|"그럼 우리랑 가요."| n1
  n0 -->|"내가 또 그런 짓을 하려고 하면, 말…"| n1
  n0 -->|"그림자가 늦게 움직이네요. 당신 것만…"| n2
  n3 -->|"레오닉, 당신이 막아요. 당신 땅이기… 판정 설득(매력) DC 12"| n4
  n3 -->|"레오닉, 아버지 말씀대로 해요. 이천…"| n5
  n6 -->|"도리 말고요. 당신은 뭘 원했어요? 판정 설득(매력) DC 13"| n7
  n6 -->|"잘한 거예요. 셈할 줄 아는 게 죄는…"| n8
  n6 -->|"장부에 이런 줄이 있었어요. '레오닉…"| n9
  n10 -->|"계약을 깨요, 레오닉. 뒷일은 같이 …"| n11
  n10 -->|"눈이라고만 했지, 누구 눈인지는 안 … 판정 기만(매력) DC 17"| n12
  n10 -->|"값을 치러요, 레오닉. 누구 눈을 줄…"| n13
  n14 -->|"(오드릭에게) 영지는 레오닉한테 맡기… 판정 설득(매력) DC 16"| n15
  n14 -->|"레오닉, 아버지가 하던 대로 해요. …"| n16
  n14 -->|"레오닉, 저 등이 당신을 묶은 불이죠…"| n17
  n1 --> n18
  n2 -.->|"조건"| n3
  n4 -.->|"조건"| n6
  n4 -.->|"조건"| n0
  n5 -.->|"조건"| n6
  n5 -.->|"조건"| n0
  n8 -.->|"조건"| n14
  n8 -.->|"조건"| n10
  n11 -.->|"조건"| n14
  n15 --> n19
  n15 --> n20
  n16 --> n21
  n16 --> n22
  n17 --> n23
  n17 --> n24
```

## 이 그림의 대화

[recruit_leonic](../04_Dialogue_Database/recruit_leonic.md), [tithe_night](../04_Dialogue_Database/tithe_night.md), [camp_leonic_act1](../04_Dialogue_Database/camp_leonic_act1.md), [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md), [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)

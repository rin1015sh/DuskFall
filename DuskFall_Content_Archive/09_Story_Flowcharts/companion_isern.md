# 흐름도: 이세른 몰라스

[이세른 몰라스](../03_NPC_Database/isern.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [부치지 못한 편지](../05_Quest_Database/cq_isern.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 34개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"이세른 몰라스<br/>recruit_isern"}:::dlg
  n1(["isern_recruited"]):::flag
  n2{"이세른 몰라스<br/>camp_isern_act1"}:::dlg
  n3(["isern_told_maren"]):::flag
  n4(["isern_pressed"]):::flag
  n5(["isern_spared_doubt"]):::flag
  n6{"이세른 몰라스<br/>isern_letter"}:::dlg
  n7(["isern_memory_restored"]):::flag
  n8(["isern_letter_burned"]):::flag
  n9(["isern_chose_himself"]):::flag
  n10{"이세른 몰라스<br/>camp_isern_act2"}:::dlg
  n11(["isern_left"]):::flag
  n12{"마렌<br/>isern_maren"}:::dlg
  n13(["maren_met"]):::flag
  n14(["isern_holds_angle"]):::flag
  n15(["maren_freed"]):::flag
  n16(["isern_reversed_calc"]):::flag
  n17(["isern_took_heir"]):::flag
  n18{"베스페론<br/>spare_anchor"}:::dlg
  n19(["isern_made_anchor"]):::flag
  n20(["isern_fled_with_maren"]):::flag
  n21(["에필로그<br/>isern"]):::epi
  n22(["에필로그<br/>isern/isern_3"]):::epi
  n23(["에필로그<br/>isern/isern_4"]):::epi
  n24(["에필로그<br/>isern/isern_5"]):::epi
  n25(["에필로그<br/>isern/isern_6"]):::epi
  n26(["에필로그<br/>isern/isern_7"]):::epi
  n27(["에필로그<br/>isern/isern_1"]):::epi
  n28(["에필로그<br/>isern/isern_2"]):::epi
  n29(["에필로그<br/>isern/isern_8"]):::epi
  n0 -->|"그 셋째 줄, 경고문이 아니라 순찰 … 판정 역사(지능) DC 14"| n1
  n0 -->|"비문 끝의 문양, 제 손에 있는 거랑…"| n1
  n0 -->|"동굴 벽에 더 오래된 글이 있다던데요… 판정 설득(매력) DC 12"| n1
  n2 -->|"누구한테 쓰는 편지예요?"| n3
  n2 -->|"베스페론 이름이 나왔을 때 펜을 떨어…"| n4
  n2 -->|"그럼 다른 I. M.이겠네요. 넘어가…"| n5
  n6 -->|"당신이 당신한테 쓴 편지예요. 당신이… 판정 통찰(지혜) DC 15"| n7
  n6 -->|"봉인을 깨요. 알아야 고칠 수 있어요…"| n7
  n6 -->|"태워요. 지금의 당신으로 충분해요."| n8
  n6 -->|"당신이 당신한테 쓴 편지예요. 당신이… 판정 통찰(지혜) DC 15"| n9
  n10 -->|"당신도 공범이에요. 아침이 되면 모두…"| n11
  n12 --> n13
  n12 -->|"계산을 뒤집어요, 이세른."| n14
  n12 -->|"계산을 뒤집어요, 이세른."| n15
  n12 -->|"계산은 두고, 마렌을 데리고 가요."| n15
  n12 -->|"계산을 뒤집어요, 이세른."| n16
  n12 -->|"왕의 제안을 받아들여요."| n17
  n18 -->|" 이세른  이세른. 저 자리를 맡아 …"| n19
  n12 -->|"계산은 두고, 마렌을 데리고 가요."| n20
  n1 --> n21
  n4 -.->|"조건"| n6
  n7 -.->|"조건"| n10
  n7 -.->|"조건"| n12
  n8 -.->|"조건"| n10
  n8 -.->|"조건"| n12
  n11 -.->|"조건"| n12
  n14 --> n22
  n14 --> n23
  n14 --> n24
  n17 --> n25
  n17 --> n26
  n19 --> n27
  n19 --> n28
  n20 --> n29
```

## 이 그림의 대화

[recruit_isern](../04_Dialogue_Database/recruit_isern.md), [camp_isern_act1](../04_Dialogue_Database/camp_isern_act1.md), [isern_letter](../04_Dialogue_Database/isern_letter.md), [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md), [isern_maren](../04_Dialogue_Database/isern_maren.md), [spare_anchor](../04_Dialogue_Database/spare_anchor.md)

# 흐름도: 오르소 케인

[오르소 케인](../03_NPC_Database/orso.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [입장료](../05_Quest_Database/cq_orso.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 23개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"오르소 케인<br/>recruit_orso_camp"}:::dlg
  n1(["orso_recruited"]):::flag
  n2{"오르소 케인<br/>recruit_orso"}:::dlg
  n3(["knows_relic_trade"]):::flag
  n4{"오르소 케인<br/>orso_relics"}:::dlg
  n5(["orso_took_loot"]):::flag
  n6(["orso_returned_relics"]):::flag
  n7(["orso_left_relics"]):::flag
  n8{"오르소 케인<br/>camp_orso_act1"}:::dlg
  n9(["orso_told_mother"]):::flag
  n10{"수금 수사 페넬<br/>debt_collector"}:::dlg
  n11(["orso_given_to_house"]):::flag
  n12{"페란<br/>orso_toll"}:::dlg
  n13(["orso_confessed"]):::flag
  n14(["orso_lied"]):::flag
  n15(["orso_paid_off"]):::flag
  n16{"오르소 케인<br/>orso_mother"}:::dlg
  n17(["orso_took_ring"]):::flag
  n18(["orso_sang_for_mother"]):::flag
  n19{"자동 장면<br/>gnomon_threshold"}:::dlg
  n20(["act3_walked_away"]):::flag
  n21(["에필로그<br/>orso"]):::epi
  n22(["에필로그<br/>orso/orso_1"]):::epi
  n23(["에필로그<br/>orso/orso_2"]):::epi
  n24(["에필로그<br/>orso/orso_5"]):::epi
  n25(["에필로그<br/>orso/orso_4"]):::epi
  n26(["에필로그<br/>orso/orso_3"]):::epi
  n27(["에필로그<br/>world/walked_freed"]):::epi
  n28(["에필로그<br/>world/walked"]):::epi
  n29(["에필로그<br/>last/walked"]):::epi
  n0 -->|"그럼 같이 가는 거지?"| n1
  n2 -->|"뭘 했길래 갇혔어?"| n3
  n4 -->|"다 가져가자. 주인들은 안 돌아와."| n5
  n4 -->|"피난민 캠프에 돌려주자. 가족이 있을…"| n6
  n4 -->|"손대지 말자. 이름표가 붙어 있잖아."| n7
  n8 -->|"어디 출신이야?"| n9
  n10 -->|" 오르소  이 사람으로 하죠. 오르소…"| n11
  n12 -->|"사실대로 말해, 오르소."| n13
  n12 -->|"세상에 가수가 한둘이에요? 다른 사람… 판정 기만(매력) DC 15"| n14
  n12 -->|"보상할게요. 금화 100닢이에요. 판정 금화 100 지불"| n15
  n16 -->|"반지, 네가 챙겨."| n17
  n16 -->|"노래를 불러 드려."| n18
  n19 -->|"(돌아선다. 해는 남의 손에 맡기고,…"| n20
  n1 --> n21
  n6 -.->|"조건"| n8
  n11 --> n22
  n11 --> n23
  n13 --> n24
  n17 --> n25
  n18 --> n26
  n20 --> n27
  n20 --> n28
  n20 --> n29
```

## 이 그림의 대화

[recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md), [recruit_orso](../04_Dialogue_Database/recruit_orso.md), [orso_relics](../04_Dialogue_Database/orso_relics.md), [camp_orso_act1](../04_Dialogue_Database/camp_orso_act1.md), [debt_collector](../04_Dialogue_Database/debt_collector.md), [orso_toll](../04_Dialogue_Database/orso_toll.md), [orso_mother](../04_Dialogue_Database/orso_mother.md), [gnomon_threshold](../04_Dialogue_Database/gnomon_threshold.md)

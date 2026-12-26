# 흐름도: 저녁의 집 본원

[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 42개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"원장 세레이 담<br/>abbess_serei"}:::dlg
  n1(["house_kept_freed"]):::flag
  n2(["저녁의 집<br/>시작"]):::quest
  n3(["에필로그<br/>world/walked_freed"]):::epi
  n4(["에필로그<br/>regions/sanctuary"]):::epi
  n5(["house_protected"]):::flag
  n6(["에필로그<br/>regions/house_grows"]):::epi
  n7(["house_seized"]):::flag
  n8["저녁의 집 본원의 원장 세레이 담( serei )<br/> serei  죽음"]:::fight
  n9(["dead_serei"]):::flag
  n10["저녁의 집 본원의 원장 세레이 담( serei_below )<br/> serei_below  죽음"]:::fight
  n11{"이렌 콜<br/>iren_hospice"}:::dlg
  n12(["iren_turned"]):::flag
  n13(["멈춘 숨<br/>시작"]):::quest
  n14(["에필로그<br/>iren"]):::epi
  n15(["에필로그<br/>iren/iren_9"]):::epi
  n16(["iren_freed_kept"]):::flag
  n17(["에필로그<br/>iren/iren_10"]):::epi
  n18(["iren_faith_kept"]):::flag
  n19(["house_truth_seen"]):::flag
  n20(["반해 낙인<br/>시작"]):::quest
  n21{"이렌 콜<br/>iren_shelter_guard"}:::dlg
  n22(["iren_withdrew"]):::flag
  n23(["found_greyears_frozen"]):::flag
  n24["저녁의 집 본원 살펴보기 줄 끝의 작은 형체들  greyear…<br/>살펴보기 성공"]:::dlg
  n25(["회색귀의 옛 굴<br/>시작"]):::quest
  n26(["house_cure_offered<br/>바르탄 영지에서"]):::flag
  n27(["iren_recruited<br/>바르탄 영지에서"]):::flag
  n28(["act1_refugees_given<br/>바르탄 영지에서"]):::flag
  n29(["goblins_sold<br/>잿개울 골짜기에서"]):::flag
  n30(["iren_let_one_go<br/>바르탄 영지에서"]):::flag
  n0 -->|"이 사람들을 놓아주세요. 판정 설득(매력) DC 18"| n1
  n0 -->|"(저녁 등불을 깬다) 전투 뒤"| n1
  n0 -->|" 전투 뒤"| n1
  n1 --> n2
  n1 --> n3
  n1 --> n4
  n0 -->|"그대로 두세요. 대신 왕께 가는 길을…"| n5
  n5 --> n2
  n5 --> n6
  n0 -->|"이제 이 집은 우리 거야. 수사들부터… 판정 위협(매력) DC 18"| n7
  n0 -->|"이제 이 집은 우리 거야. 수사들부터… 판정 위협(매력) DC 18 실패 전투 뒤"| n7
  n7 --> n2
  n8 --> n9
  n10 --> n9
  n9 --> n2
  n11 -->|"이건 자비가 아니라 저장고예요. 판정 설득(매력) DC 16"| n12
  n12 --> n13
  n12 --> n14
  n12 --> n15
  n11 -->|"깨워요. 당신이 앞장서요."| n16
  n16 --> n13
  n16 --> n14
  n16 --> n17
  n11 -->|"믿음을 지켜요, 이렌."| n18
  n18 --> n13
  n0 -->|"왕께서 부르신다고요?"| n19
  n0 --> n19
  n19 --> n20
  n19 --> n2
  n21 -->|"당신이 데려온 사람들, 지금 닳고 있… 판정 설득(매력) DC 18"| n22
  n22 -.->|"조건"| n11
  n22 --> n13
  n0 -->|"(줄 끝의 작은 형체들을 본다)"| n23
  n24 --> n23
  n23 --> n2
  n23 --> n25
  n26 -.->|"조건"| n0
  n27 -.->|"조건"| n0
  n28 -.->|"조건"| n0
  n29 -.->|"조건"| n0
  n27 -.->|"조건"| n11
  n30 -.->|"조건"| n11
```

## 이 그림의 대화

[abbess_serei](../04_Dialogue_Database/abbess_serei.md), [iren_hospice](../04_Dialogue_Database/iren_hospice.md), [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md)

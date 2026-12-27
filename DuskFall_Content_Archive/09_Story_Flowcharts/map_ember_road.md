# 흐름도: 언덕길

[언덕길](../02_World_and_Maps/ember_road.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 33개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"사이라 벨<br/>ashcloak_ambush"}:::dlg
  n1(["ashcloak_truce"]):::flag
  n2(["재 망토<br/>시작"]):::quest
  n3(["ashcloak_fled"]):::flag
  n4["언덕길의 사이라 벨( sayra )<br/> sayra  물러남(HP 50%)"]:::fight
  n5(["ashcloak_slain"]):::flag
  n6(["knows_vesperon_name"]):::flag
  n7["언덕길 살펴보기 재망토 가방  ashcloak_orders <br/>살펴보기 성공"]:::dlg
  n8(["반해 낙인<br/>시작"]):::quest
  n9{"이세른 몰라스<br/>recruit_isern_wagon"}:::dlg
  n10(["isern_met"]):::flag
  n11(["떼어 간 석 줄<br/>시작"]):::quest
  n12{"다친 전령<br/>sq_rund"}:::dlg
  n13(["bx_taken"]):::flag
  n14(["열어 보지 마시오<br/>시작"]):::quest
  n15(["bx_met"]):::flag
  n16(["isern_recruited"]):::flag
  n17(["부치지 못한 편지<br/>시작"]):::quest
  n18(["에필로그<br/>isern"]):::epi
  n19["언덕길 살펴보기 숯 부스러기가 떨어진 길  charcoal_t…<br/>살펴보기 성공"]:::dlg
  n20(["cw_sled_seen"]):::flag
  n21(["검은손의 겨울<br/>시작"]):::quest
  n22["언덕길 살펴보기 해를 새긴 이정표  noon_milestone…<br/>살펴보기 성공"]:::dlg
  n23(["nh_heard_road"]):::flag
  n24(["사라진 순례자<br/>시작"]):::quest
  n25{"굴의 어미<br/>beast_den_alpha"}:::dlg
  n26(["den_pup_promise"]):::flag
  n27(["에필로그<br/>regions/den_pup"]):::epi
  n28(["isern_lied<br/>잿개울 골짜기에서"]):::flag
  n29(["den_pup_known<br/>잿개울 골짜기에서"]):::flag
  n0 -->|"죽 식기 전에 같이 내려가요. 판정 설득(매력) DC 10"| n1
  n1 --> n2
  n0 -->|"활 내려. 다섯으로는 우리 못 막아. 판정 위협(매력) DC 16"| n3
  n4 --> n3
  n3 --> n2
  n0 -->|"활 내려. 다섯으로는 우리 못 막아. 판정 위협(매력) DC 16 실패 전투 뒤"| n5
  n5 --> n2
  n0 -->|"왜 우릴 죽이려는 거예요? 우린 이게…"| n6
  n0 -->|"활 내려. 다섯으로는 우리 못 막아. 판정 위협(매력) DC 16"| n6
  n0 -->|"활 내려. 다섯으로는 우리 못 막아. 판정 위협(매력) DC 16 실패"| n6
  n7 --> n6
  n6 --> n8
  n6 --> n2
  n9 --> n10
  n10 --> n11
  n12 -->|"상자, 내가 맡을게요."| n13
  n13 --> n14
  n12 --> n15
  n15 --> n14
  n9 -->|"같은 방향이네요. 우연히."| n16
  n9 -->|"표석에서 지어낸 말, 미안했어요. 같…"| n16
  n16 --> n11
  n16 --> n17
  n16 --> n18
  n19 --> n20
  n20 --> n21
  n22 --> n23
  n23 --> n24
  n25 -->|"(새끼의 가슴에 손을 대 보게 해 달… 판정 의학(지혜) DC 13"| n26
  n25 -->|"해가 지면 깨어날지도 몰라. 우리가 …"| n26
  n26 --> n27
  n28 -.->|"조건"| n9
  n29 -.->|"조건"| n25
```

## 이 그림의 대화

[ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md), [recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md), [sq_rund](../04_Dialogue_Database/sq_rund.md), [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md)

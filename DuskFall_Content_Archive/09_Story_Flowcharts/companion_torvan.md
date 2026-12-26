# 흐름도: 토르방 하르크

[토르방 하르크](../03_NPC_Database/torvan.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [일곱째 관문](../05_Quest_Database/cq_torvan.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 33개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"토르방 하르크<br/>recruit_torvan"}:::dlg
  n1(["torvan_recruited"]):::flag
  n2{"토르방 하르크<br/>camp_torvan_act1"}:::dlg
  n3(["torvan_told_rine"]):::flag
  n4{"보르스 데일<br/>torvan_bors"}:::dlg
  n5(["knows_marok_order"]):::flag
  n6(["torvan_captain_killed"]):::flag
  n7["호박 평원의 보르스 데일( bors )<br/> bors  죽음"]:::fight
  n8(["dead_bors"]):::flag
  n9["바르탄 영지의 보르스 데일( bors )<br/> bors  죽음"]:::fight
  n10(["torvan_captain_spared"]):::flag
  n11(["torvan_captain_given"]):::flag
  n12(["torvan_left"]):::flag
  n13{"토르방 하르크<br/>camp_torvan_act2"}:::dlg
  n14{"토르방 하르크<br/>torvan_rine"}:::dlg
  n15(["torvan_daughter_woken"]):::flag
  n16{"토르방 하르크<br/>torvan_rine_alone"}:::dlg
  n17(["rine_knows_father"]):::flag
  n18(["torvan_accepts_rine"]):::flag
  n19(["torvan_daughter_left"]):::flag
  n20{"토르방 하르크<br/>torvan_gate"}:::dlg
  n21(["torvan_held_gate"]):::flag
  n22(["torvan_stayed_with_rine"]):::flag
  n23(["에필로그<br/>torvan"]):::epi
  n24(["에필로그<br/>torvan/torvan_1"]):::epi
  n25(["에필로그<br/>torvan/torvan_2"]):::epi
  n26(["에필로그<br/>torvan/torvan_6"]):::epi
  n27(["에필로그<br/>torvan/torvan_3"]):::epi
  n28(["에필로그<br/>torvan/torvan_4"]):::epi
  n29(["에필로그<br/>torvan/torvan_5"]):::epi
  n30(["에필로그<br/>torvan/torvan_7"]):::epi
  n0 -->|"그 다리로는 못 내려가요. 천부터 다… 판정 의학(지혜) DC 10"| n1
  n0 -->|"여기서 죽을 거면 칼은 두고 죽어. … 판정 위협(매력) DC 12"| n1
  n2 -->|"그 나무 말, 누구 거예요?"| n3
  n4 -->|"그날 명령, 누가 내렸어요?"| n5
  n4 -->|"저 입으로 문을 닫으라고 했어요. 갚…"| n6
  n7 --> n8
  n9 --> n8
  n4 -->|"명령은 위에서 왔어요. 이 사람도 도… 판정 설득(매력) DC 12"| n10
  n4 -->|"명령은 위에서 왔어요. 이 사람도 도… 판정 설득(매력) DC 12 실패"| n10
  n4 -->|"저녁의 집에 가겠다는 사람이에요. 그…"| n11
  n2 -->|"경계 안에 당신 딸이 있어요. 혼자 … 판정 설득(매력) DC 20 실패"| n12
  n13 -->|"짐을 쌌네요. 저녁의 집 때문이에요?"| n12
  n14 -->|"(뒤따라 뛴다)"| n15
  n16 -->|"(숨을 죽인다)"| n15
  n14 -->|"리네, 이 아저씨가 네 아빠야. 판정 설득(매력) DC 15"| n17
  n13 -->|"괜찮은 사람은 칼을 멈추지 않아요. 판정 통찰(지혜) DC 12"| n18
  n14 -->|"지금은 두고, 해가 질 때까지 기다려…"| n19
  n20 -->|"문은 맡길게요. 가요, 토르방."| n21
  n20 -->|"문 앞에는 다른 사람도 설 수 있어요… 판정 설득(매력) DC 18 실패"| n21
  n20 -->|"문 앞에는 다른 사람도 설 수 있어요… 판정 설득(매력) DC 18"| n22
  n20 -->|"리네 곁에 있으려면 해를 잡는 손부터… 판정 설득(매력) DC 16"| n22
  n1 --> n23
  n12 --> n24
  n12 --> n25
  n15 -.->|"조건"| n13
  n19 -.->|"조건"| n13
  n19 -.->|"조건"| n20
  n19 --> n26
  n21 --> n27
  n21 --> n28
  n21 --> n29
  n22 --> n26
  n22 --> n30
```

## 이 그림의 대화

[recruit_torvan](../04_Dialogue_Database/recruit_torvan.md), [camp_torvan_act1](../04_Dialogue_Database/camp_torvan_act1.md), [torvan_bors](../04_Dialogue_Database/torvan_bors.md), [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md), [torvan_rine](../04_Dialogue_Database/torvan_rine.md), [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md), [torvan_gate](../04_Dialogue_Database/torvan_gate.md)

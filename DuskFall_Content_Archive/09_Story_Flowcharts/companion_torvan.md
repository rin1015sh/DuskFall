# 흐름도: 토르방 하르크

[토르방 하르크](../03_NPC_Database/torvan.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [일곱째 관문](../05_Quest_Database/cq_torvan.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 36개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"토르방 하르크<br/>recruit_torvan_march"}:::dlg
  n1(["torvan_recruited"]):::flag
  n2{"토르방 하르크<br/>torvan_graves"}:::dlg
  n3{"토르방 하르크<br/>camp_torvan_act1"}:::dlg
  n4(["torvan_told_rine"]):::flag
  n5{"보르스 데일<br/>torvan_bors"}:::dlg
  n6(["knows_marok_order"]):::flag
  n7(["torvan_captain_killed"]):::flag
  n8["호박 평원의 보르스 데일( bors )<br/> bors  죽음"]:::fight
  n9(["dead_bors"]):::flag
  n10["바르탄 영지의 보르스 데일( bors )<br/> bors  죽음"]:::fight
  n11(["torvan_captain_spared"]):::flag
  n12(["torvan_captain_given"]):::flag
  n13(["torvan_left"]):::flag
  n14{"토르방 하르크<br/>camp_torvan_act2"}:::dlg
  n15{"토르방 하르크<br/>torvan_rine"}:::dlg
  n16(["torvan_daughter_woken"]):::flag
  n17{"토르방 하르크<br/>torvan_rine_alone"}:::dlg
  n18(["rine_knows_father"]):::flag
  n19(["torvan_accepts_rine"]):::flag
  n20(["torvan_daughter_left"]):::flag
  n21{"토르방 하르크<br/>torvan_gate"}:::dlg
  n22(["torvan_held_gate"]):::flag
  n23(["torvan_stayed_with_rine"]):::flag
  n24{"합류<br/>recruit_torvan"}:::dlg
  n25(["에필로그<br/>torvan"]):::epi
  n26(["에필로그<br/>torvan/torvan_1"]):::epi
  n27(["에필로그<br/>torvan/torvan_2"]):::epi
  n28(["에필로그<br/>torvan/torvan_6"]):::epi
  n29(["에필로그<br/>torvan/torvan_3"]):::epi
  n30(["에필로그<br/>torvan/torvan_4"]):::epi
  n31(["에필로그<br/>torvan/torvan_5"]):::epi
  n32(["에필로그<br/>torvan/torvan_7"]):::epi
  n0 -->|"밀가루가 아니라는 거, 우리 둘은 알…"| n1
  n0 -->|"그거면 돼요."| n1
  n2 -->|"그럴게요. 몇 번을 물어도요."| n1
  n2 -->|"대답 못 할 때도 있을 거예요. 그때…"| n1
  n2 -->|"일어나. 죽은 놈들은 어디 안 가. … 판정 위협(매력) DC 14"| n1
  n3 -->|"그 나무 말, 누구 거예요?"| n4
  n5 -->|"그날 명령, 누가 내렸어요?"| n6
  n5 -->|"저 입으로 문을 닫으라고 했어요. 갚…"| n7
  n8 --> n9
  n10 --> n9
  n5 -->|"명령은 위에서 왔어요. 이 사람도 도… 판정 설득(매력) DC 12"| n11
  n5 -->|"명령은 위에서 왔어요. 이 사람도 도… 판정 설득(매력) DC 12 실패"| n11
  n5 -->|"저녁의 집에 가겠다는 사람이에요. 그…"| n12
  n3 -->|"경계 안에 당신 딸이 있어요. 혼자 … 판정 설득(매력) DC 20 실패"| n13
  n14 -->|"짐을 쌌네요. 저녁의 집 때문이에요?"| n13
  n15 -->|"(뒤따라 뛴다)"| n16
  n17 -->|"(숨을 죽인다)"| n16
  n15 -->|"리네, 이 아저씨가 네 아빠야. 판정 설득(매력) DC 15"| n18
  n14 -->|"괜찮은 사람은 칼을 멈추지 않아요. 판정 통찰(지혜) DC 12"| n19
  n15 -->|"지금은 두고, 해가 질 때까지 기다려…"| n20
  n21 -->|"문은 맡길게요. 가요, 토르방."| n22
  n21 -->|"문 앞에는 다른 사람도 설 수 있어요… 판정 설득(매력) DC 18 실패"| n22
  n21 -->|"문 앞에는 다른 사람도 설 수 있어요… 판정 설득(매력) DC 18"| n23
  n21 -->|"리네 곁에 있으려면 해를 잡는 손부터… 판정 설득(매력) DC 16"| n23
  n1 --> n25
  n13 --> n26
  n13 --> n27
  n16 -.->|"조건"| n14
  n20 -.->|"조건"| n14
  n20 -.->|"조건"| n21
  n20 --> n28
  n22 --> n29
  n22 --> n30
  n22 --> n31
  n23 --> n28
  n23 --> n32
```

## 이 그림의 대화

[recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md), [torvan_graves](../04_Dialogue_Database/torvan_graves.md), [camp_torvan_act1](../04_Dialogue_Database/camp_torvan_act1.md), [torvan_bors](../04_Dialogue_Database/torvan_bors.md), [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md), [torvan_rine](../04_Dialogue_Database/torvan_rine.md), [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md), [torvan_gate](../04_Dialogue_Database/torvan_gate.md), [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)

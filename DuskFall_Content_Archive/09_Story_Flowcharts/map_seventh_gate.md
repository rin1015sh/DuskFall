# 흐름도: 일곱째 관문

[일곱째 관문](../02_World_and_Maps/seventh_gate.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 43개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"사이라 벨<br/>sayra_gate"}:::dlg
  n1(["sayra_let_go_revealed"]):::flag
  n2(["놓은 손<br/>시작"]):::quest
  n3(["sayra_forgiven"]):::flag
  n4(["에필로그<br/>sayra/sayra_3"]):::epi
  n5(["sayra_confessed_player"]):::flag
  n6(["sayra_confessed_torvan"]):::flag
  n7{"토르방 하르크<br/>torvan_rine"}:::dlg
  n8(["torvan_daughter_woken"]):::flag
  n9{"토르방 하르크<br/>torvan_rine_alone"}:::dlg
  n10(["새벽 조각<br/>시작"]):::quest
  n11(["일곱째 관문<br/>시작"]):::quest
  n12(["torvan_daughter_left"]):::flag
  n13(["에필로그<br/>torvan/torvan_6"]):::epi
  n14{"카스 엘스<br/>seventh_anchor"}:::dlg
  n15(["seventh_anchor_cut"]):::flag
  n16["일곱째 관문의 카스 엘스( kas )<br/> kas  죽음(death_flags)"]:::fight
  n17(["일곱 닻<br/>시작"]):::quest
  n18(["에필로그<br/>regions/gate_village"]):::epi
  n19(["sayra_kept_rine_secret"]):::flag
  n20(["rine_knows_father"]):::flag
  n21(["seventh_anchor_kept"]):::flag
  n22(["서쪽 망루의 닻<br/>시작"]):::quest
  n23(["에필로그<br/>regions/gate_evening"]):::epi
  n24(["knows_cut_hastens"]):::flag
  n25(["반해 낙인<br/>시작"]):::quest
  n26(["act2_started<br/>바르탄 영지에서"]):::flag
  n27(["has_dawn_shard<br/>호박 평원에서"]):::flag
  n28(["knows_marok_order<br/>바르탄 영지에서"]):::flag
  n29(["marok_asked_cut<br/>호박 평원에서"]):::flag
  n0 -->|"아는 애야?"| n1
  n1 --> n2
  n0 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14"| n3
  n3 --> n2
  n3 --> n4
  n0 -->|"네 잘못 아니야."| n5
  n5 --> n2
  n0 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14"| n6
  n0 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14 실패"| n6
  n6 --> n2
  n7 -->|"(뒤따라 뛴다)"| n8
  n9 -->|"(숨을 죽인다)"| n8
  n8 -.->|"조건"| n0
  n8 --> n10
  n8 --> n11
  n7 -->|"지금은 두고, 해가 질 때까지 기다려…"| n12
  n12 --> n11
  n12 --> n13
  n14 -->|"끊을게요. 전할 말 있어요?"| n15
  n16 --> n15
  n15 -.->|"조건"| n0
  n15 -.->|"조건"| n7
  n15 --> n17
  n15 --> n18
  n0 -->|"아무한테도 말 안 할게."| n19
  n19 --> n2
  n7 -->|"리네, 이 아저씨가 네 아빠야. 판정 설득(매력) DC 15"| n20
  n20 --> n11
  n14 -->|"아직은 못 끊어요. 더 버텨 줘요."| n21
  n21 --> n17
  n21 --> n22
  n21 --> n23
  n14 -->|"마로크가 보냈어요. 당신을 끊어 달라…"| n24
  n14 -->|"끊을게요. 전할 말 있어요?"| n24
  n14 -->|"아직은 못 끊어요. 더 버텨 줘요."| n24
  n16 --> n24
  n24 --> n25
  n24 --> n17
  n26 -.->|"조건"| n7
  n27 -.->|"조건"| n7
  n27 -.->|"조건"| n9
  n28 -.->|"조건"| n14
  n29 -.->|"조건"| n14
```

## 이 그림의 대화

[sayra_gate](../04_Dialogue_Database/sayra_gate.md), [torvan_rine](../04_Dialogue_Database/torvan_rine.md), [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md), [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md)

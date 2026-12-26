# 흐름도: 일곱째 관문

[일곱째 관문](../02_World_and_Maps/seventh_gate.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 41개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"카스 엘스<br/>seventh_anchor"}:::dlg
  n1(["seventh_anchor_cut"]):::flag
  n2["일곱째 관문의 카스 엘스( kas )<br/> kas  죽음(death_flags)"]:::fight
  n3(["일곱 닻<br/>시작"]):::quest
  n4(["에필로그<br/>regions/gate_village"]):::epi
  n5{"사이라 벨<br/>sayra_gate"}:::dlg
  n6(["sayra_forgiven"]):::flag
  n7(["놓은 손<br/>시작"]):::quest
  n8(["에필로그<br/>sayra/sayra_3"]):::epi
  n9(["sayra_confessed_torvan"]):::flag
  n10(["sayra_kept_rine_secret"]):::flag
  n11{"토르방 하르크<br/>torvan_rine"}:::dlg
  n12(["torvan_daughter_woken"]):::flag
  n13{"토르방 하르크<br/>torvan_rine_alone"}:::dlg
  n14(["새벽 조각<br/>시작"]):::quest
  n15(["일곱째 관문<br/>시작"]):::quest
  n16(["torvan_daughter_left"]):::flag
  n17(["에필로그<br/>torvan/torvan_6"]):::epi
  n18(["rine_knows_father"]):::flag
  n19(["sayra_let_go_revealed"]):::flag
  n20(["seventh_anchor_kept"]):::flag
  n21(["서쪽 망루의 닻<br/>시작"]):::quest
  n22(["에필로그<br/>regions/gate_evening"]):::epi
  n23(["knows_cut_hastens"]):::flag
  n24(["반해 낙인<br/>시작"]):::quest
  n25(["sayra_confessed_player"]):::flag
  n26(["knows_marok_order<br/>바르탄 영지에서"]):::flag
  n27(["marok_asked_cut<br/>호박 평원에서"]):::flag
  n28(["act2_started<br/>바르탄 영지에서"]):::flag
  n29(["has_dawn_shard<br/>호박 평원에서"]):::flag
  n0 -->|"끊을게요. 전할 말 있어요?"| n1
  n2 --> n1
  n1 --> n3
  n1 --> n4
  n5 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14"| n6
  n6 --> n7
  n6 --> n8
  n5 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14"| n9
  n5 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14 실패"| n9
  n9 --> n7
  n5 -->|"아무한테도 말 안 할게."| n10
  n10 --> n7
  n11 -->|"(뒤따라 뛴다)"| n12
  n13 -->|"(숨을 죽인다)"| n12
  n12 -.->|"조건"| n5
  n12 --> n14
  n12 --> n15
  n11 -->|"지금은 두고, 해가 질 때까지 기다려…"| n16
  n16 --> n15
  n16 --> n17
  n11 -->|"리네, 이 아저씨가 네 아빠야. 판정 설득(매력) DC 15"| n18
  n18 --> n15
  n5 -->|"아는 애야?"| n19
  n19 --> n7
  n0 -->|"아직은 못 끊어요. 더 버텨 줘요."| n20
  n20 --> n3
  n20 --> n21
  n20 --> n22
  n0 -->|"마로크가 보냈어요. 당신을 끊어 달라…"| n23
  n0 -->|"끊을게요. 전할 말 있어요?"| n23
  n0 -->|"아직은 못 끊어요. 더 버텨 줘요."| n23
  n2 --> n23
  n23 --> n24
  n23 --> n3
  n5 -->|"네 잘못 아니야."| n25
  n25 --> n7
  n26 -.->|"조건"| n0
  n27 -.->|"조건"| n0
  n28 -.->|"조건"| n11
  n29 -.->|"조건"| n11
  n29 -.->|"조건"| n13
```

## 이 그림의 대화

[seventh_anchor](../04_Dialogue_Database/seventh_anchor.md), [sayra_gate](../04_Dialogue_Database/sayra_gate.md), [torvan_rine](../04_Dialogue_Database/torvan_rine.md), [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md)

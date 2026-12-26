# 흐름도: 호박 정원

[호박 정원](../02_World_and_Maps/amber_garden.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 15개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"베스페론<br/>garden_vesperon"}:::dlg
  n1(["vesperon_met"]):::flag
  n2(["정원의 노인<br/>시작"]):::quest
  n3(["vesperon_heard_out"]):::flag
  n4(["vesperon_defied"]):::flag
  n5(["knows_vesperon_goal"]):::flag
  n6(["반해 낙인<br/>시작"]):::quest
  n7(["vesperon_bargained"]):::flag
  n8(["isern_memory_restored<br/>옛 천문관에서"]):::flag
  n9(["house_truth_seen<br/>저녁의 집 본원에서"]):::flag
  n0 --> n1
  n1 --> n2
  n0 -->|"기억은 해 둘게요. 약속은 아니에요."| n3
  n3 --> n2
  n0 -->|"더 들을 것 없어요. 여기서 당신을 …"| n4
  n4 --> n2
  n0 -->|"(말없이 다음 말을 기다린다)"| n5
  n0 -->|"더 들을 것 없어요. 여기서 당신을 …"| n5
  n5 --> n6
  n0 -->|"리네를 토르방한테 돌려줄 수 있어요?"| n7
  n0 -->|"마렌을 놓아줄 수 있어요? 이세른이 …"| n7
  n0 -->|"이렌의 병, 당신은 고칠 수 있어요?"| n7
  n7 --> n2
  n8 -.->|"조건"| n0
  n9 -.->|"조건"| n0
```

## 이 그림의 대화

[garden_vesperon](../04_Dialogue_Database/garden_vesperon.md)

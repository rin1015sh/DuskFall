# 흐름도: 초소 지하 감방

[초소 지하 감방](../02_World_and_Maps/tithe_cells.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 13개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"들보에 깔린 남자<br/>tc_trapped"}:::dlg
  n1(["tc_freed_corin"]):::flag
  n2(["밀가루 열일곱 자루<br/>시작"]):::quest
  n3{"하다<br/>tc_revolt"}:::dlg
  n4(["tc_rebels_free"]):::flag
  n5(["tc_revolt_met"]):::flag
  n6{"티스 마르로우<br/>tc_tis"}:::dlg
  n7(["tc_tis_joined"]):::flag
  n8["초소 지하 감방 살펴보기 펼쳐진 장부  sack_ledger <br/>살펴보기 성공"]:::dlg
  n9(["tc_ledger"]):::flag
  n0 -->|"(들보를 어깨로 밀어 올린다) 판정 운동(근력) DC 12"| n1
  n0 -->|"티스, 반대쪽 좀 잡아."| n1
  n0 -->|"(등으로 들보를 받친다. 다치겠지만 …"| n1
  n1 --> n2
  n3 --> n4
  n4 --> n2
  n3 --> n5
  n5 --> n2
  n6 -->|"같이 나가자. 내 문 좀 열어 줘."| n7
  n7 --> n2
  n8 --> n9
  n9 -.->|"조건"| n3
  n9 --> n2
```

## 이 그림의 대화

[tc_trapped](../04_Dialogue_Database/tc_trapped.md), [tc_revolt](../04_Dialogue_Database/tc_revolt.md), [tc_tis](../04_Dialogue_Database/tc_tis.md)

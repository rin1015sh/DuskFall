# 흐름도: 바르탄, 먹힌 뒤

[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 13개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0["바르탄, 먹힌 뒤 살펴보기 마지막 장  vs_page_give…<br/>살펴보기 성공"]:::dlg
  n1(["vartan_last_page"]):::flag
  n2["바르탄, 먹힌 뒤 살펴보기 마지막 장  vs_page_home…<br/>살펴보기 성공"]:::dlg
  n3["바르탄, 먹힌 뒤 살펴보기 마지막 장  vs_page_save…<br/>살펴보기 성공"]:::dlg
  n4(["등을 켜 둔 집<br/>시작"]):::quest
  n5{"집사 엠릭<br/>vartan_steward"}:::dlg
  n6(["vs_lamp_carried"]):::flag
  n7["바르탄, 먹힌 뒤 살펴보기 부치지 않은 편지  vs_mothe…<br/>살펴보기 성공"]:::dlg
  n8(["vartan_mother_letter"]):::flag
  n9["바르탄, 먹힌 뒤 구역 등을 켜 둔 장원<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n10(["zone_cleared:manor"]):::flag
  n11(["act1_refugees_given<br/>바르탄 영지에서"]):::flag
  n12(["act1_refugees_saved<br/>바르탄 영지에서"]):::flag
  n13(["act1_odric_blackmailed<br/>바르탄 영지에서"]):::flag
  n0 --> n1
  n2 --> n1
  n3 --> n1
  n1 --> n4
  n5 -->|"(등을 받아 든다)"| n6
  n6 --> n4
  n7 --> n8
  n8 --> n4
  n9 --> n10
  n10 --> n4
  n11 -.->|"조건"| n5
  n12 -.->|"조건"| n5
  n13 -.->|"조건"| n5
```

## 이 그림의 대화

[vartan_steward](../04_Dialogue_Database/vartan_steward.md)

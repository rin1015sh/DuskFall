# 흐름도: 옛 천문관

[옛 천문관](../02_World_and_Maps/old_observatory.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 15개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"이세른 몰라스<br/>isern_letter"}:::dlg
  n1(["isern_memory_restored"]):::flag
  n2(["일곱 닻<br/>시작"]):::quest
  n3(["부치지 못한 편지<br/>시작"]):::quest
  n4(["isern_letter_burned"]):::flag
  n5["옛 천문관 살펴보기 일곱 닻 명부  anchor_roster <br/>살펴보기 성공"]:::dlg
  n6(["knows_seven_anchors"]):::flag
  n7["옛 천문관 살펴보기 일곱 닻 명부  anchor_roster_…<br/>살펴보기 성공"]:::dlg
  n8(["반해 낙인<br/>시작"]):::quest
  n9["옛 천문관 살펴보기 오스렐의 계산  osrel_calc <br/>살펴보기 성공"]:::dlg
  n10(["knows_sunset_cost"]):::flag
  n11["옛 천문관 살펴보기 오스렐의 계산  osrel_calc_ise…<br/>살펴보기 성공"]:::dlg
  n12(["isern_chose_himself"]):::flag
  n0 -->|"당신이 당신한테 쓴 편지예요. 당신이… 판정 통찰(지혜) DC 15"| n1
  n0 -->|"봉인을 깨요. 알아야 고칠 수 있어요…"| n1
  n1 --> n2
  n1 --> n3
  n0 -->|"태워요. 지금의 당신으로 충분해요."| n4
  n4 --> n3
  n5 --> n6
  n7 --> n6
  n6 --> n8
  n6 --> n2
  n9 --> n10
  n11 --> n10
  n10 --> n8
  n0 -->|"당신이 당신한테 쓴 편지예요. 당신이… 판정 통찰(지혜) DC 15"| n12
  n12 --> n3
```

## 이 그림의 대화

[isern_letter](../04_Dialogue_Database/isern_letter.md)

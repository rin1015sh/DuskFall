# 흐름도: 올루네 사원

[올루네 사원](../02_World_and_Maps/olune_sanctum.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 18개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"올루네<br/>olune_last"}:::dlg
  n1(["bruna_goddess_released"]):::flag
  n2(["하루를 닫는 노래<br/>시작"]):::quest
  n3(["bruna_mantle_taken"]):::flag
  n4(["에필로그<br/>bruna/bruna_1"]):::epi
  n5(["bruna_voice_embraced"]):::flag
  n6(["에필로그<br/>bruna/bruna_2"]):::epi
  n7(["에필로그<br/>bruna/bruna_3"]):::epi
  n8["올루네 사원의 원장 세레이( serei )<br/> serei  죽음"]:::fight
  n9(["dead_serei"]):::flag
  n10(["저녁의 집<br/>시작"]):::quest
  n11(["knows_vesperon_goal"]):::flag
  n12(["반해 낙인<br/>시작"]):::quest
  n13{"자동 장면<br/>trial_stair"}:::dlg
  n14(["tl_told"]):::flag
  n15(["해 없는 시험<br/>시작"]):::quest
  n16(["knows_sunset_cost"]):::flag
  n17(["bruna_voice_answered<br/>바르탄 영지에서"]):::flag
  n0 -->|"편히 보내 드려요, 브루나. 당신 일…"| n1
  n1 --> n2
  n0 -->|"마지막 빛을 받아요, 브루나. 누군가…"| n3
  n3 --> n2
  n3 --> n4
  n0 -->|"그 목소리는 대답이라도 해 줬잖아요.…"| n5
  n5 --> n2
  n5 --> n6
  n5 --> n7
  n8 --> n9
  n9 --> n10
  n0 -->|"사제들한테 대답한 목소리, 당신은 아…"| n11
  n11 --> n12
  n13 -->|"(글자를 손으로 짚어 본다)"| n14
  n14 --> n15
  n0 -->|"이대로 해가 지면 어떻게 돼요?"| n16
  n16 --> n12
  n17 -.->|"조건"| n0
```

## 이 그림의 대화

[olune_last](../04_Dialogue_Database/olune_last.md), [trial_stair](../04_Dialogue_Database/trial_stair.md)

# 흐름도: 브루나 오스케

[브루나 오스케](../03_NPC_Database/bruna.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 26개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"브루나 오스케<br/>recruit_bruna"}:::dlg
  n1(["bruna_recruited"]):::flag
  n2{"브루나 오스케<br/>recruit_bruna_camp"}:::dlg
  n3{"브루나 오스케<br/>camp_bruna_act1"}:::dlg
  n4(["bruna_told_brewery"]):::flag
  n5{"미오의 어머니<br/>bruna_mio"}:::dlg
  n6(["bruna_voice_answered"]):::flag
  n7(["bruna_voice_refused"]):::flag
  n8(["bruna_left"]):::flag
  n9{"올루네<br/>olune_last"}:::dlg
  n10(["bruna_goddess_released"]):::flag
  n11(["bruna_mantle_taken"]):::flag
  n12(["bruna_voice_embraced"]):::flag
  n13{"브루나 오스케<br/>bruna_bell"}:::dlg
  n14(["bruna_rang_bell"]):::flag
  n15{"브루나 오스케<br/>bruna_high_priest"}:::dlg
  n16(["bruna_put_down_bell"]):::flag
  n17(["bruna_silenced_bell"]):::flag
  n18["해시계탑의 브루나 오스케( high_priest_bruna )<br/> high_priest_bruna  죽음"]:::fight
  n19(["dead_bruna_foe"]):::flag
  n20(["에필로그<br/>bruna"]):::epi
  n21(["에필로그<br/>bruna/bruna_1"]):::epi
  n22(["에필로그<br/>bruna/bruna_2"]):::epi
  n23(["에필로그<br/>bruna/bruna_3"]):::epi
  n24(["에필로그<br/>bruna/bruna_4"]):::epi
  n0 -->|"이제 갈 수 있겠어요?"| n1
  n2 -->|"맞아요. 내가 했어요. 변명은 안 할…"| n1
  n2 -->|"이제 같이 가요."| n1
  n3 -->|"사제 말고, 하고 싶은 거 있어요?"| n4
  n5 -->|"불러요, 브루나. 누구든 간에 애부터…"| n6
  n5 -->|"천은 제가 짤게요. 한숨이라도 자 둬… 판정 의학(지혜) DC 14"| n7
  n5 -->|"천은 제가 짤게요. 한숨이라도 자 둬… 판정 의학(지혜) DC 14 실패"| n7
  n3 -->|"브루나, 짐은 왜 싸요?"| n8
  n9 -->|"편히 보내 드려요, 브루나. 당신 일…"| n10
  n9 -->|"마지막 빛을 받아요, 브루나. 누군가…"| n11
  n9 -->|"그 목소리는 대답이라도 해 줬잖아요.…"| n12
  n13 -->|"쳐요, 브루나."| n14
  n15 -->|"양조장 이름이 뭐였죠? 판정 설득(매력) DC 15"| n16
  n13 -->|"치지 말아요."| n17
  n18 --> n19
  n1 --> n20
  n4 -.->|"조건"| n15
  n6 -.->|"조건"| n3
  n6 -.->|"조건"| n9
  n7 -.->|"조건"| n3
  n11 --> n21
  n12 -.->|"조건"| n15
  n12 --> n22
  n12 --> n23
  n14 --> n24
  n16 --> n22
```

## 이 그림의 대화

[recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md), [camp_bruna_act1](../04_Dialogue_Database/camp_bruna_act1.md), [bruna_mio](../04_Dialogue_Database/bruna_mio.md), [olune_last](../04_Dialogue_Database/olune_last.md), [bruna_bell](../04_Dialogue_Database/bruna_bell.md), [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md)

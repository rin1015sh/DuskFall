# 잿개울 골짜기의 짐승들 (ashbrook_beasts)

> 불탄 농가에 늑대가 들끓고, 숲 한쪽은 거미줄로 덮였다. 짐승들이 동쪽에서 밀려왔다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Beasts of Ashbrook Vale |
| 영어 설명 | Wolves prowl the burned farm, and part of the woods is webbed over. The beasts were pushed here from the east. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | — |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 끝나는 단계 | `grove` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:220` |

일지는 저장된 진행 번호가 아니라 깃발에서 그때그때 만들어진다. 그래서 단계에는 순서가 없고, 조건이 맞는 단계가 모두 적힌다. 완료 표시가 있는 단계가 하나라도 맞으면 끝난 일이 된다.

## 흐름도

초록은 완료, 빨강은 실패, 노랑은 켜는 곳이 없는 조건이다. 점선은 앞 단계의 깃발이 있어야 열리는 길이다.

```mermaid
flowchart TD
  classDef done fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef fail fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef bad fill:#fff2b8,stroke:#b08a00,stroke-dasharray:4 3,color:#111;
  classDef next fill:#e8def5,stroke:#6a4a9a,color:#111;
  Q(["퀘스트 시작<br/>잿개울 골짜기의 짐승들"])
  p1["맵 잿개울 골짜기<br/>맵 방문"]:::src
  s_farm_spared["농가의 늑대는 새끼를 데리고 북쪽 강가로 갔다."]
  p2["귀가 찢긴 늑대<br/>대화 beast_farm_wolves/trust<br/>(몸을 낮추고 옆으로 돌아앉는다. 눈은 마주…<br/>판정 동물 조련(지혜) DC 12 성공"]:::src
  p3["귀가 찢긴 늑대<br/>대화 beast_farm_wolves/leave<br/>아니. 북쪽 강가에 빈 굴이 있어. 거긴 사…"]:::src
  p4["귀가 찢긴 늑대<br/>대화 beast_farm_wolves/fed<br/>(햄을 꺼내 던져 준다)"]:::src
  s_farm["불탄 농가가 조용해졌다."]
  p5["잿개울 골짜기 구역 불탄 농가<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  s_dusk_wolf["숲의 늑대 한 마리, 털끝이 호박빛으로 굳어 있었다. 그림자가…"]
  p6["잿개울 골짜기 살펴보기 늑대 시체  dusk_wolf_corp…"]:::src
  s_grove_spared["숲의 거미와 길 하나를 나눠 쓰기로 했다."]
  p7["알을 품은 거미<br/>대화 beast_grove_spiders/deal<br/>숲길만 비워 주면 우리는 줄 하나 안 건드려…<br/>판정 자연(지능) DC 12 성공"]:::src
  p8["알을 품은 거미<br/>대화 beast_grove_spiders/paid<br/>(가진 햄을 실 위에 올려놓는다)"]:::src
  s_grove(["완료<br/>숲길이 다시 열렸다."]):::done
  p9["잿개울 골짜기 구역 거미 숲<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p2 --> s_farm_spared
  p3 --> s_farm_spared
  p4 --> s_farm_spared
  p5 --> s_farm
  p6 --> s_dusk_wolf
  p7 --> s_grove_spared
  p8 --> s_grove_spared
  p9 --> s_grove
```

## 시작 조건

**맵 방문 `ashbrook_vale`**

- 맵 [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) (맵 방문) · `data/maps/ashbrook_vale.json:1`

## 단계와 풀이 길

### farm_spared

일지 글: 농가의 늑대는 새끼를 데리고 북쪽 강가로 갔다.

영어: The farm wolves took their pups to the northern river.

조건: 깃발 `vale_wolves_spared`

- 대화 [beast_farm_wolves/trust](../04_Dialogue_Database/beast_farm_wolves.md#node-trust) 「(몸을 낮추고 옆으로 돌아앉는다. 눈은 마주치지 않는다)」 (동물 조련(지혜) DC 12 성공) → [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared) · `data/dialogues/beast_farm_wolves.json:21`
- 대화 [beast_farm_wolves/leave](../04_Dialogue_Database/beast_farm_wolves.md#node-leave) 「아니. 북쪽 강가에 빈 굴이 있어. 거긴 사람이 안 가.」 (조건 `animals`) → [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared) · `data/dialogues/beast_farm_wolves.json:22`
- 대화 [beast_farm_wolves/fed](../04_Dialogue_Database/beast_farm_wolves.md#node-fed) 「(햄을 꺼내 던져 준다)」 (조건 [소지품: honeyed_ham]) → [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared) · `data/dialogues/beast_farm_wolves.json:23`

### farm

일지 글: 불탄 농가가 조용해졌다.

영어: The burned farm is quiet.

조건: 구역 정리 `farm`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 불탄 농가 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:farm` · `data/maps/ashbrook_vale.json:1425`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

### dusk_wolf

일지 글: 숲의 늑대 한 마리, 털끝이 호박빛으로 굳어 있었다. 그림자가 몸보다 길었다.

영어: One wolf in the woods had amber-stiff fur, and a shadow longer than its body.

조건: 대화 태그 `saw_dusk_wolf`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 늑대 시체 `dusk_wolf_corpse` (살펴보기 성공) → [`saw_dusk_wolf`](../10_World_State_and_Flags/flags_stuv.md#saw_dusk_wolf) · `data/maps/ashbrook_vale.json:1954`

### grove_spared

일지 글: 숲의 거미와 길 하나를 나눠 쓰기로 했다.

영어: Agreed with the spiders to share the woods, one path ours.

조건: 깃발 `grove_spiders_spared`

- 대화 [beast_grove_spiders/deal](../04_Dialogue_Database/beast_grove_spiders.md#node-deal) 「숲길만 비워 주면 우리는 줄 하나 안 건드려.」 (자연(지능) DC 12 성공) → [`grove_spiders_spared`](../10_World_State_and_Flags/flags_ghij.md#grove_spiders_spared) · `data/dialogues/beast_grove_spiders.json:20`
- 대화 [beast_grove_spiders/paid](../04_Dialogue_Database/beast_grove_spiders.md#node-paid) 「(가진 햄을 실 위에 올려놓는다)」 (조건 [소지품: honeyed_ham]) → [`grove_spiders_spared`](../10_World_State_and_Flags/flags_ghij.md#grove_spiders_spared) · `data/dialogues/beast_grove_spiders.json:21`

### grove — 완료

일지 글: 숲길이 다시 열렸다.

영어: The woodland path is open again.

조건: 구역 정리 `grove`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 거미 숲 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:grove` · `data/maps/ashbrook_vale.json:1424`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

## 결과가 바꾸는 것

**`vale_wolves_spared`** (단계 farm_spared)

- 사건 장부 `d_vale_wolves_spared` — 사건 장부

**`grove_spiders_spared`** (단계 grove_spared)

- 사건 장부 `d_grove_spiders_spared` — 사건 장부

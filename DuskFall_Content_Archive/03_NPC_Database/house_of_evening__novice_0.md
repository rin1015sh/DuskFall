# 어린 수련자 (house_of_evening.novice_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 어린 수련자 |
| 영어 이름 | Young Novice |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_lay` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 예배당 > (이름 없는 구역 `chapel`) | 71,70 | `novice_0` | 중립 | 항상 | [st_novice](../04_Dialogue_Database/st_novice.md) | `data/maps/house_of_evening.json:157` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_novice

전체 분기: [st_novice](../04_Dialogue_Database/st_novice.md)

- 언제: 저녁의 집 본원의 어린 수련자에게 말 걸기(칸 71,70) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_novice.md#node-greet) | 시작 | 「저 키 컸어요? 봐 주세요. 유트 형은 안 컸다는데 형은 맨날 그래요. 여기선 원래 안 크는 거라면서.」 | `q0` |
| [q0](../04_Dialogue_Database/st_novice.md#node-q0) | `greet` 1번 | 「[grin]그렇죠! 저 매일 담 바깥에 한 시간씩 나가 있거든요. 비밀이에요.[/grin]」 | — |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_house_of_evening_9` | 꺼짐(`house_truth_seen`) · 저녁의 집 본원 | 어린 수련자: 쉼터 문은 왜 밖에서 잠가?<br>의심하는 수련자 유트: 안에서는 아무도 안 잠가 달라고 해서 그렇대. |

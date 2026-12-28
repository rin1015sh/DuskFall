# 하다 (vartan_march.hada)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 하다 |
| 영어 이름 | Hada |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 낙인:** 경계 안에서 반원이 늘 조금 따뜻하다. 낙인 능력 사용 시 연출이 더 진하다. `docs/story/02_act2.md:15`
- 목적(디자인): 1막 선택이 **장소**로 보인다. 선은 사람이 북적이고 가난하다, 악은 조용하고 넉넉하다. `docs/story/02_act2.md:99`
- 그 밤**(`isern_letter_burned`): "태운 게 맞았소? (웃음) 틀렸으면 고쳐 주시오. 그게 당신 일이잖소." / 편지는 계속 쓴다. 첫 줄이 바뀌었다: '마렌에게. 미안하다.' `docs/story/companions.md:260`
- 그 밤**(`leonic_pact_broken`): 모자가 없다. "그림자가 이제 제때 움직입니다. 이상하죠. 열한 해 동안 늦는 게 정상이었는데. (손을 들어 그림자를 본다) 아버지 땅은 이제 경계가 덮칠 겁니다. 제가 그렇게 만들었어요. …예의상 미안하다고 해야 하는데, 이번엔 진심으로 미안하지가 않습니다. 그게 무섭습니다." `docs/story/companions.md:412`
- 높임**: 배운 사람 앞에서는 더 공손하고 더 무례하다. `docs/story/VOICE_GUIDE.md:216`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 68,95 | `hada` | 중립 | `tc_rebels_free` | [hada_march](../04_Dialogue_Database/hada_march.md) | `data/maps/vartan_march.json:549` |

겉모습: 인형 설정 `{"accent": "#8a4a30", "hair": "#2e241c", "hair_style": "hair_bun", "outfit_parts": ["shawl"], "skin": "#a87850", "tunic": "#5a5048", "weapon": "club"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 hada_march

전체 분기: [hada_march](../04_Dialogue_Database/hada_march.md) · 기획 메모: 바르탄 피난민 천막 — 감방 봉기의 하다를 다시 만난다(tc_rebels_free). 장부를 챙겨 갔으면 이름을 찾아 주고 있다.

- 언제: 바르탄 영지의 하다에게 말 걸기(칸 68,95) — `tc_rebels_free`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `plain`
- 말머리: `hada_met`이면 → `again`
- 말머리: `tc_rebels_ledger`이면 → `ledger`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [ledger](../04_Dialogue_Database/hada_march.md#node-ledger) | 시작 | 여자가 상자 위에 장부를 펴 놓고 사람들에게 이름을 읽어 주고 있습니다. 당신을 보더니 손가락으로 읽던 줄을 짚은 채 웃습니다. 「[smile]열일곱 번째![/smile] 살아 있었네. 이거 봐. 열넷 중에 여섯은 식구가 여기 있어. [slow]어디로 끌려갔는지는 몰라도, 끌려갔다는 건 알게 됐지.[/slow]」 | `bye`, `others`, `seal` |
| [plain](../04_Dialogue_Database/hada_march.md#node-plain) | 시작 | 여자가 천막 말뚝을 박다가 망치를 든 채 당신을 봅니다. 「[surprise]어. 열일곱 번째.[/surprise] 나 기억나? 의자 다리.」 손바닥에 앉은 딱지를 보여 줍니다. 「거기서 나와서 이틀 걸었어. 그랬더니 또 천막이네.」 | `bye`, `others`, `seal` |
| [again](../04_Dialogue_Database/hada_march.md#node-again) | 시작 | 「왔어?」 하다가 손등으로 이마를 닦습니다. 「여긴 별일 없어. 별일 있으면 의자 다리부터 찾을 거야.」 | `bye`, `others`, `seal` |
| [others](../04_Dialogue_Database/hada_march.md#node-others) | `ledger` 1번; `plain` 1번; `again` 2번 | 「오빈은 저녁마다 불어. 못 불어. [grin]근데 아무도 그만하라고 안 해.[/grin]」 하다가 천막 하나를 가리킵니다. 짐을 나르던 젊은이가 이쪽을 보고 손을 번쩍 듭니다. 「젠트는 밤에 아직 불을 못 꺼. 그래도 낮에는 남의 짐을 들어 줘. 안 무서운 척하는 건 이제 잘해.」 | `bye`, `seal`, `thanks` |
| [seal](../04_Dialogue_Database/hada_march.md#node-seal) | `ledger` 2번; `plain` 2번; `again` 1번; `others` 1번 | 하다의 목소리가 낮아집니다. 「[whisper]저 언덕 위 장원. 부엌으로 들어가는 자루마다 그게 찍혀 있어.[/whisper] 그 부엌에서 나온 빵을 나도 먹었어. 배고프니까. [angry]날 자루에 넣은 놈들 빵을.[/angry]」 하다는 허리춤에서 작은 병을 꺼내 당신에게 밀어 줍니다. 「올라갈 거면 이거 가져가. 갚는다고 했잖아.」 | `bye`, `keep` |
| [keep](../04_Dialogue_Database/hada_march.md#node-keep) | `seal` 2번 | 하다가 병을 받아 들고 한참 봅니다. 「…거기서도 그러더니.」 그러고는 병을 젠트 쪽으로 던집니다. 젠트가 기적처럼 받습니다. | 끝 |
| [thanks](../04_Dialogue_Database/hada_march.md#node-thanks) | `others` 2번 | 「직접 말해. 저기 있잖아.」 그러면서도 하다는 천막 쪽으로 소리칩니다. 「[shout]야! 잘 싸웠대![/shout]」 하모니카 소리가 잠깐 멎었다가, 훨씬 크게 다시 납니다. | 끝 |
| [bye](../04_Dialogue_Database/hada_march.md#node-bye) | `ledger` 3번; `plain` 3번; `again` 3번; `others` 3번; `seal` 1번 | 「[slow]잘 가, 열일곱 번째.[/slow] 이제 이름으로 부를까? 싫으면 말고.」 | 끝 |

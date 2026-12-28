# 놓은 손 (cq_sayra)

> 재망토 부관 사이라 벨이 우리와 걷는다. 장갑 밑에 같은 반쪽 해가 있다. 재망토는 그 표식을 지닌 자를 쏜다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Hand She Let Go |
| 영어 설명 | Sayra Bell, lieutenant of the Ashcloaks, walks with us. Under her glove is the same half-sun. The Ashcloaks shoot people who bear it. |
| 갈래 | 동료 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 관련 인물 | [사이라 벨](../03_NPC_Database/sayra.md), [재망토 단장 마로크](../03_NPC_Database/marok.md) |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [호박 평원](../02_World_and_Maps/amber_fields.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 끝나는 단계 | `cloak`, `lowered`, `fought`, `end_oath_set`, `end_oath_endless` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:511` |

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
  Q(["퀘스트 시작<br/>놓은 손"])
  p1["사이라 벨<br/>대화 recruit_sayra/join<br/>이제 같이 갈래?"]:::src
  s_joined["사이라가 장갑을 벗었다. 재망토는 낙인자를 쏜다 — 예외 없이…"]
  s_will_tell["사이라는 단장에게 직접 말하겠다고 했다."]
  p2["사이라 벨<br/>대화 camp_sayra_act1/will_tell<br/>네 입으로 말해. 숨기다 들키면 더 아파.<br/>판정 설득(매력) DC 13 성공"]:::src
  s_secret["사이라의 낙인은 우리 입으로 말하지 않기로 했다. 단장에게는 …"]
  p3["사이라 벨<br/>대화 camp_sayra_act1/kept<br/>말하지 마. 네 일이잖아."]:::src
  s_origin["사이라는 일곱째 관문 마을에서 자랐다. 15년 전, 관문이 닫…"]
  p4["사이라 벨<br/>대화 camp_sayra_act1/origin<br/>어디 출신이야?"]:::src
  s_face["사이라가 토르방의 얼굴을 뜯어보았다. 그날 문을 닫던 사람은 …"]
  p5["사이라 벨<br/>대화 camp_sayra_act1/torvan<br/>토르방이 일곱째 관문 경비병이었대."]:::src
  s_accepted["마로크가 자기 맹세를 어겼다. '번지지 않는 한, 너는 사이라…"]
  p6["재망토 단장 마로크<br/>대화 marok_camp/accepts<br/>숨기려면 숨길 수 있었어요. 제 발로 와서 …<br/>판정 설득(매력) DC 12 성공"]:::src
  s_exiled["마로크가 사이라를 야영지에서 내보냈다."]
  p7["재망토 단장 마로크<br/>대화 marok_camp/exiled<br/>숨기려면 숨길 수 있었어요. 제 발로 와서 …<br/>판정 설득(매력) DC 12 실패"]:::src
  s_let_go["관문 앞에서 사이라가 말했다. 리네의 손을 놓은 것이 자신이라…"]
  p8["사이라 벨<br/>대화 sayra_gate/know<br/>아는 애야?"]:::src
  s_forgiven["토르방: '손을 놓은 건 네가 아니다. 문을 닫은 건 나다.'"]
  p9["사이라 벨<br/>대화 sayra_gate/forgive<br/>토르방, 그 손을 놓게 만든 건 당신이 닫던…<br/>판정 설득(매력) DC 14 성공"]:::src
  s_told_torvan["사이라가 토르방에게 리네의 손을 놓은 이야기를 했다."]
  p10["사이라 벨<br/>대화 sayra_gate/cold<br/>토르방, 그 손을 놓게 만든 건 당신이 닫던…<br/>판정 설득(매력) DC 14 실패"]:::src
  s_told_me["사이라가 우리에게 그날 이야기를 했다. 관문이 닫힐 때 리네의…"]
  p11["사이라 벨<br/>대화 sayra_gate/comfort<br/>네 잘못 아니야."]:::src
  s_kept_rine["사이라가 리네의 손을 놓은 일은 덮어 두기로 했다. 토르방은 …"]
  p12["사이라 벨<br/>대화 sayra_gate/kept<br/>아무한테도 말 안 할게."]:::src
  s_oath["마로크의 마지막 명령: 해에 손을 뻗는 자를 쏘아라. 사이라가…"]
  p13["사이라 벨<br/>대화 camp_sayra_act3/oath<br/>명령이잖아. 지켜도 돼."]:::src
  s_cloak(["완료<br/>사이라가 재 망토를 불에 던졌다."]):::done
  p14["사이라 벨<br/>대화 camp_sayra_act3/cast<br/>태워 버려."]:::src
  s_lowered(["완료<br/>꼭대기에서 사이라가 활을 놓았다. '오늘은 활을 놓네.'"]):::done
  p15["사이라 벨<br/>대화 sayra_last/lower<br/>사이라. 나는 끝을 남길 거야. 믿어 줘.<br/>판정 설득(매력) DC 16 성공"]:::src
  s_fought(["완료<br/>꼭대기에서 사이라가 시위를 놓았다."]):::done
  p16["사이라 벨<br/>대화 sayra_last/fight<br/>사이라. 나는 끝을 남길 거야. 믿어 줘.<br/>판정 설득(매력) DC 16 실패"]:::src
  s_end_oath_set(["완료<br/>사이라는 끝내 시위를 당기지 않았다. 해가 졌다."]):::done
  p17["대화 last_bell/free_fell<br/>(해가 지게 둔다)"]:::src
  p18["대화 last_bell/free_yielded<br/>(해가 지게 둔다. 늙은 왕이 이름을 읽는다…"]:::src
  p19["대화 last_bell/keep<br/>(손가락을 편다. 끝을 남긴다)"]:::src
  p20["대화 last_bell/rewritten<br/>(이세른의 계산대로, 지는 해를 브루나에게 …"]:::src
  m_world_sun_set["그 밖의 1곳"]:::src
  s_end_oath_endless(["완료<br/>사이라는 명령을 품은 채 저녁 속에 남았다."]):::done
  p21["대화 gnomon_threshold/away<br/>(돌아선다. 해는 남의 손에 맡기고, 여기서…"]:::src
  p22["대화 last_bell/erase<br/>(손을 쥔다. 끝을 없앤다)"]:::src
  p23["대화 last_bell/vesperon<br/>(왕과 함께 당긴다)"]:::src
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p17
  Q -.-> p18
  Q -.-> p19
  Q -.-> p2
  Q -.-> p20
  Q -.-> p21
  Q -.-> p22
  Q -.-> p23
  Q -.-> p3
  Q -.-> p4
  Q -.-> p8
  Q -.-> p9
  m_world_sun_set --> s_end_oath_set
  p1 --> Q
  p1 --> s_joined
  p10 --> s_told_torvan
  p11 --> s_told_me
  p12 --> s_kept_rine
  p13 --> s_end_oath_endless
  p13 --> s_end_oath_set
  p13 --> s_oath
  p14 --> s_cloak
  p15 --> s_lowered
  p16 --> s_fought
  p17 --> s_end_oath_set
  p18 --> s_end_oath_set
  p19 --> s_end_oath_set
  p2 --> s_will_tell
  p20 --> s_end_oath_set
  p21 --> s_end_oath_endless
  p22 --> s_end_oath_endless
  p23 --> s_end_oath_endless
  p3 --> s_secret
  p4 --> s_origin
  p5 --> s_face
  p6 --> s_accepted
  p7 --> s_exiled
  p8 --> s_let_go
  p9 --> s_forgiven
  p9 --> s_told_torvan
  s_oath -. "sayra_took_oath" .-> p15
  s_oath -. "sayra_took_oath" .-> p16
  s_origin -. "sayra_told_origin" .-> p5
  s_will_tell -. "sayra_will_tell" .-> p6
  s_will_tell -. "sayra_will_tell" .-> p7
```

## 시작 조건

**`sayra_recruited`**

- 대화 [recruit_sayra/join](../04_Dialogue_Database/recruit_sayra.md#node-join) 「이제 같이 갈래?」 (조건 꺼짐([마음이 상함(호감 0 미만): sayra])) · `data/dialogues/recruit_sayra.json:52`

## 단계와 풀이 길

### joined

일지 글: 사이라가 장갑을 벗었다. 재망토는 낙인자를 쏜다 — 예외 없이.

영어: Sayra took off her glove. The Ashcloaks shoot the marked — no exceptions.

조건: 깃발 `sayra_recruited`

- 대화 [recruit_sayra/join](../04_Dialogue_Database/recruit_sayra.md#node-join) 「이제 같이 갈래?」 (조건 꺼짐([마음이 상함(호감 0 미만): sayra])) → [`sayra_recruited`](../10_World_State_and_Flags/flags_stuv.md#sayra_recruited) · `data/dialogues/recruit_sayra.json:52`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 영입: 사이라 벨
- 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk

### will_tell

일지 글: 사이라는 단장에게 직접 말하겠다고 했다.

영어: Sayra said she'd tell the Commander herself.

조건: 깃발 `sayra_will_tell`

- 대화 [camp_sayra_act1/will_tell](../04_Dialogue_Database/camp_sayra_act1.md#node-will_tell) 「네 입으로 말해. 숨기다 들키면 더 아파.」 (설득(매력) DC 13 성공) → [`sayra_will_tell`](../10_World_State_and_Flags/flags_stuv.md#sayra_will_tell) · `data/dialogues/camp_sayra_act1.json:12`

### secret

일지 글: 사이라의 낙인은 우리 입으로 말하지 않기로 했다. 단장에게는 사이라가 정할 일이다.

영어: We won't be the ones to speak of Sayra's mark. Whether to tell the Commander is up to her.

조건: 깃발 `sayra_secret_kept`

- 대화 [camp_sayra_act1/kept](../04_Dialogue_Database/camp_sayra_act1.md#node-kept) 「말하지 마. 네 일이잖아.」 → [`sayra_secret_kept`](../10_World_State_and_Flags/flags_stuv.md#sayra_secret_kept) · `data/dialogues/camp_sayra_act1.json:14`

### origin

일지 글: 사이라는 일곱째 관문 마을에서 자랐다. 15년 전, 관문이 닫히기 직전에 빠져나왔다.

영어: Sayra grew up in the Seventh Gate village. Fifteen years ago she slipped out just before the gate shut.

조건: 깃발 `sayra_told_origin`

- 대화 [camp_sayra_act1/origin](../04_Dialogue_Database/camp_sayra_act1.md#node-origin) 「어디 출신이야?」 → [`sayra_told_origin`](../10_World_State_and_Flags/flags_stuv.md#sayra_told_origin) · `data/dialogues/camp_sayra_act1.json:15`

### face

일지 글: 사이라가 토르방의 얼굴을 뜯어보았다. 그날 문을 닫던 사람은 수염이 없었다고 한다. 아닐 거라고 한다.

영어: Sayra studied Torvan's face. The man who shut the gate that day had no beard, she says. It can't be him, she says.

조건: 깃발 `sayra_recognized_torvan`

- 대화 [camp_sayra_act1/torvan](../04_Dialogue_Database/camp_sayra_act1.md#node-torvan) 「토르방이 일곱째 관문 경비병이었대.」 (조건 [동행: torvan] 그리고 `sayra_told_origin`) → [`sayra_recognized_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_recognized_torvan) · `data/dialogues/camp_sayra_act1.json:16`

### accepted

일지 글: 마로크가 자기 맹세를 어겼다. '번지지 않는 한, 너는 사이라다.'

영어: Marok broke his own oath. 'As long as it doesn't spread, you're Sayra.'

조건: 깃발 `sayra_marok_accepts`

- 대화 [marok_camp/accepts](../04_Dialogue_Database/marok_camp.md#node-accepts) 「숨기려면 숨길 수 있었어요. 제 발로 와서 당신한테 제일 먼저 보인 거예요.」 (조건 [동행: sayra] 그리고 꺼짐(`sayra_marok_accepts`) 그리고 꺼짐(`sayra_exiled`) 그리고 `sayra_will_tell`; 설득(매력) DC 12 성공) → [`sayra_marok_accepts`](../10_World_State_and_Flags/flags_stuv.md#sayra_marok_accepts) · `data/dialogues/marok_camp.json:27`

### exiled

일지 글: 마로크가 사이라를 야영지에서 내보냈다.

영어: Marok sent Sayra away from the camp.

조건: 깃발 `sayra_exiled`

- 대화 [marok_camp/exiled](../04_Dialogue_Database/marok_camp.md#node-exiled) 「숨기려면 숨길 수 있었어요. 제 발로 와서 당신한테 제일 먼저 보인 거예요.」 (조건 [동행: sayra] 그리고 꺼짐(`sayra_marok_accepts`) 그리고 꺼짐(`sayra_exiled`) 그리고 `sayra_will_tell`; 설득(매력) DC 12 실패) → [`sayra_exiled`](../10_World_State_and_Flags/flags_stuv.md#sayra_exiled) · `data/dialogues/marok_camp.json:30`

### let_go

일지 글: 관문 앞에서 사이라가 말했다. 리네의 손을 놓은 것이 자신이라고.

영어: Before the gate, Sayra said it: she was the one who let go of Rine's hand.

조건: 깃발 `sayra_let_go_revealed`

- 대화 [sayra_gate/know](../04_Dialogue_Database/sayra_gate.md#node-know) 「아는 애야?」 → [`sayra_let_go_revealed`](../10_World_State_and_Flags/flags_stuv.md#sayra_let_go_revealed) · `data/dialogues/sayra_gate.json:52`
- 시뮬레이션에서 켜짐: x_walk

### forgiven

일지 글: 토르방: '손을 놓은 건 네가 아니다. 문을 닫은 건 나다.'

영어: Torvan: 'It wasn't you who let go. It was me who shut the gate.'

조건: 깃발 `sayra_forgiven`

- 대화 [sayra_gate/forgive](../04_Dialogue_Database/sayra_gate.md#node-forgive) 「토르방, 그 손을 놓게 만든 건 당신이 닫던 문이에요.」 (조건 [동행: torvan]; 설득(매력) DC 14 성공) → [`sayra_forgiven`](../10_World_State_and_Flags/flags_stuv.md#sayra_forgiven) · `data/dialogues/sayra_gate.json:130`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)

### told_torvan

일지 글: 사이라가 토르방에게 리네의 손을 놓은 이야기를 했다.

영어: Sayra told Torvan that she had let go of Rine's hand.

조건: 깃발 `sayra_confessed_torvan`

- 대화 [sayra_gate/forgive](../04_Dialogue_Database/sayra_gate.md#node-forgive) 「토르방, 그 손을 놓게 만든 건 당신이 닫던 문이에요.」 (조건 [동행: torvan]; 설득(매력) DC 14 성공) → [`sayra_confessed_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_torvan) · `data/dialogues/sayra_gate.json:126`
- 대화 [sayra_gate/cold](../04_Dialogue_Database/sayra_gate.md#node-cold) 「토르방, 그 손을 놓게 만든 건 당신이 닫던 문이에요.」 (조건 [동행: torvan]; 설득(매력) DC 14 실패) → [`sayra_confessed_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_torvan) · `data/dialogues/sayra_gate.json:148`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)

### told_me

일지 글: 사이라가 우리에게 그날 이야기를 했다. 관문이 닫힐 때 리네의 손을 놓았다고. 15년 만에 꺼낸 말이다.

영어: Sayra told us about that day. When the gate was closing, she let go of Rine's hand. It took her fifteen years to say it.

조건: 깃발 `sayra_confessed_player`

- 대화 [sayra_gate/comfort](../04_Dialogue_Database/sayra_gate.md#node-comfort) 「네 잘못 아니야.」 → [`sayra_confessed_player`](../10_World_State_and_Flags/flags_stuv.md#sayra_confessed_player) · `data/dialogues/sayra_gate.json:162`
- 시뮬레이션에서 켜짐: x_walk

### kept_rine

일지 글: 사이라가 리네의 손을 놓은 일은 덮어 두기로 했다. 토르방은 모른다.

영어: We agreed to say nothing about Sayra letting go of Rine's hand. Torvan doesn't know.

조건: 깃발 `sayra_kept_rine_secret`

- 대화 [sayra_gate/kept](../04_Dialogue_Database/sayra_gate.md#node-kept) 「아무한테도 말 안 할게.」 → [`sayra_kept_rine_secret`](../10_World_State_and_Flags/flags_stuv.md#sayra_kept_rine_secret) · `data/dialogues/sayra_gate.json:176`

### oath

일지 글: 마로크의 마지막 명령: 해에 손을 뻗는 자를 쏘아라. 사이라가 활을 들기로 했다.

영어: Marok's last order: shoot whoever reaches for the sun. Sayra will carry the bow.

조건: 깃발 `sayra_took_oath`

- 대화 [camp_sayra_act3/oath](../04_Dialogue_Database/camp_sayra_act3.md#node-oath) 「명령이잖아. 지켜도 돼.」 (조건 꺼짐(`dead_marok`)) → [`sayra_took_oath`](../10_World_State_and_Flags/flags_stuv.md#sayra_took_oath) · `data/dialogues/camp_sayra_act3.json:15`
- 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk

### cloak — 완료

일지 글: 사이라가 재 망토를 불에 던졌다.

영어: Sayra threw her ash-dyed cloak into the fire.

조건: 깃발 `sayra_cast_cloak`

- 대화 [camp_sayra_act3/cast](../04_Dialogue_Database/camp_sayra_act3.md#node-cast) 「태워 버려.」 (조건 꺼짐(`dead_marok`)) → [`sayra_cast_cloak`](../10_World_State_and_Flags/flags_stuv.md#sayra_cast_cloak) · `data/dialogues/camp_sayra_act3.json:16`

### lowered — 완료

일지 글: 꼭대기에서 사이라가 활을 놓았다. '오늘은 활을 놓네.'

영어: At the summit, Sayra let go of her bow. 'Today I let go of a bow.'

조건: 깃발 `sayra_lowered_bow`

- 대화 [sayra_last/lower](../04_Dialogue_Database/sayra_last.md#node-lower) 「사이라. 나는 끝을 남길 거야. 믿어 줘.」 (설득(매력) DC 16 성공) → [`sayra_lowered_bow`](../10_World_State_and_Flags/flags_stuv.md#sayra_lowered_bow) · `data/dialogues/sayra_last.json:79`

### fought — 완료

일지 글: 꼭대기에서 사이라가 시위를 놓았다.

영어: At the summit, Sayra loosed.

조건: 깃발 `sayra_fought_last`

- 대화 [sayra_last/fight](../04_Dialogue_Database/sayra_last.md#node-fight) 「사이라. 나는 끝을 남길 거야. 믿어 줘.」 (설득(매력) DC 16 실패) → [`sayra_fought_last`](../10_World_State_and_Flags/flags_stuv.md#sayra_fought_last) · `data/dialogues/sayra_last.json:93`

### end_oath_set — 완료

일지 글: 사이라는 끝내 시위를 당기지 않았다. 해가 졌다.

영어: Sayra never had to draw. The sun set.

조건: (깃발 `sayra_took_oath` 그리고 깃발 `world_sun_set`)

- 대화 [camp_sayra_act3/oath](../04_Dialogue_Database/camp_sayra_act3.md#node-oath) 「명령이잖아. 지켜도 돼.」 (조건 꺼짐(`dead_marok`)) → [`sayra_took_oath`](../10_World_State_and_Flags/flags_stuv.md#sayra_took_oath) · `data/dialogues/camp_sayra_act3.json:15`
- 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk
- 대화 [last_bell/free_fell](../04_Dialogue_Database/last_bell.md#node-free_fell) 「(해가 지게 둔다)」 (조건 `act3_vesperon_fell`) → [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) · `data/dialogues/last_bell.json:110`
- 대화 [last_bell/free_yielded](../04_Dialogue_Database/last_bell.md#node-free_yielded) 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」 (조건 `act3_vesperon_yielded`) → [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) · `data/dialogues/last_bell.json:128`
- 대화 [last_bell/keep](../04_Dialogue_Database/last_bell.md#node-keep) 「(손가락을 편다. 끝을 남긴다)」 (조건 `act3_claimed_seat` 그리고 `mark_spread_3`) → [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) · `data/dialogues/last_bell.json:175`
- 대화 [last_bell/rewritten](../04_Dialogue_Database/last_bell.md#node-rewritten) 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」 (조건 `bruna_mantle_taken` 그리고 `isern_reversed_calc`) → [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) · `data/dialogues/last_bell.json:229`
- 대화 [last_bell/shatter](../04_Dialogue_Database/last_bell.md#node-shatter) 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」 → [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) · `data/dialogues/last_bell.json:247`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, leave, min, min_fight, seat, side, side_fight, solo, talk, x_rite

### end_oath_endless — 완료

일지 글: 사이라는 명령을 품은 채 저녁 속에 남았다.

영어: Sayra stayed in the evening, still carrying the order.

조건: (깃발 `sayra_took_oath` 그리고 깃발 `world_endless`)

- 대화 [camp_sayra_act3/oath](../04_Dialogue_Database/camp_sayra_act3.md#node-oath) 「명령이잖아. 지켜도 돼.」 (조건 꺼짐(`dead_marok`)) → [`sayra_took_oath`](../10_World_State_and_Flags/flags_stuv.md#sayra_took_oath) · `data/dialogues/camp_sayra_act3.json:15`
- 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk
- 대화 [gnomon_threshold/away](../04_Dialogue_Database/gnomon_threshold.md#node-away) 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 → [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) · `data/dialogues/gnomon_threshold.json:69`
- 대화 [last_bell/erase](../04_Dialogue_Database/last_bell.md#node-erase) 「(손을 쥔다. 끝을 없앤다)」 (조건 `act3_claimed_seat` 그리고 `mark_spread_3`) → [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) · `data/dialogues/last_bell.json:193`
- 대화 [last_bell/vesperon](../04_Dialogue_Database/last_bell.md#node-vesperon) 「(왕과 함께 당긴다)」 (조건 `act3_sided_with_vesperon`) → [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) · `data/dialogues/last_bell.json:211`
- 시뮬레이션에서 켜짐: king, x_erase, x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `sayra_recognized_torvan`, `sayra_secret_kept`, `sayra_told_origin`, `sayra_will_tell` |
| `cool:sayra` | `sayra_recruited` |
| [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok) | `sayra_cast_cloak`, `sayra_took_oath` |
| [`sayra_exiled`](../10_World_State_and_Flags/flags_stuv.md#sayra_exiled) | `sayra_marok_accepts` |
| [`sayra_let_go_revealed`](../10_World_State_and_Flags/flags_stuv.md#sayra_let_go_revealed) | `sayra_confessed_player`, `sayra_confessed_torvan`, `sayra_forgiven`, `sayra_kept_rine_secret` |
| [`sayra_marok_accepts`](../10_World_State_and_Flags/flags_stuv.md#sayra_marok_accepts) | `sayra_exiled` |

## 결과가 바꾸는 것

**`sayra_recruited`** (단계 joined)

- 에필로그 `sayra` — 에필로그 묶음 sayra

**`sayra_will_tell`** (단계 will_tell)

- 대화 [marok_camp/sayra](../04_Dialogue_Database/marok_camp.md#node-sayra) 선택지 1 — 선택지 조건

**`sayra_told_origin`** (단계 origin)

- 대화 [camp_sayra_act1/greet](../04_Dialogue_Database/camp_sayra_act1.md#node-greet) 선택지 4 — 선택지 조건

**`sayra_marok_accepts`** (단계 accepted)

- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 6 — 선택지 조건
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 에필로그 `sayra/sayra_4` — 에필로그 장면

**`sayra_exiled`** (단계 exiled)

- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 에필로그 `sayra/sayra_6` — 에필로그 장면
- 사건 장부 `d_sayra_exiled` — 사건 장부

**`sayra_let_go_revealed`** (단계 let_go)

- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [sayra_last/greet](../04_Dialogue_Database/sayra_last.md#node-greet) 선택지 2 — 선택지 조건

**`sayra_forgiven`** (단계 forgiven)

- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 2 — 선택지 조건
- 에필로그 `sayra/sayra_3` — 에필로그 장면

**`sayra_confessed_torvan`** (단계 told_torvan)

- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 3 — 선택지 조건

**`sayra_confessed_player`** (단계 told_me)

- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건

**`sayra_kept_rine_secret`** (단계 kept_rine)

- 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 4 — 선택지 조건

**`sayra_took_oath`** (단계 oath)

- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 시작 노드 갈림(after_oath)
- 대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) — 이어지는 장면 조건

**`sayra_cast_cloak`** (단계 cloak)

- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 시작 노드 갈림(after_cast)

**`sayra_fought_last`** (단계 fought)

- [해시계탑](../02_World_and_Maps/gnomon.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra_foe`) — 인물·적 등장 조건
- 에필로그 `sayra/sayra_1` — 에필로그 장면
- 에필로그 `sayra/sayra_2` — 에필로그 장면
- 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함)

**`sayra_took_oath`** (단계 end_oath_set)

- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 시작 노드 갈림(after_oath)
- 대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) — 이어지는 장면 조건

**`world_sun_set`** (단계 end_oath_set)

- 컷신 `gnomon_last_light`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건
- 에필로그 `regions/mill` — 에필로그 장면
- 에필로그 `byroads/fenel_mother` — 에필로그 장면
- 에필로그 `byroads/fenel_name` — 에필로그 장면
- 에필로그 `byroads/orel_beds` — 에필로그 장면
- 에필로그 `torvan/torvan_1` — 에필로그 장면
- 에필로그 `torvan/torvan_4` — 에필로그 장면
- 에필로그 `torvan/torvan_7` — 에필로그 장면
- 에필로그 `tis/tis_4` — 에필로그 장면
- 에필로그 `tis/tis_5` — 에필로그 장면
- 에필로그 `isern/isern_1` — 에필로그 장면
- 에필로그 `isern/isern_4` — 에필로그 장면
- 에필로그 `bruna/bruna_2` — 에필로그 장면
- 에필로그 `bruna/bruna_4` — 에필로그 장면
- 에필로그 `leonic/leonic_1` — 에필로그 장면
- 에필로그 `leonic/leonic_3` — 에필로그 장면
- 에필로그 `sayra/sayra_1` — 에필로그 장면
- 에필로그 `sayra/sayra_3` — 에필로그 장면
- 에필로그 `sayra/sayra_4` — 에필로그 장면
- 에필로그 `sayra/sayra_5` — 에필로그 장면
- 에필로그 `orso/orso_1` — 에필로그 장면
- 에필로그 `orso/orso_3` — 에필로그 장면
- 에필로그 `orso/orso_4` — 에필로그 장면
- 에필로그 `orso/orso_5` — 에필로그 장면
- 에필로그 `iren/iren_1` — 에필로그 장면
- 에필로그 `iren/iren_6_haskin` — 에필로그 장면
- 에필로그 `iren/iren_6` — 에필로그 장면
- 에필로그 `iren/iren_8` — 에필로그 장면
- 에필로그 `iren/iren_9` — 에필로그 장면
- 에필로그 `iren/iren_10` — 에필로그 장면
- 에필로그 `love_torvan/love_torvan_sun` — 에필로그 장면
- 에필로그 `love_tis/love_tis_sun` — 에필로그 장면
- 에필로그 `love_isern/love_isern_sun` — 에필로그 장면
- 에필로그 `love_bruna/love_bruna_sun` — 에필로그 장면
- 에필로그 `love_leonic/love_leonic_sun` — 에필로그 장면
- 에필로그 `love_iren/love_iren_sun` — 에필로그 장면
- 에필로그 `love_sayra/love_sayra_sun` — 에필로그 장면
- 에필로그 `love_orso/love_orso_sun` — 에필로그 장면
- 코드 `epilogue` — 에필로그 시작(엔진)

**`sayra_took_oath`** (단계 end_oath_endless)

- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 시작 노드 갈림(after_oath)
- 대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) — 이어지는 장면 조건

**`world_endless`** (단계 end_oath_endless)

- 컷신 `gnomon_endless`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건
- 에필로그 `regions/house_grows` — 에필로그 장면
- 에필로그 `regions/seventh_post` — 에필로그 장면(꺼져 있어야 함)
- 에필로그 `torvan/torvan_5` — 에필로그 장면
- 에필로그 `torvan/torvan_8` — 에필로그 장면
- 에필로그 `tis/tis_2` — 에필로그 장면
- 에필로그 `tis/tis_3` — 에필로그 장면
- 에필로그 `tis/tis_6` — 에필로그 장면
- 에필로그 `isern/isern_5` — 에필로그 장면
- 에필로그 `isern/isern_6` — 에필로그 장면
- 에필로그 `bruna/bruna_3` — 에필로그 장면
- 에필로그 `bruna/bruna_5` — 에필로그 장면
- 에필로그 `leonic/leonic_5` — 에필로그 장면
- 에필로그 `orso/orso_6` — 에필로그 장면
- 에필로그 `love_torvan/love_torvan_endless` — 에필로그 장면
- 에필로그 `love_tis/love_tis_endless` — 에필로그 장면
- 에필로그 `love_isern/love_isern_endless` — 에필로그 장면
- 에필로그 `love_bruna/love_bruna_endless` — 에필로그 장면
- 에필로그 `love_leonic/love_leonic_endless` — 에필로그 장면
- 에필로그 `love_iren/love_iren_endless` — 에필로그 장면
- 에필로그 `love_sayra/love_sayra_endless` — 에필로그 장면
- 에필로그 `love_orso/love_orso_endless` — 에필로그 장면
- 에필로그 `last/endless` — 에필로그 장면
- 코드 `epilogue` — 에필로그 시작(엔진)

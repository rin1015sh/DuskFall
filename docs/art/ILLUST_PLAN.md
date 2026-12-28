# 일러스트·컷신 기획과 프롬프트 (2026-12-27)

그림은 사용자가 ChatGPT로 **매끄러운 채색 그림**을 뽑고, 게임이 도트로 바꿔 쓴다. 장치는 이미 돌아간다 — 그림 파일이 들어오면 그 자리에 저절로 나오고, 없으면 지금처럼 지나간다.
자리와 움직임은 `data/content/plates.json`, 화면은 `scenes/ui/plate_view.gd`, 구현 설명은 [ui.md](../tech/ui.md)의 "장면 일러스트".

## 1. 화면에서 이렇게 보인다

1. 대화가 시작되면 일러스트가 탐험 화면을 통째로 덮고, 1.1초 동안 그림만 보인다.
2. 대화창과 위쪽 서술 띠가 그 위에 떠오른다. 그림은 뒤에서 천천히 흐르고(pan) 꽃잎·재·눈 같은 것이 떠다닌다(air).
3. 대화가 끝나거나 다음 그림이 열리면 걷힌다. 컷신에서는 자막 뒤에 깔린다.

그림은 720×480도트(3:2)이고, 16:9 화면에는 가운데 640×360, 아이패드(4:3)에는 640×480이 보인다. 남는 가장자리는 그림이 흐르는 여유다.

**대화창이 덮는 자리: 가로 23~77%, 아래 45%.** 얼굴·손·중요한 물건은 위쪽 절반이나 왼쪽·오른쪽 끝 삼분의 일에 둔다. 말하는 이의 초상이 대화창 왼쪽 위에 조금 더 올라온다.

## 2. 장비가 바뀌는 문제

| 누구 | 그림에서 | 까닭 |
| --- | --- | --- |
| 주인공 | **그리지 않는다.** 손은 색 없는 실루엣, 전신은 게임이 세운다(cast) | 종족·피부·장비가 모두 다르다 |
| 동료 | 옷을 그리지 않는다. 맨손·벽 그림자·커튼에 비친 윤곽만 | 얼굴은 정해져 있지만 장비가 바뀐다 |
| 적·이야기 인물 | 마음껏 그린다 | 차림이 늘 같다 |

**cast**: 그림의 빈 땅에 지금 장비를 입은 게임 인형이 뒷모습으로 선다. 그림과 같은 도트 크기로 그리고 그림의 빛 색으로 물들인다. 없는 동료·쓰러진 동료 자리는 빈다. 그래서 프롬프트의 "empty, no people" 자리는 꼭 비어 있어야 한다.
가장 크게 쓰는 곳이 `mirror_self`다. 거울만 그려 두면 게임이 지금의 나를 거울 앞과 거울 속에 세운다.

## 3. 만드는 법

1. ChatGPT에 **공통 프롬프트 + 장면 프롬프트**를 함께 넣는다. 크기는 가로 1536×1024.
2. 첨부: 화풍 기준으로 메인 메뉴 원화 `tools/art/src/title_key_art.png`, 인물이 나오면 `docs/art/illust_refs/<참고>.png`("이 인물의 머리·수염·체격·옷 모양을 따라 달라"고 쓴다. 망토는 참고 그림에서 모두 남색으로 보이는데, 색은 프롬프트의 글이 맞다). 첫 그림이 마음에 들면 다음부터는 그 그림도 첨부해 화풍을 맞춘다.
3. 고르는 눈: ① 작게 줄여도(가로 200픽셀) 무슨 장면인지 보이는가 ② 아래 가운데가 비었는가(검은 상자가 아니라 이어지는 땅이어야 한다) ③ 글자·서명이 없는가 ④ 손가락 수.
4. 그림을 id 이름으로 이 대화에 올려 주면 변환은 내가 한다. 직접 하려면:

```bash
python3 tools/art/make_illust.py <원화.png> --id=<id> --sheet=<견줘 보기.png>
```

```bash
godot --headless --path . --import
```

보기는 `--plate=<id>`, 그림이 없는 자리까지 구도 틀로 보며 놀기는 `--plate_guide`.
앞에 겹칠 그림(난간·꽃가지)이 있으면 초록(#00ff00) 배경으로 따로 뽑아 `--front`를 붙인다. 뒤 그림보다 조금 빨리 흘러 깊이가 생긴다.

### 공통 프롬프트 (모든 장면 앞에 붙인다)

```text
Fantasy game story illustration, smooth digital painting, NOT pixel art. Landscape 3:2, 1536x1024.
Big clear shapes with strong dark silhouettes, three or four value steps per material, crisp edges, little fine detail. No grain, no texture noise, no blur, no bokeh, no lens flare.
World: a kingdom where the sun stopped half below the horizon fifteen years ago. Low amber light, long violet shadows.
Palette: amber gold #E8A84A, dusk plum #5A3A4E, slate blue #3A4460, bone #E4D8C0, near-black brown #1E1618.
Composition: one continuous painted scene that fills the whole canvas edge to edge. Faces, hands and important objects sit in the upper half or in the left and right thirds. The lower centre is a quiet part of the same place: the same floor, grass, water or stone, painted with the same light, perspective and brushwork, running unbroken to the bottom edge, only simpler and with no objects on it. Light fades gradually, with no straight-edged dark areas.
No text, no letters, no signature, no border.
Scene:
```

### 아래에 검은 사각형이 생기면

옛 공통 프롬프트(2026-12-28 전)의 "대화창이 아래 45%를 덮는다"를 생성기가 진짜 상자로 그린 것이다. 위의 새 공통 프롬프트로 다시 뽑는다. 이미 뽑은 그림이 마음에 들면 그 그림을 첨부하고 아래처럼 고쳐 달라고 한다. 프롬프트에 dialogue box·UI·panel 같은 낱말을 넣지 않는다("넣지 말라"고 써도 그리는 일이 있다).

```text
Keep this picture exactly as it is: same characters, composition, colours and light. Only repaint the flat dark rectangle at the bottom. Continue the ground of the scene through that area down to the bottom edge, with the same perspective, light and brushwork, quiet and simple, blending seamlessly into its surroundings.
```

## 4. 일러스트 37장

A = 먼저(이야기의 뼈대 13장), B = 우두머리전(13장), C = 여유가 되면(11장).

| 급 | id | 장면 | 언제 | 인형 | 떠다니는 것 |
| --- | --- | --- | --- | --- | --- |
| A | `brand_hand` | 손등의 반쪽 해 | 감방 첫 장면(또는 골짜기 도착) | — | 빛 먼지 |
| A | `first_dream` | 꿈의 정원 | 첫 꿈 | — | 꽃잎 |
| A | `tithe_night` | 헌납의 밤 | 오드릭과 대화 | — | 빛 먼지 |
| A | `border` | 황혼 경계 | 경계를 넘는 순간 | 파티 | 빛 먼지 |
| A | `shelter` | 평온한 사람들 | 저녁의 집 지하 | — | 빛 먼지 |
| A | `rine` | 멈춘 아이 | 토르방과 리네 | — | 빛 먼지 |
| A | `anchor_cut` | 끊긴 닻 | 일곱째 닻 | — | 불티 |
| A | `goddess` | 하루를 닫는 손 | 올루네 | — | 빛 먼지 |
| A | `lamplighter` | 마지막 등 | 점등인 | 파티 | — |
| A | `kings_back` | 해를 붙든 왕 | 최종전 도착 컷신 | 파티 | 불티 |
| A | `last_hand` | 왕의 손 | 최종 대화 | — | 불티 |
| A | `ending` | 지는 해 | 일곱 번째 종 | — | 빛 먼지 |
| A | `first_night` | 첫 밤 | 해가 진 뒤 | 파티 | 별 |
| B | `ashcloak_map` | 재망토의 막사 | 마로크와 대화(싸움 전) | — | 재 |
| B | `mother_cap` | 어미버섯 | 굴 우두머리 | 파티 | 빛 먼지 |
| B | `kings_garden` | 왕의 정원 | 베스페론과 첫 만남 | 주인공 | 꽃잎 |
| B | `drowned_bell` | 물에 묻힌 종 | 하겐 | — | 물방울 |
| B | `mirror_gate` | 정오의 문 | 하룬 | — | 빛 먼지 |
| B | `wyvern_nest` | 벼랑의 푸른 어미 | 와이번 둥지 | 파티 | 별 |
| B | `star_heart` | 별심장 | 별심장 파수 | 파티 | 별 |
| B | `warden_lamp` | 간수장의 책상 | 바스크 | — | — |
| B | `giant_on_ice` | 언 강의 거인 | 흐루나 | 파티 | 눈 |
| B | `three_votes` | 세 입의 표결 | 세 입 | — | — |
| B | `last_door` | 해시계탑 정문 | 점등인·오드릭 | — | — |
| B | `mirror_self` | 거울 속의 나 | 해 없는 시험 우두머리 | 주인공 | — |
| B | `iren_blade` | 투명해지는 기사 | 이렌과 결투 | — | 빛 먼지 |
| C | `isern_letter` | 자신에게 쓴 편지 | 이세른의 서랍 | — | 빛 먼지 |
| C | `rine_touch` | 닿은 손 | 리네가 깨어남 | — | 불티 |
| C | `rine_horse` | 나무 말 | 리네를 두고 떠남 | — | — |
| C | `last_watch` | 떨어지는 배 | 선장 오르마 | — | 별 |
| C | `black_hand` | 검은손의 뜨개질 | 카락 | — | 불티 |
| C | `dragon_story` | 이야기 듣는 용 | 이스킬 | — | 눈 |
| C | `stair_mason` | 거인의 돌계단 | 보룬 | — | 빛 먼지 |
| C | `curtain` | 커튼 | 티스와 아버지 | — | — |
| C | `name_loan` | 이름 대부계 | 벨리크 | — | 빛 먼지 |
| C | `arena_page` | 책 속의 투기장 | 기억의 투기장 도착 | — | 재 |
| C | `spare_anchor` | 다섯째 자리 | 예비 닻 | — | 불티 |

### A. 먼저 — 이야기의 뼈대

#### `brand_hand` — 손등의 반쪽 해

- 언제: 감방 첫 장면(또는 골짜기 도착) (`cutscene:cells_wake`, `cutscene:vale_arrive`)
- 구도: 주인공 종족·피부색이 저마다라 손은 색 없는 실루엣. 장갑도 피부도 보이지 않는다. 위쪽 가운데에 손등, 화면 대부분이 어둠.

```text
A left hand raised in total darkness, seen from behind the wrist, back of the hand facing us, fingers slightly curled. The hand is a flat blue-black silhouette with only a thin cold rim light, so no skin colour can be read. On the back of the hand glows a small half-sun mark, like a sun cut by the horizon, ash grey with ember-gold edges. Its light touches only the knuckles. The hand sits in the upper middle of the frame. Faint iron bars far behind, almost lost in the dark. Quiet, uneasy.
```

#### `first_dream` — 꿈의 정원

- 언제: 첫 꿈 (`dream_garden_1:greet`)
- 구도: 손과 꽃이 위쪽 가운데. 얼굴은 턱과 수염까지만. 누구인지 아직 모른다.
- 참고 첨부: `docs/art/illust_refs/vesperon.png`

```text
Close view of an old man's two cupped hands holding one withered flower, in the upper middle of the frame. Honey-coloured backlight from a low half-set sun behind him. His face is cropped off above the white beard and lost in shade. Wine-red shawl, thin gold thread at the cuffs. Dozens of pale petals hang motionless in the air at different depths. Terrace garden far below in soft plum shadow. Tender, a little wrong.
```

#### `tithe_night` — 헌납의 밤

- 언제: 오드릭과 대화 (`tithe_night:greet`)
- 구도: 밧줄이 왼쪽 위에서 오른쪽 아래로 화면을 가른다. 오드릭 얼굴은 왼쪽 위 삼분점, 줄 선 사람들은 오른쪽으로 멀어진다.
- 참고 첨부: `docs/art/illust_refs/odric_vartan.png`

```text
Night on a muddy road. On the left, waist up, a lean nobleman with swept black hair and a pointed goatee, dark red coat with high collar, steel breastplate, thin gold chain, maroon cloak, holding a torch and smiling politely. A single long rope runs diagonally from his side across the picture to the right, tied to the wrists of twelve plainly dressed villagers walking away in a line. The last villager smiles at his neighbour. Behind them an immense vertical wall of still, cold golden light rises out of the frame. Warm torchlight in front, pale gold behind.
```

#### `border` — 황혼 경계

- 언제: 경계를 넘는 순간 (`border_threshold:cross`)
- 구도: 지평선은 위에서 55% 자리. 그 바로 위 가운데에 손톱만 한 파티 인형이 선다(비워 둔다).

```text
An immense flat plain with a very low horizon. A sheer curtain of still amber light stands across the whole width and rises out of the frame. In front of it, night: blue-black grass, wind-bent. Behind it, through the light like through water, an endless golden evening with a half-set sun, ruined towers and motionless birds. In the middle, just in front of the curtain, a small bare patch of trodden ground, empty, no people anywhere. The scale should feel crushing.
```

#### `shelter` — 평온한 사람들

- 언제: 저녁의 집 지하 (`abbess_serei:shelter`)
- 구도: 소실점은 위 가운데. 세레이는 오른쪽 삼분점에서 옷깃을 바로잡는다.
- 참고 첨부: `docs/art/illust_refs/serei_dahm.png`

```text
A long vaulted cellar in milky light. Two rows of standing people run toward a vanishing point in the upper middle, all perfectly still, dressed in ordinary travelling clothes, their skin turned to pale translucent amber. The farther back, the more transparent they are, until the wall shows through them. On the right, waist up, a gentle elderly abbess with white hair in a bun, cream robe and shawl with gold trim, holding one small lamp, straightens the collar of a frozen man with a practised hand. She is smiling. Kind, and deeply wrong.
```

#### `rine` — 멈춘 아이

- 언제: 토르방과 리네 (`torvan_rine:greet`)
- 구도: 두 손이 만나기 직전. 리네는 왼쪽 위, 토르방은 손과 소매 끝 없는 팔뚝까지만(옷이 바뀐다).

```text
Extreme close composition of two hands almost touching, in the upper middle of the frame. From the left, the small outstretched hand and face of a five-year-old girl with brown hair and a red-brown dress, frozen into glowing translucent amber, ribbon stopped in mid-air. From the right, only the rough scarred hand and bare weathered forearm of a man reaching toward her. A finger's width of space between the fingertips, and the half-set sun sits exactly in that gap. A gate of dark timber behind. Restrained, no tears shown.
```

#### `anchor_cut` — 끊긴 닻

- 언제: 일곱째 닻 (`seventh_anchor:cut`)
- 구도: 세로 빛줄기가 화면 가운데를 가른다. 카스 얼굴은 왼쪽 위. 이 그림만 아래까지 천천히 내려간다.

```text
Top of a gate tower at dusk. A thick vertical shaft of golden light has just snapped in the middle; the upper half recoils into the sky like a cut rope, the lower half scatters into sparks. On the left, a young soldier in an old royal guard uniform, about twenty-five, closes his eyes with relief as the amber colour drains from his face. Far below on the right, a village hanging from the wall by chains, tiny lamps being lit. The sky shifts from gold to violet from the break outward.
```

#### `goddess` — 하루를 닫는 손

- 언제: 올루네 (`olune_last:greet`)
- 구도: 아래에서 위로 올려다본다. 위쪽에 거대한 돌 얼굴, 가운데에 든 손 하나.

```text
Inside a half-flooded chapel, looking up. A colossal stone face of an old woman fills the upper part of the picture, eyes half open, unable to sleep; her stone arms curve down both sides like the walls of the nave. In the middle distance on a small bed lies the same old woman at human size, one hand raised in the air as if holding a door handle. A single small bronze bell hangs near the hand and is the only warm thing in the grey-blue picture. Still water reflecting everything.
```

#### `lamplighter` — 마지막 등

- 언제: 점등인 (`lamplighter_bells:greet`)
- 구도: 화면의 9할이 어둠. 등은 오른쪽 위. 왼쪽 아래에 파티 인형 자리.
- 참고 첨부: `docs/art/illust_refs/lamplighter.png`

```text
Almost completely dark. A row of dead street lamps recedes along a hill road from the left toward the upper right. Only the last lamp is lit. Under it stands an unnaturally tall, thin man in a dark robe with an ochre stole, long pale hair, face like a kind skull, two small amber eyes. His shadow stretches all the way back to us, longer than the road. Far behind, the outline of a city wall and one great tower with the half sun behind it. The lower left is empty black road.
```

#### `kings_back` — 해를 붙든 왕

- 언제: 최종전 도착 컷신 (`cutscene:gnomon_king`)
- 구도: 해가 위 절반을 채운다. 왕은 가운데에서 두 팔을 벌린 뒷모습. 왼쪽 아래에 파티 인형 자리.
- 참고 첨부: `docs/art/illust_refs/vesperon.png`

```text
The top of a colossal sundial tower. The half-set sun fills the upper half of the picture, enormous, close enough to touch. In front of it, seen from behind, an old king with long white hair and a wine-purple cloak stands at the tip of the bronze gnomon with both arms stretched toward the sun, holding it. The needle's hard shadow runs down the middle of the picture toward us. Embers blowing upward, city far below. The lower left is an empty stone dial. Majestic and exhausted.
```

#### `last_hand` — 왕의 손

- 언제: 최종 대화 (`vesperon_last:greet`)
- 구도: 아주 가까이. 손가락 사이로 빛이 새는 자리가 위 가운데.
- 참고 첨부: `docs/art/illust_refs/vesperon.png`

```text
Extreme close-up of an old man's two trembling hands gripping the edge of the sun itself, as if holding a door shut. The light bursts between the thin fingers and the bones show faintly red through the skin. Wine-purple sleeves with worn gold thread. Burnt, cracked nails. The upper middle is brightest; everything else falls to deep plum. No face.
```

#### `ending` — 지는 해

- 언제: 일곱 번째 종 (`last_bell:greet`)
- 구도: brand_hand를 뒤집은 구도. 손은 색 없는 실루엣.

```text
A left hand, seen from behind, reaches out toward a setting sun, in the upper middle of the frame. The hand is a flat dark silhouette, no skin colour, no sleeve visible. The half-sun mark on its back lines up exactly with the real sun, and together they make one whole circle. The sun is finally sinking; long shadows run toward us; the sky goes from amber to violet to the first deep blue at the top. Same framing as the attached picture but mirrored, and full of light instead of darkness.
```

#### `first_night` — 첫 밤

- 언제: 해가 진 뒤 (`cutscene:gnomon_last_light`)
- 구도: 하늘이 7할. 위에서 아래로 천천히 내려오면 성벽 위 가운데에 작은 파티 인형(비워 둔다).

```text
The first real night in fifteen years. The upper two thirds are a vast clear sky crowded with stars and one thin moon. Below, a sleeping city of roofs around a dark sundial tower, and window lamps being lit one by one. In the middle foreground runs a low city wall with an empty flat walkway, no people. Cool blues, a few warm points of light, a last violet line on the horizon. Peaceful.
```


### B. 우두머리전

#### `ashcloak_map` — 재망토의 막사

- 언제: 마로크와 대화(싸움 전) (`marok_camp:greet`)
- 구도: 마로크는 오른쪽, 지도와 등불은 가운데 위. 그림자가 천막 벽에 크다.
- 참고 첨부: `docs/art/illust_refs/marok_els.png`

```text
Inside a grey canvas tent dusted with ash. On the right, waist up, an old knight with swept grey hair and a long grey beard, scarred cheek, dark plate armour with large worn pauldrons, ash-grey cloak. He leans over a campaign table and places a small stone on a map. Seven stones, one has fallen over. A single oil lamp in the upper middle throws his huge shadow on the tent wall to the left. Two hooded grey-cloaked figures stand at the tent flap. Fine ash drifting in the lamplight.
```

#### `mother_cap` — 어미버섯

- 언제: 굴 우두머리 (`gw_mother:greet`)
- 구도: 갓은 위 절반을 채운다. 왼쪽 아래에 파티 인형이 선다(비워 둔다).
- 참고 첨부: `docs/art/illust_refs/mother_cap.png`

```text
A low cavern filled by one enormous crimson mushroom cap, wide as a house, swelling as if it breathes. Under the rim, in the dark gills, half a dozen sleepy pale-yellow eyes of different sizes look down at us. Two root-like clawed arms rest on the cavern floor at the sides. Small sleeping goblins curl among normal mushrooms on the right. Slow glowing spores. The lower left corner is empty dark ground with nothing on it. Dreamlike, not gory.
```

#### `kings_garden` — 왕의 정원

- 언제: 베스페론과 첫 만남 (`garden_vesperon:greet`)
- 구도: first_dream과 같은 정원, 더 바랜 색. 왕은 오른쪽 위에서 돌아본다. 왼쪽 아래에 주인공 인형 자리.
- 참고 첨부: `docs/art/illust_refs/vesperon.png`

```text
A terrace garden floating in the evening sky, petals hanging still in the air. On the right, beside a worn stone chair, an old king turns to look at us: long white hair, full white beard, thin gold circlet, calm amber eyes, reddish-brown robe, wine-purple cloak with a gold-trimmed shawl. He looks like a kind grandfather. Faded, sun-bleached colours. Broken marble edge and open sky below. The lower left is an empty paved path, no people.
```

#### `drowned_bell` — 물에 묻힌 종

- 언제: 하겐 (`db_hagen:greet`)
- 구도: 종은 오른쪽 위에 기울고, 노인의 힘 준 등과 팔이 왼쪽 위로 뻗는다.
- 참고 첨부: `docs/art/illust_refs/hagen_rote.png`

```text
The bottom of a drowned pit, green-black water to the knees. A bronze bell twice the height of a man leans on its side in the upper right. A gaunt, waterlogged old bell-founder with grey-green skin, long pale hair and beard, pale glowing eyes, leans back with his whole weight, both hands gripping the clapper to keep it from striking. His heels have worn two grooves in the stone. Shafts of dim light from far above, slow bubbles.
```

#### `mirror_gate` — 정오의 문

- 언제: 하룬 (`nh_harun:greet`)
- 구도: 빛기둥은 가운데 위에서 돌판으로. 하룬은 왼쪽 위.
- 참고 첨부: `docs/art/illust_refs/abbot_harun.png`

```text
A round chamber lined with dozens of tilted bronze mirrors, all throwing their beams onto one stone slab in the upper middle, so bright it is almost white. On the left, waist up, an abbot in pale yellow vestments and golden cloak, short light-brown beard, dark rings under sleepless eyes, smiles warmly and gestures for us to put a hand on the slab. Black soot in the shape of a hand on the stone. Too much light, hard shadows.
```

#### `wyvern_nest` — 벼랑의 푸른 어미

- 언제: 와이번 둥지 (`nh_wyvern:greet`)
- 구도: 날개가 위 절반을 덮는다. 오른쪽 아래에 파티 인형 자리.
- 참고 첨부: `docs/art/illust_refs/noonhold_wyvern.png`

```text
A nest of broken beams on a cliff edge high above clouds. A slate-blue wyvern mother spreads both wings so they cover the upper half of the picture and block the sun, its light glowing through the membranes. Her body is curled around an empty hollow where eggs used to lie. A broken arrow shaft sticks out of her side. Head lowered toward us, wary, not attacking. The lower right is bare rock, empty.
```

#### `star_heart` — 별심장

- 언제: 별심장 파수 (`sw_warden:greet`)
- 구도: 거인은 가운데 위에서 역광. 왼쪽 아래에 파티 인형 자리.
- 참고 첨부: `docs/art/illust_refs/heart_warden.png`

```text
A dark engine room inside a wrecked sky-ship. In the upper middle floats a cracked sphere of blue starlight as big as a cart. In front of it, back-lit so it is nearly a silhouette, stands a huge blocky iron golem with thick arms and a small helmet-like head, two pale round eyes, seams glowing blue. Broken plates of star-metal on the floor. The lower left is empty deck plating. Cold blue light, deep black shapes.
```

#### `warden_lamp` — 간수장의 책상

- 언제: 바스크 (`lg_bask:greet`)
- 구도: 등불이 유일한 빛. 바스크는 오른쪽 위에서 정면을 본다. 빈 의자 등받이는 왼쪽 아래.
- 참고 첨부: `docs/art/illust_refs/lg_bask.png`

```text
A stone office deep underground with a single lamp on a desk. Behind the desk on the upper right sits a broad old prison warden, grey full beard, weary amber eyes that look straight at us, dark plate armour under a rust-brown cloak, a great iron hammer leaning on the wall within reach. A ring of keys, twenty tally marks, a second cup already set out. An empty chair on the lower left faces him, its back to us. Everything outside the lamplight is black.
```

#### `giant_on_ice` — 언 강의 거인

- 언제: 흐루나 (`ff_hruna:greet`)
- 구도: 거인은 위 절반을 채우는 언덕. 가운데에 손톱만 한 파티 인형 자리(비워 둔다).
- 참고 첨부: `docs/art/illust_refs/frost_giant.png`

```text
A wide frozen river under a grey-gold sky, snowflakes hanging still. What looks like a snowy hill on the far bank is a kneeling frost giant woman, pale blue skin, white braided hair, furs and rough armour covered with snow. One enormous hand is pressed flat on the ice. She turns only her head to look down at us. Beneath the ice under her palm, faint, the shape of a sleeping giant child. In the middle foreground a small clear patch of ice, empty, no people.
```

#### `three_votes` — 세 입의 표결

- 언제: 세 입 (`gs_chimera:greet`)
- 구도: 세 머리가 위쪽에 부채꼴로. 몸은 아래로 어둠에 잠긴다.
- 참고 첨부: `docs/art/illust_refs/three_mouths.png`

```text
A mountain ledge littered with bones and stolen climbing ropes. A winged chimera fills the upper half: a golden-maned lion head in the middle, stern as a judge; a white goat head on one side chewing a rope; a small red dragon head on the other side whispering behind a claw. The three heads are arguing with one another and only the lion looks at us. Strong readable silhouettes. Dry humour, painted seriously.
```

#### `last_door` — 해시계탑 정문

- 언제: 점등인·오드릭 (`gnomon_gate:greet`)
- 구도: 문은 가운데 위로 솟는다. 점등인 오른쪽, 오드릭 왼쪽.
- 참고 첨부: `docs/art/illust_refs/lamplighter.png`, `docs/art/illust_refs/odric_vartan.png`

```text
The gate of a gigantic sundial tower, its doors rising out of the frame, one great lamp burning above. On the right under the lamp the tall thin lamplighter in dark robe and ochre stole, hands folded. On the left the nobleman with black goatee and dark red coat, his boots caked in red mud, holding a chain that leads to ten kneeling villagers half hidden in shadow. The tower's shadow does not move and frost has whitened the stones under it.
```

#### `mirror_self` — 거울 속의 나

- 언제: 해 없는 시험 우두머리 (`trial_mirror:greet`)
- 구도: 사람을 전혀 그리지 않는다. 게임이 지금 차림의 나를 앞(왼쪽)과 거울 속(가운데)에 세운다.

```text
A dark round stone chamber. In the exact upper middle stands one tall mirror in a plain black iron frame, its glass showing only an empty, slightly brighter blue version of the same room. The floor in front of it is worn smooth. Hundreds of faint handprints on the frame. No people, no reflection of anyone. The lower left floor is empty. Cold slate blue, a thread of gold light from above.
```

#### `iren_blade` — 투명해지는 기사

- 언제: 이렌과 결투 (`iren_last:greet`)
- 구도: 이렌은 오른쪽 위. 뒤는 하얗게 날아간다. (적으로 만난 이렌은 장비가 고정이라 그려도 된다)
- 참고 첨부: `docs/art/illust_refs/iren_foe.png`

```text
Waist-up portrait on the right of a pale, flawless young knight with swept white hair and golden eyes, silver plate armour and a short blue-grey cape. He holds his greatsword upright in both hands. His fingertips have turned to glass and the grip of the sword shows through them. He is crying and polite. Behind him the light of the half-set sun has burnt out to near white; the left side dissolves into brightness.
```


### C. 여유가 되면

#### `isern_letter` — 자신에게 쓴 편지

- 언제: 이세른의 서랍 (`isern_letter:greet`)
- 구도: 사람은 그리지 않는다(이세른의 옷이 바뀐다). 벽의 그림자만 관복 차림. 편지와 촛불은 왼쪽 위.

```text
A scholar's desk seen from slightly above, at night. An opened drawer, one unfolded letter covered in illegible flowing lines, a brass astrolabe, a single candle, all in the upper left. On the plaster wall behind, much larger than life, falls the shadow of a tall long-haired elf in a high-collared court robe. The person casting it is not in the picture. Through a round window on the right, a green copper observatory dome in blue dusk. Candle gold against deep blue.
```

#### `rine_touch` — 닿은 손

- 언제: 리네가 깨어남 (`torvan_rine:woken`)
- 구도: rine과 똑같은 자리·크기. ChatGPT에 앞 그림을 첨부해 "same framing"으로 만든다.

```text
Same framing, same two hands, same gate and sun as the attached picture. Now the fingertips touch. The amber on the girl's hand and cheek is cracking and flying off as small golden flakes, and living skin shows beneath. Her eyes are open, looking up, puzzled. Warmer light on the hands, everything else unchanged.
```

#### `rine_horse` — 나무 말

- 언제: 리네를 두고 떠남 (`torvan_rine:left`)
- 구도: rine과 같은 자리. 토르방의 손은 없다.

```text
Same framing as the attached picture. The girl is still frozen in amber, hand still outstretched. The man is gone. In her stiff little fingers stands a small hand-carved wooden horse with only three legs finished. Long shadow of someone walking away falls across the ground on the right. The sun is a little lower.
```

#### `last_watch` — 떨어지는 배

- 언제: 선장 오르마 (`sw_captain:greet`)
- 구도: 화면 전체가 12도 기운다. 선장은 오른쪽 위 난간.
- 참고 첨부: `docs/art/illust_refs/echo_captain.png`

```text
The deck of a wooden sky-ship at the instant it begins to fall, the whole picture tilted about twelve degrees. On the upper right a woman captain in a long weathered coat grips the rail and shouts an order over her shoulder. Sailors behind her, slightly transparent, eyes reflecting stars that are not there. Ropes, lanterns and a teacup float weightless. Beyond the rail, stars streak upward. Deep blue with a few lamp-gold accents.
```

#### `black_hand` — 검은손의 뜨개질

- 언제: 카락 (`cw_captain:greet`)
- 구도: 우스운 그림. 카락은 오른쪽 위, 털실이 불빛을 받는다.
- 참고 첨부: `docs/art/illust_refs/karak_blackhand.png`

```text
Night beside a glowing charcoal mound. On the upper right a fearsome hobgoblin captain with rust-red skin, pointed ears, dark half-plate and horned iron helmet, hands black with soot to the wrists, is caught in the act of knitting. He is slowly hiding a lumpy grey mitten with two thumbs behind his back and glaring at us. A ball of wool has rolled toward the fire on the left. Sharpened stakes and stacked charcoal sacks behind. Deadpan comedy, painted completely seriously.
```

#### `dragon_story` — 이야기 듣는 용

- 언제: 이스킬 (`ff_iskil:greet`)
- 구도: 용의 머리는 왼쪽 위, 고블린 아이는 앞발에 기대 가운데 위.
- 참고 첨부: `docs/art/illust_refs/iskil.png`

```text
An ice cave full of frozen treasure. A lean young white dragon lies like a cat on heaps of coins sealed in ice, chin on the floor, listening with total attention. A small green goblin child in patched clothes leans on its foreleg with both arms spread wide, in the middle of telling a story. The dragon's pale blue eyes slide sideways toward us, annoyed at the interruption. Cold blues, one warm lantern. Funny and tender.
```

#### `stair_mason` — 거인의 돌계단

- 언제: 보룬 (`gs_borun:greet`)
- 구도: 아주 넓은 하늘. 거인은 오른쪽 위에 무릎 꿇는다.
- 참고 첨부: `docs/art/illust_refs/stone_giant.png`

```text
Above the clouds, a colossal stone stairway climbs toward the half-set sun and stops three steps short. On the upper right a grey stone giant kneels on the last step, carefully tapping a tiny-looking chisel and blowing away the dust. The newest step is paler than the rest. A second, tiny human-sized stair is cut into its side. Birds hanging still far below. Vast, calm, patient.
```

#### `curtain` — 커튼

- 언제: 티스와 아버지 (`tis_last_night:curtain`)
- 구도: 티스는 커튼에 비친 작은 그림자로만(옷이 바뀐다). 침대는 오른쪽.

```text
A narrow poor room with one lamp. A patched curtain divides the picture down the middle and has just been drawn halfway. On the right, an old halfling man in bed blinks and begins to smile. On the left, behind the thin cloth, only the small dark silhouette of his grown daughter, her hand on the curtain's edge. No details of her clothes. Between them a strip of lamplight on the floor. Quiet.
```

#### `name_loan` — 이름 대부계

- 언제: 벨리크 (`nl_belic:greet`)
- 구도: 벨리크는 가운데 위, 서랍 벽이 끝없이 솟는다.
- 참고 첨부: `docs/art/illust_refs/belic.png`

```text
A bank counter in an underground library. Behind it, a huge brown horned devil with folded wings and tiny round spectacles bows politely with one clawed hand on his chest. Behind him a wall of thousands of small drawers climbs out of sight, each with a blank paper label; from some of them a faint glow leaks. A brass number dispenser, a neat stack of contracts, a wilting pot plant. Bureaucratic, courteous, ominous. No readable text anywhere.
```

#### `arena_page` — 책 속의 투기장

- 언제: 기억의 투기장 도착 (`cutscene:memory_arena_arrive`)
- 구도: 책장은 아래로 갈수록 넓다. 왕은 가운데 맨 위의 작은 그림자.

```text
A huge open book lying in darkness, and rising out of its pages a round stone arena. Near the edges the stone turns back into loose ink strokes and drifting scraps of paper. The crowded stands are filled with the same three faces repeated over and over, mouths open. High in the royal box a small figure of a young king raises one hand, black against the light. Ink black and parchment cream with amber light. No readable text.
```

#### `spare_anchor` — 다섯째 자리

- 언제: 예비 닻 (`spare_anchor:greet`)
- 구도: 빛기둥 넷이 위쪽에 부채꼴로, 가운데는 빈 자리.

```text
A round chamber inside a tower. Four people in simple clothes stand with closed eyes inside four vertical shafts of golden light, two on each side. The light streams upward out of their chests. Two of them are already half transparent. In the middle between them a fifth ring on the floor is empty and waiting, a softer light falling on it. Overexposed glow at the top, deep plum shadow below.
```

## 5. 움직이는 컷신

움직임은 그림이 아니라 게임 안에서 만든다. 게임 인형이 연기하므로 장비가 늘 맞고, 그림은 큰 순간 한 장만 끼운다(컷신 줄에 `"plate": "<id>"`, 걷을 때 `"plate": ""`).

### 이미 들어간 것

- **우두머리 등장**: 우두머리 33종이 싸움을 시작할 때 화면 위아래에 띠가 닫히고, 카메라가 다가가고, 우두머리가 파티를 돌아보며 제 동작을 하고, 이름과 한 줄이 뜬다. 누르면 바로 넘어간다. 한 줄과 동작은 `data/content/boss_intros.json`. 여기에 `"plate": "<id>"`를 적으면 이름 뒤에 일러스트가 깔린다.
- **그림이 끼는 컷신 다섯**: 감방에서 깨어남·골짜기 도착(`brand_hand`), 기억의 투기장(`arena_page`), 해시계 꼭대기(`kings_back`), 해가 지는 순간(`first_night`).

### 다음에 만들 것 (그림이 오면 함께 맞춘다)

| 차례 | 컷신 | 샷 | 쓰는 그림 |
| --- | --- | --- | --- |
| 1 | 일곱째 닻이 끊어짐 `seventh_falls` | ① 쇠사슬이 떨린다(카메라 흔들림) ② 추가 떨어진다 ③ **그림 — 위에서 아래로 훑는다** ④ 광장에서 한 사람이 숨을 쉰다 ⑤ 옆 사람도 | `anchor_cut` |
| 2 | 베스페론전 시작 | ① 왕의 등(인형, 느린 다가감) ② **그림 — 왕의 손** ③ 왕이 돌아본다(`cast_raise`) ④ 파티가 무기를 뽑는다(인형 — 지금 장비) ⑤ 이름 | `last_hand` |
| 3 | 베스페론 두 번째 국면 `gnomon_ring` | ① 해가 출렁인다(빛 번쩍) ② 바닥 이음매를 따라 카메라가 돈다 ③ 바깥 고리가 떨어진다 ④ 파티 발밑 | 없음(게임 안에서) |
| 4 | 정원이 무너짐 `amber_defied` | ① 꽃잎이 모두 떨어진다 ② 왕의 빈 의자 ③ 정원 귀퉁이가 기운다 ④ 남은 땅의 파티 | `kings_garden` 색만 어둡게 |
| 5 | 어미버섯 눈뜸 | ① 잠든 고블린들 ② 포자가 거꾸로 빨려 든다 ③ **그림** ④ 파티 한 사람이 휘청인다(`hit_mind`) | `mother_cap` |
| 6 | 세 입의 표결 | ① 사자 "찬성" ② 염소 ③ 용 — 머리마다 짧게 자른다 ④ 셋이 한꺼번에 돌아본다 | `three_votes` |
| 7 | 거울 속의 나 | ① 내가 무기를 든다(인형) ② **그림 — 거울 속 나는 들지 않는다** ③ 한 박자 늦게 든다 ④ 거울에 금 | `mirror_self` |
| 8 | 끝 | ① 종 ② **그림 — 손과 해** ③ 도시의 그림자가 길어진다(게임 안) ④ **그림 — 첫 밤** ⑤ 에필로그 | `ending` · `first_night` |

### 컷신을 짤 때

- 한 샷 2~4초, 한 장면 다섯 샷 안팎. 언제나 건너뛸 수 있다.
- 그림 한 장은 샷 하나로 친다. 그림 앞뒤 샷은 게임 화면으로 두어 지금 장비가 보이게 한다.
- 자막은 샷마다 한 문장. 보이는 것을 다시 말하지 않는다([VOICE_GUIDE](../story/VOICE_GUIDE.md) 0.2).

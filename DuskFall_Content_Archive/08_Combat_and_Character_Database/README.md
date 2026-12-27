# 전투·캐릭터 데이터베이스

| 문서 | 수 | 내용 |
|---|---|---|
| [클래스](#클래스) | 12 | 기능 375개(구현 완료 367, 미구현 8) |
| [종족·배경](species_backgrounds.md) | 11·12 | 혈통 28개 |
| [재주와 선택지](feats_options.md) | 56 | 클래스 선택지 81개 |
| 주문 [소마법](spells_0.md) [1](spells_1.md) [2](spells_2.md) [3](spells_3.md) [4](spells_4.md) [5](spells_5.md) [6](spells_6.md) | 309 | 구현 완료 190, 사용되지 않음 119 |
| [몬스터](monsters.md) | 134 | 구현 완료 123, 사용되지 않음 11 |
| [행동](actions.md) | 144 | 공통 34, 무기 110 |
| [상태](conditions.md) | 247 | 쓰는 곳 없음 0 |
| [표면](surfaces.md) | 25 | 원소 반응 25 |
| [조우](encounters.md) | 78 | 증원·정예·전리품 |
| [규칙과 성장](systems.md) | — | 경험치·휴식·난이도·범죄·평판·낙인·종 |

## 클래스

| 클래스 | 생명 주사위 | 하위 클래스 |
|---|---|---|
| [바바리안](classes/barbarian.md) | d12 | 광전사의 길, 야생의 심장의 길, 야생 마법의 길, 거인의 길 |
| [바드](classes/bard.md) | d8 | 전승학파, 용맹학파, 검술학파, 요술학파 |
| [클레릭](classes/cleric.md) | d8 | 생명 권역, 빛 권역, 지식 권역, 자연 권역, 폭풍 권역, 기만 권역, 전쟁 권역, 죽음 권역 |
| [드루이드](classes/druid.md) | d8 | 땅의 회합, 달의 회합, 포자의 회합, 별의 회합 |
| [파이터](classes/fighter.md) | d10 | 투사, 전투의 대가, 비전 궁수, 비술 기사 |
| [몽크](classes/monk.md) | d8 | 열린 손의 길, 그림자의 길, 사원소의 길, 취권 달인의 길 |
| [팔라딘](classes/paladin.md) | d10 | 헌신의 맹세, 선조의 맹세, 복수의 맹세, 왕관의 맹세, 맹세파기자 |
| [레인저](classes/ranger.md) | d10 | 사냥꾼, 야수 조련사, 어둠 추적자, 무리지기 |
| [로그](classes/rogue.md) | d8 | 도둑, 비전 괴도, 암살자, 칼잡이 |
| [소서러](classes/sorcerer.md) | d6 | 용의 혈통, 야생 마법, 폭풍 술사, 그림자 마법 |
| [워락](classes/warlock.md) | d8 | 마족, 대요정, 고대의 지배자, 주술 칼날 |
| [위저드](classes/wizard.md) | d6 | 방호술, 창조술, 예지술, 환혹술, 방출술, 환영술, 사령술, 변환술, 칼날 노래 |

파일: [monsters.json](monsters.json) · [monsters.csv](monsters.csv) · [spells.json](spells.json) · [spells.csv](spells.csv) · [classes.json](classes.json) · [classes.csv](classes.csv)

## 시스템이 이어지는 방식

```mermaid
flowchart LR
  make["캐릭터 생성<br/>종족·배경·클래스·능력치"] --> sheet["능력치·숙련·기능·자원"]
  xp["적 처치·대화·살펴보기 경험치"] --> lvl["레벨 1~12"] --> sheet
  gear["장비·마법 물품"] --> sheet
  sheet --> act["행동·보너스 행동·반응"]
  act --> res["판정 Resolver<br/>d20 + 수정치 대 AC·DC"]
  res --> hp["피해·회복·상태"]
  act --> surf["표면·원소 반응"] --> hp
  high["높이·엄폐·빛"] --> res
  hp --> end1["전투 끝<br/>경험치·전리품·깃발"] --> xp
  end1 --> loot["전리품·상점·연금술"] --> gear
  rest["짧은·긴 휴식"] --> sheet
  camp["캠프 보급품"] --> rest
  rest --> talk["캠프 대화·꿈"]
  diff["난이도"] --> res
  diff --> camp
```

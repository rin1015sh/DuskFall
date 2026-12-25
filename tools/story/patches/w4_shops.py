import json

# 상점: 주인을 잇는 사람(기획서 6-4 다 '죽거나 떠나면')과 칼레단의 장물아비
SHOP = lambda s: [{"type": "open_shop", "shop": s}]
opt("ose_healer", "greet", O("할다의 가게는요?", "What about Halda's shop?", "heir", requires=["dead_halda"]), 1)
node("ose_healer", N("heir", "제가 보고 있어요. 저울은 못 쓰겠더라고요. 할다가 어느 쪽을 누르고 있었는지 몰라서. …그냥 달라는 만큼 드려요.",
    "I'm minding it. I can't make sense of the scales. I don't know which side Halda used to lean on. …So I just give people what they ask for.", effects=SHOP("shop_mill")))
spawn_set("drowned_bells", "renna", {"death_flags": ["dead_renna"]})
opt("db_pim", "greet", O("「레나 아주머니 가게는?」", "\"What about Renna's shop?\"", "heir", requires=["dead_renna"]), 1)
node("db_pim", N("heir", "「베틀은 손대지 말래요. 다들요. 그래서 나는 물건만 지켜요. 짜다 만 게 하나 걸려 있는데, 어느 쪽이 위인지 아무도 몰라요.」",
    "\"Nobody's to touch the loom. Everyone says so. So I just mind the goods. There's one half woven on it and no one knows which way's up.\"", effects=SHOP("shop_stilts")))
for nid in ("eaves", "eaves2"):
    opt("nh_yuni", nid, O("「노나 할머니 보따리는?」", "\"And Nona's bundle?\"", "heir", requires=["dead_nh_nona"]))
node("nh_yuni", N("heir", "「제가 메고 있어요. 매듭을 풀 줄 몰라서 반은 못 꺼내요. 할머니가 다시 묶으러 오실 것 같아서 자르지는 않았어요.」",
    "\"I'm carrying it. I can't undo half the knots, so half of it stays in. I haven't cut them. I keep thinking she'll come back to tie them again.\"", effects=SHOP("shop_eaves")))

spawn("calledan", {"id": "fence_ruka", "cell": [51, 72], "monster": "commoner", "team": "neutral", "faction": "calledan_folk", "facing": [0, 1],
    "dialogue": "calledan_fence", "name": T("루카", "Ruka"), "death_flags": ["dead_ruka"],
    "look": {"skin": "#a87850", "hair": "#1e1a1c", "tunic": "#3a3440", "hair_style": "hair_short", "outfit_parts": ["shawl"], "accent": "#8a6a3a"}})
dialogue("calledan_fence", "칼레단 골목의 장물아비 루카 — 상점 shop_fence. 티스가 있으면 먼저 알아본다.", T("이름 없는 가게의 루카", "Ruka of the Shop With No Name"),
    N("greet", "(벽에 기대서서 사과를 깎고 있다. 껍질은 끊어지지 않는다) 여긴 가게가 아니에요. 그러니까 살 것도 없고, 팔 것도 없고, 저는 당신을 못 봤어요. …뭐 찾아요?",
        "(Leaning on the wall, peeling an apple. The peel hasn't broken once.) This isn't a shop. So there's nothing to buy, nothing to sell, and I never saw you. …What're you after?", [
        O("물건 좀 볼게요.", "Let me see the goods.", "shop"),
        O("(티스에게 눈짓한다) 아는 사이예요?", "(Glance at Tis) You two know each other?", "tis", requires=["tis_in_party"]),
        O("출처가 좀 곤란한 물건이 있는데.", "I've something with an awkward past.", "hot"),
        O("이 동네에 오래 있었어요?", "Been here long?", "long"),
        O("아무것도 아니에요.", "Never mind.", "bye")]),
    N("shop", "보기만 하는 건 공짜예요. 만지면 만진 거고요.", "Looking's free. If you touch it, you touched it.", effects=SHOP("shop_fence")),
    N("tis", "(칼이 멈춘다. 껍질이 끊어진다) 아. 그 사람이 살아 있었네. 저 사람이 제 첫 손님이에요. 가짜 금반지를 진짜 값에 사 줬어요. 다음 날 진짜 금반지를 가짜 값에 팔아먹고 갔고. 어느 쪽이 손해인지 아직도 계산 중이에요. 다섯 해째.",
        "(The knife stops. The peel breaks.) Oh. So that one's alive. My first customer. Bought a fake gold ring off me at the real price. Next day sold me a real one at the fake price. I'm still working out who lost. Five years now.", [
        O("티스는 뭐래요?", "What does Tis say?", "tis2")]),
    N("tis2", "'예의상'이었대요. 뒤쪽 물건도 보여 드릴게요. 저 사람 앞에서 아닌 척하면 제가 더 우스워지니까.",
        "'A courtesy', apparently. I'll show you the back shelf as well. Playing innocent in front of that one only makes me look sillier.",
        effects=[{"type": "trust", "shop": "shop_fence", "add": 60}] + SHOP("shop_fence")),
    N("hot", "곤란한 물건은 없어요. 곤란한 주인이 있을 뿐이지. 반값이에요. 나머지 반은 제가 못 본 값이고요.",
        "There's no such thing as an awkward item, only awkward owners. Half price. The other half's what it costs me to forget.", effects=SHOP("shop_fence")),
    N("long", "해가 저기 걸린 날부터요. 여기 골목은 하루 종일 그늘이에요. 십오 년 동안 한 번도 자리를 안 옮겼어요. 그늘이 안 옮기니까.",
        "Since the day the sun stuck up there. This alley's in shade all day long. Fifteen years and I've never had to move, because the shade never does.", [
        O("해가 다시 움직이면요?", "And if the sun moves again?", "moves")]),
    N("moves", "(사과를 반으로 갈라 한쪽을 내민다) 그럼 이사해야죠. 생각만 해도 귀찮네.", "(Ruka halves the apple and holds a piece out.) Then I'd have to move. It makes me tired just thinking about it.", [
        O("(받는다) 물건 좀 볼게요.", "(Take it) Let me see the goods.", "shop"), O("또 올게요.", "I'll be back.", "bye")]),
    N("bye", "누가요? 여기 아무도 안 왔는데.", "Who will? Nobody's been here."), attitude="indifferent")

# 지역 상점의 성격(생성기가 다시 쓴 뒤에도)
for f, shops in {
    'drowned_bells_shops.json': json.loads(r'''{"shop_stilts": {"community": "stilts", "keepers": ["renna"], "trait": {"ko": "옷과 망토.", "en": "Clothes and cloaks."}, "special": [{"item": "shadowed_cowl"}, {"item": "tidecallers_robe", "when": ["db_bell_right"]}], "magic": {"count": 3, "rarity_by_level": {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, "slots": ["cloak", "feet", "hands", "head"]}}}'''),
    'lent_market_shops.json': json.loads(r'''{"shop_lent_guild": {"community": "guild", "keepers": ["vello"], "trait": {"ko": "시간 모래와 신속한 것들.", "en": "Hourglass sand and things in a hurry."}, "special": [{"item": "epochal_flail"}], "magic": {"count": 4, "rarity_by_level": {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, "slots": ["ring", "hands", "feet"]}}, "shop_lent_partner": {"community": "guild", "trait": {"ko": "지분 가진 이의 선반.", "en": "The partners' shelf."}, "magic": {"count": 5, "rarity_by_level": {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, "slots": ["ring", "hands", "feet", "amulet"]}}, "shop_lent_folk": {"community": "guild", "fence": true, "trait": {"ko": "저당 잡힌 물건. 어디서 났는지는 서로 묻지 않는다.", "en": "Pawned goods. Nobody asks where from, on either side."}, "special": [{"item": "jesters_warhammer"}], "magic": {"count": 4, "rarity_by_level": {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, "slots": ["weapon", "shield"]}}}'''),
    'noonhold_shops.json': json.loads(r'''{"shop_eaves": {"community": "eaves", "keepers": ["nona"], "trait": {"ko": "빛과 연고.", "en": "Light and salves."}, "special": [{"item": "radiant_lancer_helm"}], "magic": {"count": 2, "rarity_by_level": {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, "slots": ["head", "amulet"]}}}'''),
    'starwreck_shops.json': json.loads(r'''{"madi_glass": {"community": "starwreck", "keepers": ["madi"], "trait": {"ko": "유리와 별쇠.", "en": "Glass and star-iron."}, "special": [{"item": "firefly_locket"}], "magic": {"count": 3, "rarity_by_level": {"1": ["uncommon"], "7": ["uncommon", "rare"]}, "slots": ["ring", "amulet"]}}}'''),
}.items():
    for sh in load("data/content/regions/" + f)["shops"]:
        sh.update(shops[sh["id"]])

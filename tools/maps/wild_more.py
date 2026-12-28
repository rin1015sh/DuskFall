"""들판의 싸움 둘째 묶음(2026-12-28) — 새 몬스터(tools/monsters/srd_table.py)를 넓은 맵의 빈터에 놓는다. 방식은 wild_fights.py와 같다(구역·적·상자·살펴보기를 한 줄씩 얹음).
적·상자 자리는 칸 글자(tools/map_cells.gd --out)를 읽어 고르고, 이미 놓인 것은 그 자리를 지킨다.
  for m in <맵…>; do godot --headless --path . -s res://tools/map_cells.gd -- --map=$m --out=<폴더>/$m.txt; done
  python3 tools/maps/wild_more.py <폴더> [id …]"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from base import T, ex, chest, crate
from small_quests import rect
from mapedit import Map
from wild_fights import put, STEP, ROOT

# id, 맵, 가운데, 적 "이름*수", 크기, 구역 이름, 자물쇠 DC(0 = 그냥 상자), 전리품, 살펴볼 것 이름, 알아봄, 못 알아봄. 이름 뒤 "!"는 매복
F = [
("fr_rats", "forest_ford", (38, 39), "giant_rat*3 giant_fire_beetle*1", "minor", ("쥐가 파먹은 나무둥치", "The Gnawed Stump"), 0, {"gold": 9, "potion_of_healing": 1},
 ("갉아 먹힌 배낭", "A Gnawed Pack"), ("끈부터 갉았습니다. 소금 친 가죽이 맛있었던 모양입니다. 불딱정벌레 껍질도 잇자국투성이입니다.", "They started with the straps. Salted leather must taste good. The fire beetle shells are covered in tooth marks too."), ("낡은 배낭입니다. 쥐똥이 가득합니다.", "An old pack, full of droppings.")),
("fr_bank", "forest_ford", (54, 46), "giant_crab*2 stirge*2", "minor", ("게 구멍이 난 둑", "The Crab-Bored Bank"), 0, {"gold": 11, "crab_claws": 2, "javelin": 2},
 ("집게에 잘린 낚싯대", "A Fishing Rod, Snipped"), ("낚싯대가 가위로 자른 듯 끊겼습니다. 옆에 벗어 둔 장화가 가지런합니다. 맨발로 뛴 발자국은 숲까지 이어집니다.", "The rod's cut clean through. A pair of boots stands neatly beside it, and bare footprints run all the way to the trees."), ("부러진 낚싯대입니다.", "A broken fishing rod.")),
("av_bears", "ashbrook_vale", (144, 99), "black_bear*2", "minor", ("벌통을 엎은 곰", "Bears at the Hives"), 0, {"gold": 14, "honeycomb": 3, "spear": 1},
 ("엎어진 벌통", "An Overturned Hive"), ("벌통 바닥에 숯으로 적은 글이 있습니다. 「브렌네 벌. 훔치면 안다.」 곰은 글을 못 읽습니다.", "There's charcoal writing on the bottom: \"Bren's bees. I'll know if you steal.\" Bears can't read."), ("벌통이 엎어져 있습니다. 벌은 다 떠났습니다.", "A hive on its side. The bees are gone.")),
("av_boar", "ashbrook_vale", (143, 27), "giant_boar*1", "minor", ("멧돼지 진창", "The Boar Wallow"), 0, {"gold": 16, "beast_fang": 2, "pork_loin": 1},
 ("껍질이 벗겨진 떡갈나무", "An Oak Rubbed Bare"), ("허리 높이까지 껍질이 없습니다. 멧돼지가 등을 비빈 자리입니다. 부러진 사냥창 날 하나가 나무에 박힌 채 녹슬었습니다.", "The bark's gone to the height of your waist, where a boar scratches its back. A broken spearhead has rusted into the trunk."), ("껍질이 벗겨진 나무입니다.", "A tree with its bark rubbed off.")),
("av_poachers", "ashbrook_vale", (116, 90), "scout*2 tough*1", "minor", ("밀렵꾼 야영지", "The Poachers' Camp"), 10, {"gold": 32, "longbow": 1, "barbed_arrow": 3, "raw_steak": 2},
 ("걸어 둔 가죽들", "Hides Hung to Dry"), ("늑대 가죽 사이에 개 목줄이 하나 걸려 있습니다. 이름표에 「누룽지」라고 새겨져 있습니다.", "Among the wolf hides hangs a dog's collar. The tag says 'Biscuit.'"), ("가죽 여러 장이 마르고 있습니다.", "Several hides, drying.")),
("av_nest", "ashbrook_vale", (86, 93), "giant_wasp*2 giant_centipede*2", "minor", ("윙윙거리는 덤불", "The Humming Thicket"), 0, {"gold": 13, "simple_toxin": 1, "potion_of_healing": 1},
 ("종이 같은 둥지", "A Nest Like Paper"), ("말벌이 씹어 만든 종이에 글자가 남아 있습니다. 누군가의 일기장을 씹어 지은 집입니다. 「…오늘도 답장이 없…」", "The wasps chewed up paper to build this, and you can still read some of it. It was somebody's diary. \"...no letter again tod...\""), ("커다란 말벌 집입니다. 가까이 가고 싶지 않습니다.", "A huge wasp nest. You'd rather not get close.")),
("av_hawks", "ashbrook_vale", (115, 49), "giant_eagle*1 blood_hawk*3", "minor", ("매가 도는 바위", "The Circling Rock"), 0, {"gold": 15, "arrow_of_fire": 2, "potion_of_feather_fall": 1},
 ("반짝이는 것들", "Shiny Things"), ("단추, 숟가락, 유리알. 새들이 물어다 모은 것입니다. 결혼반지도 하나 있는데, 손가락뼈에 끼워져 있습니다.", "Buttons, a spoon, glass beads. The birds collect them. There's a wedding ring too, still on the finger bone."), ("새똥으로 하얗게 된 바위입니다.", "A rock, white with bird droppings.")),
("er_harpies", "ember_road", (43, 69), "harpy*3", "close", ("노래가 들리는 벼랑", "The Singing Bluff"), 0, {"gold": 38, "spell_scroll_silence": 1, "shortbow": 1},
 ("밀랍 한 덩이", "A Lump of Wax"), ("귀 모양이 찍힌 밀랍입니다. 한 짝뿐입니다. 다른 한 짝은 못 찾았던 모양입니다.", "Wax with the shape of an ear pressed into it. Only one. Whoever it was never found the other."), ("더러운 밀랍 덩어리입니다.", "A dirty lump of wax.")),
("er_hounds", "ember_road", (47, 17), "death_dog*2 giant_hyena*1", "close", ("뼈를 묻는 언덕", "The Bone-Burying Hill"), 0, {"gold": 35, "handaxe": 2, "antidote": 1},
 ("두 번 물린 뼈", "A Bone Bitten Twice"), ("양쪽 끝을 한꺼번에 문 자국입니다. 개 두 마리가 다툰 자국인데, 발자국은 네 개씩만 찍혔습니다.", "Both ends were bitten at once, as if two dogs had fought over it. But there's only one set of paws."), ("씹다 만 뼈입니다.", "A half-chewed bone.")),
("er_fury", "ember_road", (11, 57), "berserker*1 tough*2", "close", ("통행세 걷는 셋", "Three Who Want a Toll"), 0, {"gold": 52, "greataxe": 1, "amber_ale": 3},
 ("통행세 표", "The Toll Board"), ("「사람 은화 하나. 말 은화 둘. 웃으면 은화 셋.」 마지막 줄은 다른 글씨로, 세게 눌러 썼습니다.", "\"One silver a head. Two for a horse. Three if you laugh.\" The last line is in a different hand, pressed hard into the wood."), ("판자에 숫자가 적혀 있습니다.", "A board with some numbers on it.")),
("db_toads", "drowned_bells", (70, 12), "giant_toad*2 giant_venomous_snake*2", "minor", ("울음 많은 갈대밭", "The Croaking Reeds"), 0, {"gold": 24, "serpent_fang_toxin": 1, "fish": 2},
 ("토해 낸 장화", "A Boot, Thrown Up"), ("장화 한 짝이 침에 절어 있습니다. 안쪽에 돈을 숨기는 사람이 있다는데, 이 사람은 양말을 숨겼습니다.", "One boot, soaked in spit. Some people hide money in their boots. This one hid a spare sock."), ("미끈거리는 장화입니다.", "A slimy boot.")),
("db_hag", "drowned_bells", (76, 26), "green_hag*1 crocodile*2", "close", ("약초 할멈의 물가", "The Herb-Wife's Shallows"), 15, {"gold": 66, "spell_scroll_bestow_curse": 1, "remedial_potion": 1},
 ("말뚝에 묶인 인형들", "Dolls Tied to Stakes"), ("짚 인형마다 진짜 머리카락이 꿰매져 있습니다. 새것 하나는 아직 머리카락이 없습니다. 크기를 보니 아이 것입니다.", "Each straw doll has real hair sewn on. The newest doesn't have any yet. By its size, it's meant to be a child."), ("짚으로 만든 인형입니다. 아이들 장난 같습니다.", "Straw dolls. Something children made, perhaps.")),
("vm_ankheg", "vartan_march", (139, 105), "ankheg*2", "close", ("꺼진 밭고랑", "The Sunken Furrows"), 0, {"gold": 58, "acid_vial": 2, "sickle": 1},
 ("녹은 쟁기날", "A Melted Plowshare"), ("쇠가 엿처럼 흘렀습니다. 소는 멍에만 남았습니다. 구멍은 밭 밑으로 비스듬히 내려갑니다.", "The iron ran like syrup. All that's left of the ox is the yoke. The hole slopes away under the field."), ("망가진 쟁기입니다.", "A ruined plow.")),
("vm_griffons", "vartan_march", (139, 83), "griffon*2", "close", ("말이 사라지는 풀밭", "Where the Horses Go Missing"), 0, {"gold": 62, "arrow_of_beast_slaying": 2},
 ("편자 다섯 개", "Five Horseshoes"), ("편자 다섯 개가 한자리에 떨어져 있습니다. 높은 데서 떨어져 흙에 깊이 박혔습니다.", "Five horseshoes lie together. They were dropped from high up, and they've sunk deep into the ground."), ("녹슨 편자들입니다.", "Some rusty horseshoes.")),
("vm_wererats", "vartan_march", (51, 9), "wererat*2 giant_rat*3", "close", ("곡식 훔치는 자들", "The Grain Thieves"), 10, {"gold": 71, "hand_crossbow": 1, "hard_cheese_wheel": 1},
 ("자루마다 적힌 이름", "Names on the Sacks"), ("훔친 곡식 자루마다 마을 이름이 적혀 있습니다. 자루 수를 센 글씨가 아주 꼼꼼합니다. 장부를 쓰던 사람 손입니다.", "Every stolen sack is marked with the village it came from. The tally's very neat. Whoever wrote it used to keep books for a living."), ("곡식 자루들입니다. 쥐 냄새가 납니다.", "Sacks of grain. They smell of rats.")),
("vm_werewolf", "vartan_march", (65, 10), "werewolf*1 dire_wolf*1", "close", ("단추가 떨어진 길", "The Trail of Buttons"), 0, {"gold": 80, "breastplate": 1, "beast_fang": 3},
 ("찢어진 외투", "A Torn Coat"), ("솔기가 안에서 밖으로 터졌습니다. 주머니에 쪽지가 있습니다. 「보름에는 문을 잠가 줘. 내가 뭐라고 해도 열지 마.」", "The seams burst from the inside. There's a note in the pocket: \"Lock the door at full moon. Don't open it, whatever I say.\""), ("누가 버린 찢어진 외투입니다.", "Someone's torn coat, thrown away.")),
("vm_graves", "vartan_march", (80, 73), "ogre_zombie*1 ghast*1", "main", ("파헤쳐진 묘", "The Opened Graves"), 15, {"gold": 95, "spell_scroll_speak_with_dead": 1, "holy_water": 2},
 ("안에서 열린 관", "A Coffin Opened from Within"), ("뚜껑의 못이 전부 바깥으로 휘었습니다. 안쪽 판자에는 손톱 자국이 줄지어 있는데, 날짜를 센 것 같습니다.", "All the nails in the lid are bent outward. There are rows of scratches inside, as if someone had been counting days."), ("부서진 관입니다.", "A broken coffin.")),
("vm_webs", "vartan_march", (46, 73), "ettercap!*2 giant_spider!*1", "close", ("하얀 나무들", "The White Trees"), 0, {"gold": 64, "spell_scroll_web": 1, "web_grenade": 2},
 ("거미줄에 싸인 새집", "A Birdhouse in the Web"), ("누가 매단 새집입니다. 새 대신 새끼 거미가 드나듭니다. 문 앞을 쓸어 둔 자국이 있습니다.", "Somebody hung this birdhouse up. Baby spiders come and go through the door now, and the doorstep's been swept."), ("거미줄투성이입니다.", "Everything's covered in web.")),
("vm_deserters", "vartan_march", (101, 9), "hobgoblin_captain*1 goblin_minion*3", "main", ("깃발 없는 부대", "The Company Without a Flag"), 15, {"gold": 110, "half_plate_armor": 1, "greatsword": 1, "roast_pork": 2},
 ("접어 둔 깃발", "A Folded Flag"), ("검은 손의 깃발을 네모반듯하게 접어 돌로 눌러 두었습니다. 버린 것도 아니고 든 것도 아닙니다.", "The Blackhand's flag, folded into a neat square with a stone on top. They haven't thrown it away. They aren't carrying it, either."), ("접힌 천입니다.", "A folded piece of cloth.")),
("nh_scorpion", "noonhold", (69, 76), "giant_scorpion*1 rust_monster*1 giant_lizard*2", "close", ("녹가루 쌓인 비탈", "The Rust-Dusted Slope"), 0, {"gold": 57, "antidote": 2, "quarterstaff": 1},
 ("붉은 가루가 된 칼", "A Sword Gone to Red Dust"), ("자루와 가죽끈은 멀쩡한데 날이 있던 자리에 붉은 가루만 칼 모양으로 남았습니다.", "The grip and the leather are fine. Where the blade should be, there's just red dust in the shape of one."), ("칼자루 하나가 떨어져 있습니다.", "A sword hilt lies on the ground.")),
("nh_lions", "noonhold", (20, 85), "lion*3", "close", ("해바라기하는 짐승들", "Beasts in the Sun"), 0, {"gold": 49, "raw_steak": 2, "elixir_of_heroism": 1},
 ("닳은 바위", "A Worn Rock"), ("바위 윗면이 반들반들합니다. 오래 누워 있던 자리입니다. 옆에 순례자 지팡이가 이쑤시개처럼 씹혀 있습니다.", "The top of the rock's been polished smooth by something that lies here a lot. A pilgrim's staff beside it has been chewed like a toothpick."), ("볕이 잘 드는 바위입니다.", "A rock in a sunny spot.")),
("af_basilisks", "amber_fields", (109, 123), "basilisk*2 cockatrice*2", "close", ("돌 짐승 우리", "The Stone Herd"), 0, {"gold": 90, "basilisk_oil": 2, "morningstar": 1},
 ("돌이 된 양", "A Sheep of Stone"), ("털 한 올까지 돌입니다. 앞에 놓인 풀은 싱싱합니다. 돌이 된 지 하루도 안 됐습니다.", "It's stone down to the last curl of wool. The grass in front of it is still fresh. This happened less than a day ago."), ("양 모양 돌조각입니다. 솜씨가 좋습니다.", "A carving of a sheep. Whoever made it was good.")),
("af_ring", "amber_fields", (83, 53), "dryad*1 satyr*2 sprite*2 blink_dog*2 giant_elk*1", "close", ("춤추는 고리", "The Dancing Ring"), 0, {"gold": 72, "old_reserve_wine": 1, "potion_of_glorious_vaulting": 1, "spell_scroll_faerie_fire": 1},
 ("밟혀 누운 풀", "Grass Trodden in a Ring"), ("발굽, 맨발, 개 발자국이 둥글게 이어집니다. 사람 구두 자국도 하나 있는데, 이것만 한 번도 멈추지 않았습니다.", "Hooves, bare feet and paws, going round and round. One set of tracks is a man's shoes. His are the only ones that never stop."), ("풀이 둥글게 눌려 있습니다.", "The grass is flattened in a circle.")),
("af_giants", "amber_fields", (62, 49), "hill_giant*1 ogre*1", "main", ("집을 의자로 쓰는 둘", "The Pair Who Sit on Houses"), 0, {"gold": 130, "greatclub": 1, "elixir_of_hill_giant_strength": 1, "whole_chicken": 3},
 ("눌린 오두막", "A Flattened Hut"), ("지붕이 엉덩이 모양으로 꺼졌습니다. 주인은 창으로 빠져나온 것 같습니다. 창틀에 옷 조각이 걸려 있습니다.", "The roof's caved in, in the shape of somebody's backside. The owner seems to have got out by the window. There's a scrap of shirt on the frame."), ("무너진 오두막 터입니다.", "The remains of a hut.")),
("af_mammoth", "amber_fields", (48, 42), "mammoth*1", "close", ("북쪽에서 온 짐승", "The Beast from the North"), 0, {"gold": 85, "arrow_of_beast_slaying": 3, "halberd": 1},
 ("뽑힌 말뚝과 사슬", "A Stake and Chain, Pulled Up"), ("사슬 고리가 어른 팔뚝만 합니다. 누가 여기까지 끌고 왔는지, 끌고 온 사람이 어디 있는지는 발밑을 보면 압니다.", "Each link is as thick as your arm. Someone dragged it all this way. Look down, and you'll see where that someone is now."), ("굵은 사슬입니다.", "A heavy chain.")),
("af_circus", "amber_fields", (33, 77), "tiger*2 ape*2 giant_constrictor_snake*1 rhinoceros*1", "main", ("엎어진 곡마단", "The Overturned Circus"), 10, {"gold": 105, "elixir_of_vigilance": 1, "homemade_cookies": 3, "spell_scroll_speak_with_animals": 1},
 ("찢긴 벽보", "A Torn Poster"), ("「단장 모로코의 순한 짐승들! 아이는 반값!」 순한 짐승이라는 글자 위에 발톱 자국이 세 줄 있습니다.", "\"Ringmaster Moroko's GENTLE BEASTS! Children half price!\" There are three claw marks across the word GENTLE."), ("울긋불긋한 벽보입니다.", "A brightly colored poster.")),
("af_minotaurs", "amber_fields", (48, 56), "minotaur*2", "close", ("돌담 미로", "The Drystone Maze"), 0, {"gold": 98, "halberd": 1, "potion_of_speed": 1},
 ("벽에 매단 실타래", "A Ball of Thread"), ("돌담 모퉁이마다 실이 묶여 있습니다. 실은 스무 걸음을 가다가 씹힌 자국으로 끝납니다.", "The thread's been tied at every corner. It goes on for twenty paces and ends in tooth marks."), ("누가 흘린 실타래입니다.", "Someone dropped a ball of thread.")),
("af_medusa", "amber_fields", (18, 94), "medusa*1", "main", ("거울을 깨는 집", "The House of Broken Mirrors"), 15, {"gold": 160, "basilisk_oil": 1, "spell_scroll_greater_invisibility": 1},
 ("얼굴을 가린 석상", "A Statue Covering Its Face"), ("구혼자였던 모양입니다. 한 손에는 돌 꽃다발, 다른 손은 눈을 가렸는데 손가락 사이가 벌어져 있습니다.", "He must have come courting. He has a stone bouquet in one hand. The other's over his eyes, but he left a gap between his fingers."), ("눈을 가린 사람 석상입니다.", "A statue of a man covering his eyes.")),
("he_pilgrims", "house_of_evening", (30, 85), "assassin*1 spy*1", "main", ("기도가 틀린 순례자들", "Pilgrims Who Got the Prayer Wrong"), 15, {"gold": 170, "dark_elf_poison": 2, "spell_scroll_misty_step": 1},
 ("새 순례복 두 벌", "Two New Pilgrim Robes"), ("접힌 자국이 아직 선명합니다. 무릎은 해진 데가 없고, 소매 안쪽에는 칼집 고리가 달렸습니다.", "The creases haven't fallen out yet. The knees aren't worn at all, and there are loops for a knife inside the sleeves."), ("순례자들이 흔히 입는 옷입니다.", "The usual pilgrim's robe.")),
("he_mound", "house_of_evening", (30, 71), "shambling_mound*1 violet_fungus*3", "main", ("걸어온 두엄더미", "The Compost That Walked"), 0, {"gold": 100, "elixir_of_poison_resistance": 1, "sickle": 1},
 ("정원사의 일지", "The Gardener's Notebook"), ("「거름더미가 어제보다 문에 가깝다.」 다음 장. 「더 가깝다.」 다음 장은 젖어서 붙었습니다.", "\"The compost heap is nearer the door than yesterday.\" Next page: \"Nearer.\" The page after that is stuck down, wet."), ("흙 묻은 공책입니다. 글씨가 번졌습니다.", "A muddy notebook. The ink has run.")),
("lm_slops", "lent_market", (76, 9), "ochre_jelly*1 gelatinous_cube*1 gray_ooze*1", "close", ("장터 구정물 웅덩이", "The Market Slops"), 0, {"gold": 88, "ochre_jelly_slime": 2, "potion_of_superior_healing": 1},
 ("떠 있는 숟가락", "A Floating Spoon"), ("숟가락이 허공에 떠 있습니다. 자세히 보니 떠 있는 게 아니라 무언가 속에 박혀 있습니다. 그 무언가가 이쪽으로 옵니다.", "A spoon is floating in mid-air. Look closer: it isn't floating, it's stuck inside something. And the something is coming this way."), ("공중에 숟가락이 있습니다. 장터 마술인가 봅니다.", "There's a spoon in the air. Some market trick, probably.")),
("lm_gladiator", "lent_market", (15, 10), "gladiator*1 bugbear_stalker*1 tough*2", "main", ("투기장에서 쫓겨난 자들", "Thrown Out of the Pit"), 15, {"gold": 125, "trident": 1, "breastplate": 1, "wine": 2},
 ("찢은 계약서", "A Contract in Pieces"), ("조각을 맞춰 보니 「일곱 번 지기로 한다」까지 읽힙니다. 이름 자리에는 주먹으로 친 자국이 있습니다.", "Put the pieces together and you can read as far as \"agrees to lose seven times.\" Someone has punched the place where the name goes."), ("찢긴 종이가 흩어져 있습니다.", "Bits of torn paper.")),
("ob_mage", "old_observatory", (8, 50), "mage*1 animated_armor*1 flying_sword*1", "main", ("두고 간 연구실", "The Workroom Left Behind"), 15, {"gold": 180, "spell_scroll_cone_of_cold": 1, "quarterstaff": 1, "arrow_of_construct_slaying": 2},
 ("혼자 도는 부엌칼", "A Kitchen Knife on Its Own"), ("칼이 도마 위에서 혼자 당근을 썹니다. 주인은 이런 것까지 살려 놓고 창문은 닦지 않았습니다.", "A knife is chopping carrots on a board, all by itself. Its owner went to that much trouble and never cleaned the windows."), ("도마와 당근이 놓여 있습니다.", "A chopping board and some carrots.")),
("ob_wind", "old_observatory", (72, 14), "air_elemental*1", "main", ("바람이 잠긴 자리", "Where the Wind Was Kept"), 0, {"gold": 140, "potion_of_flying": 1, "arrow_of_elemental_slaying": 2},
 ("부러진 풍향계", "A Broken Weather Vane"), ("화살이 한 방향을 가리키다 멈춘 게 아니라 사방으로 감겨 있습니다. 바람이 안쪽에서 나가려고 했습니다.", "The arrow didn't stop pointing one way. It's been twisted in every direction. The wind was trying to get out."), ("망가진 풍향계입니다.", "A ruined weather vane.")),
("ob_phase", "old_observatory", (26, 36), "phase_spider!*3", "close", ("끊어졌다 이어지는 거미줄", "The Web with Pieces Missing"), 0, {"gold": 115, "spell_scroll_blink": 1, "crawler_mucus": 1},
 ("한가운데가 없는 거미줄", "A Web with No Middle"), ("거미줄이 허공에서 끊겼다가 두 걸음 뒤에서 이어집니다. 사이의 두 걸음은 다른 곳에 있습니다.", "The threads stop in mid-air and pick up again two steps farther on. The two steps between are somewhere else."), ("끊어진 거미줄입니다.", "A broken web.")),
("ob_golem", "old_observatory", (61, 36), "flesh_golem*1 homunculus*2", "main", ("꿰맨 사람", "The Stitched Man"), 15, {"gold": 135, "spell_scroll_lightning_bolt": 1, "elixir_of_lightning_resistance": 1},
 ("이름표 여섯 장", "Six Name Tags"), ("팔, 다리, 몸통, 머리. 부위마다 이름이 다릅니다. 여섯째 장에는 「나」라고만 적혀 있는데 글씨가 서툽니다.", "Arms, legs, body, head. A different name for each. The sixth tag just says \"me,\" in clumsy letters."), ("낡은 이름표들입니다.", "Some old name tags.")),
("ob_gargoyles", "old_observatory", (60, 14), "gargoyle!*3", "close", ("조각상이 하나 많은 뜰", "One Statue Too Many"), 0, {"gold": 108, "war_pick": 1, "arrow_of_piercing": 3},
 ("빈 받침대 셋", "Three Empty Plinths"), ("받침대에 이끼가 없습니다. 석상이 방금까지 앉아 있었다는 뜻입니다.", "There's no moss on them. Whatever sat here only just got up."), ("석상이 없는 받침대입니다.", "Plinths with no statues.")),
("sg_wraith", "seventh_gate", (23, 33), "wraith*1 specter*3 shadow*2", "main", ("발소리 없는 행렬", "The Silent Procession"), 0, {"gold": 150, "spell_scroll_death_ward": 1, "arrow_of_undead_slaying": 2},
 ("꺼진 등불 여섯", "Six Dead Lanterns"), ("등불이 길을 따라 일정한 간격으로 놓였습니다. 유리 안쪽에 서리가 끼었습니다. 맨 앞자리는 비어 있습니다.", "The lanterns are set evenly along the way, with frost on the inside of the glass. The place at the front is empty."), ("빈 등불들입니다.", "Some empty lanterns.")),
("sg_stable", "seventh_gate", (68, 62), "warhorse_skeleton*2 minotaur_skeleton*1 ghost*1", "main", ("마구간지기의 밤", "The Stablehand's Night"), 0, {"gold": 128, "greataxe": 1, "potion_of_superior_healing": 1},
 ("빗겨진 갈기", "A Brushed Mane"), ("뼈만 남은 말의 갈기가 곱게 땋여 있습니다. 오늘 땋은 것처럼 리본이 빳빳합니다.", "The horse is nothing but bones, but its mane is neatly braided. The ribbon's as crisp as if it were tied today."), ("말뼈입니다.", "Horse bones.")),
("sg_mimics", "seventh_gate", (60, 42), "mimic!*2", "close", ("주인 없는 짐", "Unclaimed Baggage"), 0, {"gold": 120, "spell_scroll_detect_thoughts": 1, "ring_mail": 1},
 ("숨 쉬는 짐 꼬리표", "A Baggage Tag That Breathes"), ("「찾아가실 분: 아무나」 꼬리표가 아주 조금씩 부풀었다 꺼집니다.", "\"To be collected by: anyone.\" The tag swells and sinks, very slightly."), ("짐 꼬리표입니다. 주인 이름은 없습니다.", "A baggage tag with no name on it.")),
("sg_mummies", "seventh_gate", (31, 15), "mummy*1 will_o_wisp*2", "main", ("길을 잘못 가르치는 불빛", "The Lights That Lie"), 15, {"gold": 145, "elixir_of_necrotic_resistance": 1, "spell_scroll_remove_curse": 1},
 ("맞은편을 가리키는 이정표", "A Signpost Turned Around"), ("이정표를 억지로 돌린 자국이 있습니다. 붕대 올이 못에 걸려 있습니다.", "Somebody's forced the sign round to point the other way. A thread of bandage is caught on the nail."), ("이정표입니다. 글자는 지워졌습니다.", "A signpost. The writing has worn away.")),
("sg_vampires", "seventh_gate", (9, 33), "vampire_spawn*1 giant_bat*3", "main", ("덧창 닫힌 집터", "The Shuttered House"), 15, {"gold": 165, "holy_water": 3, "spell_scroll_vampiric_touch": 1, "hoard_red": 1},
 ("두 사람분 식탁", "A Table for Two"), ("접시에 먼지가 앉았는데 잔은 깨끗합니다. 잔 바닥에 굳은 것은 포도주가 아닙니다.", "The plates are dusty, but the glasses are clean. What's dried at the bottom of them isn't wine."), ("차려 놓은 식탁입니다. 먹을 것은 없습니다.", "A table laid for dinner. There's no food.")),
("hp_wolves", "high_pass", (38, 65), "winter_wolf*3", "main", ("서리가 앞서 가는 길", "Where the Frost Goes First"), 0, {"gold": 122, "elixir_of_cold_resistance": 2, "beast_fang": 3},
 ("얼어붙은 모닥불", "A Frozen Campfire"), ("불꽃 모양 그대로 얼었습니다. 만지니 손끝이 먼저 압니다. 이건 추위가 아니라 입김입니다.", "The flames froze in shape. Your fingertips know it before you do: this wasn't the weather. It was breath."), ("꺼진 모닥불입니다.", "A dead campfire.")),
("hp_bulette", "high_pass", (41, 52), "bulette*1", "main", ("등지느러미가 지나간 땅", "The Finned Ground"), 0, {"gold": 126, "maul": 1, "potion_of_superior_healing": 1},
 ("반만 남은 노새 안장", "Half a Mule Saddle"), ("안장이 반원 모양으로 잘렸습니다. 노새도 그랬을 겁니다. 흙은 물결처럼 밀려 있습니다.", "Something bit the saddle off in a half circle. The mule too, no doubt. The soil's been pushed up in waves."), ("망가진 안장입니다.", "A ruined saddle.")),
("ob_manticores", "old_observatory", (57, 54), "manticore*2", "close", ("가시 박힌 바위", "The Rock Full of Spines"), 0, {"gold": 112, "arrow_of_monstrosity_slaying": 2, "half_plate_armor": 1},
 ("고슴도치가 된 허수아비", "A Scarecrow Like a Hedgehog"), ("누가 방패를 든 허수아비를 세워 두었습니다. 가시가 마흔 개쯤 박혔습니다. 꾀는 좋았는데 본인은 밖에 있었습니다.", "Somebody put up a scarecrow with a shield, and it took forty spines or so. It was a good idea. He was standing next to it."), ("가시투성이 허수아비입니다.", "A scarecrow full of spines.")),
("os_grove", "olune_sanctum", (69, 20), "treant*1 awakened_tree*2", "main", ("나무가 비켜서지 않는 숲", "The Wood That Won't Make Way"), 0, {"gold": 175, "elixir_of_barkskin": 2, "greatclub": 1},
 ("도낏자루만 남은 그루터기", "A Stump with an Axe Handle"), ("도끼는 날이 없습니다. 날은 옆 나무 줄기에 박혀 있고, 그 나무는 어제 여기 없었습니다.", "The axe has no head. The head's in the trunk of the next tree, and that tree wasn't there yesterday."), ("오래된 그루터기입니다.", "An old stump.")),
("os_oni", "olune_sanctum", (23, 26), "oni*1 berserker*2", "main", ("아이를 세는 집", "The House That Counts Children"), 20, {"gold": 190, "glaive": 1, "spell_scroll_sleep": 1, "potion_of_speed": 1},
 ("작은 신발 한 줄", "A Row of Small Shoes"), ("짝이 모두 맞습니다. 맨 끝 한 짝은 아직 따뜻합니다. 발자국은 집 쪽이 아니라 숲 쪽으로 났습니다. 이 아이는 도망쳤습니다.", "They're all in pairs. The one at the end is still warm. The footprints go to the woods, not to the house. This one got away."), ("아이 신발들이 놓여 있습니다.", "Some children's shoes.")),
("os_hydra", "olune_sanctum", (13, 50), "hydra*1", "main", ("머리 수를 세지 마라", "Don't Count the Heads"), 0, {"gold": 200, "alchemists_fire": 3, "scale_mail": 1, "elixir_of_poison_resistance": 1},
 ("잘린 머리 하나", "One Severed Head"), ("잘린 자리를 불로 지진 자국이 있습니다. 옆에 새긴 글은 짧습니다. 「하나 됐다. 넷 남았」", "The cut's been burned shut. Beside it someone scratched a short message: \"One down. Four to\""), ("커다란 뱀 머리입니다. 죽은 지 오래됐습니다.", "A big snake's head, long dead.")),
("sw_xorn", "starwreck", (17, 42), "xorn*1 rust_monster*1", "main", ("동전 냄새를 맡는 돌", "Stones That Smell Coin"), 0, {"gold": 40, "war_pick": 1, "potion_of_superior_healing": 1},
 ("씹힌 돈주머니", "A Chewed Purse"), ("주머니는 땅에 뱉어 놓고 동전만 골라 먹었습니다. 구리는 싫어하는지 다섯 닢이 그대로입니다.", "It spat out the purse and ate the coins. It doesn't seem to like copper. There are five left."), ("해진 돈주머니입니다.", "A worn-out purse.")),
("sw_pudding", "starwreck", (52, 15), "black_pudding*2", "main", ("검게 녹은 갑판", "The Blackened Deck"), 0, {"gold": 150, "acid_vial": 3, "elixir_of_acid_resistance": 2},
 ("반쯤 녹은 닻", "A Half-Melted Anchor"), ("별배의 닻입니다. 아래쪽 반이 없습니다. 끊긴 자리가 아직 부글거립니다.", "The star-ship's anchor. The lower half is missing, and the edge is still bubbling."), ("검게 삭은 쇳덩이입니다.", "A lump of blackened iron.")),
("sw_roper", "starwreck", (29, 18), "roper!*1 rust_monster*1", "main", ("따라 움직이는 돌기둥", "The Pillar That Follows"), 0, {"gold": 142, "spell_scroll_dimension_door": 1, "smokepowder_bomb": 1},
 ("돌기둥 스케치", "Sketches of a Pillar"), ("같은 돌기둥을 사흘 동안 그렸습니다. 날마다 조금씩 큽니다. 멀어서가 아니라 가까워져서 그렇습니다.", "Someone drew the same pillar three days running. It's a little bigger each time. That's because it was a little nearer."), ("돌기둥을 그린 그림입니다.", "Drawings of a stone pillar.")),
("ff_mephits", "frozen_ford", (34, 5), "ice_mephit*3 winter_wolf*2", "close", ("낄낄거리는 눈보라", "The Giggling Snowstorm"), 0, {"gold": 140, "frost_ale": 3, "spell_scroll_ice_storm": 1},
 ("눈사람 넷", "Four Snowmen"), ("눈사람 넷이 나란히 섰습니다. 셋은 눈뿐이고, 하나는 안에 사람이 있습니다. 모자가 진짜입니다.", "Four snowmen in a row. Three are only snow. The fourth has a real hat, and someone inside."), ("눈사람입니다. 이런 데서도 아이들이 노나 봅니다.", "Snowmen. Children must play even out here.")),
("vs_vrock", "vartan_swallowed", (139, 118), "vrock*1 quasit*2 dretch*3", "main", ("깃털이 내리는 밭", "The Field of Falling Feathers"), 0, {"gold": 160, "arrow_of_fiend_slaying": 2, "spell_scroll_protection_from_evil_and_good": 1},
 ("검은 깃털로 만든 둥지", "A Nest of Black Feathers"), ("둥지 바닥에 마을 간판이 깔렸습니다. 「어서 오세요」만 위로 보이게 놓았습니다. 우연은 아닙니다.", "The nest is lined with shop signs. Only \"WELCOME\" has been left face up. That's no accident."), ("더러운 깃털 더미입니다.", "A heap of filthy feathers.")),
("vs_hounds", "vartan_swallowed", (125, 128), "hell_hound*3", "main", ("재가 되는 발자국", "Tracks That Turn to Ash"), 0, {"gold": 148, "elixir_of_fire_resistance": 2, "spell_scroll_fireball": 1},
 ("그을린 사냥 뿔피리", "A Scorched Hunting Horn"), ("불어 보면 소리 대신 연기가 납니다. 멀리서 개 세 마리가 고개를 듭니다.", "Blow it and you get smoke, not sound. Far off, three dogs raise their heads."), ("탄 뿔피리입니다. 소리가 나지 않습니다.", "A burnt horn. It makes no sound.")),
("vs_nightmares", "vartan_swallowed", (139, 68), "nightmare*2 imp*2", "main", ("영주의 마구간", "The Lord's Stable"), 15, {"gold": 152, "longsword": 1, "spell_scroll_haste": 1},
 ("불에 탄 여물통", "A Burned Trough"), ("여물통에 건초 대신 편지가 가득합니다. 부치지 못한 편지들입니다. 한 귀퉁이씩 먹힌 자국이 있습니다.", "It isn't hay in the trough. It's letters that were never sent. A corner's been eaten off each one."), ("까맣게 탄 여물통입니다.", "A trough, burned black.")),
("vs_shadows", "vartan_swallowed", (139, 96), "wraith*1 shadow*4", "main", ("그림자가 먼저 온 밭", "Where the Shadows Came First"), 0, {"gold": 156, "spell_scroll_daylight": 1, "elixir_of_necrotic_resistance": 1},
 ("허수아비의 그림자", "A Scarecrow's Shadow"), ("허수아비는 쓰러졌는데 그림자는 서 있습니다. 당신이 움직이자 그것도 이쪽을 봅니다.", "The scarecrow's lying on the ground, but its shadow is standing. When you move, it turns to look."), ("쓰러진 허수아비입니다.", "A fallen scarecrow.")),
("ca_knights", "calledan", (134, 38), "guard_captain*1 knight*2 guard*3", "main", ("명령을 못 들은 부대", "The Company That Never Got the Order"), 20, {"gold": 230, "plate_armor": 1, "heavy_crossbow": 1, "roast_beef_joint": 2},
 ("날짜가 지난 근무표", "An Old Duty Roster"), ("근무표가 석 달째 같은 날입니다. 교대할 사람 이름은 비어 있습니다. 그래도 날마다 줄을 긋고 서명했습니다.", "It's been the same day on the roster for three months. The relief's name is blank. They've ruled a line and signed it every day all the same."), ("경비 근무표입니다.", "A guard roster.")),
("ca_forge", "calledan", (79, 40), "salamander*1 azer_sentinel*2 magmin*2 magma_mephit*2", "main", ("꺼지지 않는 대장간", "The Forge That Won't Go Out"), 20, {"gold": 260, "warhammer": 1, "elixir_of_fire_resistance": 2, "oil_of_accuracy": 1},
 ("주문서 한 장", "An Order Slip"), ("「왕관 받침 하나. 기한: 어제.」 대장장이는 기한에 맞추려고 사람 아닌 일꾼을 불렀습니다. 품삯 칸은 비어 있습니다.", "\"One stand for a crown. Due: yesterday.\" The smith sent for workers who weren't people, to finish in time. The box for wages is empty."), ("그을린 주문서입니다.", "A scorched order slip.")),
("ca_clay", "calledan", (81, 116), "clay_golem*1 animated_armor*3", "main", ("집 지키는 흙 사람", "The Clay Doorkeeper"), 20, {"gold": 250, "splint_armor": 1, "arrow_of_construct_slaying": 3},
 ("이마에 붙은 종이", "The Paper on Its Forehead"), ("「내가 돌아올 때까지 아무도 들이지 마라.」 종이 귀퉁이의 날짜는 백 년 전입니다. 흙 사람은 아직 기다립니다.", "\"Let no one in until I return.\" The date in the corner is a hundred years old. The clay man's still waiting."), ("글이 적힌 종잇조각입니다.", "A scrap of paper with writing on it.")),
]


OK = set("0123456789abcdefg=@^p")


def size_of(mon):
    d = json.load(open(ROOT + "/data/monsters/%s.json" % mon, encoding="utf-8"))
    return {"large": 2, "huge": 3}.get(d["size"], 1)


def main(cells, want):
    path = ROOT + "/data/content/regions/wild_more_encounters.json"
    enc = []
    for i, m, (cx, cy), foes, size, name, dc, loot, an, ko, no in F:
        enc.append({"id": i, "map": m, "zone": i, "source": "original"})
        if want and i not in want:
            continue
        mk = Map(m)
        for key in ("zones", "objects", "zone_rewards", "discoveries", "examines"):  # 없는 목록은 빈 것으로 만들어 둔다
            if mk.get(key) is None:
                mk.set([], key)
        if mk.s != mk.old:
            mk.save()
        mp = json.load(open(ROOT + "/data/maps/%s.json" % m, encoding="utf-8"))
        had = {s["id"]: s["cell"] for s in mp["spawns"]}
        g = open(os.path.join(cells, m + ".txt")).read().split("\n")
        used = set()

        def free(x, y, n, gap):
            c = [(x + a, y + b) for a in range(n) for b in range(n)]
            if any(g[q][p] not in OK or g[q][p] in "^@p" for p, q in c):
                return None
            lv = {g[q][p] for p, q in c} - {"="}
            near = {(p + a, q + b) for p, q in c for a in range(-gap, gap + 1) for b in range(-gap, gap + 1)}
            return None if len(lv) > 1 or near & used else c

        def spot(ox, oy, n, gap=1):
            R = sorted(((x, y) for x in range(cx - 5, cx + 5) for y in range(cy - 4, cy + 4)), key=lambda p: (p[0] - cx - ox) ** 2 + (p[1] - cy - oy) ** 2)
            for gp in (gap, 0):
                for x, y in R:
                    c = free(x, y, n, gp)
                    if c:
                        used.update(c)
                        return [x, y]
            raise SystemExit("자리 없음 %s %s" % (i, m))

        mons = [x for t in foes.split() for x in [t.split("*")[0]] * int(t.split("*")[1])]
        order = sorted(range(len(mons)), key=lambda k: -size_of(mons[k].rstrip("!")))
        ring = [(0, 0), (3, 1), (-3, 1), (1, -3), (-2, -3), (4, -2), (-4, -2), (0, 3), (3, 3)]
        rows = [None] * len(mons)
        for n, k in enumerate(order):
            mon = mons[k].rstrip("!")
            at = had.get("%s_%d" % (i, k)) or spot(*ring[n], size_of(mon))
            r = {"id": "%s_%d" % (i, k), "cell": at, "monster": mon, "faction": i, "facing": [-1, 0]}
            if mons[k].endswith("!"):
                r["ambush"] = True
            rows[k] = r
        box = next((o["cell"] for o in mp["objects"] if o.get("id") in (i + "_chest", i + "_crate")), None) or spot(4, 3, 1)
        sign = next((e["cell"] for e in mp.get("examines", []) if e["id"] == i + "_sign"), None) or spot(-4, 3, 1)
        put(m, "zones", [{"id": i, "points": rect(cx - 6, cy - 5, cx + 6, cy + 5)}])
        put(m, "spawns", rows)
        put(m, "objects", [chest(i + "_chest", box, dc, loot) if dc else crate(i + "_crate", box, loot)])
        put(m, "zone_rewards", [{"zone": i, "step": STEP[size]}], "zone")
        put(m, "discoveries", [{"zone": i, "size": "small", "name": T(*name)}], "zone")
        put(m, "examines", [ex(i + "_sign", sign, "wis", "survival" if size == "minor" else "perception", 10 if size == "minor" else 12, T(*an), T(*ko), T(*no))])
    open(path, "w").write(json.dumps({"schema": "encounter_v1", "note_ko": "들판의 싸움 둘째 묶음(tools/maps/wild_more.py) — 증원 없이 한 번에 끝난다", "encounters": enc}, ensure_ascii=False, indent=1) + "\n")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])

"""들판의 싸움(2026-12-28) — 배치된 데가 없던 몬스터를 길에서 벗어난 빈터에 놓는다. 이미 구운 맵 JSON에 구역·적·상자·살펴보기를 한 줄씩 얹는다(put). 다시 돌려도 같다.
맵 생성기를 다시 돌렸으면 이것도 다시 돌린다.
  python3 tools/maps/wild_fights.py"""
import json,re,sys
sys.path.insert(0,__file__.rsplit('/',1)[0])
from base import T,ex,chest,crate
from small_quests import rect
sys.path.insert(0,__file__.rsplit('/',2)[0]+"/story")
from spell_options import close_of
ROOT=__file__.rsplit('/tools/',1)[0]
# id, 맵, 가운데 칸, 적[(몬스터, dx, dy)], 싸움 크기, 구역 이름, 상자(dx, dy, 자물쇠 DC 또는 0), 전리품, 살펴보기(dx, dy, 이름, 글)
F=[
("av_kobolds","ashbrook_vale",(131,118),[("kobold_warrior",-1,0),("kobold_warrior",1,1),("kobold_warrior",2,-1),("kobold_warrior",-2,2)],"minor",("코볼트 굴 앞","The Kobold Diggings"),
 (3,2,0),{"gold":18,"sickle":1,"hide_armor":1,"spell_scroll_burning_hands":1},
 (0,3,("파다 만 굴","A Hole Half Dug"),"삽날 자국이 촘촘합니다. 굴은 세 뼘쯤 들어가다 바위에 막혔고, 바위 위에는 작은 손바닥들이 분풀이하듯 찍혀 있습니다.","The spade marks are close together. The hole goes in three spans and stops at rock, and the rock is covered in small, furious handprints.")),
("cw_gnolls","charcoal_wood",(10,37),[("gnoll_warrior",0,0),("gnoll_warrior",2,1),("gnoll_warrior",-1,2),("gnoll_warrior",1,-2)],"close",("놀들의 먹이터","The Gnolls' Kill"),
 (3,-1,0),{"gold":34,"flail":1,"morningstar":1,"beast_fang":2},
 (0,4,("반쯤 먹힌 썰매 소","A Half-Eaten Sledge Ox"),"멍에가 아직 목에 걸려 있습니다. 끌던 썰매에는 숯이 그대로 실려 있고, 고삐 끝은 잘린 것이 아니라 씹혀 있습니다.","The yoke is still round its neck. The sledge behind it is full of charcoal, and the reins haven't been cut. They've been chewed through.")),
("vm_cult","vartan_march",(93,66),[("cultist",-1,0),("cultist",1,0),("cultist",0,-2),("cultist",2,2),("cultist_fanatic",0,1)],"close",("저녁을 부르는 모임","The Dusk Callers"),
 (3,-1,15),{"gold":60,"spell_scroll_inflict_wounds":1,"spell_scroll_bane":1,"spell_scroll_command":1},
 (-3,1,("땅에 그은 원","A Circle Cut in the Turf"),"뗏장을 걷어 원을 그렸습니다. 한가운데 말뚝에는 물방울무늬 손수건이 묶여 있습니다. 오래 묶어 둔 것은 아닙니다.","They've cut a circle out of the turf. A spotted handkerchief is tied to the stake in the middle. It hasn't been there long.")),
("af_ember","amber_fields",(96,93),[("fire_elemental",0,0)],"close",("타는 두렁","The Burning Furrow"),
 (4,2,0),{"gold":70,"elixir_of_acid_resistance":1,"arrow_of_elemental_slaying":2},
 (-3,3,("재가 된 허수아비","A Scarecrow of Ash"),"허수아비가 선 채로 재가 되었습니다. 모자 챙까지 그대로인데, 손가락으로 건드리자 어깨부터 소리 없이 내려앉습니다.","The scarecrow burned standing up. Even the brim of its hat has kept its shape, until you touch it and it settles, shoulders first, without a sound.")),
("gw_green_dragon","greyear_warren",(25,26),[("young_green_dragon",0,0)],"main",("안개 드는 빈터","The Misted Clearing"),
 (4,-1,15),{"gold":240,"spell_scroll_stinking_cloud":1,"glaive":1,"elixir_of_radiant_resistance":1},
 (-3,1,("줄지어 놓인 투구들","Helmets in a Row"),"투구 아홉 개가 크기 순서대로 놓여 있습니다. 하나같이 깨끗합니다. 안쪽만 푸르게 삭았습니다.","Nine helmets, set out in order of size. Every one is polished. Only the insides have corroded green.")),
("hp_troll","high_pass",(58,55),[("troll",0,0)],"close",("고갯길 골짜기","The Hollow Below the Pass"),
 (2,2,0),{"gold":88,"maul":1,"half_plate_armor":1,"honeyed_ham":2},
 (-3,0,("뼈로 괸 솥","A Pot Propped on Bones"),"솥을 괸 것이 돌인 줄 알았는데 무릎뼈입니다. 국물 위에 우편낭 끈이 떠 있습니다.","You took the things propping up the pot for stones. They're kneecaps. The strap of a mail bag floats in the broth.")),
("sw_earth","starwreck",(54,42),[("earth_elemental",0,0)],"close",("돌이 돌아앉는 자리","Where the Stones Turn"),
 (2,3,0),{"gold":90,"war_pick":1,"arrow_of_piercing":3},
 (-3,2,("밀려난 고랑","A Plowed-Up Track"),"무언가 큰 것이 제자리에서 돌며 흙을 밀어냈습니다. 고랑은 떨어진 배 쪽으로 가다가 번번이 되돌아옵니다.","Something large has been turning on the spot, pushing the earth aside. The track heads for the fallen ship, and every time it comes back.")),
("os_chimera","olune_sanctum",(74,50),[("chimera",0,0)],"close",("담 밖의 풀밭","The Meadow Outside the Wall"),
 (2,3,15),{"gold":120,"spell_scroll_fear":1,"arrow_of_beast_slaying":3,"breastplate":1},
 (-3,2,("세 갈래로 물린 자국","Three Kinds of Bite"),"암염소 한 마리에 물린 자국이 셋입니다. 서로 먼저 먹겠다고 다툰 모양인데, 발자국은 한 마리 것입니다.","One dead goat, three different bites. They fought over who got to eat first, but there's only one set of tracks.")),
("ff_white_dragon","frozen_ford",(57,19),[("young_white_dragon",0,0)],"main",("눈 덮인 사냥터","The Snowbound Hunting Ground"),
 (-3,2,15),{"gold":210,"spell_scroll_sleet_storm":1,"splint_armor":1},
 (3,3,("얼음에 박힌 순록","A Reindeer in the Ice"),"뛰던 모습 그대로 얼었습니다. 눈 속을 들여다보니 옆에 둘이 더 있습니다. 아껴 먹는 모양입니다.","It froze mid-leap. Look down through the snow and there are two more beside it. Something is saving them for later.")),
("ff_water","frozen_ford",(59,52),[("water_elemental",0,0),("water_elemental",2,-3)],"close",("얼지 않는 웅덩이","The Pool That Won't Freeze"),
 (2,2,0),{"gold":110,"pike":1,"potion_of_superior_healing":1},
 (-3,2,("젖은 눈","Wet Snow"),"이 추위에 눈이 녹아 있습니다. 녹은 자리가 사람이 걷는 속도로 천천히 넓어집니다.","In this cold, the snow has melted here. The wet patch is spreading, about as fast as a person walks.")),
("gs_red_dragon","giant_stair",(52,70),[("young_red_dragon",0,0)],"main",("그을린 비탈","The Scorched Slope"),
 (2,3,20),{"gold":420,"plate_armor":1,"spell_scroll_wall_of_fire":1,"arrow_of_lightning":3},
 (-4,2,("녹아 붙은 방패","Shields Melted Together"),"거인의 방패 두 장이 한 덩어리로 녹아 붙었습니다. 사이에 손자국이 하나 끼어 있습니다.","Two giant shields have melted into one. There's a handprint caught between them.")),
("ca_devil","calledan",(147,28),[("horned_devil",0,0)],"main",("등 꺼진 뒷마당","The Unlit Yard"),
 (3,2,20),{"gold":380,"spell_scroll_flame_strike":1,"chain_mail":1,"arrow_of_fiend_slaying":3},
 (-3,2,("서명 없는 계약서","An Unsigned Contract"),"돌바닥에 양피지가 못 박혀 있습니다. 조건은 모두 적혀 있고 서명할 자리만 비었습니다. 그 밑으로 긁힌 손톱자국이 담까지 이어집니다.","A parchment nailed to the flagstones. The terms are all written in and only the signature is missing. Fingernail marks run from it all the way to the wall.")),
]
NO={"av_kobolds": ["삽이 아니라 손으로 판 데가 더 많습니다. 굴은 얼마 못 가 바위에 막혀 있습니다.", "More of this was dug by hand than by spade. It doesn't get far before it hits rock."],
 "cw_gnolls": ["썰매 앞에 소가 쓰러져 있습니다. 파리 떼 때문에 가까이 들여다볼 수가 없습니다.", "An ox lies in front of a sledge. The flies won't let you get a close look."],
 "vm_cult": ["누가 풀밭을 둥글게 벗겨 놓았습니다. 발자국이 너무 많아 몇이 다녀갔는지는 모르겠습니다.", "Someone has stripped a circle of grass. There are too many footprints to tell how many of them there were."],
 "af_ember": ["밭 가운데 잿빛 허수아비가 서 있습니다. 손을 대자마자 가루가 됩니다.", "A gray scarecrow stands in the field. It goes to powder the moment you touch it."],
 "gw_green_dragon": ["누가 투구를 모아 두었습니다. 코를 찌르는 냄새에 눈물이 나서 오래 볼 수 없습니다.", "Someone collects helmets. The smell stings your eyes, and you can't look for long."],
 "hp_troll": ["솥에서 김이 오릅니다. 무엇을 끓이는지는 알고 싶지 않습니다.", "Steam comes off the pot. You'd rather not know what's in it."],
 "sw_earth": ["흙이 큰 고랑으로 패어 있습니다. 배가 떨어질 때 생긴 자국 같기도 합니다.", "There's a wide furrow in the earth. It could be from when the ship came down."],
 "os_chimera": ["암염소가 물려 죽었습니다. 늑대 짓이라기에는 자국이 너무 큽니다.", "Something has killed a goat. The bites are too big for a wolf."],
 "ff_white_dragon": ["얼음 속에 뿔이 보입니다. 눈보라에 갇혀 얼어 죽은 순록이겠지요.", "You can see antlers in the ice. A reindeer that got caught in a blizzard, probably."],
 "ff_water": ["눈밭 한쪽이 젖어 있습니다. 밑에 따뜻한 샘이라도 있는 모양입니다.", "One patch of the snow is wet. There may be a warm spring underneath."],
 "gs_red_dragon": ["시커멓게 탄 쇳덩이입니다. 아직 뜨거워 만질 수 없습니다.", "A lump of blackened iron, still too hot to touch."],
 "ca_devil": ["돌바닥에 양피지 한 장이 못 박혀 있습니다. 글씨가 자꾸 눈에서 미끄러집니다.", "A sheet of parchment is nailed to the flagstones. Your eyes keep sliding off the writing."]}
STEP={"minor":"combat_close_booster","close":"combat_close_main","main":"combat_close_major"}
def body(s,key):
    """맨 윗단 목록 key의 여는 괄호 바로 뒤"""
    i=s.index("{")+1
    while True:
        a=s.index('"',i); b=s.index('"',a+1); v=b+1
        while s[v] in ": \n\t": v+=1
        if s[a+1:b]==key: return v+1
        if s[v] in "[{": i=close_of(s,v)+1
        elif s[v]=='"': i=v+json.decoder.scanstring(s,v+1)[1]-v
        else: i=re.compile(r"[,}]").search(s,v).start()
def put(m,key,rows,k="id"):
    """맨 윗단 목록 key의 맨 앞에 한 줄씩. 같은 k의 줄이 그 목록에 있으면 바꾼다(다른 목록은 건드리지 않는다)."""
    p=ROOT+"/data/maps/"+m+".json"; s=open(p).read()
    for r in rows:
        head='{"%s": %s'%(k,json.dumps(r[k])); r={k:r[k],**{a:b for a,b in r.items() if a!=k}}
        i=body(s,key); assert i>=0,(m,key)
        e=close_of(s,i-1)
        inside="\n".join(l for l in s[i:e].split("\n") if not l.lstrip().startswith(head+","))
        t=inside.rstrip()  # 마지막 줄을 갈아 끼웠으면 앞줄에 남은 쉼표를 뗀다
        if t.endswith(","): inside=t[:-1]+"\n  "
        s=s[:i]+"\n  "+json.dumps(r,ensure_ascii=False)+("," if inside.strip() else "")+("" if inside.startswith("\n") else "\n  ")+inside+s[e:]
        assert any(x.get(k)==r[k] for x in json.loads(s)[key]),(m,key)
    open(p,"w").write(s)
def main():
    enc=[]
    for i,m,(x,y),foes,size,name,(bx,by,dc),loot,(ax,ay,an,ko,en) in F:
        put(m,"zones",[{"id":i,"points":rect(x-6,y-5,x+6,y+5)}])
        put(m,"spawns",[{"id":"%s_%d"%(i,k),"cell":[x+dx,y+dy],"monster":mon,"faction":i,"facing":[-1,0]} for k,(mon,dx,dy) in enumerate(foes)])
        put(m,"objects",[chest(i+"_chest",[x+bx,y+by],dc,loot) if dc else crate(i+"_crate",[x+bx,y+by],loot)])
        put(m,"zone_rewards",[{"zone":i,"step":STEP[size]}],"zone")
        put(m,"discoveries",[{"zone":i,"size":"small","name":T(*name)}],"zone")
        put(m,"examines",[ex(i+"_sign",[x+ax,y+ay],"wis","survival",10,T(*an),T(ko,en),T(*NO[i]))])
        enc.append({"id":i,"map":m,"zone":i,"source":"original"})
    open(ROOT+"/data/content/regions/wild_encounters.json","w").write(json.dumps({"schema":"encounter_v1","note_ko":"들판의 싸움(tools/maps/wild_fights.py) — 증원 없이 한 번에 끝난다","encounters":enc},ensure_ascii=False,indent=1)+"\n")
if __name__=="__main__": main()

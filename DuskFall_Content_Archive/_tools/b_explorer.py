"""explorer/data — 탐색기가 파일로 열렸을 때 읽을 같은 내용의 .js. 원본은 각 폴더의 JSON이다."""
from ctx import *
FILES = {'dlg': '04_Dialogue_Database/dialogues.json', 'npc': '03_NPC_Database/npcs.json', 'map': '02_World_and_Maps/maps.json', 'quest': '05_Quest_Database/quests.json', 'event': '06_Event_Database/events.json', 'item': '07_Item_and_Equipment_Database/items.json', 'flag': '10_World_State_and_Flags/flags.json',
         'mon': '08_Combat_and_Character_Database/monsters.json', 'spell': '08_Combat_and_Character_Database/spells.json', 'cls': '08_Combat_and_Character_Database/classes.json', 'issue': '12_Issues_and_Validation/issues.json', 'test': '11_Playtest_Scenarios/scenarios.json'}


def write(commit):
    D = os.path.join(ARC, 'explorer', 'data')
    os.makedirs(D, exist_ok=True)
    for k, f in FILES.items():
        x = json.load(open(os.path.join(ARC, f), encoding='utf-8'))
        open(os.path.join(D, k + '.js'), 'w', encoding='utf-8').write('ARCHIVE.put(%s,%s);\n' % (json.dumps(k), json.dumps(x, ensure_ascii=False, separators=(',', ':')).replace('\u2028', ' ').replace('\u2029', ' ')))
    a = os.path.join(ARC, 'explorer', 'monsters', 'index.json')  # b_monster_art.py가 적은 그림 크기
    art = json.load(open(a)) if os.path.exists(a) else {}
    cj = json.load(open(ROOT + '/data/rules/conditions.json', encoding='utf-8'))
    cond = {x['id']: x['name']['ko'] for x in next(v for v in cj.values() if isinstance(v, list))}
    open(os.path.join(D, 'manifest.js'), 'w', encoding='utf-8').write('const MANIFEST=%s;\n' % json.dumps(dict(files=FILES, date='게임 커밋 ' + commit, mon_art=art, cond=cond), ensure_ascii=False, separators=(',', ':')))


if __name__ == '__main__':
    import subprocess
    write(subprocess.check_output(['git', '-C', ROOT, 'rev-parse', '--short', 'HEAD'], text=True).strip())

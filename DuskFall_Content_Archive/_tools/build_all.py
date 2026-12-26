"""아카이브를 한 번에 다시 만든다. 13_Raw_Data의 엔진 덤프와 시뮬레이션 기록을 읽는다(그것을 다시 뽑는 법은 README).
  python3 -B build_all.py [--cases=<파일>]  시험 항목을 엔진에서 돌릴 때 쓸 목록도 적는다"""
import sys, subprocess, time
from ctx import *
import b_dialogue, b_item, b_map, b_npc, b_event, b_quest, b_combat, b_flag, b_issue, b_flow, b_test, b_explorer

t0 = time.time()
c = Ctx()
R = {}
for n, m in [('dialogue', b_dialogue), ('item', b_item), ('map', b_map), ('npc', b_npc), ('event', b_event), ('quest', b_quest), ('combat', b_combat), ('flag', b_flag)]:
    R[n] = m.build(c)
if not isinstance(c.quests, dict):
    c.quests = {q['id']: q for q in c.quests}
R['issue'] = b_issue.build(c)
R['flow'] = b_flow.build(c)
R['test'] = b_test.build(c)
for n, m in [('dialogue', b_dialogue), ('item', b_item), ('map', b_map), ('npc', b_npc), ('event', b_event), ('quest', b_quest), ('combat', b_combat), ('flag', b_flag), ('issue', b_issue), ('flow', b_flow), ('test', b_test)]:
    m.write(c, R[n])
for a in sys.argv[1:]:
    if a.startswith('--cases='):
        json.dump(b_test.cases(c), open(a[8:], 'w'), ensure_ascii=False)
c.commit = subprocess.check_output(['git', '-C', ROOT, 'log', '-1', '--format=%h', '--', '.', ':!DuskFall_Content_Archive'], text=True).strip()
c.flow_check = b_flow.verify(c)
if True:
    import b_index
    b_index.write(c)
b_explorer.write(c.commit)
print('%.0f초' % (time.time() - t0))

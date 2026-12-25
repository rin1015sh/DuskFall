"""W8 대화 몸짓: 글에 몸짓이 적힌 노드는 그 몸짓을 한다(scenes/battle/talk_pose.gd). 적지 않은 노드는 말하기 둘을 번갈아 한다."""
POSES = {
    "nod": ["bruna_mio/refused", "calledan_factions/ashcloak", "calledan_factions/ashcloak_cut", "camp_sayra_act3/bye", "lamplighter_bells/name_no", "lm_bern/witness", "lm_rally_talk/doubt",
            "marok_camp/kas_word", "nh_gert/bye", "nh_yol/hesta", "sky_sinks/quiet"],
    "shake": ["db_oda/refuse", "orso_toll/caught"],
    "bow": ["calledan_factions/house", "calledan_house_asks/wait", "gnomon_gate/kept", "tis_ida/knew"],
    "point": ["lamplighter_bells/cleanse_ally", "lamplighter_bill/paid", "lm_dariya/pulse", "lm_dariya_calledan/after", "nh_monk/where", "tithe_night/tl_sum", "vesperon_last/weigh", "lg_roen/waiting"],
    "startle": ["iren_convoy/ask", "law_confront/let_go_fear", "lg_siena/greet", "lm_yus/a", "pick_blackmail/shout", "recruit_leonic/join", "vesperon_last/claim"],
    "fold": ["recruit_tis/calls_bluff"],
}
for pose, at in POSES.items():
    for a in at:
        did, nid = a.split("/")
        [n for n in dlg(did)["nodes"] if n["id"] == nid][0]["pose"] = pose

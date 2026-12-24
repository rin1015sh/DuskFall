import json
def dump(o,ind=0,depth=0):
    # 짧은 것은 한 줄로
    s=json.dumps(o,ensure_ascii=False)
    if len(s)<200 or not isinstance(o,(dict,list)): return s
    pad=' '*(ind+1)
    if isinstance(o,dict): b=',\n'.join(pad+json.dumps(k)+': '+dump(v,ind+1) for k,v in o.items()); return '{\n'+b+'\n'+' '*ind+'}'
    return '[\n'+',\n'.join(pad+dump(v,ind+1) for v in o)+'\n'+' '*ind+']'

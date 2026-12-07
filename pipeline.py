import json,re
from pathlib import Path

def run(source,destination):
    config=json.loads(Path(source).read_text());name=config['project'];env=config['environment']
    if not re.fullmatch('[a-z][a-z0-9-]{2,30}',name):raise ValueError('Invalid project slug')
    if env not in {'dev','stage','prod'}:raise ValueError('Unknown environment')
    result={'bucket_prefix':f'{name}-{env}','region':config['region'],'components':['s3','iam','glue'],'apply_required':True}
    Path(destination).write_text(json.dumps(result,indent=2));return result

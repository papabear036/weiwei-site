#!/bin/bash
# 每天 08:00/18:00 日記排程更新完四頁正本後執行：同步到外部站並 push，固定網址自動更新
set -e
cd ~/workspace/weiwei-site
cp ~/workspace/ts-spaces/xiao-ai-tong-xue-ri-ji-wei-wei-ban-2/index.html diary/
cp ~/workspace/ts-spaces/bu-yao-ban-fa-xing-zhui-zong-2/index.html tracker/
cp ~/workspace/ts-spaces/bu-yao-ban-hu-wan-da-zuo-zhan/index.html game/
cp -r ~/workspace/ts-spaces/bu-yao-ban-hu-wan-da-zuo-zhan/assets game/
cp ~/workspace/ts-spaces/sheng-dan-kua-nian-xiao-mi-yue-xing-cheng/index.html trip/
cp -r ~/workspace/ts-spaces/sheng-dan-kua-nian-xiao-mi-yue-xing-cheng/assets trip/
python3 - <<'PY'
import pathlib
for f in ['index.html','diary/index.html','tracker/index.html','game/index.html','trip/index.html']:
    q=pathlib.Path(f); t=q.read_text()
    if 'noindex' not in t:
        q.write_text(t.replace('<head>','<head><meta name="robots" content="noindex,nofollow">',1))
PY
git add -A && git commit -m "update $(date +%F\ %H:%M)" || true
GIT_SSH_COMMAND="ssh -i ~/workspace/weiwei-site/.ssh/deploy_key -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new -o ProxyCommand='python3 ~/workspace/weiwei-site/.ssh/proxy.py %h %p'" git push origin main

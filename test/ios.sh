# Opens the live page (and the files on this branch) in Safari on a simulated iPhone. Results land on the ios-results branch.
set -x
mkdir -p out site/new; cp -r index.html img fonts press LEN-EPK.pdf site/new/
python3 test/server.py "$PWD/site" "$PWD/out" & sleep 2
DEV=$(xcrun simctl list devices available -j | python3 -c "
import json,sys
d=json.load(sys.stdin)['devices'];c=[(r,x['name'],x['udid']) for r,v in d.items() if 'iOS' in r for x in v if x['name'] in('iPhone 17','iPhone 17 Pro','iPhone 16','iPhone 16 Pro')]
c.sort(key=lambda t:[int(n) for n in t[0].split('iOS-')[1].split('-')]);print(c[-1][2]);open('out/env.txt','a').write(str(c[-1])+'\n')")
xcrun simctl boot "$DEV"; xcrun simctl bootstatus "$DEV" -b
go(){ xcrun simctl openurl "$DEV" "$1"; }
fin(){ for i in $(seq 1 90); do [ -f "out/$1.json" ] && return; sleep 1; done; echo "timeout $1" >> out/env.txt; }
shot(){ xcrun simctl io "$DEV" screenshot "out/$1.png"; }
B=http://127.0.0.1:8000
go "$B/new/index.html?name=warm&at=0"; fin warm; sleep 20
for s in 0 0.3 1.1 1.9; do go "$B/new/index.html?name=at$s&at=$s"; fin "at$s"; sleep 1; shot "at$s"; done
for r in 1 2 3; do go "$B/new/index.html?name=new$r"; fin "new$r"; done
curl -s "https://lennartvc.github.io/len-epk/?c=$RANDOM" | shasum > out/live.sha; shasum < index.html >> out/live.sha
for h in "" watch music booking; do go "https://lennartvc.github.io/len-epk/?t=$RANDOM#$h"; sleep 16; shot "live-${h:-top}"; done
sips -Z 1000 out/*.png >/dev/null
kill %1

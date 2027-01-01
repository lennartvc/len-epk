set -x
mkdir -p out site/new site/old
cp -r index.html img fonts press LEN-EPK.pdf site/new/
git archive 3f8d955 | tar -x -C site/old
cp -r site/new site/still; sed -i "" "s/d\*22)/d*0)/" site/still/index.html; grep -c "d\*0)" site/still/index.html > out/still.txt
python3 test/server.py "$PWD/site" "$PWD/out" & sleep 2
xcodebuild -version | head -1 > out/env.txt
DEV=$(xcrun simctl list devices available -j | python3 -c "
import json,sys
d=json.load(sys.stdin)['devices'];c=[(r,x['name'],x['udid']) for r,v in d.items() if 'iOS' in r for x in v if x['name'] in('iPhone 17','iPhone 17 Pro','iPhone 16','iPhone 16 Pro')]
c.sort(key=lambda t:[int(n) for n in t[0].split('iOS-')[1].split('-')]);print(c[-1][2]);open('out/env.txt','a').write(str(c[-1])+'\n')")
xcrun simctl boot "$DEV"; xcrun simctl bootstatus "$DEV" -b
go(){ xcrun simctl openurl "$DEV" "$1"; }
fin(){ for i in $(seq 1 90); do [ -f "out/$1.json" ] && return; sleep 1; done; echo "timeout $1" >> out/env.txt; }
B=http://127.0.0.1:8000
go "$B/new/index.html?name=warm&at=0"; fin warm; sleep 20
for s in 0 0.25 0.5 1.1 1.6 1.9 2.65 3.0; do go "$B/new/index.html?name=at$s&at=$s"; fin "at$s"; sleep 1; xcrun simctl io "$DEV" screenshot "out/at$s.png"; done
for r in 1 2 3 4 5; do for v in old new still; do go "$B/$v/index.html?name=$v$r"; fin "$v$r"; done; done
for h in ""; do go "https://lennartvc.github.io/len-epk/?t=$h#$h"; sleep 14; xcrun simctl io "$DEV" screenshot "out/live-${h:-top}.png"; done
sips -Z 1000 out/*.png >/dev/null
kill %1

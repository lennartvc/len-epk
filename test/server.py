# Serves new/ and old/ with an auto-scroll probe added, and stores what the phone reports.
import http.server,os,json,sys,urllib.parse
ROOT,OUT=sys.argv[1],sys.argv[2]
PROBE=open(os.path.join(os.path.dirname(__file__),'probe.js')).read()
class H(http.server.SimpleHTTPRequestHandler):
    def __init__(s,*a,**k): super().__init__(*a,directory=ROOT,**k)
    def log_message(s,*a): pass
    def do_GET(s):
        u=urllib.parse.urlparse(s.path)
        if u.path.endswith('/index.html') and u.query:
            b=open(ROOT+u.path,encoding='utf8').read().replace('</body>','<script>'+PROBE+'</script></body>').encode()
            s.send_response(200);s.send_header('Content-Type','text/html; charset=utf-8');s.send_header('Cache-Control','no-store');s.send_header('Content-Length',str(len(b)));s.end_headers();s.wfile.write(b)
        else: super().do_GET()
    def do_POST(s):
        d=json.loads(s.rfile.read(int(s.headers['Content-Length'])))
        open(f"{OUT}/{d['name']}.json",'w').write(json.dumps(d,indent=1)); s.send_response(204);s.end_headers()
http.server.ThreadingHTTPServer(('127.0.0.1',8000),H).serve_forever()

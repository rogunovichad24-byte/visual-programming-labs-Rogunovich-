from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from urllib.parse import urlsplit, parse_qs
import json,csv,time,re,math
base=Path(__file__).parent
route='/batches_Rogunovich_241'
with (base/('data'+route+'.csv')).open(encoding='utf-8-sig') as f:
    db={int(r['id']):{k:(v if k in ('name','status') else float(v) if k=='weight' else int(v)) for k,v in r.items()} for r in csv.DictReader(f)}
class API(BaseHTTPRequestHandler):
    def send(self,data,code=200,mime='application/json'):
        if not isinstance(data,bytes):
            data=json.dumps(dict(status='ok' if code==200 else 'error',data=data),ensure_ascii=False).encode()
        self.send_response(code)
        self.send_header('Content-Type',mime+'; charset=utf-8')
        self.end_headers()
        self.wfile.write(data)
    def handle_api(self):
        u=urlsplit(self.path)
        for url,file,mime in [('/','swagger/index.html','text/html'),('/swagger-ui.css','swagger/swagger-ui.css','text/css'),('/swagger-ui-bundle.js','swagger/swagger-ui-bundle.js','application/javascript'),('/openapi.json','openapi.json','application/json')]:
            if u.path==url and self.command=='GET':return self.send((base/file).read_bytes(),200,mime)
        m=re.fullmatch(route+r'(?:/([1-9][0-9]*))?',u.path)
        if not m:return self.send('Unknown route',404)
        i=int(m[1] or 0)
        if i and i not in db:return self.send('Unknown batch',404)
        states=['planned','active','done']
        if self.command=='GET':
            s=parse_qs(u.query).get('status',[None])[0]
            if s and s not in states:return self.send('Unknown status',400)
            return self.send(db[i] if i else [x for x in db.values() if not s or x['status']==s])
        if i and self.command=='DELETE':return self.send(db.pop(i))
        if self.command!=('PUT' if i else 'POST'):return self.send('Method not allowed',405)
        try:
            length=int(self.headers.get('Content-Length',0))
            if not 0<length<8192:raise ValueError
            row=json.loads(self.rfile.read(length))
            if set(row)!={'name','kiln_id','clay_id','weight','status'} or row['status'] not in states:raise ValueError
            if not isinstance(row['name'],str) or not row['name'].strip():raise ValueError
            if any(type(row[k])!=int or not 1<=row[k]<=10 for k in ['kiln_id','clay_id']):raise ValueError
            if type(row['weight']) not in (int,float) or not math.isfinite(row['weight']) or row['weight']<=0:raise ValueError
        except (ValueError,TypeError,OverflowError):return self.send('Invalid batch',400)
        row['created_at']=db[i]['created_at'] if i else int(time.time()*1000)
        i=i or max(db,default=0)+1
        db[i]=dict(row,id=i)
        self.send(db[i])
    do_GET=do_POST=do_PUT=do_DELETE=handle_api
if __name__=='__main__':
    print('Swagger UI http://127.0.0.1:8241/')
    HTTPServer(('127.0.0.1',8241),API).serve_forever()


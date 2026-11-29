#!/usr/bin/env python3
"""Loopback-only fixture server. No external requests."""
import json
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import urlsplit, parse_qs
class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        u = urlsplit(self.path)
        status = 200
        data = {"status": "UP"}
        if u.path == '/down':
            data = {"status": "DOWN"}
        elif u.path == '/missing':
            status = 404
        elif u.path == '/api/v1/query':
            query = parse_qs(u.query).get('query', [''])[0]
            data = {'status':'success','data':{'resultType':'vector','result':[{'metric':{'instance':'lab'},'value':[1,'2.5']}]}}
            if query == 'bad':
                status = 400
                data = {'status':'error','error':'invalid expression'}
        elif u.path == '/api/v1/targets':
            data = {'status':'success','data':{'activeTargets':[{'health':'up','scrapeUrl':'http://lab','lastError':''}]}}
        elif u.path == '/api/v2/alerts':
            data = [{'labels':{'alertname':'LabAlert','severity':'warning'},'startsAt':'2026-01-01T00:00:00Z'}]
        elif u.path.endswith('/api/json'):
            data = {'building':False,'result':'SUCCESS'}
        body = json.dumps(data).encode()
        self.send_response(status); self.send_header('Content-Type','application/json'); self.send_header('Content-Length',str(len(body))); self.end_headers(); self.wfile.write(body)
    def log_message(self, *args): pass
server = HTTPServer(('127.0.0.1', 0), Handler)
with open(sys.argv[1], 'w') as f: f.write(str(server.server_port))
server.serve_forever()

from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from ipaddress import ip_address, ip_network
import socket

root = Path(__file__).resolve().parent / 'build' / 'care-signal-pwa'
class Handler(SimpleHTTPRequestHandler):
    extensions_map = {**SimpleHTTPRequestHandler.extensions_map, '.wasm': 'application/wasm', '.mjs': 'text/javascript'}
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(root), **kwargs)
    def list_directory(self, path):
        self.send_error(404)

if __name__ == '__main__':
    if not (root / 'main.dart.js').is_file():
        raise SystemExit('Missing web build. Run build-pwa.cmd first.')
    networks = [ip_network(n) for n in ['192.168.0.0/16','10.0.0.0/8','172.16.0.0/12']]
    addresses = [a for a in socket.gethostbyname_ex(socket.gethostname())[2] if any(ip_address(a) in n for n in networks)]
    if not addresses:
        raise SystemExit('Connect this PC to your private network first.')
    for address in addresses:
        print(f'Open in Safari on the same private network: http://{address}:8765/')
    print('Keep this window open. Press Ctrl+C to stop.')
    with ThreadingHTTPServer(('',8765),Handler) as server:
        server.verify_request = lambda sock, peer: any(ip_address(peer[0]) in n for n in networks) or peer[0]=='127.0.0.1'
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass

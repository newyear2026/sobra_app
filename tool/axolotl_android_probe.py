"""Read-only QA snapshots; all UI actions use Android input, not VM mutation."""
import argparse
import json
from pathlib import Path
import re
import subprocess
import time
import urllib.parse
import urllib.request


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('action', choices=['status', 'snapshot', 'tap', 'back', 'swipe', 'capture'])
    parser.add_argument('value', nargs='?', default='')
    parser.add_argument('--serial', default='emulator-5556')
    parser.add_argument('--extension', default='ext.sobra.axolotlQaSnapshot')
    parser.add_argument('--key')
    parser.add_argument('--index', type=int, default=-1)
    parser.add_argument('--output', default='output/axolotl-integration-20261117')
    args = parser.parse_args()
    command = ['/Users/jaewook/Library/Android/sdk/platform-tools/adb', '-s', args.serial]

    def adb(*parts):
        return subprocess.check_output(command + list(parts), timeout=20).decode().strip()

    matches = []
    for _ in range(15):
        pid = adb('shell', 'pidof', 'com.sobra.app.sobra_app')
        logs = adb('logcat', '-d', '-t', '300', f'--pid={pid}', '-s', 'flutter:I')
        matches = re.findall(r'Dart VM service is listening on http://127\.0\.0\.1:(\d+)(/\S+/)', logs)
        if matches:
            break
        time.sleep(1)
    if not matches:
        raise RuntimeError('QA VM service did not start')
    port, token = matches[-1]
    local_port = adb('forward', 'tcp:0', f'tcp:{port}')
    base = f'http://127.0.0.1:{local_port}{token}'

    def rpc(method, **parameters):
        with urllib.request.urlopen(base + method + '?' + urllib.parse.urlencode(parameters), timeout=20) as response:
            result = json.load(response)
        if 'error' in result:
            raise RuntimeError(result['error'])
        return result['result']

    try:
        isolate = next(i['id'] for i in rpc('getVM')['isolates'] if i.get('name') == 'main')
        if args.action == 'status':
            info = rpc('getIsolate', isolateId=isolate)
            print(json.dumps({'isolates': rpc('getVM')['isolates'],
                'rootLib': info.get('rootLib'),
                'qaRegistered': args.extension in info.get('extensionRPCs', [])}, indent=2))
            return
        for _ in range(45):
            info = rpc('getIsolate', isolateId=isolate)
            if args.extension in info.get('extensionRPCs', []):
                break
            time.sleep(1)
        snapshot = lambda: rpc(args.extension, isolateId=isolate)
        state = snapshot()
        if args.action == 'tap':
            d = state['density']
            nodes = [n for n in state['nodes'] if
                     (n.get('key') == args.key if args.key else n.get('text') == args.value)
                     and n['h'] > 0 and n['w'] > 0
                     and 0 <= (n['y'] + n['h'] / 2) * d < state['physicalHeight']
                     and 0 <= (n['x'] + n['w'] / 2) * d < state['physicalWidth']]
            if not nodes:
                raise RuntimeError(f'No visible node: {args.key or args.value}')
            n = nodes[args.index]
            adb('shell', 'input', 'tap', str(round((n['x']+n['w']/2)*d)), str(round((n['y']+n['h']/2)*d)))
        elif args.action == 'back':
            adb('shell', 'input', 'keyevent', '4')
        elif args.action == 'swipe':
            adb('shell', 'input', 'swipe', *args.value.split(','))
        if args.action in ('tap', 'back', 'swipe'):
            time.sleep(1.6)
        state = snapshot()
        if args.action == 'capture':
            folder = Path(args.output)
            folder.mkdir(parents=True, exist_ok=True)
            name = args.value or 'screen'
            with (folder / f'{name}.png').open('wb') as f:
                subprocess.run(command + ['exec-out', 'screencap', '-p'], stdout=f, check=True, timeout=45)
            (folder / f'{name}.json').write_text(json.dumps(state, ensure_ascii=False, indent=2))
        d = state['density']
        state['nodes'] = [n for n in state['nodes'] if n['h'] > 0 and
                          0 <= n['y']*d < state['physicalHeight'] and
                          0 <= n['x']*d < state['physicalWidth']]
        state['labels'] = list(dict.fromkeys(n['text'] for n in state['nodes'] if 'text' in n))
        state['keys'] = list(dict.fromkeys(n['key'] for n in state['nodes'] if 'key' in n))
        del state['nodes']
        print(json.dumps(state, ensure_ascii=False, indent=2))
    finally:
        adb('forward', '--remove', f'tcp:{local_port}')


if __name__ == '__main__':
    main()

import os, platform, subprocess, sys, threading, time, urllib.request

def monitor_agent():
    server = os.environ.get('MONITOR_SERVER', '').rstrip('/')
    token = os.environ.get('MONITOR_TOKEN', '')
    if not server or not token:
        return
    arch = 'arm64' if platform.machine().lower() in ('aarch64', 'arm64') else 'amd64'
    path = os.path.join(os.getcwd(), 'monitor-agent')
    while True:
        try:
            if not os.path.exists(path):
                print('Downloading monitor-agent', flush=True)
                urllib.request.urlretrieve(server + '/agent/' + arch, path)
                os.chmod(path, 0o755)
            env = dict(os.environ, MONITOR_SERVER=server, MONITOR_TOKEN=token)
            subprocess.run([path, '--interval', os.environ.get('MONITOR_INTERVAL', '5')], env=env)
        except Exception as e:
            print('monitor-agent error:', e, flush=True)
        time.sleep(5)

threading.Thread(target=monitor_agent, daemon=True).start()

if not os.environ.get('PORT') and os.environ.get('SERVER_PORT'):
    os.environ['PORT'] = os.environ['SERVER_PORT']

src = 'xray_app.py'
if not os.path.exists(src):
    print('Downloading python-xray-argo app.py', flush=True)
    urllib.request.urlretrieve('https://raw.githubusercontent.com/eooce/python-xray-argo/main/app.py', src)

sys.exit(subprocess.run([sys.executable, src]).returncode)

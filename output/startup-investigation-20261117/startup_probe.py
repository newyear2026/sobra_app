import json,subprocess,time,re,sys,threading
from pathlib import Path
adb='/Users/jaewook/Library/Android/sdk/platform-tools/adb'
serial='emulator-5554'; package='com.sobra.app.sobra_app'
out=Path('output/startup-investigation-20261117')
label=sys.argv[1]; count=int(sys.argv[2]); rows=[]
def run(args,timeout=35):
 return subprocess.run([adb,'-s',serial]+args,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=timeout).stdout
log=(out/f'{label}-logcat.txt').open('w')
logger=subprocess.Popen([adb,'-s',serial,'logcat','-v','threadtime','-T','1','ActivityTaskManager:I','ActivityManager:I','Choreographer:I','FlutterJNI:V','flutter:V','SobraNotifications:V','AndroidRuntime:E','EGL_emulation:V','OpenGLRenderer:W','*:S'],stdout=log,stderr=subprocess.STDOUT)
try:
 for i in range(1,count+1):
  run(['shell','am','force-stop',package]);time.sleep(.8)
  if label.startswith('update'):
   install=run(['install','--no-streaming','-r','output/update-announcement-20261117/device-validation.apk'],timeout=90)
   (out/f'{label}-{i}-install.txt').write_text(install)
   assert 'Success' in install, install
   run(['shell','am','force-stop',package])
  started=time.monotonic()
  p=subprocess.Popen([adb,'-s',serial,'shell','am','start','-W','-n',package+'/.MainActivity'],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
  try: result,_=p.communicate(timeout=6)
  except subprocess.TimeoutExpired:
   print(f'{label} run {i}: exceeds 6s, capturing emulator sample',flush=True)
   qemu=subprocess.check_output(['pgrep','-f','qemu-system-aarch64 -avd Sobra_Fresh_Test'],text=True).splitlines()[0]
   subprocess.run(['sample',qemu,'2','1','-file',str(out/f'{label}-{i}-qemu-sample.txt')],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL,timeout=12)
   result,_=p.communicate(timeout=60)
  (out/f'{label}-{i}-launch.txt').write_text(result)
  match=re.search(r'TotalTime: (\d+)',result)
  row={'run':i,'total_ms':int(match[1]) if match else None,'status':re.search(r'Status: (.+)',result)[1] if 'Status:' in result else 'unknown','wall_seconds':round(time.monotonic()-started,2)}
  rows.append(row);(out/f'{label}-results.json').write_text(json.dumps(rows,indent=2)+'\n')
  print(json.dumps(row),flush=True)
  # Permit deferred consent / ad initialization to exercise the real launch path.
  time.sleep(5)
  if row['total_ms'] is None or row['total_ms']>6000:
   run(['shell','dumpsys','activity','lastanr'])
   break
finally:
 logger.terminate();logger.wait(timeout=5);log.close()

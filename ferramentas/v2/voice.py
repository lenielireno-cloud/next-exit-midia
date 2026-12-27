import sys,json,subprocess,wave,os
# voice.py in.mp4 out.mp4 lines.json   lines: [[start,voice,text,maxdur],...]  voz: k:pm_alex, k:am_michael ... (Kokoro = vozes do Voicebox)
D=os.path.dirname(os.path.abspath(__file__))
KMAP={'leo':'k:pm_alex','m':'k:am_michael','f':'k:af_heart','m2':'k:am_adam'}
from kokoro_onnx import Kokoro;import soundfile as sf
KK=Kokoro(f'{D}/kokoro/kokoro-v1.0.onnx',f'{D}/kokoro/voices-v1.0.bin')
vin,vout,lines=sys.argv[1],sys.argv[2],json.load(open(sys.argv[3]))
tmp='/tmp/vo';os.makedirs(tmp,exist_ok=True)
args=['ffmpeg','-y','-loglevel','error','-i',vin];fc=['[0:a]volume=0.55[s]'];labs=['[s]']
for i,(st,v,txt,mx) in enumerate(lines):
    v=KMAP.get(v,v);kv=v[2:];f=f'{tmp}/{i}.wav'
    a,r=KK.create(txt,voice=kv,speed=1.0,lang='pt-br' if kv[0]=='p' else ('en-gb' if kv[0]=='b' else 'en-us'));sf.write(f,a,r,subtype='PCM_16')
    with wave.open(f) as w: d=w.getnframes()/w.getframerate()
    tempo=max(1.0,min(1.3,d/mx)) if mx else 1.0
    if mx and d/tempo>mx+0.05: print(f'WARN line {i} {d:.2f}s > {mx}s')
    args+=['-i',f];ms=int(st*1000)
    fc.append(f'[{i+1}]atempo={tempo:.3f},aresample=44100,aformat=channel_layouts=stereo,volume=1.6,adelay={ms}|{ms}[v{i}]');labs.append(f'[v{i}]')
fc.append(''.join(labs)+f'amix=inputs={len(labs)}:normalize=0,alimiter=limit=0.95[a]')
args+=['-filter_complex',';'.join(fc),'-map','0:v','-map','[a]','-c:v','copy','-c:a','aac','-b:a','160k',vout]
subprocess.run(args,check=True);print('ok',vout)

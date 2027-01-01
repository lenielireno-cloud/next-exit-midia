#!/bin/bash
# uso: mklista.sh <key> <NomeSaida>  (cfg_li_<key>.js)
k=$1;W=/home/claude/work;V=/home/claude/voz;M=/home/claude/musica
node -e "
let s=require('fs').readFileSync('$W/cfg_li_$k.js','utf8').replace('const CFG=','global.CFG=');eval(s);
const T0=2.6,DT=2.2,N=CFG.items.length,TE=T0+N*DT+0.4;const v=[[0.3,'k:pm_alex',CFG.hookV,2.3]];const fx=[];
CFG.items.forEach((it,i)=>{v.push([T0+i*DT+0.8,'k:am_michael',it[2].replace(/ \/ /g,', '),1.5]);fx.push('pop@'+(T0+i*DT).toFixed(2),'ding@'+(T0+i*DT+0.8).toFixed(2))});
v.push([TE+0.3,'k:pm_alex',CFG.endV||(CFG.end.replace(/<br>/g,' ').replace(/[^\p{L}\p{N} ?!,.]/gu,'').trim()+' Segue a gente!'),3.8]);
require('fs').writeFileSync('$V/li_$k.json',JSON.stringify(v));require('fs').writeFileSync('/tmp/li_$k.fx',fx.join(','));console.log((TE+4.6).toFixed(2))" > /tmp/li_$k.dur
DUR=$(cat /tmp/li_$k.dur)
sed "s/CFGFILE/cfg_li_$k.js/; s/^const T0=2.6/var DUR=$DUR;const T0=2.6/" $W/lista.html > $W/li_$k.html
python3 $W/render.py $W/li_$k.html /tmp/liv_$k.mp4 || exit 1
python3 $W/sfx.py /tmp/liv_$k.mp4 /tmp/lis_$k.mp4 $DUR "$(cat /tmp/li_$k.fx)" || exit 1
python3 $V/voice.py /tmp/lis_$k.mp4 /tmp/lia_$k.mp4 $V/li_$k.json || exit 1
bash $M/addmusic.sh /tmp/lia_$k.mp4 $W/$2.mp4 $M/quiz_trilha.wav && echo "ok $k"

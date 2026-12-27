#!/bin/bash
# uso: mkfrase3.sh <key>  (cfg_fr_<key>.js) -> Frase_<key>.mp4
k=$1;W=/home/claude/work;V=/home/claude/voz;M=/home/claude/musica
sed "s/CFGFILE/cfg_fr_$k.js/" $W/frase3.html > $W/fr_$k.html
node -e "
const fs=require('fs');eval(fs.readFileSync('$W/personagens.js','utf8').replace('const PERS','global.PERS'));
eval(fs.readFileSync('$W/cfg_fr_$k.js','utf8').replace('const CFG','global.CFG'));const st=s=>s.replace(/<[^>]+>/g,'').replace(/[^\p{L}\p{N} ?!,.'’]/gu,'').trim();
const L=[[0.3,'k:pm_alex',CFG.hookV,2.2]];const fx=['pop@0.1'];
CFG.scenes.forEach((s,k)=>{const s0=2.6+k*5;L.push([s0+0.4,PERS[s.A].voz,st(s.a[0]),2.1]);L.push([s0+2.6,PERS[s.B].voz,st(s.b[0]),2.2]);fx.push('whoosh@'+s0.toFixed(2),'ding@'+(s0+2.6).toFixed(2))});
fx.push('whoosh@22.6');CFG.list.forEach((l,i)=>{L.push([23.4+i*1.35,'k:am_michael',st(l[0]),1.3]);fx.push('pop@'+(23.4+i*1.35).toFixed(2))});
if(CFG.endEN){L.push([31.7,'k:pm_alex',CFG.endV,1.6]);L.push([33.4,'k:am_michael',CFG.endEN,1.5]);}else L.push([31.7,'k:pm_alex',CFG.endV,3.2]);
fs.writeFileSync('$V/fr_$k.json',JSON.stringify(L));fs.writeFileSync('/tmp/fr_$k.fx',fx.join(','));"
python3 $W/render.py $W/fr_$k.html /tmp/frv_$k.mp4 || exit 1
python3 $W/sfx.py /tmp/frv_$k.mp4 /tmp/frs_$k.mp4 38 "$(cat /tmp/fr_$k.fx)" || exit 1
python3 $V/voice.py /tmp/frs_$k.mp4 /tmp/fra_$k.mp4 $V/fr_$k.json || exit 1
bash $M/addmusic.sh /tmp/fra_$k.mp4 $W/Frase_$k.mp4 $M/feliz2.wav && echo "ok $k"

const {createAvatar}=require('@dicebear/core');const {avataaars}=require('@dicebear/collection');const fs=require('fs');
const P={
 adam:   {voz:'k:am_adam',   top:'hat',hatColor:'3c4f5c',hairColor:'e8e1e1',facialHair:'beardMajestic',facialHairColor:'e8e1e1',skinColor:'edb98a',clothing:'blazerAndSweater',clothesColor:'929598'},
 michael:{voz:'k:am_michael',top:'shortFlat',hairColor:'2c1b18',facialHair:'beardLight',facialHairColor:'2c1b18',skinColor:'d08b5b',clothing:'blazerAndShirt',clothesColor:'25557c'},
 heart:  {voz:'k:af_heart',  top:'longButNotTooLong',hairColor:'b58143',skinColor:'ffdbb4',clothing:'shirtScoopNeck',clothesColor:'ff488e'},
 bella:  {voz:'k:af_bella',  top:'curvy',hairColor:'2c1b18',skinColor:'614335',clothing:'collarAndSweater',clothesColor:'a7ffc4'},
 alex:   {voz:'k:pm_alex',   top:'shortCurly',hairColor:'2c1b18',facialHair:'beardLight',facialHairColor:'2c1b18',skinColor:'ae5d29',clothing:'hoodie',clothesColor:'5199e4'},
 dora:   {voz:'k:pf_dora',   top:'bigHair',hairColor:'724133',skinColor:'d08b5b',clothing:'shirtVNeck',clothesColor:'ffffb1',accessories:'round'},
 santa:  {voz:'k:pm_santa',  top:'winterHat1',hatColor:'ff5c5c',hairColor:'e8e1e1',facialHair:'beardMajestic',facialHairColor:'ffffff',skinColor:'ffdbb4',clothing:'overall',clothesColor:'ff5c5c'},
 daniel: {voz:'k:bm_daniel', top:'theCaesarAndSidePart',hairColor:'929598',facialHair:'moustacheFancy',facialHairColor:'929598',skinColor:'ffdbb4',clothing:'blazerAndShirt',clothesColor:'262e33',accessories:'prescription02'},
};
const E={neutro:{eyes:'default',mouth:'smile',eyebrows:'defaultNatural'},fala:{eyes:'default',mouth:'twinkle',eyebrows:'raisedExcitedNatural'},
 feliz:{eyes:'happy',mouth:'smile',eyebrows:'raisedExcitedNatural'},surpreso:{eyes:'surprised',mouth:'disbelief',eyebrows:'raisedExcited'},
 pensa:{eyes:'side',mouth:'serious',eyebrows:'upDownNatural'},triste:{eyes:'default',mouth:'sad',eyebrows:'sadConcernedNatural'},bravo:{eyes:'squint',mouth:'serious',eyebrows:'angryNatural'}};
const out={};for(const n in P){const {voz,...o}=P[n];out[n]={voz,e:{}};for(const e in E){const opt={...o,...E[e],seed:n,backgroundColor:['transparent']};
 for(const k of ['top','hatColor','hairColor','facialHair','facialHairColor','skinColor','clothing','clothesColor','accessories','eyes','mouth','eyebrows'])if(opt[k])opt[k]=[opt[k]];
 opt.facialHairProbability=o.facialHair?100:0;opt.accessoriesProbability=o.accessories?100:0;out[n].e[e]=createAvatar(avataaars,opt).toString();}}
fs.writeFileSync('/home/claude/work/personagens.js','const PERS='+JSON.stringify(out)+';\nfunction CH(n,e){return PERS[n].e[e||"neutro"]}\nfunction VOZ(n){return PERS[n].voz}\n');console.log('ok');

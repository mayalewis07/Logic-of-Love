const fs=require('fs'),vm=require('vm'),assert=require('assert/strict');
const code=fs.readFileSync('index.html','utf8').split('<script>')[1].split('let names=')[0];
vm.runInNewContext(code+`
for(let a=0;a<64;a++)for(let b=0;b<64;b++){assert.equal(add(a,b),(a+b)&63);assert.equal(greater(a,b),Number(a>b));}
for(let p=0;p<4;p++)for(let b=0;b<2;b++)assert.equal(preference(p,b),Number(p===0||p===1&&b===0||p===2&&b===1));
for(let a=0;a<32;a++)for(let b=0;b<32;b++){
const decode=x=>({answer:x&1,pref:(x>>1)&3,priority:(x>>3)&1,required:(x>>4)&1});
const A=decode(a),B=decode(b),f=(p,b)=>p===0||p===1&&b===0||p===2&&b===1;
const fa=f(A.pref,B.answer),fb=f(B.pref,A.answer),r=cell(A,B),max=A.priority||B.priority?3:1;
assert.equal(r.points,A.answer===B.answer&&fa&&fb?max:0);assert.equal(r.max,max);assert.equal(r.veto,Number(A.required&&!fa||B.required&&!fb||A.pref===3||B.pref===3));}
for(let e=0;e<2;e++)for(let h=0;h<2;h++)for(let g=0;g<2;g++)assert.equal(winnerEnable(e,h,g),Number(e&&(!h||g)));
const q={answer:1,pref:2,priority:1,required:1};assert.equal(compare(Array(16).fill(q),Array(16).fill(q)).score,48);
`,{assert});console.log('PASS: 4096 adder + 4096 comparator cases, 8 preference cases, 1024 question cells, maximum score');

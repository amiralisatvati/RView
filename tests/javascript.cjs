const assert=require('node:assert/strict');
const table=require('../inst/js/tables.js');
function ctrl(value='',checked=false){return {dataset:{},value:String(value),checked,events:{},addEventListener(k,f){this.events[k]=f},setAttribute(k,v){this[k]=v},classList:{add(){},toggle(){}}}}
function cell(x,missing=false){return {dataset:{sortType:'number',sortValue:String(x),sortMissing:String(missing)}}}
const rows=[10,2,null].map(x=>({dataset:{},cells:[cell(x,x===null)],textContent:x===null?'NA':String(x)}));
const body={rows:rows.slice(),appendChild(r){this.rows.splice(this.rows.indexOf(r),1);this.rows.push(r)}};
const h=ctrl();h.dataset.columnIndex='0';const t={tBodies:[body],querySelectorAll(){return [h]}};
const map={table:t,'.rv-table-search':ctrl(),'.rv-page-prev':ctrl(),'.rv-page-next':ctrl(),'.rv-page-label':ctrl(),'.rv-table-status':ctrl()};
table.init({dataset:{pageSize:'2'},querySelector(s){return map[s]}});
h.events.click();assert.deepEqual(body.rows.filter(r=>!r.hidden).map(r=>r.textContent),['2','10']);
h.events.click();assert.deepEqual(body.rows.filter(r=>!r.hidden).map(r=>r.textContent),['10','2']);
map['.rv-page-next'].events.click();assert.deepEqual(body.rows.filter(r=>!r.hidden).map(r=>r.textContent),['NA']);
map['.rv-table-search'].value='2';map['.rv-table-search'].events.input();assert.deepEqual(body.rows.filter(r=>!r.hidden).map(r=>r.textContent),['2']);
map['.rv-table-search'].value='';map['.rv-table-search'].events.input();assert.deepEqual(body.rows.filter(r=>!r.hidden).map(r=>r.textContent),['10','2']);
assert.equal(table.norm('علي كاظم'),'علی کاظم');assert(table.cmp(cell(1.25),cell(10),1)<0);assert.equal(table.cmp(cell('Infinity'),cell('Infinity'),1),0);
const api=require('../inst/insight/insight.js');
assert.equal(api.thresholdCount([1,2,3],2),2);assert.deepEqual(api.weighted([[90,40],[60,85]],[50,50]),[65,72.5]);assert.deepEqual(api.weighted([[90,40],[60,85]],[0,0]),[null,null]);assert.deepEqual(api.winners([10,10]),[0,1]);
function card(kind,one,all){return {dataset:{rviKind:kind},querySelector(s){return one[s]},querySelectorAll(s){return all[s]||[]}}}
const checks=[ctrl('',true),ctrl('',false)],go={};const gate=card('gate',{'.rvi-output':go},{'.rvi-assumption':checks});
const slider=ctrl(2),to={};const threshold=card('threshold',{'.rvi-output':to,'.rvi-threshold':slider},{'[data-rvi-value]':[1,2,3].map(v=>({dataset:{rviValue:String(v)}}))});
const weights=[ctrl(50),ctrl(50)],ro={};const options=[[90,40],[60,85]].map((s,i)=>({dataset:{rviName:i?'B':'A'},total:{},classList:{toggle(){}},querySelector(){return this.total},querySelectorAll(){return s.map(v=>({dataset:{rviScore:String(v)}}))}}));
const rank=card('tradeoff',{'.rvi-output':ro},{'.rvi-weight':weights,'.rvi-option':options});
api.init({querySelectorAll(){return [gate,threshold,rank]}});assert(go.textContent.startsWith('1 / 2'));checks[1].checked=true;checks[1].events.change();assert.equal(gate.dataset.rviComplete,'true');
slider.value='3';slider.events.input();assert(to.textContent.startsWith('1 / 3'));assert.equal(options[1].total.textContent,'72.50');
weights[0].value='0';weights[1].value='0';weights[0].events.input();assert(ro.textContent.includes('No ranking'));
api.init({querySelectorAll(){return [gate,threshold,rank]}});
console.log('PASS: table DOM ordering/sort/search/pagination, raw decimals, missing-last, Persian search; gate, threshold and weighted ranking event handlers; ties/zero weights/idempotence.');

const fs=require('fs'),vm=require('vm'),assert=require('assert');
const events={},cache=new Map(),worker={location:{origin:'https://example.org'},addEventListener:(k,v)=>events[k]=v,clients:{claim(){}}};
const caches={keys:async()=>[],open:async()=>({addAll:async urls=>urls.forEach(url=>cache.set(url,fs.readFileSync('.'+url))),match:async key=>cache.get(key)})};
vm.runInNewContext(fs.readFileSync('sw.js','utf8'),{self:worker,caches,URL});
(async()=>{let p;events.install({waitUntil:x=>p=x});await p;events.activate({waitUntil:x=>p=x});await p;
for(const path of ['/','/main.dart.js','/canvaskit/canvaskit.wasm','/assets/assets/bunny.svg','/icons/Icon-180.png']){
p=null;events.fetch({request:{url:'https://example.org'+path,method:'GET'},respondWith:x=>p=x});assert((await p).length>0)}
console.log('Offline simulation passed',cache.size)})();

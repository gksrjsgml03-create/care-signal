self.addEventListener('install',e=>e.waitUntil(caches.open(cacheName).then(cache=>cache.addAll(files))));
self.addEventListener('activate',e=>e.waitUntil((async()=>{
 for(const name of await caches.keys())if(name.startsWith('care-signal-')&&name!==cacheName)await caches.delete(name);
 await self.clients.claim();
})()));
self.addEventListener('fetch',e=>{
 const url=new URL(e.request.url);
 if(e.request.method!=='GET'||url.origin!==self.location.origin)return;
 const key=url.pathname==='/'?'/index.html':url.pathname;
 if(files.includes(key))e.respondWith(caches.open(cacheName).then(async cache=>(await cache.match(key))||fetch(e.request)));
});

'use strict';
const CACHE='mwvip-static-shell-v1';
const PREFIX='mwvip-static-shell-';
const CORE=[
 './',
 './index.html',
 './manifest.webmanifest',
 './offline.html',
 './app/emergency/index.html',
 './app/global-directory/index.html',
 './app/crisis-info/index.html',
 './app/flood-watch/index.html',
 './app/global-news/index.html',
 './app/offline/index.html',
 './app/explore-services/index.html',
 './app/explore-services/service.html',
 './app/update-center/index.html',
 './assets/mwvip-icon.svg'
];
const ALLOWED=new Set(CORE.map(path=>new URL(path,self.location.href).pathname));
self.addEventListener('install',event=>{
 event.waitUntil((async()=>{const cache=await caches.open(CACHE);await cache.addAll(CORE);await self.skipWaiting();})());
});
self.addEventListener('activate',event=>{
 event.waitUntil((async()=>{const keys=await caches.keys();await Promise.all(keys.filter(k=>k.startsWith(PREFIX)&&k!==CACHE).map(k=>caches.delete(k)));await self.clients.claim();})());
});
self.addEventListener('fetch',event=>{
 const request=event.request;if(request.method!=='GET')return;
 const url=new URL(request.url);if(url.origin!==self.location.origin||!ALLOWED.has(url.pathname))return;
 event.respondWith((async()=>{
  const cache=await caches.open(CACHE),cached=await cache.match(request);
  if(cached)return cached;
  try{const response=await fetch(request);if(response.ok)await cache.put(request,response.clone());return response;}
  catch(_error){if(request.mode==='navigate')return (await cache.match('./offline.html'))||new Response('Offline',{status:503,headers:{'Content-Type':'text/plain; charset=utf-8'}});throw _error;}
 })());
});

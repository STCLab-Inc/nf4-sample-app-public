// // public/sw.js
// const NF_HOST = 'nf4-onprem-demo-4525.stclab.com';
// const NF_PATH = /\/ts\.wseq/i;
// const NF_OPCODE = new Set(['5002']); // 필요시 비우면 모든 opcode 대상

// self.__NF = { mode: 'delay', delayMs: 3000 }; // pass | stall | delay | drop

// // 새 버전 등록 시 즉시 활성화/제어
// self.addEventListener('install', e => self.skipWaiting());
// self.addEventListener('activate', e => self.clients.claim());

// self.addEventListener('message', (e) => {
//   if (e.data && e.data.__NF) Object.assign(self.__NF, e.data.__NF);
// });

// self.addEventListener('fetch', (event) => {
//   const url = new URL(event.request.url);
//   if (url.host !== NF_HOST) return;
//   if (!NF_PATH.test(url.pathname)) return;
//   if (NF_OPCODE.size && !NF_OPCODE.has(url.searchParams.get('opcode'))) return;

//   const { mode, delayMs } = self.__NF;

//   if (mode === 'stall') {
//     event.respondWith(new Promise(() => {})); // 응답 없음 → 타임아웃 유도
//   } else if (mode === 'delay') {
//     event.respondWith((async () => {
//       await new Promise(r => setTimeout(r, Math.max(0, Number(delayMs) || 0)));
//       return fetch(event.request);
//     })());
//   } else if (mode === 'drop') {
//     event.respondWith(Promise.reject(new TypeError('NF injected drop'))); // 즉시 실패
//   }
//   // pass면 그냥 통과
// });

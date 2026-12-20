self.addEventListener('push',e=>{let p={};try{p=e.data.json()}catch{}e.waitUntil(self.registration.showNotification(p.title||'Klein Canada 🍁',{body:p.body||'Neue Nachricht',icon:'/icon.svg',tag:'kc-'+Date.now(),data:{url:'/\u0023betreiber'}}));});
self.addEventListener('notificationclick',e=>{e.notification.close();e.waitUntil(clients.openWindow('/#betreiber'));});

self.addEventListener('notificationclick', (event) => {
  event.notification.close();
  event.stopImmediatePropagation();
  event.waitUntil((async () => {
    const url = new URL('/#/notifications', self.location.origin).href;
    const windows = await self.clients.matchAll({
      type: 'window',
      includeUncontrolled: true,
    });
    const existing = windows.find((client) =>
      new URL(client.url).origin === self.location.origin,
    );
    if (existing) {
      const inbox = await existing.navigate(url);
      if (inbox) return inbox.focus();
    }
    return self.clients.openWindow(url);
  })());
});

// Match the Firebase JS SDK version used by firebase_core_web.
importScripts(
  'https://www.gstatic.com/firebasejs/13.1.0/firebase-app-compat.js',
  'https://www.gstatic.com/firebasejs/13.1.0/firebase-messaging-compat.js',
);

firebase.initializeApp({
  apiKey: 'AIzaSyDxLa4Ut0KLrmZ5viytndRga_PF36DuFs8',
  appId: '1:273700209235:web:56f99a4e7f8537eb6efca6',
  messagingSenderId: '273700209235',
  projectId: 'fitness-plus-fbe0f',
  authDomain: 'fitness-plus-fbe0f.firebaseapp.com',
  storageBucket: 'fitness-plus-fbe0f.firebasestorage.app',
});

firebase.messaging();

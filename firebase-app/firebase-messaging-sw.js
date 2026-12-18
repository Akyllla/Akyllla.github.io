const base = 'https://www.gstatic.com' + '/firebasejs/10.14.1/';
importScripts(base + 'firebase-app-compat.js');
importScripts(base + 'firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: "AIzaSyCDuh8R_R5y1TaF9-atI1hKJZabOtD1s0I", // <-- Исправлено на правильный apiKey!
  authDomain: "wojiaokajia.firebaseapp.com",
  projectId: "wojiaokajia",
  storageBucket: "wojiaokajia.firebasestorage.app",
  messagingSenderId: "921768559923",
  appId: "1:921768559923:web:85c6a3269df7b71c6c2a46"
});

const messaging = firebase.messaging();

// Обработка уведомлений, когда сайт закрыт или в фоне
messaging.onBackgroundMessage((payload) => {
  console.log('Получено фоновое сообщение:', payload);
  const title = payload.notification?.title || 'Новое уведомление';
  const options = {
    body: payload.notification?.body || 'Текст сообщения',
  };
  self.registration.showNotification(title, options);
});

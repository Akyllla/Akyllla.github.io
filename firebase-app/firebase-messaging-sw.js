importScripts('https://www.gstatic.com/firebasejs/10.0.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.0.0/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: "BL_uZdSKsuExZMjROqoZ5DBELMA6JciQv1e7ju2VWKjE7RbzdwUBERaDIHOATLS4IS2HRFKoBmmW9Ak47xeLFTA",
  projectId: "wojiaokajia",
  messagingSenderId: "921768559923",
  appId: "1:921768559923:web:85c6a3269df7b71c6c2a46"
});

const messaging = firebase.messaging();

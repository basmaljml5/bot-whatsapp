# 📡 توثيق API

هذا الملف يحتوي على شرح جميع نقاط النهاية (Endpoints) المتاحة في البوت.

## 🌐 Base URL

```
http://localhost:5000
```

## 📤 نقاط النهاية (Endpoints)

### 1️⃣ توصيل البوت

**طلب:**
```http
POST /api/connect
Content-Type: application/json

{
  "phoneNumber": "201234567890",
  "pairingCode": "ABCDEF"
}
```

**الرد الناجح (200):**
```json
{
  "success": true,
  "message": "جاري الاتصال..."
}
```

**الرد الفاشل (400/500):**
```json
{
  "error": "رقم الهاتف وكود الربط مطلوبان"
}
```

---

### 2️⃣ قطع الاتصال

**طلب:**
```http
POST /api/disconnect
```

**الرد:**
```json
{
  "success": true,
  "message": "تم قطع الاتصال"
}
```

---

### 3️⃣ تحديث الإعدادات

**طلب:**
```http
POST /api/settings
Content-Type: application/json

{
  "autoViewStory": true,
  "autoReact": true,
  "incognitoMode": false,
  "reactionEmoji": "😍"
}
```

**الرد:**
```json
{
  "success": true,
  "settings": {
    "autoViewStory": true,
    "autoReact": true,
    "incognitoMode": false,
    "reactionEmoji": "😍"
  }
}
```

---

### 4️⃣ الحصول على الإعدادات الحالية

**طلب:**
```http
GET /api/settings
```

**الرد:**
```json
{
  "autoViewStory": true,
  "autoReact": true,
  "incognitoMode": false,
  "reactionEmoji": "😍"
}
```

---

### 5️⃣ الحصول على حالة البوت

**طلب:**
```http
GET /api/status
```

**الرد:**
```json
{
  "status": "متصل"
}
```

---

## 🔌 Socket.io Events

### من الخادم إلى العميل:

#### `status-update`
يُرسل عند تغيير حالة الاتصال.
```javascript
socket.on('status-update', (data) => {
  console.log(data.status); // "متصل" | "جاري الاتصال" | "منفصل"
});
```

#### `settings-update`
يُرسل عند تحديث الإعدادات.
```javascript
socket.on('settings-update', (settings) => {
  console.log(settings);
});
```

#### `story-action`
يُرسل عند اكتشاف ستوري جديد.
```javascript
socket.on('story-action', (data) => {
  console.log(data.jid);      // معرف الجهة
  console.log(data.timestamp); // وقت الستوري
});
```

#### `error`
يُرسل عند حدوث خطأ.
```javascript
socket.on('error', (data) => {
  console.error(data.message);
});
```

---

## 💡 أمثلة الاستخدام

### مثال 1: الاتصال بالبوت

```javascript
fetch('/api/connect', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    phoneNumber: '201234567890',
    pairingCode: 'ABCDEF'
  })
})
.then(res => res.json())
.then(data => console.log(data));
```

### مثال 2: تفعيل التفاعل بالإيموجي

```javascript
fetch('/api/settings', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    autoReact: true,
    reactionEmoji: '❤️'
  })
})
.then(res => res.json())
.then(data => console.log(data.settings));
```

### مثال 3: الاستماع لحالة البوت

```javascript
const socket = io();

socket.on('status-update', (data) => {
  if (data.status === 'متصل') {
    console.log('✅ البوت متصل الآن!');
  }
});
```

---

## ⏱️ حدود المعدل (Rate Limiting)

لا توجد حدود للمعدل حالياً، لكن يُنصح بعدم إرسال أكثر من 10 طلبات في الثانية.

---

## 🔐 الأمان

- جميع الطلبات يجب أن تكون عبر HTTP
- لا تشارك كود الربط مع أحد
- حافظ على سرية رقم هاتفك

---

## 🐛 رموز الأخطاء

| الكود | المعنى |
|------|--------|
| 200 | نجاح العملية |
| 400 | طلب غير صحيح |
| 500 | خطأ في الخادم |

---

## 📖 ملاحظات مهمة

1. يجب توصيل البوت قبل استخدام أي ميزات أخرى
2. الجلسات تُحفظ محلياً في مجلد `sessions/`
3. السلوكيات التلقائية تعمل فقط عند فتح الستوري مباشرة

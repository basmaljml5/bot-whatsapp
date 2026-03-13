# 👨‍💻 دليل التطوير

إذا كنت مهتماً بتطوير البوت وإضافة ميزات جديدة، اتبع هذا الدليل.

---

## 🏗️ هيكل المشروع

```
📦 whatsapp-story-bot/
│
├── 📁 server/
│   ├── index.js          # السيرفر الرئيسي (Express + Socket.io)
│   └── bot.js            # فئة البوت (Baileys)
│
├── 📁 public/
│   ├── index.html        # HTML الرئيسي
│   ├── app.js            # JavaScript الأمامي
│   └── styles.css        # التصاميم
│
├── 📁 sessions/          # حفظ الجلسات (محلي)
│
├── package.json          # تعريف المشروع
├── .gitignore            # ملفات المتجاهلة
├── .env.example          # متغيرات البيئة (مثال)
│
└── README.md             # التوثيق

```

---

## 🔌 معمارية النظام

```
┌─────────────────────────────────────────────────────────┐
│                     المتصفح (Browser)                   │
│   ┌────────────┐  ┌─────────────┐  ┌──────────────┐    │
│   │ HTML       │  │ CSS         │  │ JavaScript   │    │
│   │ (index)    │  │ (styles)    │  │ (app.js)     │    │
│   └──────┬─────┘  └─────────────┘  └──────┬───────┘    │
│          │                                 │             │
│          └─────────────────────────────────┘             │
│                      HTTP + WebSocket                    │
└──────────────────────────┬──────────────────────────────┘
                           │
                    ┌──────▼──────┐
                    │  Express.js │
                    │  (index.js) │
                    └──────┬──────┘
                    ┌──────▼──────┐
        ┌───────────▼──────┬──────▼───────────┐
        │                  │                  │
    ┌───▼──────┐   ┌──────▼──────┐   ┌───────▼────┐
    │ API      │   │ WebSocket   │   │ Session    │
    │ Routes   │   │ (Socket.io) │   │ Management │
    └──────────┘   └──────┬──────┘   └────────────┘
                          │
                    ┌─────▼─────┐
                    │  Bot.js   │
                    │ (Baileys) │
                    └─────┬─────┘
                          │
                    ┌─────▼─────┐
                    │ WhatsApp  │
                    │  API      │
                    └───────────┘
```

---

## 🔧 إضافة ميزة جديدة

### مثال: إضافة ميزة "الرد التلقائي على الرسائل"

#### خطوة 1: تعديل `bot.js`

أضف دالة جديدة:

```javascript
// في bot.js
async sendAutoReply(jid, message) {
  try {
    if (!this.socket) throw new Error('البوت غير متصل');
    
    await this.socket.sendMessage(jid, {
      text: message
    });
    
    console.log(`📧 تم إرسال رد تلقائي لـ ${jid}`);
  } catch (error) {
    console.error('❌ خطأ في الرد:', error);
  }
}
```

#### خطوة 2: تعديل `server/index.js`

أضف متغير إعدادات:

```javascript
let settings = {
  autoViewStory: true,
  autoReact: true,
  incognitoMode: false,
  reactionEmoji: '😍',
  autoReplyMessage: 'شكراً لك! 😊',    // جديد
  autoReplyEnabled: false                // جديد
};
```

أضف مستمع للرسائل الواردة:

```javascript
botInstance.on('message-received', (data) => {
  if (settings.autoReplyEnabled) {
    botInstance.sendAutoReply(data.jid, settings.autoReplyMessage);
  }
});
```

#### خطوة 3: تعديل `public/app.js`

أضف إعدادات جديدة:

```javascript
let settings = {
  // ... الإعدادات السابقة
  autoReplyMessage: 'شكراً لك! 😊',
  autoReplyEnabled: false
};
```

أضف إلى الواجهة:

```javascript
<div class="settings-item">
  <div class="settings-item-label">
    <span>الرد التلقائي على الرسائل</span>
  </div>
  <div class="toggle-switch" data-setting="autoReplyEnabled"
       onclick="toggleSetting('autoReplyEnabled', this)">
    <div class="toggle-circle"></div>
  </div>
</div>

<div class="form-group">
  <label>نص الرد التلقائي</label>
  <input type="text" name="autoReplyMessage" 
         placeholder="أدخل النص الذي تريد إرساله">
</div>
```

---

## 📝 كتابة الأكواد النظيفة

### قواعد الكود:

1. **استخدم تعليقات واضحة:**
```javascript
// ❌ سيء
const f = (a) => a * 2;

// ✅ جيد
// حساب الضعف
const double = (number) => number * 2;
```

2. **أسماء المتغيرات واضحة:**
```javascript
// ❌ سيء
let x = true;

// ✅ جيد
let isConnected = true;
```

3. **معالجة الأخطاء:**
```javascript
try {
  // العملية
  await this.socket.connect();
} catch (error) {
  console.error('❌ خطأ:', error.message);
  this.emit('error', error);
}
```

4. **استخدام Async/Await:**
```javascript
// ✅ جيد
async function connectBot() {
  try {
    await bot.connect();
  } catch (error) {
    console.error(error);
  }
}

// ❌ تجنب Callbacks العميقة
function connectBot() {
  bot.connect(function(err) {
    if (err) {
      // ...
    }
  });
}
```

---

## 🧪 الاختبار (Testing)

### تشغيل وضع التطوير:

```bash
npm run dev
```

هذا سيعيد تشغيل البرنامج تلقائياً عند كل تغيير.

### الاختبار اليدوي:

1. افتح Developer Tools (F12)
2. انظر في Console للأخطاء
3. فحص Network للطلبات

### الاختبار التلقائي (في المستقبل):

```bash
npm test
```

---

## 🚀 نشر التغييرات

### إذا كنت تستخدم Git:

```bash
# 1. أضف التغييرات
git add .

# 2. اكتب وصف التغييرات
git commit -m "إضافة ميزة الرد التلقائي"

# 3. رفع للخادم
git push origin main
```

---

## 📚 مصادر مفيدة

### مكتبات مهمة:

1. **Baileys** - واجهة WhatsApp
   - [GitHub](https://github.com/WhiskeySockets/Baileys)
   - [الأحداث المتاحة](https://github.com/WhiskeySockets/Baileys#events)

2. **Express.js** - إطار العمل
   - [التوثيق الرسمي](https://expressjs.com/)

3. **Socket.io** - الاتصال المباشر
   - [التوثيق](https://socket.io/docs/)

---

## 🎯 أفكار ميزات جديدة

### يمكنك تطوير:

1. **📊 إحصائيات:**
   - عدد الستوريهات المكتشفة
   - عدد التفاعلات المرسلة
   - آخر وقت نشط

2. **🔔 الإشعارات:**
   - إشعارات عندما يكون هناك ستوري جديد
   - تنبيهات الأخطاء

3. **💾 النسخ الاحتياطية:**
   - حفظ قائمة الأشخاص
   - حفظ سجل الأحداث

4. **🎨 التحسينات:**
   - ثيمات مختلفة
   - لغات أخرى
   - تعديل الألوان

---

## 🔍 استكشاف الأخطاء في التطوير

### استخدم `console.log`:

```javascript
console.log('📍 نقطة تفتيش 1');
console.log('القيمة:', variable);
console.error('❌ خطأ:', error);
```

### استخدم Debugger:

```javascript
debugger; // سيتوقف الكود هنا عند فتح F12
```

---

## 📞 الحصول على المساعدة

إذا عثرت على مشكلة في التطوير:

1. اقرأ الأخطاء في Console بعناية
2. ابحث عن الحل في مستندات المكتبات
3. استخدم Google Search
4. اطلب مساعدة من المجتمع

---

**استمتع بالتطوير! 🚀**

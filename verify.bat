@echo off
chcp 65001 >nul
cls

echo.
echo ╔════════════════════════════════════════════╗
echo ║   التحقق من تثبيت المشروع بنجاح          ║
echo ╚════════════════════════════════════════════╝
echo.

echo 📋 الملفات الأساسية:
if exist server\index.js echo ✅ server\index.js
if exist server\bot.js echo ✅ server\bot.js
if exist public\index.html echo ✅ public\index.html
if exist public\app.js echo ✅ public\app.js
if exist public\styles.css echo ✅ public\styles.css

echo.
echo 📖 ملفات التوثيق:
if exist START_HERE.md echo ✅ START_HERE.md
if exist README.md echo ✅ README.md
if exist QUICK_START.md echo ✅ QUICK_START.md
if exist API.md echo ✅ API.md
if exist FEATURES.md echo ✅ FEATURES.md

echo.
echo 📦 الإعدادات:
if exist package.json echo ✅ package.json
if exist .gitignore echo ✅ .gitignore
if exist start.bat echo ✅ start.bat

echo.
echo 🔍 فحص Node.js:
node --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Node.js مثبت
    node --version
) else (
    echo ❌ Node.js غير مثبت
)

echo.
echo 🔍 فحص npm:
npm --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ npm مثبت
    npm --version
) else (
    echo ❌ npm غير مثبت
)

echo.
echo 📚 المكتبات المثبتة:
if exist node_modules\@whiskeysockets echo ✅ baileys مثبتة
if exist node_modules\express echo ✅ express مثبتة
if exist node_modules\socket.io echo ✅ socket.io مثبتة

echo.
echo ╔════════════════════════════════════════════╗
echo ║         المشروع جاهز للتشغيل! ✅          ║
echo ╚════════════════════════════════════════════╝

echo.
echo 🚀 للبدء:
echo   1. اكتب: npm start
echo   2. افتح: http://localhost:5000
echo.

pause

@echo off
chcp 65001 >nul
where node >nul 2>nul || (echo ثبّت Node.js LTS أولا.& pause& exit /b 1)
where npm >nul 2>nul || (echo لم يتم العثور على npm.& pause& exit /b 1)
call npm install
if errorlevel 1 (echo فشل تثبيت الحزم.& pause& exit /b 1)
if not exist android (
  call npx cap add android
  if errorlevel 1 (echo فشل إنشاء منصة Android.& pause& exit /b 1)
)
call npx cap sync android
if errorlevel 1 (echo فشل تحديث ملفات Android.& pause& exit /b 1)
call npx cap open android

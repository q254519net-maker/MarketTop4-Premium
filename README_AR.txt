مشروع MarketTop4 Premium للأندرويد
==================================

المصدر: MarketTop4_Premium_updated.zip (النسخة التي رفعتها أخيراً).
اسم التطبيق: MarketTop4 Premium
معرّف Android: com.markettop4.premium

ما تم تجهيزه:
- الاحتفاظ بملفات الموقع الأصلية وقاعدة الأسماء داخل www.
- تضمين manifest والأيقونات والخلفية.
- إعداد Capacitor لتغليف المشروع كتطبيق Android.
- تضمين الملفات المحلية في Service Worker للعمل دون اتصال بعد التثبيت والتحميل الأول.
- أزرار الحروف لا تركز مربع البحث؛ يمكن الكتابة بلمس مربع البحث نفسه.
- الإضافات والحذف المحليان يستخدمان localStorage.

حدود العمل دون إنترنت:
- البحث في قائمة العلامات والبيانات المخزنة محلياً يعمل دون اتصال.
- فتح المواقع الرسمية أو نتائج Google يحتاج إلى الإنترنت.
- بيانات localStorage محفوظة على الجهاز نفسه ولا تتم مزامنتها تلقائياً مع أجهزة أخرى.

إنشاء APK على Windows:
1. ثبّت Node.js LTS وAndroid Studio (مع Android SDK) على الكمبيوتر.
2. فك ضغط هذا الملف.
3. افتح المجلد الناتج في Terminal أو PowerShell.
4. نفّذ الأوامر التالية بالترتيب:
   npm install
   npx cap add android
   npx cap sync android
   npx cap open android
5. في Android Studio انتظر انتهاء Gradle Sync.
6. اختر Build > Build Bundle(s) / APK(s) > Build APK(s).
7. ملف APK التجريبي يظهر عادة في:
   android/app/build/outputs/apk/debug/app-debug.apk

إذا كان مجلد android موجوداً مسبقاً، تجاوز الأمر npx cap add android ونفّذ sync فقط.

مهم: هذه حزمة مصدر Android جاهزة للبناء وليست APK. لم يتم توليد APK في هذه البيئة لعدم توفر Android SDK وGradle. يتطلب البناء كمبيوتراً عليه Android Studio.

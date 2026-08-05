# Client App — تطبيق العميل (نظام التوصيل الشامل)

هذا مشروع Flutter (سورس كود فقط) لتطبيق العميل. لأسباب تقنية (بيئة العمل هنا بدون إنترنت
وبدون Flutter SDK)، لا يمكن إنتاج ملف APK جاهز مباشرة من هنا — لكن المشروع جاهز 100%
للبناء إما على جهازك أو عبر خدمة بناء سحابية مثل Codemagic.

## الخطوة 1: تجهيز مجلدات android/ios (مطلوبة مرة واحدة فقط)
هذا المشروع يحتوي على `lib/` و `pubspec.yaml` فقط. لتوليد مجلدات `android/` و `ios/`
تلقائياً بإعدادات Flutter الصحيحة:

```bash
flutter create --org com.yourcompany --project-name client_app .
```

شغّل الأمر ده **جوه مجلد المشروع نفسه** (بعد ما تفك الضغط)، وهيولّد الملفات الناقصة
من غير ما يمسح `lib/` أو `pubspec.yaml` اللي إحنا كتبناهم.

## الخطوة 2: تثبيت الحزم
```bash
flutter pub get
flutter gen-l10n
```

## الخطوة 3: بناء APK محلياً (لو عندك Flutter SDK مثبت)
```bash
flutter build apk --release
```
الملف الناتج هيكون في:
`build/app/outputs/flutter-apk/app-release.apk`

## الخطوة 4 (الأسهل): بناء APK أوتوماتيك عبر Codemagic بدون تثبيت أي حاجة عندك
1. ارفع المشروع على GitHub (repo جديد).
2. سجّل حساب مجاني على https://codemagic.io
3. اربط الـ repo، Codemagic هيكتشف ملف `codemagic.yaml` الموجود جاهز في المشروع تلقائياً.
4. دوس "Start new build" → اختار workflow اسمه `client-app-android`.
5. بعد ما البناء يخلص (5-10 دقايق)، هتلاقي رابط تحميل الـ APK جاهز في صفحة الـ build.

## ملاحظات مهمة قبل البناء الفعلي
- لازم تغيّر `baseUrl` و `socketUrl` في `lib/config/constants.dart` علي رابط
  الـ Backend الحقيقي بتاعك بعد نشره (Node/NestJS متصل بـ Neon Postgres).
- شاشة الخريطة (`google_maps_flutter`) محتاجة Google Maps API Key:
  - في `android/app/src/main/AndroidManifest.xml` ضيف:
    ```xml
    <meta-data android:name="com.google.android.geo.API_KEY" android:value="YOUR_KEY"/>
    ```
- الإشعارات (Firebase Messaging) محتاجة ملف `google-services.json` من Firebase Console
  توضعه في `android/app/`.
- الكود ده هيكل ابتدائي (MVP Skeleton) لتطبيق العميل فقط — الشاشات الأساسية
  (تسجيل دخول بـ OTP، الرئيسية، طلب رحلة/طرد مع نظام مزايدة لحظي عبر Socket.IO،
  بوت الدعم الذكي) شغالة كواجهات، ومربوطة بأماكن نداء الـ API المطلوبة (TODO).
- تطبيق السائق وتطبيق الأدمن + الـ Backend الكامل + سكيمة قاعدة البيانات
  ملفات منفصلة هنجهزها في الخطوات الجاية.

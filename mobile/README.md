# زاد الصائم — Android

نسخة Flutter مستقلة عن ملفات الويب.

## البناء المحلي
يتطلب Flutter SDK وAndroid SDK.

```sh
cd mobile
flutter create --platforms=android --org com.zadalsaim .
flutter pub get
flutter analyze
flutter build apk --debug
```

ملف الاختبار المتوقع: `build/app/outputs/flutter-apk/app-debug.apk`.

لم يتم تنفيذ البناء أو اختبار التطبيق بعد. الصفحات غير المكتملة تعرض رسالة واضحة بدلاً من بيانات دينية أو مواقيت غير مؤكدة. التصميم الحالي أولي.

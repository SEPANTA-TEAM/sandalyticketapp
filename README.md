# اپلیکیشن صندلی تیکت (Sandal Ticket App)

یک اپلیکیشن اندروید ساده که وبسایت sandalyticket.ir را در WebView نمایش می‌دهد.

## نحوه ساخت APK

### با استفاده از Android Studio:

1. **Android Studio را باز کنید**
2. **File → Open** را انتخاب کنید
3. پوشه `SandalApp` را انتخاب کنید
4. منتظر بمانید تا Gradle sync شود
5. **Build → Build Bundle(s) / APK(s) → Build APK(s)** را کلیک کنید
6. فایل APK در `SandalApp/app/build/outputs/apk/debug/` ایجاد می‌شود

### با استفاده از Command Line (gradle):

```bash
cd SandalApp
./gradlew assembleDebug
```

فایل APK در این مسیر قرار می‌گیرد:
```
app/build/outputs/apk/debug/app-debug.apk
```

## ویژگی‌ها

✅ باز کردن سایت sandalyticket.ir
✅ پشتیبانی از JavaScript
✅ دکمه Back برای بازگشت در سایت
✅ دسترسی کامل به اینترنت
✅ فارسی (RTL) support

## الزامات

- Android SDK 24 یا بالاتر
- Java 11 یا بالاتر
- Gradle 8.0+

## نصب بر روی دستگاه

```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

## توضیحات فایل‌ها

- `AndroidManifest.xml` - تنظیمات اپلیکیشن و permissions
- `MainActivity.java` - فعالیت اصلی برنامه
- `activity_main.xml` - Layout (صفحه‌بندی)
- `build.gradle` - تنظیمات Gradle و وابستگی‌ها
- `strings.xml` - متن‌های برنامه
- `styles.xml` - استایل‌های برنامه

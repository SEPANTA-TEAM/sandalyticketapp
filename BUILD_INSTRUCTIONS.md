# 📱 نحوه ساخت و نصب APK

## الزامات:
- **Java JDK 11+** ([دانلود](https://www.oracle.com/java/technologies/downloads/))
- **Android SDK** (تنها Android Studio یا Command Line Tools)

---

## ✅ روش 1: با Android Studio (سهل‌ترین)

1. **Android Studio رو دانلود و نصب کنید:**
   - https://developer.android.com/studio

2. **پروژه رو باز کنید:**
   - File → Open → پوشه `SandalApp`

3. **منتظر بمانید** تا Gradle sync شود (۲-۳ دقیقه)

4. **APK رو بسازید:**
   - **Build** → **Build Bundle(s) / APK(s)** → **Build APK(s)**
   - یا: **Ctrl+F9** (Windows) / **Cmd+F9** (Mac)

5. **نتیجه:**
   ```
   app/build/outputs/apk/debug/app-debug.apk ✅
   ```

---

## ✅ روش 2: Command Line (بدون Android Studio)

### مرحله 1: نصب Java
```bash
# Windows
choco install jdk11  # یا دانلود دستی

# Mac
brew install openjdk@11

# Linux
sudo apt install openjdk-11-jdk
```

### مرحله 2: نصب Android SDK
**گزینه الف:** Android Studio
- از Android Studio استفاده کنید (روش 1)

**گزینه ب:** Command Line Tools
```bash
# دانلود: https://developer.android.com/studio#command-tools
# و نصب...
```

### مرحله 3: ساخت APK

**Windows:**
```bash
cd C:\path\to\SandalApp
gradlew.bat assembleDebug
```

**Mac/Linux:**
```bash
cd /path/to/SandalApp
chmod +x gradlew
./gradlew assembleDebug
```

### نتیجه:
```
app/build/outputs/apk/debug/app-debug.apk ✅
```

---

## 📲 نصب APK روی گوشی

### با USB:
```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

### بدون USB (انتقال فایل):
1. فایل `app-debug.apk` رو از کامپیوتر بفرستید
2. روی گوشی: تنظیمات → امنیت → اجازه نصب از منابع نامعلوم
3. فایل رو باز کنید و نصب کنید

---

## 🔧 عیب‌یابی

**خطا: Java not found**
- Java JDK رو نصب کنید (نه JRE)
- Path رو بررسی کنید: `java -version`

**خطا: Android SDK not found**
- Android Studio رو نصب کنید
- یا: Command Line Tools رو دانلود کنید

**خطا: Gradle timeout**
- VPN رو خاموش کنید
- یا: از `--offline` استفاده کنید

**ساخت بسیار کند است**
- اولین بار ۵-۱۰ دقیقه طول می‌کشد
- بارهای بعدی سریع‌تر است

---

## 📧 نیاز به کمک؟

پروژه شامل موارد زیر است:
- `MainActivity.java` - کد اصلی
- `activity_main.xml` - صفحه‌بندی
- `AndroidManifest.xml` - تنظیمات
- `build.gradle` - وابستگی‌ها

✨ **موفق باشید!**

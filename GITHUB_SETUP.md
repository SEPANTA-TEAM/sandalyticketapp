# 📱 راهنمایی GitHub برای ساخت APK خودکار

## ✅ مرحله 1: GitHub Account
1. به https://github.com بروید
2. ثبت‌نام کنید (رایگان)

---

## ✅ مرحله 2: Repository جدید
1. بر روی **+** (بالا راست) کلیک کنید
2. **New repository** انتخاب کنید
3. **Repository name:** `SandalApp`
4. **Public** انتخاب کنید (یا Private)
5. **Create repository** کلیک کنید

---

## ✅ مرحله 3: فایل‌ها رو اپلود کنید

### روش 1: Git Command Line
```bash
cd SandalApp
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/SandalApp.git
git push -u origin main
```

### روش 2: GitHub Desktop
1. GitHub Desktop رو دانلود کنید
2. **Add → Clone repository**
3. فایل‌ها رو در پوشه کپی کنید
4. **Publish repository** کلیک کنید

### روش 3: وب GitHub
1. به repository بروید
2. **Add file → Upload files**
3. تمام فایل‌های SandalApp رو drag کنید

---

## ✅ مرحله 4: APK رو دریافت کنید

### بعد از اپلود:
1. به **Actions** tab بروید
2. **Build APK** workflow رو کلیک کنید
3. چند ثانیه منتظر بمانید...
4. ✅ **Build APK** (سبز) = موفق!

### دانلود APK:
1. روی **Build APK** کلیک کنید
2. بخش **Artifacts** رو باز کنید
3. **app-debug** رو دانلود کنید
4. فایل zip رو باز کنید
5. **app-debug.apk** = نهایی! 🎉

---

## 📲 نصب روی گوشی

**روش 1: انتقال مستقیم**
```bash
adb install app-debug.apk
```

**روش 2: بدون USB**
- فایل را با Bluetooth یا ایمیل بفرستید
- روی گوشی تنظیمات → امنیت → اجازه نصب از منابع نامعلوم
- فایل را باز کنید و نصب کنید

---

## 🔧 نکات مهم

✅ GitHub Actions رایگان است
✅ APK هر بار خودکار ساخته می‌شود
✅ فایل در Artifacts قابل دانلود است
✅ تا ۹۰ روز ذخیره می‌شود

---

## ❓ مشکلات

**اگر Build Failed شد:**
- به logs بروید
- معمولاً مربوط به Java یا SDK است
- workflow خود را بررسی کنید

---

🎉 **تمام! اپلیکیشن شما آماده است!**

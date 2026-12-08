# Art Scanner

اپلیکیشن Flutter برای تحلیل آثار هنری از روی عکس با Google Gemini.

## اجرا

```bash
flutter pub get
flutter run
```

کلید Gemini را کاربر داخل برنامه وارد می‌کند و نباید در کد نوشته شود. عکس انتخاب‌شده برای تحلیل به سرویس Gemini گوگل فرستاده می‌شود.

## بیلد Release

فایل `android/key.properties.example` را با نام `android/key.properties` کپی و پر کنید و کلید امضا را در `android/app/` بگذارید. این دو فایل نباید commit شوند.

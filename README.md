# تطبيق أذكار المسلم (Flutter)

تطبيق أذكار إسلامي حديث مبني بإطار العمل **Flutter** بتصميم **Material 3** ودعم كامل للغة العربية (من اليمين إلى اليسار RTL).

## المميزات
- **أذكار الصباح والمساء**، **أذكار بعد الصلاة**، **أذكار النوم**، **أذكار الاستيقاظ**، و**أدعية متنوعة**.
- **عداد تكرار تفاعلي** لكل ذكر مع شريط تقدم ونبضة اهتزاز خفيفة (Haptic Feedback) وزر نسخ النص.
- **سبحة إلكترونية** مع اختيار الذكر، حلقة تقدم دائرية، حفظ تلقائي، وزر تصفير.
- **الوضع الداكن والفاتح** مع إمكانية تكبير وتصغير خط الأذكار وحفظ التفضيلات تلقائياً.

## هيكل المشروع
```text
lib/
├── main.dart
├── theme/
│   └── app_theme.dart
├── models/
│   └── thikr_model.dart
├── data/
│   └── athkar_data.dart
├── screens/
│   ├── home_screen.dart
│   ├── athkar_list_screen.dart
│   ├── tasbeeh_screen.dart
│   └── settings_screen.dart
└── widgets/
    ├── category_card.dart
    └── thikr_card.dart
```

## طريقة التشغيل
1. فك ضغط الملف وافتح المجلد في الطرفية (Terminal).
2. أنشئ ملفات المنصات (`android/` و `ios/`) المتوافقة مع نسختك من Flutter:
   ```bash
   flutter create .
   ```
3. ثبّت الحزم المطلوبة:
   ```bash
   flutter pub get
   ```
4. شغّل التطبيق على المحاكي أو جهازك:
   ```bash
   flutter run
   ```

# 🛍️ متجري - Flutter Mini Store App

تطبيق متجر مصغر مبني بـ Flutter باللغة العربية مع Clean Architecture و Bloc/Cubit.

---

## 📱 الشاشات

| الشاشة | الوصف |
|--------|-------|
| Splash | شاشة بداية مع تحقق حالة الدخول |
| Login | دخول بالإيميل أو رقم الجوال |
| OTP | توثيق رقم الجوال (الكود: 0000) |
| Home | قائمة المنتجات مع فلتر وبحث |
| Product Detail | تفاصيل المنتج مع إضافة للسلة |
| Cart | سلة التسوق مع تحكم بالكميات |

---

## 🏗️ هيكلة الكود (Clean Architecture)

```
lib/
├── core/
│   ├── constants/       # ثوابت التطبيق
│   ├── theme/          # الثيم والألوان
│   ├── utils/          # API client, Local Storage
│   └── widgets/        # Widgets مشتركة
│
└── features/
    ├── auth/
    │   ├── data/
    │   ├── domain/
    │   └── presentation/
    │       ├── cubit/   ← AuthCubit, AuthState
    │       └── pages/   ← LoginPage, OtpPage, SplashPage
    │
    ├── home/
    │   ├── data/
    │   │   ├── models/      ← ProductModel
    │   │   └── repositories/ ← ProductRepositoryImpl
    │   ├── domain/
    │   │   └── entities/    ← Product, Rating
    │   └── presentation/
    │       ├── cubit/       ← ProductsCubit, ProductsState
    │       ├── pages/       ← HomePage
    │       └── widgets/     ← ProductCard
    │
    ├── product_detail/
    │   └── presentation/
    │       └── pages/       ← ProductDetailPage
    │
    └── cart/
        └── presentation/
            ├── cubit/       ← CartCubit, CartState
            └── pages/       ← CartPage
```

---

## ⚙️ State Management

**Bloc/Cubit** مع الحالات التالية:

### AuthCubit
- `AuthInitial` - الحالة الابتدائية
- `AuthLoading` - جاري التحميل
- `AuthPhoneOtpSent` - تم إرسال OTP
- `AuthSuccess` - نجاح الدخول
- `AuthError` - خطأ في الدخول
- `AuthOtpError` - رمز OTP خاطئ

### ProductsCubit
- `ProductsInitial`
- `ProductsLoading`
- `ProductsLoaded` (مع فلتر الفئة + البحث)
- `ProductsError`

### CartCubit
- `CartState` (يحتوي Map من المنتجات والكميات)
- عمليات: إضافة، إزالة، تعديل الكمية، مسح الكل

---

## 🔑 المميزات

- ✅ **حفظ حالة الدخول** - SharedPreferences
- ✅ **دخول بالإيميل أو الجوال**
- ✅ **اختيار الدولة** (8 دول خليجية وعربية)
- ✅ **OTP مع عداد تنازلي** (رمز ثابت: 0000)
- ✅ **جلب المنتجات من API** - fakestoreapi.com
- ✅ **فلتر الفئات والبحث**
- ✅ **سلة تسوق كاملة** مع تحكم بالكميات
- ✅ **Shimmer Loading** لبطاقات المنتجات
- ✅ **معالجة حالات الخطأ** مع إعادة المحاولة
- ✅ **تصميم RTL عربي** كامل
- ✅ **Hero Animation** على صورة المنتج

---

## 📦 المكتبات

| المكتبة | الاستخدام |
|---------|-----------|
| `flutter_bloc` | State Management |
| `equatable` | مقارنة الحالات |
| `http` | طلبات الشبكة |
| `shared_preferences` | حفظ حالة الدخول |
| `cached_network_image` | تخزين الصور مؤقتاً |
| `shimmer` | Loading animations |
| `animate_do` | Page animations |
| `badges` | عداد سلة التسوق |
| `google_fonts` | خط Cairo |

---

## 🚀 تشغيل المشروع

```bash
# نسخ المشروع
git clone https://github.com/YOUR_USERNAME/flutter_store.git
cd flutter_store

# تثبيت الحزم
flutter pub get

# تشغيل التطبيق
flutter run
```

**ملاحظة:** يتطلب تثبيت خطوط Cairo يدوياً في `assets/fonts/`  
أو استبدالها بـ Google Fonts مباشرة (موجود في الكود كـ fallback).

---

## 🔐 بيانات الدخول التجريبية

| طريقة الدخول | البيانات |
|--------------|---------|
| إيميل | أي إيميل صحيح + 6 أحرف كلمة مرور |
| جوال | أي رقم (9 أرقام) + رمز OTP: **0000** |

---

## 📸 الشاشات

```
Splash → Login (Tab: إيميل / جوال) → [OTP إذا جوال] → Home → Product Detail
                                                               ↓
                                                           Cart Page
```

---

*صُنع بـ ❤️ بـ Flutter*

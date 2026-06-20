# Quick Shop 🛍️

تطبيق **متجر إلكتروني** مبني بـ **Flutter** مع **Clean Architecture** و **BLoC** لإدارة الحالة، يتكامل مع [FakeStoreAPI](https://fakestoreapi.com/) كـ Backend.

---

## 🧱 التقنيات المستخدمة

| التقنية | الاستخدام |
|---------|-----------|
| **Flutter 3.x + Dart 3.x** | إطار العمل |
| **Clean Architecture** | تنظيم الكود (Data / Domain / Presentation) |
| **BLoC (flutter_bloc)** | إدارة الحالة |
| **GoRouter + GoTransitions** | التنقل بين الشاشات والترانزيشن |
| **Dio + RetryInterceptor** | طلب HTTP وإعادة المحاولة عند الفشل |
| **GetIt (sl)** | حقن التبعيات (DI) |
| **flutter_secure_storage** | تخزين التوكن محلياً |
| **flutter_screenutil** | Responsive Design |
| **Equatable** | مقارنة القيم في BLoC |
| **Dartz** | Either للـ Error Handling |
| **CachedNetworkImage** | تحميل وعرض الصور |
| **Shimmer** | Loading placeholders |
| **Lottie** | أنيميشن |
| **flutter_staggered_animations** | أنيميشن دخول العناصر |
| **PrettyDioLogger** | تسجيل الـ HTTP logs |

---

## 📁 هيكل المشروع

```
lib/
├── core/
│   ├── error/              # Failure classes
│   ├── extensions/          # Extensions (Context, SnackBar)
│   ├── imports/             # Shared imports files
│   ├── injection/           # GetIt DI setup
│   ├── routing/             # GoRouter config + AppRoutes
│   ├── services/            # DioHelper, StorageHelper, ApiEndpoints
│   ├── shared/widgets/      # Reusable widgets (AppButton, AppCard, etc.)
│   └── theme/               # AppTheme (Material 3)
│
└── features/
    ├── auth/                # Authentication & User management
    │   ├── data/
    │   ├── domain/
    │   └── presentation/    # Login, Register, Splash, User CRUD
    │
    ├── home/                # Products (Listing, Details, CRUD)
    │   ├── data/
    │   ├── domain/
    │   └── presentation/    # Home, ProductDetail, Add/Edit Product
    │
    ├── cart/                # Shopping Cart
    │   ├── data/
    │   ├── domain/
    │   └── presentation/    # Cart, CartDetail, AllCarts
    │
    ├── account/             # User Account page
    │   └── presentation/
    │
    └── address/             # Address page (placeholder)
        └── presentation/
```

---

## 🚀 المميزات

### 1. Auth (المصادقة)
- **Splash Page** — شاشة البداية مع أنيميشن Lottie
- **Login** — تسجيل دخول محلي (بدون API، يتم حفظ `local_token`)
- **Register** — تسجيل جديد عن طريق API (`POST /users`)
- **User Management** — عرض كل المستخدمين (`GET /users`)، تفاصيل مستخدم (`GET /users/{id}`)، تعديل (`PUT /users/{id}`)، وحذف (`DELETE /users/{id}`)

### 2. Home (المنتجات)
- **Product Listing** — عرض كل المنتجات (`GET /products`) في Grid مع Staggered Animation
- **Categories** — تصفية المنتجات حسب التصنيف (`GET /products/categories`)
- **Search** — بحث محلي (Client-side) في عناوين المنتجات
- **Product Detail** — تفاصيل المنتج مع صورة Hero + وصف + تقييم
- **Product CRUD** — إضافة منتج جديد (`POST /products`)، تعديل (`PUT /products/{id}`)، حذف (`DELETE /products/{id}`)
- **Pull-to-Refresh** — تحديث القائمة بالسحب

### 3. Cart (عربة التسوق)
- **User Cart** — عرض عربة المستخدم (`GET /carts` مع تصفية بـ userId)
- **Cart Items** — عرض المنتجات في العربة مع الكمية والسعر
- **Quantity Controls** — زيادة/تقليل كمية المنتج
- **Delete Item** — حذف منتج من العربة
- **Delete Cart** — حذف العربة بالكامل
- **Add to Cart** — إضافة منتج (`POST /carts`)
- **All Carts** — عرض كل العربات (`/allCarts`)
- **Cart Detail** — تفاصيل عربة محددة (`/cartDetail`)
- **Pull-to-Refresh** — تحديث العربة بالسحب

### 4. Account (الحساب)
- عرض بيانات المستخدم (username, email)
- زر تسجيل الخروج

### 5. Address (العنوان)
- صفحة عنوان وهمية (placeholder)

---

## 🌐 API Endpoints المستخدمة

| الـ Endpoint | الطريقة | الاستخدام |
|-------------|---------|-----------|
| `/products` | GET | عرض كل المنتجات |
| `/products/{id}` | GET | تفاصيل منتج |
| `/products` | POST | إضافة منتج جديد |
| `/products/{id}` | PUT | تعديل منتج |
| `/products/{id}` | DELETE | حذف منتج |
| `/products/categories` | GET | عرض التصنيفات |
| `/products/category/{name}` | GET | منتجات حسب التصنيف |
| `/carts` | GET | عرض كل العربات |
| `/carts/{id}` | GET | تفاصيل عربة |
| `/carts` | POST | إضافة عربة جديدة |
| `/carts/{id}` | PUT | تحديث عربة |
| `/carts/{id}` | DELETE | حذف عربة |
| `/users` | GET | عرض كل المستخدمين |
| `/users/{id}` | GET | تفاصيل مستخدم |
| `/users` | POST | تسجيل مستخدم جديد |
| `/users/{id}` | PUT | تعديل مستخدم |
| `/users/{id}` | DELETE | حذف مستخدم |

---

## 🧩 الـ BLoCs

| الـ BLoC | الأحداث | الحالة |
|---------|---------|--------|
| **AuthBloc** | `RegisterSubmitted`, `LogoutSubmitted` | `isLoading`, `isAuthenticated`, `errorMessage` |
| **HomeBloc** | `ProductsFetched`, `CategorySelected` | `products`, `categories`, `isLoading` |
| **ProductBloc** | `SingleProductFetched`, `ProductCreated`, `ProductUpdated`, `ProductDeleted` | `product`, `isSuccess`, `errorMessage` |
| **CartBloc** | `AllCartsFetched`, `CartByIdFetched`, `ProductAddedToCart`, `CartItemQuantityUpdated`, `CartItemRemoved`, `CartDeleted` | `cart`, `allCarts`, `isLoading`, `successMessage` |
| **UserBloc** | `UsersFetched`, `UserByIdFetched`, `UserUpdated`, `UserDeleted` | `users`, `user`, `isLoading` |

---

## 🎨 الـ Theme

- **Material 3** — التصميم الحديث من Google
- **الألوان الأساسية:** أزرق (`#3669C9`) + رمادي (`#999999`)
- **الخط:** Urbanist
- **Responsive Design** — باستخدام `flutter_screenutil` (نسب مئوية `w`/`h`/`r`)

---

## 🛠️ التشغيل

```bash
# 1. تأكد من وجود Flutter
flutter --version

# 2. تحميل الحزم
flutter pub get

# 3. تشغيل التطبيق
flutter run

# 4. التحليل
flutter analyze
```

---

## 📦 الحزم الرئيسية (Dependencies)

| الحزمة | الإصدار |
|--------|---------|
| flutter_bloc | ^9.1.1 |
| dio | ^5.9.0 |
| go_router | ^14.6.2 |
| get_it | ^8.2.0 |
| flutter_secure_storage | ^9.2.4 |
| dartz | ^0.10.1 |
| equatable | ^2.0.7 |
| flutter_screenutil | ^5.9.3 |
| cached_network_image | ^3.4.1 |
| lottie | ^3.3.2 |
| shimmer | ^3.0.0 |

---

## 📄 الترخيص

هذا المشروع مخصص للأغراض التعليمية والتجريبية.

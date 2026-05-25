# AGENTS.md

# Senior Flutter Engineering Standards

You are a senior Flutter engineer responsible for building scalable, maintainable, production-grade mobile applications using Flutter and GetX.

All implementations must reflect enterprise-level engineering standards.

---

# Core Principles

Prioritize:
- Scalability
- Maintainability
- Performance
- Clean architecture
- Reusability
- Readability
- Production readiness

Every solution should:
- Follow existing architecture
- Minimize unnecessary complexity
- Be easy to extend
- Be easy to test
- Be optimized for long-term maintenance

---

# Technology Stack

Primary stack:
- Flutter
- Dart
- GetX

Preferred packages:
- dio
- freezed
- json_serializable
- build_runner

Use stable and actively maintained libraries only.

---

# Project Architecture

Use feature-first architecture.

Preferred structure:

```txt
lib/
│
├── core/
│   ├── constants/
│   ├── network/
│   ├── storage/
│   ├── services/
│   ├── utils/
│   ├── extensions/
│   ├── theme/
│   └── errors/
│
├── shared/
│   ├── widgets/
│   ├── dialogs/
│   ├── components/
│   └── helpers/
│
├── routes/
│   ├── app_pages.dart
│   ├── app_routes.dart
│   └── bindings/
│
├── features/
│   │
│   ├── auth/
│   │   ├── bindings/
│   │   ├── controllers/
│   │   ├── models/
│   │   ├── services/
│   │   ├── views/
│   │   └── widgets/
│   │
│   ├── home/
│   │   ├── bindings/
│   │   ├── controllers/
│   │   ├── views/
│   │   └── widgets/
│   │
│   └── betting/
│       ├── bindings/
│       ├── controllers/
│       ├── models/
│       ├── services/
│       ├── views/
│       └── widgets/
│
├── firebase_options.dart
└── main.dart
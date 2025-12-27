# Repositori Buku

## Arsitektur

Project ini menggunakan **MVVM (Model-View-ViewModel)** dengan tambahan Repository Layer:

### Struktur Project

```
lib/
├── models/              # Data models
│   ├── book.dart       # Model Book dan Author
│   └── book.g.dart     # Generated JSON serialization
├── views/              # UI screens
│   ├── book_list_view.dart    # Halaman list buku
│   └── book_detail_view.dart  # Halaman detail buku
├── viewmodels/         # State management
│   └── book_viewmodel.dart    # ViewModel untuk buku
├── repositories/       # Data access layer
│   └── book_repository.dart   # Repository pattern
├── services/           # API services
│   └── book_service.dart      # Service untuk Open Library API
├── widgets/            # Komponen UI reusable
│   └── book_card.dart         # Card untuk item buku
├── utils/              # Utilities
│   ├── constants.dart         # Konstanta aplikasi
│   ├── exceptions.dart        # Custom exception types
│   └── error_helper.dart      # Helper untuk error message
└── main.dart           # Entry point
```

## API Source

Menggunakan [Open Library API](https://openlibrary.org/developers/api):
- **Endpoint**: `https://openlibrary.org/subjects/{subject}.json?limit=10`

## Dependencies

```yaml
dependencies:
  provider: ^6.1.1           # State management
  http: ^1.2.0               # HTTP requests
  json_annotation: ^4.8.1    # JSON serialization

dev_dependencies:
  build_runner: ^2.4.7       # Code generation
  json_serializable: ^6.7.1  # JSON code generator
```

## Getting Started

### Prerequisites
- Flutter SDK (3.10.0 atau lebih tinggi)
- Dart SDK
- iOS Simulator / Android Emulator / Physical Device

### Installation

1. Clone repository
```bash
cd BookRepository
```

2. Install dependencies
```bash
flutter pub get
```

3. Generate JSON serialization code
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Run app
```bash
flutter run
```

## Code Generation

Jika memodifikasi model, regenerate JSON serialization:

```bash
# Build sekali
dart run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate)
dart run build_runner watch --delete-conflicting-outputs
```
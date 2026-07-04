# grandsYI — Mobile

Application mobile Flutter (étudiants & enseignants). Package Dart :
`educonnect_mobile`. Marque grandsYI.

## Prérequis

Ce dépôt contient le code source (`lib/`) et le `pubspec.yaml`. Les dossiers de
plateforme (`android/`, `ios/`, …) ne sont pas versionnés — régénère-les à la
première ouverture :

```bash
flutter create .
flutter pub get
flutter run
```

## Configuration API

L'URL de l'API est définie dans
[`lib/core/network/api_client.dart`](lib/core/network/api_client.dart) :

```dart
baseUrl: 'http://localhost:3000/api/v1',
```

⚠️ Remplace-la par l'URL publique de l'API (Render) pour les builds de
distribution, par ex. `https://grandsyi-api.onrender.com/api/v1`.

## Structure

- `core/` — network (Dio), routing, theme
- `features/` — écrans (home, courses, bookings, profile)
- `shared/` — modèles et widgets réutilisables

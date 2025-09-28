# App Cambio Seguro

Aplicación móvil desarrollada en **Flutter 3.35.4**, siguiendo la arquitectura **Clean Architecture + BLoC**.

---

## Requisitos previos

Antes de ejecutar el proyecto, asegúrate de tener instalado:

- [Flutter 3.35.4](https://docs.flutter.dev/get-started/install)
- [Dart SDK](https://dart.dev/get-dart) (incluido con Flutter)
- Android Studio o VSCode con las extensiones de Flutter
- Dispositivo/emulador Android o iOS configurado

Verifica la instalación con:

```bash
flutter --version
```

## Estructura del proyecto

La aplicación sigue Clean Architecture organizada en tres capas principales por feature:
```bash
lib/
├── features/
│   ├── cotizador/           # Cotizador de tipo de cambio
│   │   ├── data/            # Data sources, models y repositorios
│   │   ├── domain/          # Entidades y casos de uso
│   │   └── presentation/    # Bloc y vistas
│   └── articles/            # Listado de artículos (API paginada)
│       ├── data/
│       ├── domain/
│       └── presentation/
├── core/                    # Servicios comunes
└── main.dart                # Punto de entrada

```

## Configuración del proyecto

### 1. Clona el repositorio
```bash
git clone https://github.com/JeanP-Jara/AppCambioSeguro.git
cd app_cambioseguro
```
### 2. Instala las dependencias
```bash
flutter pub get
```
### 3. Genera los íconos de la aplicación
```bash
flutter pub run flutter_launcher_icons:main
```

### 4. Generar APK
```bash
flutter build apk --release
```
El APK se genera en:
```bash
build/app/outputs/flutter-apk/app-release.apk
```

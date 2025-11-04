# MyApp - Plantilla Flutter

Plantilla de aplicación Flutter con arquitectura moderna y mejores prácticas.

## 🚀 Características

- ✅ **Arquitectura limpia** con separación de capas (UI, Services, Repositories)
- ✅ **State Management** con Riverpod 2.5+
- ✅ **Networking** optimizado con Dio
- ✅ **Caché inteligente** con Hive + Encriptación
- ✅ **Autenticación JWT** lista para usar
- ✅ **Imágenes optimizadas** con fast_cached_network_image
- ✅ **Testing** configurado (unit, widget, integration)
- ✅ **CI/CD ready** con configuración de ejemplo
- ✅ **Multi-plataforma** (Android, iOS, Web, Windows, Linux, macOS)
- ✅ **Temas Light/Dark** con Material 3

## 📁 Estructura del Proyecto

```
lib/
├── config/              # Configuración de la app y API
├── constants/           # Constantes globales
├── core/               # Funcionalidades core (errores, networking)
├── models/             # Modelos de datos
├── providers/          # Providers de Riverpod
├── repositories/       # Capa de datos
├── screens/            # Pantallas de la app
├── services/           # Servicios (API, storage, etc.)
├── theme/              # Tema y estilos
├── utils/              # Utilidades y helpers
├── widgets/            # Widgets reutilizables
└── main.dart           # Entry point
```

## 🛠️ Tecnologías

- **Framework**: Flutter 3.9+
- **Lenguaje**: Dart 3.9+
- **State Management**: Riverpod 2.5+
- **Networking**: Dio 5.4+
- **Local Storage**: Hive 2.2+ con encriptación
- **Secure Storage**: flutter_secure_storage
- **Image Caching**: fast_cached_network_image
- **Testing**: flutter_test + mockito

## 📦 Instalación

### Prerequisitos

- Flutter SDK 3.9.2 o superior
- Dart SDK 3.9.2 o superior

### Pasos

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/your-username/myapp.git
   cd myapp
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Configurar variables de entorno**
   ```bash
   cp .env.example .env
   # Editar .env con tu configuración
   ```

4. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

## ⚙️ Configuración

### Variables de Entorno

Copia `.env.example` a `.env` y configura:

```env
# API Configuration
API_BASE_URL=http://localhost:9000
API_VERSION=v1
API_TIMEOUT=30000

# Development
DEBUG_MODE=true
ENABLE_NETWORK_LOGS=true
```

## 🎨 Temas

La aplicación incluye soporte completo para temas claro y oscuro con Material 3.

Ver [Guía de Temas](docs/THEME_GUIDE.md) para más detalles.

## 🧪 Testing

```bash
# Tests unitarios
flutter test

# Tests con cobertura
flutter test --coverage
```

## 📱 Build

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 📚 Documentación

- [Guía de Arquitectura](docs/ARCHITECTURE.md)
- [Guía de API](docs/API_GUIDE.md)
- [Guía de Testing](docs/TESTING_GUIDE.md)
- [Guía de Temas](docs/THEME_GUIDE.md)
- [Guía de Contribución](docs/CONTRIBUTING.md)
- [Inicio Rápido](docs/QUICK_START.md)

## 🤝 Contribuir

Las contribuciones son bienvenidas. Ver [Guía de Contribución](docs/CONTRIBUTING.md).

## 📄 Licencia

Este proyecto usa la licencia MIT. Ver [LICENSE](LICENSE) para más detalles.

## 🙏 Agradecimientos

- Flutter Team
- Riverpod
- Comunidad de Flutter

---

**English version**: [README.md](README.md)

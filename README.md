# MyApp - Flutter Template

Flutter application template with modern architecture and best practices.

**[Versión en Español](README_ES.md)**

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

Copia `.env.example` a `.env` y configura las siguientes variables:

```env
# API Configuration
API_BASE_URL=http://localhost:9000
API_VERSION=v1
API_TIMEOUT=30000

# Development
DEBUG_MODE=true
ENABLE_NETWORK_LOGS=true

# Security (cambiar en producción)
APP_SECRET_KEY=your_secret_key_here
REQUIRE_REQUEST_SIGNING=false
```

### Configuración de API Backend

Este proyecto está diseñado para conectarse a un backend REST API. Puedes:

1. Usar el modo mock (desarrollo)
2. Conectar a tu propio backend
3. Usar el backend de ejemplo (FastAPI)

Ver `lib/config/api_config.dart` para más detalles.

## 🧪 Testing

```bash
# Tests unitarios
flutter test

# Tests de integración
flutter test integration_test/

# Cobertura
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

## 🏗️ Arquitectura

### Capas

1. **UI Layer** (`screens/`, `widgets/`)
   - Presentación y widgets
   - Consume providers

2. **State Management** (`providers/`)
   - Riverpod providers
   - Estado de la aplicación

3. **Business Logic** (`services/`)
   - Lógica de negocio
   - Servicios de la app

4. **Data Layer** (`repositories/`)
   - Acceso a datos
   - API calls y caché

5. **Models** (`models/`)
   - Modelos de datos
   - DTOs y entidades

### Flujo de Datos

```
UI → Provider → Service → Repository → API/Cache
```

## 🔒 Seguridad

- ✅ Tokens JWT en secure storage
- ✅ Encriptación de datos locales con Hive
- ✅ Request signing con HMAC-SHA256
- ✅ Variables de entorno para secretos
- ✅ Validación de entrada en todos los formularios

## 📚 Documentación Adicional

- [Guía de Arquitectura](docs/ARCHITECTURE.md)
- [Guía de API](docs/API_GUIDE.md)
- [Guía de Testing](docs/TESTING_GUIDE.md)
- [Guía de Temas](docs/THEME_GUIDE.md)
- [Guía de Contribución](docs/CONTRIBUTING.md)
- [Inicio Rápido](docs/QUICK_START.md)

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto es una plantilla de código abierto. Puedes usarlo libremente para tus proyectos.

## 🙏 Agradecimientos

- Flutter Team por el excelente framework
- Riverpod por el state management
- Comunidad de Flutter por las librerías y soporte

## 📞 Soporte

Para preguntas o soporte:
- Abre un issue en GitHub
- Consulta la documentación en `/docs`

---

**Nota**: Esta es una plantilla base. Personaliza según tus necesidades específicas.

# 🐱 Cat Breeds App

Una aplicación Flutter moderna y elegante para explorar diferentes razas de gatos utilizando la API de TheCatAPI. La app presenta un diseño premium con animaciones fluidas, búsqueda en tiempo real, y una experiencia de usuario excepcional.

## ✨ Características

- 🔍 **Búsqueda en Tiempo Real**: Barra de búsqueda animada con filtrado instantáneo
- 🎨 **Diseño Premium**: UI moderna con glassmorphism, gradientes y micro-animaciones
- 📱 **Responsive**: Adaptable a diferentes tamaños de pantalla
- ⚡ **Alto Rendimiento**: Carga eficiente con shimmer loading y caché de imágenes
- 🖼️ **Galerías de Imágenes**: Visualización detallada de cada raza con imágenes
- 💫 **Animaciones Suaves**: Transiciones y efectos visuales pulidos
- 🌐 **Sin Favoritos Hardcodeados**: Sistema limpio de gestión de datos

## 🛠️ Tecnologías Utilizadas

- **Framework**: Flutter 3.9.2
- **Lenguaje**: Dart
- **Arquitectura**: Clean Architecture con Provider
- **Gestión de Estado**: Provider ^6.1.2
- **Networking**: HTTP ^1.2.0
- **Caché de Imágenes**: Cached Network Image ^3.3.1
- **Fuentes**: Google Fonts ^6.2.1
- **Animaciones**: Flutter Animate ^4.5.0
- **Efectos de Carga**: Shimmer ^3.0.0
- **API**: [TheCatAPI](https://thecatapi.com/)

## 📋 Prerequisitos

Antes de comenzar, asegúrate de tener instalado:

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (versión 3.9.2 o superior)
- [Dart SDK](https://dart.dev/get-dart) (incluido con Flutter)
- Un editor de código ([VS Code](https://code.visualstudio.com/) o [Android Studio](https://developer.android.com/studio))
- [Git](https://git-scm.com/)

### Verificar Instalación

```bash
flutter doctor
```

Este comando verificará que todo esté configurado correctamente.

## 🚀 Instalación

### 1. Clonar el Repositorio

```bash
git clone https://github.com/kilworl/cat_breed.git
cd cat_breed
```

### 2. Instalar Dependencias

```bash
flutter pub get
```

### 3. Configurar API Key (Opcional)

La aplicación ya incluye una API key funcional. Si deseas usar tu propia API key:

1. Visita [TheCatAPI](https://thecatapi.com/) y regístrate para obtener una API key gratuita
2. Abre el archivo `lib/core/constants/api_constants.dart`
3. Reemplaza el valor de `apiKey` con tu propia key

```dart
static const String apiKey = 'TU_API_KEY_AQUI';
```

## ▶️ Ejecutar la Aplicación

### En Modo Debug

```bash
flutter run
```

### En un Emulador Específico

1. Lista los dispositivos disponibles:
```bash
flutter devices
```

2. Ejecuta en el dispositivo deseado:
```bash
flutter run -d <device_id>
```

### Generar APK (Android)

```bash
flutter build apk --release
```

El APK se generará en `build/app/outputs/flutter-apk/app-release.apk`

### Generar App Bundle (Android)

```bash
flutter build appbundle --release
```

## 📁 Estructura del Proyecto

```
lib/
├── core/
│   ├── constants/          # Constantes de la API
│   └── theme/             # Colores y temas
├── data/
│   ├── datasources/       # Fuentes de datos remotas
│   ├── models/            # Modelos de datos
│   └── repositories/      # Implementación de repositorios
├── domain/
│   ├── entities/          # Entidades de negocio
│   ├── repositories/      # Interfaces de repositorios
│   └── usecases/          # Casos de uso
└── presentation/
    ├── providers/         # Gestión de estado con Provider
    ├── screens/           # Pantallas de la app
    └── widgets/           # Componentes reutilizables
```

## 🎯 Uso

1. **Pantalla de Inicio**: Al abrir la app, verás un splash screen seguido de la lista de razas de gatos
2. **Buscar Razas**: Usa la barra de búsqueda en la parte superior para filtrar razas por nombre
3. **Ver Detalles**: Toca una tarjeta de raza para ver información detallada
4. **Explorar**: Navega por las diferentes razas y descubre sus características

## 🤝 Contribuir

Las contribuciones son bienvenidas. Para cambios importantes:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 👤 Autor

**kilworl**

- GitHub: [@kilworl](https://github.com/kilworl)
- Repositorio: [cat_breed](https://github.com/kilworl/cat_breed)

## 🙏 Agradecimientos

- [TheCatAPI](https://thecatapi.com/) por proporcionar la API gratuita
- La comunidad de Flutter por las excelentes herramientas y paquetes

---

⭐ Si te gusta este proyecto, ¡dale una estrella en GitHub!

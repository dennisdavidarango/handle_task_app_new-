# Gestor de Tareas Avanzado

Una aplicación Flutter que implementa un gestor de tareas completo con arquitectura limpia, consumo de APIs REST y GraphQL, y persistencia local.

## 🚀 Inicio Rápido

¿Solo quieres ejecutar la aplicación? Sigue estos pasos:

> **📋 Instrucciones Ultra-Simples**: Si prefieres instrucciones más simples, consulta el archivo [`EJECUTAR_APP.md`](./EJECUTAR_APP.md)

```bash
# 1. Navegar al directorio del proyecto
cd handle_task_app_new

# 2. Instalar dependencias
flutter pub get

# 3. Generar código requerido
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Ejecutar la aplicación
flutter run
```

> **Nota**: Asegúrate de tener Flutter instalado y un dispositivo/emulador configurado. Si tienes problemas, consulta la [sección de instalación detallada](#instalación-y-configuración) más abajo.

## Características

### Funcionalidades Principales
- ✅ Lista de tareas con filtros (todas, completadas, pendientes)
- ✅ Crear, editar y eliminar tareas
- ✅ Marcar tareas como completadas/pendientes
- ✅ Vista de detalle de tareas
- ✅ Persistencia local con SQLite
- ✅ Consumo de API REST (JSONPlaceholder)
- ✅ Consumo de API GraphQL (Countries API)
- ✅ Lista de países con información detallada
- ✅ UI moderna con Material Design 3
- ✅ Actualizaciones optimistas (cambios inmediatos en UI)

### Arquitectura y Tecnologías
- **Arquitectura**: Clean Architecture (3 capas: presentación, dominio, datos)
- **Gestión de estado**: Riverpod
- **Modelos inmutables**: Freezed
- **Inyección de dependencias**: GetIt + Injectable
- **Base de datos local**: SQLite (sqflite)
- **HTTP Client**: Dio
- **GraphQL Client**: graphql_flutter
- **Navegación**: GoRouter
- **Testing**: Mockito + flutter_test

## Estructura del Proyecto

```
lib/
├── core/                          # Núcleo de la aplicación
│   ├── constants/                 # Constantes de APIs
│   ├── database/                  # Configuración de base de datos
│   ├── di/                        # Inyección de dependencias
│   ├── error/                     # Manejo de errores y excepciones
│   ├── network/                   # Información de conectividad
│   ├── router/                    # Configuración de rutas
│   └── usecases/                  # Casos de uso base
├── features/                      # Características de la aplicación
│   ├── tasks/                     # Feature de tareas
│   │   ├── data/                  # Capa de datos
│   │   │   ├── datasources/       # Fuentes de datos (local/remoto)
│   │   │   ├── models/            # Modelos de datos
│   │   │   └── repositories/      # Implementación de repositorios
│   │   ├── domain/                # Capa de dominio
│   │   │   ├── entities/          # Entidades de negocio
│   │   │   ├── repositories/      # Interfaces de repositorios
│   │   │   └── usecases/          # Casos de uso
│   │   └── presentation/          # Capa de presentación
│   │       ├── pages/             # Páginas/Pantallas
│   │       ├── providers/         # Providers de Riverpod
│   │       └── widgets/           # Widgets reutilizables
│   └── countries/                 # Feature de países
│       ├── data/
│       ├── domain/
│       └── presentation/
└── main.dart                      # Punto de entrada de la aplicación
```

## Instalación y Configuración

### Requisitos Previos
- **Flutter SDK 3.8.1 o superior** - [Instalar Flutter](https://docs.flutter.dev/get-started/install)
- **Dart 3.0 o superior** (incluido con Flutter)
- **Android Studio** o **VS Code** con extensiones de Flutter
- **Dispositivo físico** o **emulador** configurado

### Verificar Instalación de Flutter
```bash
flutter doctor
```
Asegúrate de que todos los checks estén en verde antes de continuar.

### Pasos para Ejecutar la Aplicación

#### 1. **Obtener el Código**
```bash
# Si tienes el código en un repositorio Git
git clone <repository-url>
cd handle_task_app_new

# O si tienes el código localmente, navega al directorio
cd /ruta/a/handle_task_app_new
```

#### 2. **Verificar Flutter y Dependencias**
```bash
# Verificar que Flutter funciona correctamente
flutter doctor

# Limpiar cache si es necesario
flutter clean
```

#### 3. **Instalar Dependencias**
```bash
flutter pub get
```

#### 4. **Generar Código Requerido**
```bash
# Generar archivos Freezed, JSON serialization y Mocks
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 5. **Verificar Dispositivos Disponibles**
```bash
# Ver dispositivos conectados
flutter devices
```

#### 6. **Ejecutar la Aplicación**
```bash
# Ejecutar en modo debug (recomendado para desarrollo)
flutter run

# O especificar un dispositivo específico
flutter run -d chrome          # Para web
flutter run -d android         # Para Android
flutter run -d ios             # Para iOS (solo en macOS)

# Ejecutar en modo release para mejor rendimiento
flutter run --release
```

### ✅ Verificar que Todo Funciona

Una vez que la aplicación esté ejecutándose, verifica estas funcionalidades:

1. **📝 Lista de tareas**: Deberías ver una pantalla con un botón "Crear Nueva Tarea"
2. **➕ Crear tarea**: Toca el botón azul y crea una tarea de prueba
3. **✅ Marcar completada**: Toca el círculo a la izquierda de cualquier tarea
4. **🔍 Filtros**: Usa los chips en la parte superior (Todas/Completadas/Pendientes)
5. **👁️ Ver detalle**: Toca cualquier tarea para ver sus detalles
6. **🌍 Países**: Toca el botón "Países" para ver la lista de países (GraphQL)
7. **🧪 Tests**: Ejecuta `flutter test` para verificar que todos los tests pasan

Si todas estas funcionalidades funcionan, ¡la aplicación está lista! 🎉

### Solución de Problemas Comunes

#### Error: "No devices found"
```bash
# Para Android: verificar que el emulador esté ejecutándose
flutter emulators
flutter emulators --launch <emulator_id>

# Para verificar dispositivos físicos
adb devices
```

#### Error en build_runner
```bash
# Limpiar y regenerar
flutter packages pub run build_runner clean
flutter packages pub run build_runner build --delete-conflicting-outputs
```

#### Error de dependencias
```bash
# Limpiar y reinstalar
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

#### Error de permisos en iOS (solo macOS)
```bash
cd ios
pod install
cd ..
flutter run
```

## Comandos Útiles

### Desarrollo
```bash
# Instalar dependencias
flutter pub get

# Generar código
flutter pub run build_runner build

# Ejecutar en modo debug
flutter run

# Ejecutar en modo release
flutter run --release

# Análisis estático
flutter analyze

# Formatear código
flutter format .
```

### Testing
```bash
# Ejecutar todos los tests
flutter test

# Ejecutar tests unitarios específicos
flutter test test/features/tasks/domain/usecases/get_tasks_test.dart

# Ejecutar tests de widgets específicos
flutter test test/features/tasks/presentation/widgets/task_list_item_test.dart

# Ejecutar tests con coverage
flutter test --coverage
```

## APIs Utilizadas

### REST API - JSONPlaceholder
- **Base URL**: https://jsonplaceholder.typicode.com
- **Endpoint**: `/todos`
- **Propósito**: Gestión de tareas (GET, POST, PUT, DELETE)

### GraphQL API - Countries
- **URL**: https://countries.trevorblades.com/
- **Propósito**: Obtener información de países con continentes, capitales e idiomas

## Experiencia de Usuario (UX/UI)

### Diseño Moderno
- **Material Design 3**: Colores dinámicos, elevaciones y componentes modernos
- **Interfaz intuitiva**: Navegación clara y acciones evidentes
- **Feedback visual**: SnackBars informativos y animaciones suaves
- **Estados visuales**: Diferenciación clara entre tareas completadas y pendientes
- **Responsive**: Adaptable a diferentes tamaños de pantalla

### Optimizaciones de UX
- **Actualizaciones optimistas**: Los cambios se muestran inmediatamente
- **Manejo de errores**: Reversión automática si falla una operación
- **Estados de carga**: Indicadores claros durante operaciones asíncronas
- **Pull to refresh**: Actualización manual de contenido
- **Validación de formularios**: Feedback inmediato en inputs

## Características Técnicas Implementadas

### Clean Architecture
- **Presentación**: UI, widgets, pages, providers (Riverpod)
- **Dominio**: Entidades, casos de uso, interfaces de repositorios
- **Datos**: Implementación de repositorios, fuentes de datos, modelos

### Manejo de Estado - Riverpod
- `StateNotifierProvider` para gestión de listas de tareas
- `StateNotifierProvider.family` para filtros y detalles
- Providers para casos de uso e inyección de dependencias

### Persistencia Local
- Base de datos SQLite configurada
- CRUD completo para tareas
- Sincronización con API remota

### Manejo de Errores
- Clases de errores tipificadas (ServerFailure, CacheFailure, etc.)
- Manejo de excepciones en capas de datos
- UI responsiva a estados de error

### Testing
- **Tests Unitarios**: Verificación de lógica de negocio
- **Tests de Widgets**: Validación de comportamiento de UI
- **Mocks**: Simulación de dependencias con Mockito

## 📱 Funcionalidades de la Aplicación

### Pantalla Principal
- **Lista de tareas** con diseño moderno Material Design 3
- **Filtros**: Ver todas, solo completadas, o solo pendientes
- **Botón "Crear Nueva Tarea"** prominente en la parte superior
- **Checkbox interactivo** para marcar tareas como completadas
- **Tap en cualquier tarea** para ver detalles

### Gestión de Tareas
- **Crear tarea**: Formulario con título y descripción (ambos requeridos)
- **Editar tarea**: Modificar título y descripción de tareas existentes
- **Marcar completada**: Checkbox con feedback visual inmediato
- **Eliminar tarea**: Opción en la vista de detalle con confirmación
- **Persistencia automática**: Todo se guarda localmente y sincroniza con APIs

### Pantalla de Países
- **Lista de países del mundo** obtenida via GraphQL
- **Información detallada**: Código, nombre, continente, capital e idiomas
- **Íconos de banderas** (emoji) para cada país
- Accesible desde el botón "Países" en la pantalla principal

### Características Técnicas Visibles
- **Actualizaciones inmediatas**: Los cambios se ven al instante
- **Estados de carga**: Indicadores mientras cargan los datos
- **Manejo de errores**: Mensajes claros si algo falla
- **Pull to refresh**: Desliza hacia abajo para actualizar listas
- **Animaciones suaves**: Transiciones y feedback visual atractivo

## Navegación

- `/` - Lista principal de tareas
- `/task/create` - Crear nueva tarea
- `/task/:id` - Ver detalle de tarea
- `/task/:id/edit` - Editar tarea existente
- `/countries` - Lista de países (GraphQL)

## Contribución

1. Fork el proyecto
2. Crear una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Crear un Pull Request

## Licencia

Este proyecto es de uso educativo y demostrativo.

# 🚀 Instrucciones para Ejecutar la Aplicación

## Comandos Simples (Copia y Pega)

### 1. Abrir Terminal
Abre tu terminal y navega al directorio del proyecto:
```bash
cd handle_task_app_new
```

### 2. Instalar Dependencias
```bash
flutter pub get
```

### 3. Generar Código
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Ejecutar Aplicación
```bash
flutter run
```

## ✅ ¿Todo Funcionando?

Si ves la aplicación ejecutándose, prueba estas funciones:

1. **Crear tarea**: Toca el botón azul "Crear Nueva Tarea"
2. **Marcar completada**: Toca el círculo al lado de cualquier tarea
3. **Ver filtros**: Usa los chips "Todas", "Completadas", "Pendientes" 
4. **Ver países**: Toca el botón "Países" en la parte superior
5. **Ver detalles**: Toca cualquier tarea para ver más información

## 🔧 Si Hay Problemas

### Problema: "No devices found"
```bash
# Verificar dispositivos disponibles
flutter devices

# Si no hay dispositivos, ejecutar en Chrome (web)
flutter run -d chrome
```

### Problema: Errores de build_runner
```bash
# Limpiar y regenerar
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Problema: Flutter no funciona
```bash
# Verificar instalación de Flutter
flutter doctor
```

## 📱 Dispositivos Recomendados

- **Web (Chrome)**: Más fácil, no requiere configuración
- **Android Emulador**: Necesita Android Studio
- **iOS Simulator**: Solo en macOS con Xcode
- **Dispositivo físico**: Conectado por USB

## 🆘 Ayuda Adicional

Si necesitas más ayuda, consulta el archivo `README.md` completo con todas las instrucciones detalladas.
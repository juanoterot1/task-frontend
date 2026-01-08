# To-Do Frontend (Flutter)

Frontend Flutter para consumir el API NestJS de tareas.

## Requisitos
- Flutter estable (>= 3.3)
- Dart SDK incluido en Flutter

## Como correr
1) Instala dependencias:
   ```bash
   flutter pub get
   ```
2) Ejecuta:
   ```bash
   flutter run
   ```

## Configuracion de baseUrl
La app usa una configuracion centralizada en `lib/core/config/app_config.dart`.
Por defecto:
- Android Emulator: `http://10.0.2.2:3000`
- iOS Simulator / Desktop: `http://localhost:3000`
- Web: `http://localhost:3000`

Puedes sobreescribir con:
```bash
flutter run --dart-define=BASE_URL=http://192.168.1.10:3000
```

## Decisiones tecnicas
- Estado: Riverpod con `StateNotifier` por simplicidad y testabilidad.
- Arquitectura: separacion por capas (presentation / state / data / core).
- Repository pattern ligero para aislar servicios HTTP.

## Estructura
```
lib/
  core/
  data/
  presentation/
  state/
  main.dart
```

## Uso rapido
- Crear tarea: boton + (FAB)
- Marcar completada: icono check/undo en cada item
- Eliminar: icono de basurero con confirmacion
- Pull-to-refresh para recargar

## Tests
Ejecuta:
```bash
flutter test
```

## Commits sugeridos
1. chore: scaffold flutter project
2. feat: add task data layer and repositories
3. feat: implement task list UI and actions
4. feat: add create task flow
5. test: add task model tests

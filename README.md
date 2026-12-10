# TaskFlow
TaskFlow es una aplicación desarrollada con Flutter para consultar y gestionar tareas. Está dirigida principalmente a estudiantes que necesitan organizar sus actividades y consultar su estado.
Permite visualizar tareas, consultar detalles, crear, editar y eliminar actividades, buscar y filtrar información, manejar errores de conexión y guardar el nombre del usuario como preferencia local.
## Requisitos
Para ejecutar el proyecto se necesita:
- Flutter SDK y Dart.
- Visual Studio Code o Android Studio.
- Git.
- Chrome para ejecutar la versión web.
- Android SDK y un emulador o dispositivo físico para ejecutar en Android.
- Conexión a internet para consultar la API.
## Instalación
Clonar el repositorio:
```bash
git clone https://github.com/MikyMG/TaskFlow.git
```

Ingresar a la carpeta:
```bash
cd TaskFlow
```

Instalar las dependencias:
```bash
flutter pub get
```

Ejecutar la aplicación:
```bash
flutter run
```

Para ejecutarla específicamente en Chrome:
```bash
flutter run -d chrome
```

## Arquitectura
TaskFlow utiliza una arquitectura basada en MVVM, Repository y Service, con Provider para administrar el estado y GoRouter para la navegación.

Flujo de información:
View → ViewModel → Repository → TaskApiService → API REST

Los archivos principales son:

- `lib/main.dart`: inicia la aplicación.
- `lib/app/taskflow_app.dart`: configura la navegación.
- `lib/core/`: contiene componentes compartidos, manejo de errores y preferencias.
- `lib/features/tasks/domain/task.dart`: modelo de datos de las tareas.
- `lib/features/tasks/data/`: repositorios y servicio de comunicación HTTP.
- `lib/features/tasks/presentation/`: pantallas, formulario, búsqueda, filtros y ViewModel.
- `test/`: pruebas automatizadas del proyecto.

## API y limitaciones

TaskFlow utiliza la API REST de práctica JSONPlaceholder.

**URL:** https://jsonplaceholder.typicode.com

| Método | Endpoint | Función |
|---|---|---|
| GET | `/todos?userId=2` | Consultar tareas |
| POST | `/todos` | Crear una tarea |
| PATCH | `/todos/:id` | Actualizar una tarea |
| DELETE | `/todos/:id` | Eliminar una tarea |

Los campos principales recibidos de la API son `userId`, `id`, `title` y `completed`. El modelo también utiliza `description` y `priority`, que reciben valores predeterminados cuando no están presentes en la respuesta.

Limitaciones conocidas:
- JSONPlaceholder simula las operaciones POST, PATCH y DELETE, pero no guarda permanentemente los cambios.
- Al volver a consultar la API pueden reaparecer las tareas originales.
- La consulta remota requiere conexión a internet.
- El nombre guardado mediante SharedPreferences es una preferencia local y no una sesión autenticada.
- La aplicación no requiere contraseñas ni tokens de autenticación.

## Pruebas
Para dar formato al código:
```bash
dart format lib test
```

Para comprobar el análisis estático:
```bash
flutter analyze
```

Para ejecutar las pruebas automatizadas:
```bash
flutter test
```

Las pruebas utilizan un repositorio falso en memoria para comprobar el modelo, ViewModel y widgets sin depender de internet.

## Capturas

Las evidencias de funcionamiento deben incluir:
1. Listado de tareas.
2. Detalle de una tarea.
3. Formulario de creación.
4. Manejo de errores y recuperación mediante Reintentar.
5. Búsqueda y filtros.
6. Configuración del nombre guardado.
7. Resultados de `flutter analyze` y `flutter test`.
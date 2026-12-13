# Presentación escrita de TaskFlow
## 1. Proyecto

Nombre: TaskFlow

Repositorio: https://github.com/MikyMG/TaskFlow

APK: [Descargar TaskFlow.apk](../entrega/TaskFlow.apk) 

Problema que resuelve: TaskFlow es una aplicación desarrollada con Flutter para facilitar la organización y gestión de tareas. Permite consultar actividades, identificar cuáles están pendientes o completadas y realizar operaciones de creación, edición y eliminación desde una interfaz sencilla.

Usuario objetivo: Está dirigida principalmente a estudiantes que necesitan organizar y consultar sus actividades académicas.

Historial del proyecto: El repositorio contiene los avances desarrollados durante las 16 sesiones del curso. El historial de GitHub permite revisar los commits correspondientes y verificar el proceso de desarrollo.

## 2. Resultado de la aplicación

### Captura 1. Listado remoto de tareas

![Listado remoto de tareas](capturas/01-lista.png)

La imagen muestra el listado de tareas consultadas mediante la API REST de JSONPlaceholder, incluyendo su título y estado.

### Captura 2. Detalle de una tarea

![Detalle de una tarea](capturas/02-detalle.png)

La pantalla permite consultar la información de una tarea seleccionada, como título, descripción, prioridad y estado.

### Captura 3. Formulario y validación

![Formulario y validación](capturas/03-formulario.png)

El formulario permite ingresar una nueva tarea y valida que el título sea obligatorio antes de continuar.

### Captura 4. Error recuperable

![Error recuperable y Reintentar](capturas/04-error.png)
La aplicación presenta un mensaje cuando ocurre un problema de conexión y ofrece el botón Reintentar para volver a consultar las tareas.

## 3. Cómo funciona

Arquitectura: TaskFlow utiliza una arquitectura basada en MVVM, Provider y Repository.

Flujo de información:
View → ViewModel → Repository → TaskApiService → API REST.
La vista muestra la información, el ViewModel administra los estados y operaciones, el Repository conecta la lógica con los datos y TaskApiService realiza las peticiones HTTP.

API utilizada:
JSONPlaceholder: https://jsonplaceholder.typicode.com

| Método | Endpoint | Operación |
|---|---|---|
| GET | `/todos?userId=2` | Consultar tareas |
| POST | `/todos` | Crear tareas |
| PATCH | `/todos/:id` | Actualizar tareas |
| DELETE | `/todos/:id` | Eliminar tareas |

Flujo comprobado: La aplicación permite consultar el listado remoto, acceder al detalle de una tarea, utilizar el formulario de creación y recuperar una carga fallida mediante el botón Reintentar.

Pruebas: Se ejecutaron `flutter analyze` y `flutter test` para verificar el código y las pruebas automatizadas. También se generó e instaló el APK Release en una tablet Lenovo con Android 10.

Limitaciones conocidas: JSONPlaceholder es una API de práctica que simula las operaciones POST, PATCH y DELETE, pero no almacena los cambios permanentemente. Por esta razón, una nueva consulta puede recuperar los registros originales.
La consulta remota requiere conexión a internet. El nombre del usuario se almacena como preferencia local mediante SharedPreferences y no representa una sesión autenticada.
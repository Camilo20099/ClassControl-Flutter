# ClassControl Flutter

Aplicación móvil en Flutter para el sistema académico **ClassControl**, basada en el proyecto web y en la estructura SQL existente.

## Características implementadas

- Arquitectura limpia por capas (`core`, `features`, `shared`)
- Autenticación: Login y Registro
- Navegación con control por rol:
  - Administrador
  - Instructor
  - Aprendiz
- Módulos CRUD conectados por API REST:
  - Instructores
  - Actividades
  - Fichas
  - Programas
  - Ambientes
  - Competencias
- Modelos de datos mapeados desde `Classcontrol.sql`
- Estado global y de módulos con `Provider`
- Validaciones de formularios
- UI Material Design moderna (Material 3)

## Estructura de carpetas (resumen)

```text
lib/
  core/
    constants/
    network/
    theme/
    utils/
  features/
    auth/
    dashboard/
    instructores/
    actividades/
    fichas/
    programas/
    ambientes/
    competencias/
    shared/
```

## Configuración de API

El cliente HTTP está en:

- `lib/core/network/api_client.dart`

Endpoints base:

- `lib/core/constants/api_endpoints.dart`

Por defecto se usa:

```dart
http://10.0.2.2:8080
```

> Cambia este valor según tu backend REST (Spring, Node, Laravel, etc).

## Instalación y ejecución

1. Instala Flutter (3.24+ recomendado)
2. Entra al proyecto:

```bash
cd /home/ubuntu/classcontrol_flutter
```

3. Instala dependencias:

```bash
flutter pub get
```

4. Ejecuta la app:

```bash
flutter run
```

## Backend esperado

La app espera un backend con rutas REST como:

- `POST /api/auth/login`
- `POST /api/auth/register`
- `GET/POST/PUT/DELETE /api/instructores`
- `GET/POST/PUT/DELETE /api/actividades`
- `GET/POST/PUT/DELETE /api/fichas`
- `GET/POST/PUT/DELETE /api/programas`
- `GET/POST/PUT/DELETE /api/ambientes`
- `GET/POST/PUT/DELETE /api/competencias`

Si tu backend usa rutas diferentes, actualízalas en `ApiEndpoints`.

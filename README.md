# Parcial 2 - Accidentes Tuluá + CRUD Establecimientos

Aplicación desarrollada en Flutter para la gestión de establecimientos y visualización de estadísticas de accidentes de tránsito en Tuluá.

## APIs Consumidas

### 1. Accidentes de Tránsito Tuluá (Datos Abiertos Colombia)
- **Base URL:** `https://www.datos.gov.co/resource/ezt8-5wyj.json`
- **Uso:** Se cargan masivamente hasta 100,000 registros para procesamiento estadístico.
- **Campos Clave:** `clase_de_accidente`, `gravedad_del_accidente`, `barrio_hecho`, `dia`, `hora`, `clase_de_vehiculo`.

### 2. API Parqueadero (Establecimientos)
- **Base URL:** `https://parking.visiontic.com.co/api`
- **Uso:** CRUD completo de establecimientos.
- **Endpoints:**
  - `GET /establecimientos`: Listado.
  - `POST /establecimientos`: Crear (Multipart).
  - `POST /establecimiento-update/{id}`: Editar (Method spoofing `_method=PUT`).
  - `DELETE /establecimientos/{id}`: Eliminar.

## Decisiones Técnicas: Isolate vs Future

### Future / async / await
Se utilizó para las peticiones HTTP (Dio) y operaciones simples de UI. Es ideal para tareas de I/O que no bloquean el hilo principal por largos periodos.

### Isolate
Se utilizó para el procesamiento de las estadísticas de accidentes. Debido a que el dataset puede contener miles de registros, iterar sobre ellos para calcular frecuencias y agrupaciones podría causar "jank" (congelamiento de la UI). El `Isolate` ejecuta este proceso en un hilo separado del CPU, devolviendo solo el resultado final.

## Arquitectura y Estructura del Proyecto

El proyecto sigue una estructura modular:
- **`models/`**: Definición de clases de datos (Accidente, Establecimiento).
- **`services/`**: Lógica de comunicación con las APIs usando Dio.
- **`isolates/`**: Procesamiento pesado de datos en segundo plano.
- **`views/`**: Pantallas de la aplicación (Home, Stats, List, Form).
- **`router/`**: Configuración de navegación con GoRouter.
- **`.env`**: Configuración de variables de entorno.

## Rutas Implementadas (GoRouter)

- `/`: Dashboard principal.
- `/accidentes`: Visualización de 4 gráficas estadísticas.
- `/establecimientos`: Listado de establecimientos.
- `/establecimientos/nuevo`: Formulario de creación.
- `/establecimientos/editar`: Formulario de edición (recibe objeto `Establecimiento`).

## Ejemplos de Respuesta JSON

### Accidentes
```json
[
  {
    "clase_de_accidente": "Choque",
    "gravedad_del_accidente": "Solo daos",
    "barrio_hecho": "CENTRO",
    "dia": "Lunes",
    "hora": "08:00:00 AM"
  }
]
```

### Establecimientos
```json
[
  {
    "id": 1,
    "nombre": "Parqueadero Central",
    "nit": "12345678-9",
    "direccion": "Calle 10 # 5-20",
    "telefono": "3101234567",
    "logo": "https://url-imagen.com/logo.png"
  }
]
```

## Paquetes Utilizados
- `dio`: Peticiones HTTP.
- `go_router`: Navegación.
- `flutter_dotenv`: Variables de entorno.
- `fl_chart`: Gráficas interactivas.
- `skeletonizer`: Efectos de carga premium.
- `image_picker`: Selección de imágenes.

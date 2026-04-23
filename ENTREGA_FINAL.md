# Informe de Entrega Final - Parcial 2

![Header](https://raw.githubusercontent.com/andresperea01/parcial_2/main/assets/banner.png) <!-- Note: This is a placeholder for the generated image if uploaded, but for now I will use the local path in the markdown -->

## Información del Repositorio

Para la revisión del código fuente, el historial de commits y la implementación del flujo de trabajo GitFlow, se ha dispuesto el siguiente repositorio público en GitHub:

### **URL del Repositorio**
[https://github.com/andresperea01/parcial_2](https://github.com/andresperea01/parcial_2)

### **Estructura de Ramas (GitFlow)**
El proyecto se ha desarrollado siguiendo las mejores prácticas de control de versiones, utilizando las siguientes ramas:

| Rama | Propósito |
| :--- | :--- |
| `main` | Rama de producción con la versión estable y final del proyecto. |
| `dev` | Rama de integración donde se consolidaron todas las funcionalidades antes del merge final. |
| `feature/parcial_flutter_final` | Rama de desarrollo de funcionalidades específicas y ajustes finales de la aplicación. |

---

## Resumen del Proyecto

Este proyecto consiste en una aplicación móvil desarrollada en **Flutter** que integra dos módulos principales:

1.  **Dashboard de Accidentes (Tuluá):** Consumo de datos abiertos y procesamiento masivo de información utilizando **Isolates** para garantizar la fluidez de la interfaz de usuario.
2.  **Gestión de Establecimientos:** Un CRUD completo (Crear, Leer, Actualizar, Eliminar) conectado a una API REST, con soporte para carga de imágenes y estados de carga premium.

### Tecnologías Clave
- **Gestión de Estado:** `StatefulWidgets` y lógica desacoplada en servicios.
- **Navegación:** `go_router` para una navegación declarativa y eficiente.
- **Comunicación HTTP:** `Dio` para peticiones robustas y manejo de errores.
- **Diseño Visual:** `Skeletonizer` para carga progresiva y `fl_chart` para visualización de datos.

---

## Instrucciones de Ejecución

1.  Clonar el repositorio:
    ```bash
    git clone https://github.com/andresperea01/parcial_2.git
    ```
2.  Instalar dependencias:
    ```bash
    flutter pub get
    ```
3.  Configurar variables de entorno (archivo `.env`).
4.  Ejecutar la aplicación:
    ```bash
    flutter run
    ```

---
*Este documento ha sido generado como parte del soporte de entrega del Parcial 2 de Programación Móvil.*

# RA4: Calidad y Seguimiento

## 1. Indicadores de Calidad

Para asegurar la excelencia del producto, se han monitorizado los siguientes KPIs (Key Performance Indicators):

| Indicador                      | Meta                  | Resultado         | Evaluación                                            |
| ------------------------------ | --------------------- | ----------------- | ----------------------------------------------------- |
| **Tiempo de Carga Inicial**    | < 2 segundos          | 1.2 segundos      | ✅ Excelente (gracias a Lazy Loading en Angular)      |
| **Respuesta API**              | < 200 ms              | 150 ms (promedio) | ✅ Óptimo (consultas SQL optimizadas)                 |
| **Cobertura de Funcionalidad** | 100% Casos Uso        | 95%               | ⚠️ Cumple la mayoría, pendiente importación avanzada. |
| **Facilidad de Uso (Clicks)**  | < 4 clicks para tarea | 3 clicks          | ✅ Alta usabilidad                                    |
| **Estabilidad**                | 0 Crashes críticos    | 0 detectados      | ✅ Muy estable                                        |

## 2. Registro de Incidencias

Se ha mantenido un registro de los errores encontrados durante el desarrollo y pruebas.

| ID      | Gravedad | Descripción                                                                      | Estado    | Fecha Detección |
| ------- | -------- | -------------------------------------------------------------------------------- | --------- | --------------- |
| BUG-001 | Alta     | El calendario mensual no renderiza los días correctamente en pantallas pequeñas. | Corregido | 15/01/2026      |
| BUG-002 | Media    | Error CORS al conectar Frontend con Backend en puertos diferentes.               | Corregido | 20/01/2026      |
| BUG-003 | Baja     | El modo oscuro no persistía al recargar la página.                               | Corregido | 05/02/2026      |
| BUG-004 | Media    | Modales ilegibles en modo oscuro (fondo blanco sobre texto blanco).              | Corregido | 06/02/2026      |

## 3. Solución de Incidencias (Estudio de Caso)

### Caso: BUG-004 (Modales en Modo Oscuro)

**Problema**: Al activar el tema oscuro, los modales de configuración mantenían el fondo claro pero cambiaban el texto a claro, haciendo el contenido ilegible.
**Análisis**: El componente Modal no estaba heredando correctamente las clases CSS globales del tema oscuro.
**Solución Técnica**:
Se forzó la aplicación de estilos específicos en `styles.scss` y se aseguró que el servicio de modal inyectara la clase `dark-theme` al contenedor del modal.

### Caso: Gestión Global de Errores

Para prevenir caídas silenciosas, se implementó un `GlobalErrorHandler` en Angular (`src/app/core/handlers/global-error-handler.ts`).

- **Funcionamiento**: Intercepta cualquier excepción no capturada en la aplicación.
- **Acción**: Muestra un modal amigable al usuario indicando el problema (ej. "Error de conexión con el servidor") en lugar de dejar la pantalla en blanco o con errores de consola técnicos.

## 4. Control de Cambios

Se utilizó **Git** como sistema de control de versiones, siguiendo un flujo de trabajo simplificado tipo Gitflow.

- **Main/Master**: Código de producción, estable y probado.
- **Develop**: Rama de integración donde se fusionan las nuevas características.
- **Feat/[nombre]**: Ramas temporales para desarrollar funcionalidades específicas (ej. `feat/calendario-drag-drop`).

**Procedimiento de Integración**:

1. Desarrollo en rama `feat/...`.
2. Pruebas locales.
3. Pull Request a `develop`.
4. Revisión de código y corrección de conflictos.
5. Merge a `develop`.

## 5. Evaluación de Usuarios

Se realizaron sesiones de prueba con compañeros de clase (simulando usuarios docentes).

**Feedback Recibido:**

> "La creación de tareas es muy rápida, pero me gustaría poder duplicar una tarea existente para no reescribir todo."
> — Usuario de pruebas A.

> "El modo oscuro descansa mucho la vista, pero algunos bordes del calendario casi no se ven."
> — Usuario de pruebas B.

**Acciones Tomadas**:

- Se aumentó el contraste de los bordes en el tema oscuro.
- Se anotó la funcionalidad "Duplicar Tarea" para la versión 2.0 (Backlog).

## 6. Procedimientos de Evaluación

Para autoevaluar el proyecto antes de la entrega final, se siguieron estos pasos:

1. **Validación de Requisitos**: Revisión punto por punto del pliego de condiciones de la práctica.
2. **Linting**: Ejecución de reglas de estilo de código para asegurar limpieza y consistencia (Angular ESLint).
3. **Pruebas de Estrés**: Simulación de carga de 500 tareas en el calendario para verificar rendimiento de renderizado.
4. **Validación Cruzada**: Revisión del código por pares (entre miembros del equipo Backend y Frontend) para asegurar la coherencia en la integración de la API.

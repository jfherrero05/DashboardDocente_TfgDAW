# Manuales de Usuario e Instalación

## 1. Manual de Instalación y Despliegue

### Requisitos Previos

- Node.js (v18 o superior)
- MySQL Server
- Angular CLI (`npm install -g @angular/cli`)

### Pasos de Despliegue

1. **Clonar el repositorio**:

   ```bash
   git clone <url-del-repositorio>
   cd Dashboard-docente-Proyecto-intermodular--1
   ```

2. **Backend (Servidor)**:
   - Navegar al directorio: `cd Dashboard_Backend`
   - Instalar dependencias: `npm install`
   - Configurar base de datos en `src/db/config.js` (si difiere de localhost/root).
   - Iniciar servidor: `npm start` (Puerto 3000 por defecto).

3. **Frontend (Cliente)**:
   - Navegar al directorio: `cd ../Dashboard_Frontend`
   - Instalar dependencias: `npm install`
   - Iniciar aplicación: `ng serve`
   - Acceder en navegador: `http://localhost:4200`

## 2. Manual de Usuario Básico

### Inicio de Sesión

1. **Login**: Acceda con sus credenciales de docente. Si no tiene cuenta, solicite el registro al administrador.
2. El sistema validará sus credenciales y le redirigirá al panel principal.

### Gestión de Tareas y Calendario

#### Visualización del Calendario

- **Vista Mensual**: Muestra un calendario completo del mes actual con todas las tareas.
- **Vista Semanal**: Muestra el horario semanal con las tareas distribuidas por día y hora.
- Las tareas se visualizan con un **borde de color** a la izquierda para fácil identificación.

#### Crear Nueva Tarea

1. Pulse el botón **"+"** flotante o haga clic en un día del calendario.
2. Rellene el formulario con los siguientes campos:
   - **Título**: Nombre de la tarea/actividad
   - **Descripción**: Detalles adicionales (opcional)
   - **Tipo**: Seleccione entre Examen, Práctica, Proyecto o Tarea
   - **Asignatura/Módulo**: Seleccione la asignatura correspondiente
   - **Grupo**: Seleccione el grupo de alumnos
   - **Aula**: Especifique el aula donde se realizará
   - **Fecha**: Fecha de inicio
   - **Hora Inicio** y **Hora Fin**: Rango horario de la actividad
   - **Color 🎨 (NUEVO)**: Seleccione un color para identificar visualmente la tarea
   - **Mencionar Profesores**: Seleccione otros profesores que deben estar al tanto de esta actividad

3. **Validación Automática de Disponibilidad ⚠️ (NUEVO)**:
   - Si menciona a otros profesores, el sistema verificará automáticamente su disponibilidad
   - Si algún profesor mencionado ya tiene una tarea en ese horario, aparecerá un **modal de advertencia**
   - El modal mostrará:
     - Nombres de los profesores ocupados
     - Títulos de las tareas conflictivas
     - Horarios de los conflictos
   - Podrá decidir:
     - **Cancelar**: Volver al formulario y modificar la tarea
     - **Crear de todos modos**: Proceder con la creación a pesar del conflicto

4. Pulse **Guardar** para crear la tarea.

#### Editar o Eliminar Tareas

- Haga clic en una tarea existente para ver sus detalles.
- Use los botones **Editar** o **Eliminar** según necesite.
- Los cambios se reflejan inmediatamente en el calendario.

#### Búsqueda de Aulas Disponibles

1. Use la opción de búsqueda de aulas en el menú de herramientas.
2. Especifique fecha, hora de inicio y hora de fin.
3. El sistema mostrará únicamente las aulas libres en ese horario.

#### Importación de Tareas desde Excel/CSV 📊

La aplicación permite importar múltiples tareas de forma masiva utilizando archivos Excel (.xlsx) o CSV (.csv). Esta función es ideal para cargar horarios completos o planificaciones semanales.

##### Requisitos del Archivo

**Columnas Requeridas** (primera fila debe contener estos encabezados exactos):

| Columna         | Descripción                     | Formato       | Ejemplo                               |
| --------------- | ------------------------------- | ------------- | ------------------------------------- |
| **Titulo**      | Nombre de la tarea/asignatura   | Texto         | "Matemáticas", "Reunión Departamento" |
| **Fecha**       | Fecha de la actividad           | `YYYY-MM-DD`  | `2026-03-15`                          |
| **HoraInicio**  | Hora de inicio                  | `HH:MM` (24h) | `09:00`                               |
| **HoraFin**     | Hora de finalización            | `HH:MM` (24h) | `10:30`                               |
| **Aula**        | Ubicación de la actividad       | Texto/Número  | "Aula 101", "Lab 3"                   |
| **Descripcion** | Detalles adicionales (opcional) | Texto         | "Clase de repaso", "Examen parcial"   |

> **⚠️ Importante:** Los nombres de las columnas deben ser exactos (respetando mayúsculas y acentos).

##### Ejemplo de Formato CSV

```csv
Titulo,Fecha,HoraInicio,HoraFin,Aula,Descripcion
Programación,2026-02-10,08:00,09:00,Aula 22,Repaso examen
Matemáticas,2026-02-10,09:00,10:30,Aula 15,Clase teórica
Desarrollo Web,2026-02-11,10:00,12:00,Lab 3,Práctica HTML/CSS
```

##### Pasos para Importar

1. Prepare su archivo Excel o CSV siguiendo el formato especificado
2. Acceda al menú de importación desde el calendario
3. Seleccione el archivo desde su ordenador
4. El sistema validará el formato y mostrará una vista previa
5. Confirme la importación
6. Las tareas se añadirán automáticamente a su calendario

> **💡 Consejo:** Puede generar archivos de prueba usando herramientas de IA o plantillas de Excel. Asegúrese de que las fechas sean futuras y las horas estén en formato 24 horas.

### Funcionalidades Adicionales

#### Colores Personalizables

- Cada tarea puede tener un color único para mejorar la organización visual.
- Los colores se muestran como un borde grueso a la izquierda de cada tarea.
- Útil para distinguir entre asignaturas, tipos de actividad o prioridades.

#### Sistema de Menciones

- Al crear una tarea, puede mencionar a otros profesores.
- Los profesores mencionados verán la tarea en su calendario.
- El sistema evita conflictos de horario mediante validación automática.

### Consejos de Uso

- **Planificación**: Use los colores para organizar visualmente su semana.
- **Coordinación**: Mencione a otros profesores en actividades conjuntas.
- **Prevención de Conflictos**: Preste atención a las alertas de disponibilidad al mencionar profesores.
- **Optimización de Aulas**: Use la búsqueda de aulas para evitar conflictos de espacio.

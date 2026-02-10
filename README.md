# 🎓 Dashboard Docente - Proyecto Intermodular

Este proyecto es una aplicación web completa diseñada para la gestión de actividades docentes. Permite a los profesores planificar, visualizar y gestionar actividades evaluables a través de una interfaz moderna basada en calendarios.

El sistema utiliza una arquitectura **Full Stack** separando claramente el Frontend y el Backend.

---

## 🚀 Tecnologías Utilizadas

### Frontend (Cliente)

- **Framework**: [Angular v16](https://angular.io/)
- **Lenguaje**: TypeScript
- **Estilos**: CSS3 moderno
- **Comunicación**: HTTP Client (API Rest)

### Backend (Servidor)

- **Runtime**: [Node.js](https://nodejs.org/)
- **Framework**: [Express.js](https://expressjs.com/)
- **Gestión de Base de Datos**: MySQL2
- **Utilidades**:
  - `xlsx` (Procesamiento de archivos Excel)
  - `multer` (Subida de archivos)
  - `cors` (Gestión de acceso entre dominios)

### Base de Datos

- **Motor**: MySQL
- **Nombre por defecto**: `dashboard_docente`

---

## ✨ Características Principales

### Gestión y Visualización

- **📅 Calendario Avanzado**: Vistas mensual y semanal sincronizadas con navegación intuitiva.
- **📝 Gestión de Tareas**: CRUD completo de actividades evaluables con formularios optimizados.
- **🎨 Colores Personalizables (NUEVO)**: Asigna colores únicos a cada tarea para mejorar la organización visual del calendario.
- **🌗 Modo Oscuro**: Interfaz adaptativa con persistencia de preferencias de usuario.

### Colaboración y Coordinación

- **👥 Sistema de Menciones**: Etiqueta a otros docentes en las tareas para trabajo colaborativo.
- **⚠️ Validación de Disponibilidad (NUEVO)**: Detecta automáticamente conflictos de horario cuando mencionas a profesores ya ocupados, mostrando un modal informativo que permite decidir si proceder o cancelar.

### Optimización de Recursos

- **🚪 Detección de Conflictos de Aulas**: Algoritmo inteligente que previene la reserva simultánea del mismo espacio.
- **🔍 Búsqueda de Aulas Disponibles**: Encuentra rápidamente aulas libres en un rango horario específico.

### Importación y Carga Masiva

- **📂 Importación desde Excel/CSV**: Carga masiva de tareas y horarios completos desde archivos estructurados.
- **🌐 Scraping Web**: Importa horarios directamente desde páginas web.

### Seguridad

- **🔐 Autenticación JWT**: Sistema robusto de autenticación con tokens seguros.
- **🔒 Aislamiento de Datos**: Cada usuario solo ve sus propias tareas y aquellas donde ha sido mencionado.
- **🛡️ Interceptor HTTP**: Gestión automática de tokens y cierre de sesión ante expiración.

---

## 🛠️ Requisitos Previos

Asegúrate de tener instalado lo siguiente en tu sistema:

- [Node.js](https://nodejs.org/) (versión LTS recomendada)
- [MySQL Server](https://dev.mysql.com/downloads/mysql/) (o XAMPP/WAMP/MAMP)
- [Angular CLI](https://angular.io/cli) (`npm install -g @angular/cli`)

---

## ⚙️ Instalación y Configuración

Sigue estos pasos para poner en marcha el proyecto:

### 1. Clonar el Repositorio

```bash
git clone <url-del-repositorio>
cd Dashboard-docente-Proyecto-intermodular--1
```

### 2. Configurar el Backend (Servidor)

```bash
cd Dashboard_Backend
npm install
```

**Configuración de Base de Datos:**
El sistema espera una base de datos MySQL llamada `dashboard_docente`.
El archivo de configuración se encuentra en `Dashboard_Backend/src/db/config.js`. Los valores por defecto son:

- **Host**: localhost
- **Usuario**: root
- **Contraseña**: (vacía)
- **Puerto**: 3306

Si tu configuración de MySQL es diferente, puedes ajustar este archivo o usar variables de entorno.

### 3. Configurar el Frontend (Angular)

```bash
cd ../Dashboard_Frontend
npm install
```

---

## ▶️ Ejecución del Proyecto

Necesitarás dos terminales abiertas para ejecutar el proyecto completo (una para el backend y otra para el frontend).

### Terminal 1: Iniciar Backend

```bash
cd Dashboard_Backend
npm start
```

_El servidor debería arrancar en `http://localhost:3000` y mostrar "✅ Base de datos conectada correctamente"._

### Terminal 2: Iniciar Frontend

```bash
cd Dashboard_Frontend
ng serve
```

_Una vez compilado, abre tu navegador en `http://localhost:4200`._

---

## 📂 Estructura del Proyecto (Arquitectura Modular)

El proyecto sigue una arquitectura profesional escalable:

```
/
├── Dashboard_Backend/      # API REST (MVC Pattern)
│   ├── src/
│   │   ├── controllers/    # Lógica de negocio (Validaciones, Algoritmos)
│   │   ├── routes/         # Endpoints (Usuarios, Cursos, Aulas...)
│   │   ├── models/         # Consultas SQL optimizadas
│   │   └── server.js       # Entry point con fallback SPA
│
├── Dashboard_Frontend/     # SPA Angular (Feature-Based Architecture)
   ├── src/app/
   │   ├── core/           # Servicios Singleton (Auth, Modal, Theme)
   │   ├── features/       # Módulos Funcionales
   │   │   ├── auth/       # Login, Registro, Recuperación
   │   │   ├── calendar/   # Vistas Mensual/Semanal y Formularios
   │   │   └── settings/   # Preferencias de usuario
   │   └── shared/         # Componentes reutilizables
```

---

## 📖 Documentación Completa

Para información más detallada sobre el proyecto, consulta los siguientes documentos:

- **[Manual de Usuario e Instalación](./Manual_Usuario_Instalacion.md)**: Guía completa para usuarios finales y administradores del sistema.
- **[RA4 - Calidad y Seguimiento](./RA4_Calidad_Seguimiento.md)**: Indicadores de calidad, registro de incidencias y procedimientos de evaluación.
- **[Permisos y Licencias](./Permisos_Licencias.md)**: Información sobre dependencias y licencias de software utilizadas.

### Estructura de Base de Datos

El esquema completo de la base de datos se encuentra en:

- `Dashboard_Backend/init.sql` - Script de inicialización con estructura y datos de prueba

---

## 🎯 Nuevas Funcionalidades (Febrero 2026)

### Colores Personalizables 🎨

Cada tarea puede tener un color único que se muestra como un borde lateral en el calendario. Esto facilita la identificación visual de asignaturas, tipos de actividad o prioridades.

**Implementación:**

- Backend: Columna `color` en tabla `actividad_evaluable`
- Frontend: Selector de color en formularios de creación/edición

### Validación de Disponibilidad de Profesores ⚠️

Al crear una tarea mencionando a otros profesores, el sistema verifica automáticamente su disponibilidad:

- Detecta si los profesores mencionados tienen tareas en el mismo horario
- Muestra un modal con información detallada de los conflictos
- Permite al usuario decidir si proceder o modificar la tarea

**Flujo:**

1. Usuario crea tarea con menciones
2. Sistema valida disponibilidad automáticamente
3. Si hay conflicto → Modal informativo con opciones
4. Si no hay conflicto → Creación directa

---

## 🔧 Tecnologías y Herramientas Adicionales

- **bcryptjs**: Encriptación de contraseñas
- **jsonwebtoken**: Generación y validación de JWT
- **cheerio**: Web scraping de horarios
- **xlsx**: Procesamiento de archivos Excel
- **multer**: Gestión de subida de archivos

---

## 🤝 Contribución

Las contribuciones son bienvenidas. Por favor, abre un issue primero para discutir lo que te gustaría cambiar.

---

## 📝 Notas de Seguridad

Para entornos de producción:

- Configura variables de entorno para credenciales sensibles
- Usa HTTPS para todas las comunicaciones
- Revisa y actualiza la configuración de CORS según tus necesidades

---

**Desarrollado como Proyecto Intermodular - 2026** 🎓

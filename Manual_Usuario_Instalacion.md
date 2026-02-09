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

1. **Login**: Acceda con sus credenciales de docente. Si no tiene cuenta, solicite el registro al administrador.
2. **Calendario**:
   - Visualice sus actividades en formato mensual o semanal.
   - Haga clic en un día para ver detalles o crear una nueva tarea.
3. **Crear Tarea**:
   - Pulse el botón "+" flotante o en un día del calendario.
   - Rellene el formulario (Título, Grupo, Aula, Fecha).
   - Guarde para verla reflejada inmediatamente.

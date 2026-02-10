# Instrucciones para generar Excel o CSV de Importación

Para importar tus clases en la aplicación, puedes usar un archivo **Excel (.xlsx)** o un archivo **CSV (.csv)**. Ambos deben seguir la misma estructura.

## 1. Columnas Requeridas

El archivo debe tener los siguientes encabezados en la **primera fila** (respetando mayúsculas y acentos):

- **Titulo** (o 'Asignatura')
- **Fecha**
- **HoraInicio**
- **HoraFin**
- **Aula**
- **Descripcion**

## 2. Formato de Datos

- **Titulo**: Texto (Ej: "Matemáticas", "Reunión de Departamento").
- **Fecha**: Formato `YYYY-MM-DD` (Ej: `2026-03-15`).
- **HoraInicio**: Texto en formato 24h `HH:MM` (Ej: `09:00`).
- **HoraFin**: Texto en formato 24h `HH:MM` (Ej: `10:30`).
- **Aula**: Texto o Número (Ej: "Aula 101", "Lab 3").
- **Descripcion**: Texto opcional (Ej: "Clase de repaso", "Examen parcial").

---

## 3. Prompt para Gemini (Generar Excel)

_Copia y pega esto para obtener un Excel:_

> "Actúa como un generador de datos de prueba para una aplicación escolar.
> Genera un archivo descargable **Excel (.xlsx)** con una tabla que tenga exactamente las columnas:
> 'Titulo', 'Fecha', 'HoraInicio', 'HoraFin', 'Aula', 'Descripcion'.
> Crea 10 filas de datos realistas para la semana del 10 al 14 de febrero de 2026.
> Usa fechas en formato YYYY-MM-DD y horas en formato HH:MM.
> Asegúrate de que los encabezados sean exactos."

---

## 4. Prompt para Gemini (Generar CSV)

_Copia y pega esto para obtener el texto en formato CSV:_

> "Actúa como un generador de datos de prueba.
> Genera un bloque de texto en formato **CSV** (separado por comas) con los siguientes encabezados exactos:
> `Titulo,Fecha,HoraInicio,HoraFin,Aula,Descripcion`
> Crea 10 filas de datos de clases escolares para la semana del 10 al 14 de febrero de 2026 (YYYY-MM-DD).
> Ejemplo de fila: `Programación,2026-02-10,08:00,09:00,Aula 22,Repaso examen`
> Dame solo el bloque de código CSV."

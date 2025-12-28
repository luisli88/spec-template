# Requisitos Funcionales - v1

## Historias de Usuario

### HU-001: [Nombre de la historia]
**Como** [tipo de usuario]  
**Quiero** [acción o funcionalidad]  
**Para** [beneficio o objetivo]

**Criterios de aceptación:**  
- [Criterio 1]  
- [Criterio 2]  
- [Criterio 3]

**Prioridad:** Alta | Media | Baja

**Dependencias:** [Otras HU o requisitos.]

**Casos especiales:**  
- [Qué pasa en casos de borde o excepciones.]

---

### HU-002: [Nombre de la historia]
**Como** [tipo de usuario]  
**Quiero** [acción o funcionalidad]  
**Para** [beneficio o objetivo]

**Criterios de aceptación:**  
- [Criterio 1]  
- [Criterio 2]  
- [Criterio 3]

**Prioridad:** Alta | Media | Baja

**Dependencias:** [Otras HU o requisitos.]

**Casos especiales:**  
- [Qué pasa en casos de borde o excepciones.]

---

[Repetir para cada historia de usuario.]

## Flujos Principales

### Flujo: [Nombre del flujo]
1. [Paso 1]  
2. [Paso 2]  
3. [Paso 3]

**Historias relacionadas:** HU-001, HU-002

---

## Reglas de Negocio Específicas de la Versión

- **RN-001:** [Regla específica para esta versión.]  
- **RN-002:** [Otra regla.]

## Casos Especiales y Excepciones

- [Caso especial 1]  
- [Caso especial 2]

**Recomendaciones:**  
- Describe solo las HU nuevas o modificadas respecto a la versión anterior.  
- Mantén los criterios de aceptación claros y medibles.  
- No repitas reglas globales; solo incluye las específicas de la versión.

## Observaciones y cuándo completar

- `Historias de Usuario`: Completar antes de la planificación y descomposición en tareas. Cada HU debe tener criterios de aceptación claros y prioridad. No dejar marcadores cuando se ejecuten `/speckit.tasks` o `/speckit.implement`.
- `Flujos principales`: Definir durante el diseño; orientan contratos de integración y APIs. Actualizar flujos solo cuando se añade una nueva jornada de usuario (tratar como nueva versión si es un cambio grande).
- `Reglas de negocio específicas de versión`: Usar para reglas que aplican únicamente a esta versión. Las reglas globales pertenecen a `specs/core/business_rules.md`.
- `Casos especiales`: Documentar durante refinamiento; los casos críticos deben existir antes de implementar la HU correspondiente.

**Límite:** Este archivo debe contener el alcance exclusivo de v1. Nuevas funcionalidades o cambios que amplíen significativamente el alcance deben planearse en v2 o posteriores.
---

## Ejemplo

### HU-001: Crear tarea
**Como** miembro del equipo  
**Quiero** crear una nueva tarea  
**Para** asignar trabajo a un compañero

**Criterios de aceptación:**  
- El título y la descripción son obligatorios.  
- La tarea se asigna a un usuario del equipo.

**Prioridad:** Alta

**Dependencias:** HU-002

**Casos especiales:**  
- Si no hay usuarios disponibles, la tarea no se asigna.

---

### HU-002: Listar tareas
**Como** miembro del equipo  
**Quiero** listar mis tareas asignadas  
**Para** saber qué debo hacer

**Criterios de aceptación:**  
- Se muestran solo las tareas asignadas al usuario.  
- Se muestra el estado de cada tarea.

**Prioridad:** Media

**Dependencias:** HU-001

**Casos especiales:**  
- Si no hay tareas asignadas, se muestra un mensaje vacío.

---

## Flujos Principales

### Flujo: Crear y listar tareas
1. El usuario crea una tarea.  
2. El sistema asigna la tarea a un usuario.  
3. El usuario lista sus tareas.

**Historias relacionadas:** HU-001, HU-002

---

## Reglas de Negocio Específicas de la Versión

- **RN-001:** Solo los administradores pueden eliminar tareas.  
- **RN-002:** Las tareas pueden tener prioridad alta, media o baja.

## Casos Especiales y Excepciones

- Si la asignación falla, se muestra un mensaje de error.

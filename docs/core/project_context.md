# Contexto del Proyecto

## Visión General

**Nombre:** [Nombre del proyecto]

**Descripción:**  
[Descripción del propósito y problema que resuelve el proyecto. Incluye 2-3 párrafos que expliquen por qué existe el proyecto y para quién está pensado.]

**Usuarios principales:**  
- **[Tipo de usuario 1]:** [Descripción, necesidades y objetivos.]  
- **[Tipo de usuario 2]:** [Descripción, necesidades y objetivos.]

**Objetivos de negocio:**  
- [Objetivo 1: Qué se espera lograr con el proyecto.]  
- [Objetivo 2: Otro objetivo importante.]

**Caminos de usuario:**  
- **[Camino 1 - Nombre descriptivo]:**  
  - **Actor:** [Tipo de usuario que realiza el camino]  
  - **Objetivo:** [Qué quiere lograr]  
  - **Pasos:** [Secuencia de acciones principales]  
  - **Versión:** [v1, v2, etc. - indica cuándo se implementará]  
- **[Camino 2 - Nombre descriptivo]:**  
  - **Actor:** [Tipo de usuario]  
  - **Objetivo:** [Qué quiere lograr]  
  - **Pasos:** [Secuencia de acciones principales]  
  - **Versión:** [v1, v2, etc.]

**Glosario de términos:**  
- **[Término 1]:** [Definición clara.]  
- **[Término 2]:** [Definición clara.]

**Stakeholders:**  
- **Product Owner:** [Nombre/rol]  
- **Tech Lead:** [Nombre/rol]  
- **Usuarios finales:** [Descripción]

**Recomendaciones:**  
- Describe el contexto con claridad y evita tecnicismos innecesarios.  
- Define los caminos de usuario desde la perspectiva de lo que los usuarios necesitan lograr.  
- Usa el campo "Versión" en cada camino para planificar el alcance de cada release.  
- Mantén la lista de stakeholders actualizada.

## Observaciones y cuándo completar

- `Nombre`: Completar al inicio del proyecto. Es obligatorio antes de crear repositorios o planificar. Cambios posteriores indican un cambio de alcance que puede requerir nueva versión.
- `Descripción`: Proporcionar 2-3 párrafos concisos al inicio; actualizar solo si cambia el propósito o los usuarios objetivo.
- `Usuarios principales`: Rellenar durante la fase de descubrimiento/definición de producto. Añadir nuevos tipos de usuario en versiones posteriores solo si se amplía el alcance.
- `Objetivos de negocio`: Definir antes de la planificación (se usan para priorizar). Pequeñas ediciones de redacción son aceptables; agregar nuevos objetivos importantes puede indicar una nueva versión mayor.
- `Caminos de usuario`: Definir durante la planificación de producto. Cada camino debe tener un actor, objetivo claro y pasos principales. Asignar una versión (v1, v2, etc.) a cada camino para planificar releases. Agregar nuevos caminos en versiones posteriores es el mecanismo principal para expandir funcionalidad.
- `Glosario`: Completar conforme se identifiquen términos; mantener mínimo inicialmente y ampliar con el tiempo.
- `Stakeholders`: Añadir roles clave antes del kickoff. Agregar stakeholders después está permitido; cambios de gobernanza importantes deben registrarse en notas de versión.

Mantén estos campos completos antes de ejecutar `/speckit.specify` o `/speckit.plan`. Ediciones menores durante la implementación están bien, pero cambios estructurales (nuevos objetivos, aumentos de alcance importantes, nuevos grupos de usuarios principales) deben gestionarse como parte del ciclo de planificación de una nueva versión.
---

## Ejemplo

**Nombre:** MiApp

**Descripción:**  
MiApp es una plataforma para gestionar tareas y proyectos en equipo. Está diseñada para mejorar la productividad y colaboración entre equipos remotos.

**Usuarios principales:**  
- **Administradores:** Gestionan usuarios y permisos.  
- **Miembros del equipo:** Crean y gestionan tareas.

**Objetivos de negocio:**  
- Facilitar la colaboración remota.  
- Aumentar la productividad del equipo.

**Caminos de usuario:**  
- **Crear y asignar tareas:**  
  - **Actor:** Administrador o Miembro del equipo  
  - **Objetivo:** Crear una nueva tarea y asignarla a un miembro  
  - **Pasos:** Acceder al proyecto → Crear tarea → Completar detalles → Asignar responsable → Guardar  
  - **Versión:** v1  
- **Visualizar progreso del proyecto:**  
  - **Actor:** Administrador  
  - **Objetivo:** Ver el estado general de todas las tareas del proyecto  
  - **Pasos:** Acceder al dashboard → Seleccionar proyecto → Ver resumen de tareas  
  - **Versión:** v1  
- **Recibir notificaciones de tareas:**  
  - **Actor:** Miembro del equipo  
  - **Objetivo:** Ser notificado cuando se le asigna una tarea  
  - **Pasos:** Recibir notificación → Revisar detalles → Actualizar estado  
  - **Versión:** v2

**Glosario de términos:**  
- **Tarea:** Unidad de trabajo asignada a un usuario.  
- **Proyecto:** Conjunto de tareas relacionadas.

**Stakeholders:**  
- **Product Owner:** Ana Pérez  
- **Tech Lead:** Carlos Gómez  
- **Usuarios finales:** Equipos de desarrollo

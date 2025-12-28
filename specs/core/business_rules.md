# Reglas de Negocio Globales

Estas reglas aplican a **todas las versiones** del proyecto.

## Reglas de Usuario

- **RN-001:** [Regla de negocio relacionada con usuarios.]  
- **RN-002:** [Otra regla de negocio.]

## Reglas de Datos

- **RN-010:** [Regla relacionada con la gestión de datos.]  
- **RN-011:** [Otra regla de datos.]

## Reglas de Seguridad

- **RN-020:** [Regla de seguridad.]  
- **RN-021:** [Otra regla de seguridad.]

## Reglas de Integración

- **RN-030:** [Regla para servicios externos.]  
- **RN-031:** [Otra regla de integración.]

## Observaciones


[Comentarios adicionales sobre las reglas de negocio, excepciones o consideraciones especiales.]

## Observaciones y cuándo completar

- `Reglas de usuario` (p. ej. RN-001): Definir al inicio del proyecto cuando se conocen comportamientos y permisos centrales. Actualizar solo si cambia la política del negocio. NO incluir comportamientos específicos de UI aquí.
- `Reglas de datos` (p. ej. RN-010): Definir antes de la implementación (requisitos y restricciones de datos). Las decisiones de esquema pueden refinarse después, pero las reglas de alto nivel son necesarias desde el principio.
- `Reglas de seguridad` (p. ej. RN-020): Especificar antes de cualquier implementación que maneje autenticación/autorización. Mejoras menores pueden realizarse en parches o versiones posteriores.
- `Reglas de integración` (p. ej. RN-030): Definir antes de construir integraciones externas. Si se añade una integración más tarde, añádela como regla específica de versión en `specs/features/vX/functional.md`.

**Límite:** Las reglas de negocio globales no deben incluir comportamientos específicos de una versión. Si una regla aplica solo a v2, inclúyela en `specs/features/v2/functional.md`. Usa reglas globales para invariantes que se mantienen en todas las versiones.

**Recomendaciones:**
- Define reglas claras y concisas.
- Actualiza solo si cambian las reglas fundamentales del negocio.
- Para reglas que afectan implementaciones técnicas (p. ej. retención de datos), coordinar con `specs/features/v1/technical.md`.

## Ejemplo

## Reglas de Usuario

- **RN-001:** Un usuario solo puede editar sus propias tareas.  
- **RN-002:** Los administradores pueden asignar tareas a cualquier miembro.

## Reglas de Datos

- **RN-010:** Las tareas deben tener título y descripción.  
- **RN-011:** Los proyectos deben tener un nombre único.

## Reglas de Seguridad

- **RN-020:** El acceso a la plataforma requiere autenticación.  
- **RN-021:** Las contraseñas deben almacenarse cifradas.

## Reglas de Integración

- **RN-030:** No se permiten integraciones externas sin autorización.  
- **RN-031:** Las notificaciones por correo deben enviarse solo si el usuario lo solicita.

## Observaciones

Las reglas de negocio deben ser revisadas cada vez que se agregue una nueva funcionalidad.

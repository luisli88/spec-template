# Patrones de Diseño

## Patrones Arquitectónicos
- [Patrón arquitectónico, ej: Capas]
- [Otro patrón o consideración.]

## Patrones de Código
- [Patrón de código, ej: Singleton]
- [Otro patrón de código.]

## Patrones de UI
- [Patrón de UI, ej: Componentes reutilizables]

**Recomendaciones:**  
- Describe solo los patrones usados en el proyecto.  
- Actualiza solo si cambian los patrones.  
- Incluye ejemplos simples para facilitar la comprensión.

---

## Ejemplo

## Patrones Arquitectónicos
- Capas: Presentation, Business, Data
- Microservicios: Cada módulo como servicio independiente

## Patrones de Código
- Singleton: Clase que solo permite una instancia
- Factory: Crea objetos según necesidad

## Patrones de UI
- Componentes reutilizables: Botones, formularios

## Observaciones y cuándo completar

- `Patrones arquitectónicos`: Decidir antes del diseño y documentar qué patrones debe seguir el código generado (p. ej. por capas, hexagonal). Estos guían el scaffolding y deben mantenerse estables para v1.
- `Patrones de código`: Proporcionar ejemplos concretos cortos (3-5 líneas) por patrón para que el generador pueda aplicarlos.
- `Patrones de UI`: Listar componentes reutilizables y sus props/ejemplos de uso antes de generar el frontend.

**Límite:** Añadir patrones arquitectónicos completamente nuevos tras la implementación inicial puede requerir refactor; los cambios grandes de patrón deben tratarse como nueva versión.

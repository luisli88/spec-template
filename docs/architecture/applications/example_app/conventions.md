# Convenciones de Código

## Estilo
- Base: [estilos base]
- Comentarios: [estilo de comentarios]

## Documentación
- Ubicación: [ubicación]
- Formato: [formato]

## Testing
- Ubicación: [ubicación]
- Estrategia: [estrategia]

**Recomendaciones:**  
- Mantén siempre actualizado y aplicado en todo el equipo.  
- Define convenciones claras y fáciles de seguir.  
- No cambies convenciones sin justificación técnica.

---

## Ejemplo

## Estilo
- Estilos: la configuración por defecto del IDE
- Comentarios: // para explicaciones

## Documentación
- Ubicación: docs/
- Formato: Markdown

## Testing
- Ubicación: src/tests/
- Estrategia: Unit y Integration

## Observaciones y cuándo completar

- `Estilo` (generales, comentarios): Definir al inicio del proyecto y aplicar mediante linters/formatters antes de que se acepten los primeros PRs.
- `Ubicación de la documentación`: Establecer durante el scaffolding inicial del repo; pequeñas adiciones posteriores están permitidas.
- `Estrategia de testing`: Decidir el enfoque de pruebas antes del desarrollo de funcionalidades; añadir pruebas de integración en versiones posteriores según sea necesario.

**Límite:** Las convenciones son vivas, pero los cambios rompientes (naming, reestructuración mayor de carpetas) deben planificarse como parte de una nueva versión para evitar churn.

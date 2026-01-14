# Estructura de Carpetas

## Convenciones de Nombre
- Carpetas: [snake_case]
- Archivos: [kebab-case]

## Organización Modular
- src/
  - modules/
    - [nombre_modulo]/
      - components/
      - services/
      - tests/

## Ubicación de Artefactos
- Pruebas: [ubicación]
- Configuración: [ubicación]
- Scripts: [ubicación]

**Recomendaciones:**  
- Justifica cada carpeta y su propósito.  
- Actualiza solo si cambia la estructura.  
- Mantén la nomenclatura clara y coherente.

---

## Ejemplo

## Convenciones de Nombre
- Carpetas: snake_case (ej. user_management)
- Archivos: kebab-case (ej. login-component.ts)

## Organización Modular
- src/
  - modules/
    - user/
      - components/
      - services/
      - tests/

## Ubicación de Artefactos
- Pruebas: src/tests/
- Configuración: src/config/
- Scripts: scripts/

## Ejemplo de estructura inicial (básica)

- `src/`
  - `modules/`
    - `example_module/`
      - `components/`
      - `services/`
      - `tests/`
- `config/`
- `scripts/`
- `docs/`

## Observaciones y cuándo completar

- `Convenciones de carpetas`: Decidir antes de la generación de código. El generador `create_repository.sh` creará las carpetas listadas si están presentes.
- `Archivos iniciales`: Proveer la lista de archivos requeridos en la creación del proyecto (README, LICENSE, .gitignore, configuración CI básica) antes de ejecutar `/speckit.implement`.

**Límite:** Los cambios estructurales que afecten a todos los módulos (p. ej. mover `src` a `app`) son rompientes y deben planificarse como un aumento de versión.

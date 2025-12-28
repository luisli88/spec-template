# Project Documentation: Structure, Templates, and Flow with Speckit

This repository provides a template for organizing software specifications, architecture, and implementation flow using the Speckit methodology.

## Table of Contents

- [Structure Overview](#structure-overview)
- [Usage](#usage)
  - [Steps for Next Iterations (v2, v3, ...)](#steps-for-next-iterations-v2-v3-)
- [Reference: GitHub Spec-kit](#reference-github-spec-kit)
  - [Installation](#installation)
  - [Project Initialization](#project-initialization)
  - [Usage with AI Agents](#usage-with-ai-agents)
  - [AI Agent Configuration](#ai-agent-configuration)
- [Prompts for GitHub Spec-kit](#prompts-for-github-spec-kit)
  - Required prompts (in execution order)
    - Project Constitution Prompt [[EN](#project-constitution-prompt) · [ES](#prompt-de-construcción-del-proyecto)]
    - Project Specification Prompt [[EN](#project-specification-prompt) · [ES](#prompt-de-especificación-del-proyecto)]
    - Implementation Planning Prompt [[EN](#implementation-planning-prompt) · [ES](#prompt-de-planificación-de-la-implementación)]
    - Implementation Tasks Prompt [[EN](#implementation-tasks-prompt) · [ES](#prompt-de-tareas-de-implementación)]
    - Implementation Prompt [[EN](#implementation-prompt) · [ES](#prompt-de-implementación)]
  - Optional prompts
    - Prompt for version specification verification [[EN](#prompt-for-version-specification-verification) · [ES](#prompt-para-verificación-de-especificación-de-versión)]
    - Clarification Prompt [[EN](#clarification-prompt) · [ES](#prompt-de-clarificación)]
    - Analysis Prompt [[EN](#analysis-prompt) · [ES](#prompt-de-análisis)]
  - Prompts for next iterations (v2, v3, ...) [[EN](#prompts-for-next-iterations-v2-v3-) · [ES](#prompts-para-siguientes-iteraciones-v2-v3-)]

## Structure Overview

- `specs/`: Contains all specification documents (core, features, architecture)
   - `specs/architecture/applications/example_app/`: Only example folder. Each real project must create its own folder here based on this template.
- `specs/templates/`: Code patterns and reusable templates
- `README.md`: Project overview and usage instructions
+- Every new project generated must include a `.github` folder at its root, containing all files needed for Copilot/AI agents to understand the requirements and rules of the application, including a reference to the main specs repository.

Refer to the `prompt.md` file for detailed instructions and examples for each document.

## Usage

Follow this order when completing the specification files so the Speckit prompts work correctly:

1. `specs/core/project_context.md` — Fill `Name`, `Description`, `Main users`, `Stakeholders`, `Business objectives`, and `Scope`. (Required before `/speckit.specify`.)
2. `specs/core/business_rules.md` — Define global business rules (RN-xxx). Do not add version-specific rules here.
3. `specs/architecture/*` — Complete `patterns.md` and `tech_stack.md` with concrete values (naming, structure, patterns, technology versions). The files `technical.md`, `folder_structure.md` and `conventions.md` should be defined per application/project in `specs/architecture/applications/<app>/` if needed, not as global conventions.
5. `specs/features/v1/quality.md` — Define measurable quality targets (performance, security, test coverage) before implementation.
6. `specs/features/v1/functional.md` — Add all v1 user stories (HUs) with acceptance criteria, priority, dependencies, flows, and edge cases.
7. `specs/templates/<technology>/code_patterns.md` — Add reusable code patterns (models, services, components, etc.) that the generator will use as reference. **Each `code_patterns.md` file must be inside a folder named exactly after the technology it describes (e.g., `specs/templates/nodejs/`, `specs/templates/ios/`). Only one technology per file is allowed. Do not mix patterns from different technologies in the same file.** Focus on code structure, not configuration files. Copy this file to create templates for specific technologies.

### Steps for Next Iterations (v2, v3, ...)

When planning a new version (iteration), follow these steps:

1. **Update or extend core context and business rules if needed:**
   - You may update `specs/core/project_context.md` and `specs/core/business_rules.md` if the overall project context or global rules change. If not, leave them as is.
2. **Create new feature files for the new version:**
   - Create a new folder: `specs/features/v2/` (or `v3/`, etc.).
   - Add `quality.md` and `functional.md` for the new version. Do not overwrite the previous version's files; each version must have its own folder and files.
3. **Update or extend architecture as needed:**
   - If the architecture patterns or tech stack change for the new version, update `specs/architecture/patterns.md` and/or `tech_stack.md`.
   - If conventions, folder structure, or technical details change for a specific application, add or update the relevant files in `specs/architecture/applications/<app>/` (e.g., `conventions.md`, `folder_structure.md`, `technical.md`).
   - Only add new files for new applications or new architectural needs; otherwise, update the existing ones.
4. **Add or update code patterns as needed:**
   - If new technologies are introduced, create a new folder under `specs/templates/` (e.g., `specs/templates/flutter/`).
   - For existing technologies, update the corresponding `code_patterns.md` file if new reusable patterns are needed for the new version.

**Summary:**
- Existing files in `specs/core/` and `specs/architecture/` can be updated if the project context, business rules, or architecture change for the new version.
- Each new version must have its own folder under `specs/features/` (e.g., `v2/`, `v3/`) with new `quality.md` and `functional.md` files.
- Add new files in `specs/architecture/applications/<app>/` or `specs/templates/<technology>/` only if new applications or technologies are introduced; otherwise, update the existing ones as needed.

Recommended prompt sequence (short): see the Prompts section above for exact commands.

- `/speckit.specify` to consolidate the specification after steps 1–3. [English](#project-specification-prompt) · [Español](#prompt-de-especificación-del-proyecto)
- `/speckit.plan` to generate the implementation plan. [English](#implementation-planning-prompt) · [Español](#prompt-de-planificación-de-la-implementación)
- `/speckit.tasks` to break the plan into tasks. [English](#implementation-tasks-prompt) · [Español](#prompt-de-tareas-de-implementación)
- `/speckit.implement` to generate code and, if applicable, create repositories under `projects/` via GitHub MCP. [English](#implementation-prompt) · [Español](#prompt-de-implementación)

Notes:

- Ensure mandatory fields (project name, global rules, HUs with acceptance criteria) are completed before running `/speckit.implement`.
- Major scope changes, new architectural patterns, or new business objectives should be planned as a new version.
- The `projects/` folder will be used by the creation scripts and will be populated when `/speckit.implement` creates repositories.
+- Every generated project must be self-contained for Copilot/AI agents: its `.github` folder must provide all context, including a summary or reference to the business rules the application must comply with, and reference to the main specs, so the project can be opened and worked on independently in any IDE.

## Reference: GitHub Spec-kit

This repository is designed to work with [GitHub Spec-kit](https://github.com/github/spec-kit), a toolkit for Spec-Driven Development.

### Installation

Install Spec-kit globally to use it across all your projects:

```bash
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
```

### Project Initialization

Initialize Spec-kit in your project with:

```bash
specify init .
```

This command performs the following actions:

- Creates a `.speckit/` directory to store Spec-kit configuration and generated artifacts
- Scans your project for specification files (specs/, architecture/, templates/)
- Validates the structure and identifies any missing or incomplete files
- Registers the project with Spec-kit for use with AI agents

**Note:** This template already includes `.github/copilot_instructions.md` with project rules for AI agent support.

### Usage with AI Agents

Spec-kit is designed to work seamlessly with AI coding agents (GitHub Copilot, Cursor, Zed, etc.). Once initialized:

1. The AI agent will detect Spec-kit configuration and use it for context-aware suggestions
2. Use Spec-kit commands through your AI agent's chat interface (e.g., `/speckit.constitution`, `/speckit.specify`)
3. The agent will reference your specifications, architecture, and templates to generate accurate code and plans
4. Keep all documentation in English for optimal AI compatibility

### AI Agent Configuration

To enable full AI agent support:

1. This template includes `.github/copilot_instructions.md` with project rules and context
2. Configure your IDE (VS Code, Cursor, Zed, etc.) to enable the AI agent
3. Ensure the AI agent has access to read project files and Spec-kit configuration
4. Use the prompts below to guide the AI agent through the Spec-Driven Development workflow

For more details and advanced usage, see the [official documentation](https://github.com/github/spec-kit).

---

## Prompts for GitHub Spec-kit

### Prompts in English

#### Required prompts (in execution order)

##### Project Constitution Prompt

**When to use:** At the project start, after completing the initial specification files.

**Use cases:**
- Establish the fundamental project foundations
- Define values, principles, and general rules
- Create a reference document for the entire team

**Recommended models:** Claude 3.5 Sonnet, GPT-4o, or similar models with strong analytical and synthesis capabilities.

```text
/speckit.constitution
Read the files in specs/core/ and specs/features/v1/quality.md to generate the project constitution.
Also include the architecture standards from specs/architecture/patterns.md. (If conventions are needed, use the file in specs/architecture/applications/<app>/conventions.md)
```

##### Project Specification Prompt

**When to use:** After creating the constitution and before planning implementation.

**Use cases:**
- Consolidate all requirements into a unified document
- Validate consistency across different specification files
- Generate a complete view of the version scope

**Recommended models:** Claude 3.5 Sonnet, GPT-4o — models with excellent document analysis and consolidation abilities.

```text
/speckit.specify
Consolidate the files in specs/core/ and specs/features/v1/ to generate the project specification.
Incorporate the patterns from specs/architecture/patterns.md. (If conventions are needed, use the file in specs/architecture/applications/<app>/conventions.md)
```

##### Implementation Planning Prompt

**When to use:** After having the specification clarified and analyzed.

**Use cases:**
- Create a structured implementation plan
- Define the order of feature development
- Estimate effort and timelines
**Recommended models:** Claude 3.5 Sonnet, o1-preview, GPT-4o — models with strong reasoning and strategic planning capabilities.

- Identify milestones and deliverables

```text
/speckit.plan
Use the specification, technical description, and architecture files (specs/architecture/folder-structure.md, patterns.md, tech-stack.md) to generate the implementation plan. (If conventions are needed, use the file in specs/architecture/applications/<app>/conventions.md)
```

##### Implementation Tasks Prompt

**When to use:** After the implementation plan is approved.

**Use cases:**
- Divide the plan into small, manageable tasks
- Create tickets or issues for the team
- Establish completion criteria for each task
**Recommended models:** Claude 3.5 Sonnet, GPT-4o — models that excel at task decomposition and structured output.

- Organize work by sprints or iterations

```text
/speckit.tasks
Break down the plan into implementable tasks by stage.
```

##### Implementation Prompt

**When to use:** During the development phase, for each task or set of tasks.

**Use cases:**
- Generate code following specifications
- Apply defined patterns and conventions
**Recommended models:** Claude 3.5 Sonnet (preferred for code generation), GPT-4o, Gemini 2.0 Flash — models with strong coding abilities and tool usage.

- Implement specific functionalities
- Create associated tests and documentation
- Create repositories for multi-technology projects

```text
/speckit.implement
For each project identified in the plan with a different technology, you must:

1. Create the GitHub repository using mcp_github_create_repository:
   - Name: [project-name]
   - Description: Based on project context
   - Private: [specify]

2. Initialize locally: ./scripts/create_repository.sh [project-name] [remote-url]
3. Add as submodule: ./scripts/add_submodule.sh [remote-url] [project-name]
4. Generate structure according to specs/architecture/
5. Implement features from specs/features/v1/
6. Push code using mcp_github_push_files

7. Generate a `.github` folder at the root of the project, containing:
   - `copilot_instructions.md` with the main rules, conventions, a summary or reference to the business rules the application must comply with, and a reference (link or relative path) to the main specs repository.
   - Any other files needed for Copilot/AI agents to provide context-aware suggestions.

8. Generate all configuration files required for the IDE(s) specified in the technical specification of the application (e.g., `.vscode/`, `.idea/`, `xcworkspace`, etc.), so the project can be opened and worked on immediately in the intended environment.

Apply patterns from `specs/templates/<technology>/code_patterns.md` (choose the folder matching the project's technology; only one technology per file is allowed) and `specs/architecture/patterns.md`.
```

#### Optional prompts

##### Prompt for version specification verification

**When to use:** Before starting the main flow, to validate that all files are complete.

**Use cases:**
- Audit specification completeness
- Identify missing or incomplete files
- Validate structure before starting development

```text
Verify that all required files for the specification of version X are present and complete. Consider the following aspects:
- The version folder must contain the functional, quality, and technical files defined by the project standard.
- Each file must include the minimum required sections (user stories, acceptance criteria, business rules, quality requirements, tech stack, etc.).
- Report if any file or key section is missing and suggest how to complete it.
This prompt should work for any technology project, regardless of stack or architecture.
```

##### Clarification Prompt

**When to use:** During or after creating the specification, when there are doubts about requirements.

**Use cases:**
- Detect ambiguities in user stories
**Recommended models:** Claude 3.5 Sonnet, GPT-4o — models with strong analytical and critical thinking capabilities.

- Identify incomplete or unclear requirements
- Resolve inconsistencies before planning
- Validate that stakeholders have the same understanding

```text
/speckit.clarify
Analyze the current specification in specs/features/v1/ and identify areas that require greater clarity or detail.
Suggest specific questions to resolve ambiguities in user stories, acceptance criteria, or technical requirements.
Validate that business rules are well-defined and consistent.
```

##### Analysis Prompt

**When to use:** After specification and before planning, or when you need to validate feasibility.

**Use cases:**
- Evaluate specification completeness
- Identify early technical risks
**Recommended models:** Claude 3.5 Sonnet, o1-preview, GPT-4o — models with deep reasoning and technical analysis capabilities.

- Detect dependencies and conflicts
- Validate that the tech stack is appropriate
- Generate improvement recommendations

```text
/speckit.analyze
Perform a comprehensive analysis of the v1 specification considering:
- Completeness of functional and non-functional requirements
- Consistency between core/, features/v1/, and architecture/ files
- Identification of possible conflicts or missing dependencies
- Technical feasibility evaluation according to the defined stack
Generate a report with improvement recommendations.
```

#### Prompts for next iterations (v2, v3, ...)

```text
/speckit.specify
Update the specification by consolidating the files in specs/core/, specs/features/v1/, and specs/features/v2/.
Incorporate the patterns from specs/architecture/patterns.md. If conventions are needed, use the file in specs/architecture/applications/<app>/conventions.md for each relevant application.
```

```text
/speckit.plan
Update the plan using the updated specification and architecture files (specs/architecture/patterns.md, tech_stack.md, and, if needed, specs/architecture/applications/<app>/conventions.md for each app).
```

```text
/speckit.tasks
Generate tasks only for the new user stories of v2. Use the code patterns from specs/templates/<technology>/code_patterns.md as reference (choose the folder matching the project's technology; only one technology per file is allowed).
```

```text
/speckit.implement
Implement only the new tasks of v2, following the updated specification and using the patterns from specs/templates/<technology>/code_patterns.md and specs/architecture/patterns.md. For each app, apply conventions from specs/architecture/applications/<app>/conventions.md if present.
```

---

### Prompts in Spanish

#### Prompts necesarios (en orden de ejecución)

##### Prompt de Construcción del proyecto

**Cuándo usar:** Al inicio del proyecto, después de completar los archivos de especificación iniciales.

**Casos de uso:**
- Establecer las bases fundamentales del proyecto
- Definir valores, principios y reglas generales
- Crear un documento de referencia para todo el equipo

**Modelos recomendados:** Claude 3.5 Sonnet, GPT-4o, o modelos similares con capacidades fuertes de análisis y síntesis.

```text
/speckit.constitution
Lee los archivos de specs/core/ y specs/features/v1/quality.md para generar la constitución del proyecto.
Incluye también los estándares de arquitectura de specs/architecture/patterns.md. (Si se requieren convenciones, usa el archivo en specs/architecture/applications/<app>/conventions.md)
```

##### Prompt de Especificación del proyecto

**Cuándo usar:** Después de crear la constitución y antes de planificar la implementación.

**Casos de uso:**
- Consolidar todos los requisitos en un documento unificado
- Validar consistencia entre diferentes archivos de especificación
- Generar una vista completa del alcance de la versión

**Modelos recomendados:** Claude 3.5 Sonnet, GPT-4o — modelos con excelentes capacidades de análisis y consolidación de documentos.

```text
/speckit.specify
Consolida los archivos de specs/core/ y specs/features/v1/ para generar la especificación del proyecto.
Incorpora los patrones de specs/architecture/patterns.md. (Si se requieren convenciones, usa el archivo en specs/architecture/applications/<app>/conventions.md)
```

##### Prompt de Planificación de la implementación

**Cuándo usar:** Después de tener la especificación clarificada y analizada.

**Casos de uso:**
- Crear un plan de implementación estructurado
- Definir orden de desarrollo de funcionalidades
- Estimar esfuerzo y tiempos
**Modelos recomendados:** Claude 3.5 Sonnet, o1-preview, GPT-4o — modelos con capacidades fuertes de razonamiento y planificación estratégica.

- Identificar hitos y entregables

```text
/speckit.plan
Usa la especificación, la descripción técnica y los archivos de arquitectura (specs/architecture/folder-structure.md, patterns.md, tech-stack.md) para generar el plan de implementación. (Si se requieren convenciones, usa el archivo en specs/architecture/applications/<app>/conventions.md)
```

##### Prompt de Tareas de implementación

**Cuándo usar:** Después de tener el plan de implementación aprobado.

**Casos de uso:**
- Dividir el plan en tareas pequeñas y manejables
- Crear tickets o issues para el equipo
- Establecer criterios de completitud para cada tarea
**Modelos recomendados:** Claude 3.5 Sonnet, GPT-4o — modelos que destacan en descomposición de tareas y salidas estructuradas.

- Organizar trabajo por sprints o iteraciones

```text
/speckit.tasks
Descompón el plan en tareas implementables por etapa.
Usa las plantillas de código de `specs/templates/<technology>/code_patterns.md` como referencia para la implementación (elige la carpeta que coincida con la tecnología del proyecto).
```

##### Prompt de Implementación

**Cuándo usar:** Durante la fase de desarrollo, para cada tarea o conjunto de tareas.

**Casos de uso:**
- Generar código siguiendo las especificaciones
- Aplicar patrones y convenciones definidos
**Modelos recomendados:** Claude 3.5 Sonnet (preferido para generación de código), GPT-4o, Gemini 2.0 Flash — modelos con fuertes capacidades de codificación y uso de herramientas.

- Implementar funcionalidades específicas
- Crear tests y documentación asociada
- Crear repositorios para proyectos multi-tecnología

```text
/speckit.implement

Para cada proyecto identificado en el plan con distinta tecnología:

1. Crear el repositorio de GitHub usando mcp_github_create_repository:
   - Nombre: [nombre-proyecto]
   - Descripción: Basada en el contexto del proyecto
   - Privado: [especificar]
   - Inicializar con README: true

2. Inicializar localmente: ./scripts/create_repository.sh [nombre-proyecto] [url-remota]
3. Agregar como submódulo: ./scripts/add_submodule.sh [url-remota] [nombre-proyecto]
4. Generar estructura según specs/architecture/
5. Implementar funcionalidades de specs/features/v1/
6. Subir código usando mcp_github_push_files

Aplica los patrones de `specs/templates/<technology>/code_patterns.md` y `specs/architecture/patterns.md`.

Nota: El workflow completo de implementación está definido en .github/copilot_instructions.md y se auto-ejecuta con este prompt.
```

#### Prompts opcionales

##### Prompt para verificación de especificación de versión

**Cuándo usar:** Antes de comenzar el flujo principal, para validar que todos los archivos están completos.

**Casos de uso:**
- Auditar la completitud de la especificación
- Identificar archivos faltantes o incompletos
- Validar estructura antes de iniciar desarrollo

```text
Verifica que todos los archivos requeridos para la especificación de la versión X estén presentes y completos. Considera los siguientes aspectos:
- La carpeta de la versión debe contener los archivos funcionales, de calidad y técnicos definidos por el estándar del proyecto.
- Cada archivo debe tener los apartados mínimos requeridos (historias de usuario, criterios de aceptación, reglas de negocio, requisitos de calidad, stack tecnológico, etc.).
- Reporta si falta algún archivo o sección clave y sugiere cómo completarlo.
Este prompt debe funcionar para cualquier proyecto tecnológico, independientemente del stack o arquitectura.
```

##### Prompt de Clarificación

**Cuándo usar:** Durante o después de crear la especificación, cuando hay dudas sobre requisitos.

**Casos de uso:**
- Detectar ambigüedades en historias de usuario
**Modelos recomendados:** Claude 3.5 Sonnet, GPT-4o — modelos con capacidades fuertes de análisis y pensamiento crítico.

- Identificar requisitos incompletos o poco claros
- Resolver inconsistencias antes de la planificación
- Validar que stakeholders tengan el mismo entendimiento

```text
/speckit.clarify
Analiza la especificación actual de specs/features/v1/ y identifica áreas que requieren mayor claridad o detalle.
Sugiere preguntas específicas para resolver ambigüedades en historias de usuario, criterios de aceptación o requisitos técnicos.
Valida que las reglas de negocio estén bien definidas y sean consistentes.
```

##### Prompt de Análisis

**Cuándo usar:** Después de la especificación y antes de la planificación, o cuando necesitas validar viabilidad.

**Casos de uso:**
- Evaluar completitud de la especificación
- Identificar riesgos técnicos tempranos
**Modelos recomendados:** Claude 3.5 Sonnet, o1-preview, GPT-4o — modelos con razonamiento profundo y capacidades de análisis técnico.

- Detectar dependencias y conflictos
- Validar que el stack tecnológico es apropiado
- Generar recomendaciones de mejora

```text
/speckit.analyze
Realiza un análisis completo de la especificación de v1 considerando:
- Completitud de los requisitos funcionales y no funcionales
- Consistencia entre archivos de core/, features/v1/ y architecture/
- Identificación de posibles conflictos o dependencias faltantes
- Evaluación de la viabilidad técnica según el stack definido
Genera un reporte con recomendaciones de mejora.
```

#### Prompts para siguientes iteraciones (v2, v3, ...)

```text
/speckit.specify
Actualiza la especificación consolidando los archivos de specs/core/, specs/features/v1/ y specs/features/v2/.
Incorpora los patrones de specs/architecture/patterns.md. Si se requieren convenciones, usa el archivo en specs/architecture/applications/<app>/conventions.md para cada aplicación relevante.
```

```text
/speckit.plan
Actualiza el plan usando la especificación actualizada y los archivos de arquitectura (specs/architecture/patterns.md, tech_stack.md y, si aplica, specs/architecture/applications/<app>/conventions.md para cada app).
```

```text
/speckit.tasks
Genera tareas solo para las nuevas HU de v2. Usa las plantillas de código de specs/templates/<technology>/code_patterns.md como referencia (elige la carpeta que coincida con la tecnología del proyecto; solo una tecnología por archivo).
```

```text
/speckit.implement
Implementa solo las tareas nuevas de v2, siguiendo la especificación actualizada y usando los patrones de specs/templates/<technology>/code_patterns.md y specs/architecture/patterns.md. Para cada app, aplica las convenciones de specs/architecture/applications/<app>/conventions.md si existen.
```

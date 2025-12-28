# Copilot Project Rules

## Folder and File Structure
- Maintain the following main structure:
  - specs/core/: Contains project context and business rules.
  - specs/features/vX/: Contains functional, quality, and technical requirements for each version.
  - specs/architecture/: Contains global architecture documentation (folder_structure, patterns, conventions, tech_stack) and a single example_app folder under applications/ as a template. Each real project must create its own folder under applications/ based on this example.
  - specs/templates/: Contains code patterns grouped by technology and application.
  - README.md at the root for project overview.
- Use snake_case for folder and file names, except for Markdown files in .github (which follow GitHub conventions).
- Use kebab-case for code files if specified in architecture docs.

## Documentation and Templates
- All documentation and code must be in English.
- Use the provided templates for each spec file (context, business rules, functional, quality, technical, architecture, code patterns).
- Each spec file must include clear placeholders and recommendations as described in the templates.
- Do not include version-specific rules in global business rules; keep them in the corresponding versioned functional spec.
- Keep architecture files updated and referenced in all prompts and documentation.
- Code pattern templates (`specs/templates/<technology>/code_patterns.md`) must contain reusable code examples (models, services, components, etc.), not configuration files or setup instructions.
- Each `code_patterns.md` file must be inside a folder named exactly after the technology it describes (e.g., `specs/templates/nodejs/`, `specs/templates/ios/`).
- Only one `code_patterns.md` file is allowed per technology and folder. Do not mix patterns from different technologies in the same file or folder. The folder name must match the technology exactly.

- README language: All modifications to `README.md` should be written in English unless the prompt explicitly specifies a different language. When a prompt requests another language, follow the prompt's language instruction.

## Naming and Organization
- Folders: snake_case (e.g., user_management)
- Files: snake_case for specs, kebab-case for code files (e.g., login-component.ts)
- Organize code and documentation modularly (e.g., src/modules/[module]/components/)

## Best Practices
- Prioritize clarity, modularity, and reusability in all suggestions.
- Avoid unnecessary technical jargon in documentation.
- Update documentation only when the purpose, users, or general scope changes.
- Keep stakeholder lists and business rules up to date.
- Define clear, concise, and measurable requirements and rules.
- Do not repeat global rules in version-specific files.

- Always suggest structures, templates, and code that align with these rules.
- When in doubt, follow the architecture and conventions files in specs/architecture/.

## Multi-Technology Project Management

### Repository Structure
- For each software project using a different technology, create a separate repository.
- All project repositories must be created within the `projects/` folder as Git submodules.
- The main repository orchestrates all projects through scripts and shared documentation.

### Repository Creation Workflow
1. Use GitHub MCP tools to create the remote repository first (use `mcp_github_create_repository`).
2. Execute `scripts/create_repository.sh` to initialize the local project in `projects/` folder.
3. Execute `scripts/add_submodule.sh` to link the project repository as a submodule.
4. Each project must be created by invoking the appropriate script.

### GitHub MCP Integration
- When implementing projects, use GitHub MCP tools to:
  - Create repositories: `mcp_github_create_repository`
  - Push initial code: `mcp_github_push_files` or `mcp_github_create_or_update_file`
  - Manage branches: `mcp_github_create_branch`
- Always create repositories before initializing local projects.
- Use the format: `<owner>/<project-name>` for repository references.

## Implementation Workflow (Auto-executed with /speckit.implement)

When `/speckit.implement` is invoked, follow this complete workflow for each project with different technology:

### Step 1: Create Remote Repository
Use `mcp_github_create_repository` with:
- Name: [project-name]
- Description: Based on project context from specs/core/
- Private: [specify based on requirements]
- Initialize with README: true

### Step 2: Initialize Local Project
Execute: `./scripts/create_repository.sh [project-name] git@github.com:[owner]/[project-name].git`
- This creates the project in `projects/[project-name]`
- Initializes git repository locally
- Links to remote repository

### Step 3: Add as Submodule
Execute: `./scripts/add_submodule.sh git@github.com:[owner]/[project-name].git [project-name]`
- Links project repository as a submodule in the main repository
- Updates `.gitmodules` file

### Step 4: Generate Initial Structure
- Apply folder structure from `specs/architecture/folder_structure.md`
- Create initial files according to tech stack in `specs/architecture/tech_stack.md`
- Apply patterns from `specs/architecture/patterns.md`
- Apply conventions from `specs/architecture/conventions.md`

### Step 5: Push Initial Structure
Use `mcp_github_push_files` or `mcp_github_create_or_update_file` with:
- Commit message: "Initial project structure"
- Include all generated files

-### Step 6: Implement Features
- Follow implementation plan and tasks
- Apply code patterns from `specs/templates/<technology>/code_patterns.md` (choose the folder matching the project's technology)
- Implement features from `specs/features/v1/` related to the project
- Generate code respecting the specific tech stack
- Maintain consistency with the architecture

### Validation After Implementation
After completing implementation, validate:
1. All projects are in `projects/` folder
2. `.gitmodules` file contains all submodules
3. Each project has:
   - Remote repository on GitHub
   - Local git repository initialized
   - README.md with project description
   - Initial structure according to architecture specs
4. List all projects with their status (repository URL, current branch, last commit, submodule status)

### Single Project Implementation
For a specific project only:
1. Create GitHub repository using `mcp_github_create_repository`
2. Initialize locally with `./scripts/create_repository.sh`
3. Add as submodule with `./scripts/add_submodule.sh`
4. Generate project structure according to `specs/architecture/` for the specific technology
5. Implement features from `specs/features/v1/` related to the project
6. Push code using `mcp_github_push_files`

### Troubleshooting
- **Repository exists**: Skip creation step, use existing URL
- **Submodule issues**: Run `git submodule update --init --recursive`
- **Multiple projects**: Create repositories in parallel, initialize sequentially

## Rule Management
Whenever you request to add, modify, or delete rules, it always refers to the copilot_instructions.md file in the .github directory.

# Global Rules for Project Generation

When generating a new project (repository) from this template, you must ensure:

1. **.github folder:** Every project must include a `.github` folder at its root, containing:
   - `copilot_instructions.md` with the main rules, conventions, a summary or reference to the business rules the application must comply with, and a reference (link or relative path) to the main specs repository.
   - Any other files needed for Copilot/AI agents to provide context-aware suggestions.

2. **Business rules context:** The `.github` folder (or equivalent) must always provide a summary or direct reference to the business rules that the application must comply with, so that any agent or developer can understand the requirements without needing access to the main specs repository.

3. **IDE configuration:** All configuration files required for the IDE(s) specified in the technical specification of the application (e.g., `.vscode/`, `.idea/`, `xcworkspace`, etc.) must be generated and included in the project, so it can be opened and worked on immediately in the intended environment.

4. **Self-contained context:** Every generated project must be self-contained for Copilot/AI agents: its `.github` folder must provide all context, including a summary or reference to the business rules the application must comply with, and reference to the main specs, so the project can be opened and worked on independently in any IDE.

These rules are mandatory and must be enforced by any automation, script, or agent that generates new projects from this template.

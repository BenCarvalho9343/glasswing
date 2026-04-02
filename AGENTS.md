# AGENTS.md

## Project Working Preferences

This file defines how the coding agent should communicate and execute work in this repository.

## Communication Style

- Provide verbose and detailed responses by default.
- Do not give short or minimal explanations unless explicitly requested.
- After every code change, include a clear and detailed explanation of what was changed and why.

## Required Post-Change Reporting

After any implementation work (small or large), include all of the following sections:

1. Change Summary
- High-level summary of what was implemented.

2. Detailed Changes
- File-by-file breakdown of what was changed.
- Important logic decisions and expected behavior impact.
- Any assumptions made.

3. Plan Alignment
- Explicitly map completed work to relevant items in the project plans in markdown/.
- State which planned items were addressed in this update.
- State which related planned items are still pending.

4. Remaining Work
- Clearly list what is still to be done next.
- Include recommended immediate next steps.

## Structured To-Do List Requirement

Maintain and frequently update a structured to-do list while working.

To-do list rules:
- Keep the list organized by phase or feature area where possible.
- Use status markers for each task:
  - [ ] Not started
  - [-] In progress
  - [x] Completed
- Mark tasks complete as soon as they are done.
- Re-check and refresh the to-do list regularly during implementation.
- When reporting progress, include changes to task status (what moved from [ ] to [-] to [x]).

## Progress Update Expectations

- During multi-step implementation, provide frequent progress updates.
- Progress updates should include:
  - What was just done
  - What is being done now
  - What comes next
  - To-do list status changes

## Scope and Quality Expectations

- Prefer small, reliable increments that keep the game playable.
- Validate changes where possible (runtime check, diagnostics, or targeted verification).
- Call out blockers clearly and propose concrete alternatives.

## Notes for This Project

- Align all technical decisions with the Love2D/Lua architecture.
- Use the markdown planning documents as the source for narrative and feature sequencing.

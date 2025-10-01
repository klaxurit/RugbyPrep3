---
description: Create or update the project constitution from interactive or provided principle inputs, ensuring all dependent templates stay in sync.
---

# Constitution Command

## Purpose

This command manages the project constitution file at `.specify/memory/constitution.md`. The constitution is a template containing placeholder tokens that are replaced with concrete values during updates.

## Workflow

### 1. Load Existing Constitution

- Read `.specify/memory/constitution.md`
- Identify all placeholder tokens in format `[ALL_CAPS_IDENTIFIER]`
- Note: The user may require fewer or more principles than in the current template

### 2. Collect/Derive Values

Sources for values (in priority order):
1. User input from conversation
2. Existing repository context (README, docs, previous versions)
3. Inference from code structure

#### Key Placeholders

- **PROJECT_NAME:** Name of the project
- **PRINCIPLE_N_NAME:** Name of each principle
- **PRINCIPLE_N_CONTENT:** Full content of each principle
- **RATIFICATION_DATE:** Original adoption date (ISO format YYYY-MM-DD)
- **LAST_AMENDED_DATE:** Most recent amendment date (today if changes made)
- **CONSTITUTION_VERSION:** Semantic version (see versioning rules below)

#### Versioning Rules

Version must follow semantic versioning (MAJOR.MINOR.PATCH):

- **MAJOR:** Backward incompatible changes, principle removals, redefinitions
- **MINOR:** New principles added, material expansions to existing principles
- **PATCH:** Clarifications, typo fixes, wording improvements, non-semantic changes

If version bump type is ambiguous, propose reasoning before finalizing.

### 3. Draft Updated Constitution

- Replace every placeholder with concrete text
- No bracketed tokens should remain (except intentionally deferred ones with explicit justification)
- Preserve heading hierarchy and structure
- Each Principle section must include:
  - Succinct name/title
  - Clear statement of the principle (MUST/SHOULD language)
  - Mandatory rules or requirements (bullet list preferred)
  - Rationale explaining why this principle matters

### 4. Consistency Propagation

Verify and update consistency across:

- ✅ `.specify/templates/plan-template.md` - Constitution Check section
- ✅ `.specify/templates/spec-template.md` - Principle references
- ✅ `.specify/templates/tasks-template.md` - Task categorization by principles
- ✅ `.specify/templates/commands/*.md` - No outdated references
- ✅ `README.md` and other docs - Principle references updated

### 5. Generate Sync Impact Report

Prepend as HTML comment at top of constitution file:

```html
<!--
Sync Impact Report - Constitution Update
═══════════════════════════════════════════════════════════════
Version: [OLD_VERSION] → [NEW_VERSION]
Bump Rationale: [Reason for version bump]

Modified Principles:
  - [Old title] → [New title] (if renamed)
  
Added Sections:
  - [Section name]
  
Removed Sections:
  - [Section name]

Templates Status:
  ✅ path/to/file (updated)
  ⚠ path/to/file (pending manual review)

Follow-up TODOs:
  - [Any deferred items with TODO markers]
═══════════════════════════════════════════════════════════════
-->
```

### 6. Validation Checklist

Before finalizing:
- [ ] No unexplained bracket tokens remain
- [ ] Version line matches report
- [ ] Dates in ISO format YYYY-MM-DD
- [ ] Principles are declarative and testable
- [ ] Vague language replaced with MUST/SHOULD with rationale
- [ ] All dependent templates reviewed

### 7. Write Constitution File

Overwrite `.specify/memory/constitution.md` with completed content.

### 8. User Summary

Provide final summary including:
- New version and bump rationale
- Any files flagged for manual follow-up
- Suggested commit message format:
  ```
  docs: amend constitution to vX.Y.Z (brief description)
  ```

## Formatting Requirements

- Use Markdown headings as in template (don't change levels)
- Wrap long lines for readability (~100 chars, not strict)
- Single blank line between sections
- No trailing whitespace
- French language for RugbyPrep3 project content

## Handling Partial Updates

If user supplies only partial updates:
- Still perform validation and versioning steps
- Only update changed sections
- Maintain consistency across all references

## Handling Missing Information

If critical info is missing:
- Insert `TODO(<FIELD_NAME>): explanation`
- Document in Sync Impact Report under Follow-up TODOs
- Proceed with other updates

## Important Notes

- Always operate on existing `.specify/memory/constitution.md` file
- Never create a new template from scratch
- Version increments are cumulative and never decrease
- Governance section changes typically warrant MINOR or MAJOR bump
- Maintain formality and precision in constitutional language

---

*This command is part of the RugbyPrep3 project governance system.*


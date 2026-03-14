# CLAUDE.md

This file provides guidance to AI assistants (Claude and others) working in this repository.

## Repository Overview

This is a new, empty repository. As the project grows, this file should be updated to reflect the actual codebase structure, conventions, and workflows.

## Current State

The repository is freshly initialized with no source code committed yet. The branch `claude/add-claude-documentation-BOBZH` was created to establish this documentation baseline.

## Development Branch Conventions

- Feature branches follow the pattern: `claude/<description>-<SESSION_ID>`
- Never push to `main` or `master` directly
- Always develop on a designated feature branch

## Git Workflow

```bash
# Push to a feature branch
git push -u origin <branch-name>

# Fetch a specific branch
git fetch origin <branch-name>

# Pull a specific branch
git pull origin <branch-name>
```

- Branch names must start with `claude/` and end with a matching session ID
- Retry pushes up to 4 times on network failure with exponential backoff (2s, 4s, 8s, 16s)

## General Development Guidelines

### Code Quality
- Write clear, self-documenting code
- Prefer simple, focused functions with a single responsibility
- Avoid over-engineering; implement only what is needed
- Do not add comments unless the logic is non-obvious

### Security
- Never commit secrets, credentials, or `.env` files
- Validate all input at system boundaries (user input, external APIs)
- Avoid common vulnerabilities: command injection, XSS, SQL injection

### File Conventions
- Prefer editing existing files over creating new ones
- Delete unused code rather than commenting it out
- Keep configuration files minimal and well-structured

### Testing
- Write tests for all non-trivial logic
- Tests should be deterministic and independent of each other
- Run the full test suite before pushing

## Updating This File

When the project has been initialized with source code, update this CLAUDE.md to include:

1. **Project purpose** — what the application does
2. **Tech stack** — language, framework, major dependencies
3. **Directory structure** — map of key directories and their roles
4. **Setup instructions** — how to install dependencies and configure the environment
5. **Build commands** — how to compile or bundle the project
6. **Test commands** — how to run the test suite
7. **Lint/format commands** — linting and formatting tooling
8. **CI/CD** — how the pipeline works and what checks must pass
9. **Deployment** — how releases are built and deployed
10. **Key conventions** — naming, code style, architectural patterns specific to this project

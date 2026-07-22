# Git Workflow Rules

## Conventional Commits
- Use conventional commit formats: `feat:`, `fix:`, `refactor:`, `docs:`, `test:`, `chore:`.
- Include an issue reference if applicable: `feat: add login screen (#123)`.

## Branch Naming
- Use descriptive branch names: `feature/login-screen`, `bugfix/crash-on-launch`, `hotfix/auth-token-refresh`.

## Pull Request Process
- Ensure all CI checks pass before requesting a review.
- Provide a clear PR description explaining the *why* alongside the *what*.
- Include screenshots or videos for UI changes.

## Merge Policy
- Use Squash and Merge to maintain a clean main branch history.
- Ensure the squashed commit message accurately reflects the combined changes.

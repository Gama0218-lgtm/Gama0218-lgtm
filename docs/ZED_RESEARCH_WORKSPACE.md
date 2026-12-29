# Zed Research Workspace

This repository is configured as a Zed workspace for evidence-led research, manuscript
analysis, investigation tracking, and artifact production.

## Recommended workflow

1. Open the repository in Zed.
2. Sign in to GitHub Copilot from Zed's Agent Panel.
3. Use Zed Tasks for the dashboard, build, lint, and repository status commands.
4. Use the repository's `Research Hub` tab to track hypotheses, evidence, reports,
   investigations, and reusable artifacts.
5. Keep source material, citations, confidence, and provenance with each finding.

## Copilot

Copilot is not an extension dependency. Zed provides Copilot through its native AI
and edit-prediction integration. Workspace settings enable AI and inline edit
predictions; authentication is handled through Zed and must not be committed.

## Research conventions

- Record one claim per evidence item.
- Preserve source links and access dates.
- Mark uncertainty explicitly as unverified, low, medium, or high confidence.
- Separate observation, interpretation, and recommendation.
- Add a next action to every open investigation.
- Never place credentials, access tokens, or private source exports in Git.

## Available Zed tasks

- **Research: Start dashboard** - starts the local Vite dashboard.
- **Research: Build dashboard** - creates a production build.
- **Research: Run lint** - runs the existing ESLint command.
- **Research: Show repository status** - displays the Git worktree state.

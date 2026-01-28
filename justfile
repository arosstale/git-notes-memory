#!/usr/bin/env just --justfile

# git-notes-memory development justfile

dev:
    @echo "=== git-notes-memory Development ==="
    @echo "Setup: uv sync"
    @echo "Test: make test"
    @echo "Quality: make quality"
    @echo ""
    @echo "Develop with Pi:"
    @echo "  just pi 'your task'"
    @echo "  git blame <file>"
    @echo "  git-ai stats"

setup:
    uv sync

test:
    make test

coverage:
    make coverage

quality:
    make quality

format:
    make format

lint:
    make lint

typecheck:
    make typecheck

security:
    make security

# Pi + Git-AI integration
pi PROMPT:
    powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.claude\scripts\pi-git-ai.ps1" -Prompt "{{PROMPT}}"

pi-interactive:
    powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.claude\scripts\pi-git-ai.ps1" -Interactive

# View git-ai tracking
blame FILE:
    ~/.git-ai/bin/git-ai blame {{FILE}}

stats:
    ~/.git-ai/bin/git-ai stats

diff COMMIT="HEAD~1":
    ~/.git-ai/bin/git-ai diff {{COMMIT}}

help:
    @echo "=== git-notes-memory Justfile ==="
    @echo ""
    @echo "Development:"
    @echo "  just setup       - Install with uv sync"
    @echo "  just test        - Run tests"
    @echo "  just coverage    - Run with coverage (80% required)"
    @echo "  just quality     - Run all quality checks"
    @echo "  just format      - Auto-format code"
    @echo "  just lint        - Run linter"
    @echo "  just typecheck   - Run type checker"
    @echo "  just security    - Security scan"
    @echo ""
    @echo "Pi + Git-AI:"
    @echo "  just pi 'task'        - Run Pi with automatic git-ai tracking"
    @echo "  just pi-interactive   - Interactive Pi session"
    @echo "  just blame <file>     - View AI authorship"
    @echo "  just stats            - AI contribution stats"
    @echo "  just diff <commit>    - View diffs with AI tags"
    @echo ""
    @echo "  Read .claude/pi-dev.md for workflow details"

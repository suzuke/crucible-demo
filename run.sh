#!/bin/bash
set -e

# Check prerequisites
command -v git >/dev/null 2>&1 || { echo "git is required"; exit 1; }
command -v claude >/dev/null 2>&1 || { echo "claude CLI is required: npm install -g @anthropic-ai/claude-code"; exit 1; }

# Install crucible if needed
if ! command -v crucible >/dev/null 2>&1; then
  echo "Installing crucible..."
  if command -v uv >/dev/null 2>&1; then
    uv tool install autocrucible
  else
    echo "uv is required: curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
  fi
fi

# Init git if needed
if [ ! -d .git ]; then
  git init -b main
  git add -A
  git commit -m "initial"
fi

# Run 5 iterations
echo ""
echo "Starting crucible demo: optimize sorting throughput"
echo "The agent will try to make sort_array() faster."
echo "It cannot see benchmark.py (hidden). It can only edit sort.py."
echo ""
crucible run --tag demo --max-iterations 5

echo ""
echo "Done! See results:"
crucible history --tag demo

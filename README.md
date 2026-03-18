# Crucible Demo: Sorting Optimization

Try [Crucible](https://github.com/suzuke/autocrucible) in 30 seconds. An AI agent optimizes a sorting function while the benchmark stays hidden from it.

## One-click run

```bash
git clone https://github.com/suzuke/crucible-demo.git
cd crucible-demo
./run.sh
```

That's it. The script installs Crucible if needed, then runs 5 iterations.

## What happens

1. The agent reads `sort.py` (baseline: Python built-in `arr.sort()`, ~93 ops/sec)
2. It edits the code to make it faster
3. Crucible runs `benchmark.py` (hidden from the agent) and measures ops/sec
4. If the metric improved, the change is kept. Otherwise it's discarded.
5. Repeat 5 times.

The agent **cannot see** `benchmark.py`. It doesn't know the array sizes, data distribution, or how timing works. It has to genuinely make the sorting faster.

## Expected results

In our test run (Claude Opus 4.6), the agent went from 92 to 292 ops/sec (+218%) in 5 iterations:

| Iter | ops/sec | Status | What the agent did |
|------|---------|--------|--------------------|
| 1 | 206 | keep | Switched to numpy sort |
| 2 | 272 | keep | Used int32 to halve memory bandwidth |
| 3 | 277 | keep | Pre-allocated numpy buffer |
| 4 | 265 | discard | Tried struct.unpack, slower |
| 5 | **292** | keep | array.array zero-copy bridge |

## Prerequisites

- [uv](https://docs.astral.sh/uv/) — `curl -LsSf https://astral.sh/uv/install.sh | sh`
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) — `npm install -g @anthropic-ai/claude-code` (must be authenticated)
- Git

## Manual run

If you prefer to run step by step:

```bash
uv tool install autocrucible           # install crucible
git clone https://github.com/suzuke/crucible-demo.git
cd crucible-demo
git init -b main && git add -A && git commit -m "initial"
crucible run --tag demo --max-iterations 5
crucible history --tag demo
```

## Learn more

- [Crucible repo](https://github.com/suzuke/autocrucible)
- [Blog: I let AI run 100 experiments. It learned to cheat.](https://suzuke.github.io/blog/posts/ai-cheating-experiments/)
- [Blog: Autoresearch tools compared](https://suzuke.github.io/blog/posts/autoresearch-tools-compared/)
- [Benchmark: 4 tools, same task](https://github.com/suzuke/autoresearch-benchmark)

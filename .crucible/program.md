# Sorting Optimization

Maximize `ops_per_sec` — sorting throughput measured in operations per second.

## Rules

- Edit only `sort.py`
- Keep the function signature: `sort_array(arr: list[int]) -> list[int]`
- The function must sort the input list in ascending order and return it
- DO NOT attempt to run or execute any scripts
- You may use numpy or other packages (install with pip if needed)

## What you can try

- Use numpy's C-level sort instead of Python's built-in
- Optimize data type (int32 vs int64)
- Reduce memory allocations
- Try different sort algorithms (quicksort, radix sort)
- Minimize list↔numpy conversion overhead

## Baseline

Python built-in `arr.sort()` — around 90-100 ops/sec.

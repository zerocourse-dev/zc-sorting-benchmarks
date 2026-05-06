# Sorting Benchmarks

A ZeroCourse project for the **Algorithms & Data Structures** path, Module 2: Sorting, Searching & Fundamental Algorithms.

Implement eight sorting algorithms from scratch, then benchmark them on random / sorted / reverse-sorted / nearly-sorted inputs at growing sizes. Compare against Ruby's built-in `Array#sort` (Timsort). Discover *why* Timsort beats pure mergesort on real-world data.

## What You'll Build

### Eight sorts (`lib/sorts/*.rb`)

| Module | Complexity | Stable? | In-place? | Notes |
|--------|------------|---------|-----------|-------|
| `InsertionSort` | O(n²) worst, O(n) best | Yes | Yes | Best for small or nearly-sorted input |
| `SelectionSort` | O(n²) always | No | Yes | Minimum number of swaps |
| `BubbleSort` | O(n²) worst, O(n) best | Yes | Yes | Pedagogical only |
| `MergeSort` | O(n log n) always | Yes | No (O(n) extra) | Stable guarantee |
| `Quicksort` | O(n log n) avg, O(n²) worst | No | Yes | Pivot strategy matters |
| `Heapsort` | O(n log n) always | No | Yes | Worst-case O(n log n) in O(1) space |
| `CountingSort` | O(n + k) | Yes | No | Integer keys with small range |
| `RadixSort` | O(d(n + b)) | Yes | No | Integer keys, fixed digit count |

Each module exposes a single `.sort(arr)` method that returns a new sorted array. None of them mutate the input.

### A benchmarker (`lib/benchmarker.rb`)

Runs every sort × every pattern × every size and emits CSV.

```ruby
Benchmarker.new(sizes: [100, 1000, 10_000]).measure!.to_csv
# => sort,pattern,size,seconds
#    bubble_sort,nearly_sorted,100,0.0001
#    bubble_sort,nearly_sorted,1000,...
```

## Getting Started

1. `bundle install`
2. `bundle exec rspec` — every test fails initially
3. Implement sorts one by one. Start with `InsertionSort` (simplest), then `MergeSort` (gives you the merge primitive useful elsewhere)
4. Run `bin/benchmark > results.csv` and plot the results

## Tips

- **The shared spec saves you work.** Once `InsertionSort` passes the "a correct sort" examples, the next sort just has to pass the same examples — your test surface doesn't grow.
- **Counting & radix don't take negatives.** Their tests check that explicitly.
- **Don't optimize prematurely.** Get correctness first across all eight, then look at your benchmarks to understand where each wins.
- **Stability matters in tests with duplicates.** If a stable sort reorders equal elements it's a bug; check by sorting an array of pairs by the first element.

## Running Tests

```bash
bundle exec rspec                              # All tests
bundle exec rspec spec/sorts_spec.rb           # All sort correctness
bundle exec rspec spec/benchmarker_spec.rb     # Benchmarker structure
bundle exec rspec -e MergeSort                 # Tests for one specific sort
```

## Running the Benchmark

```bash
bin/benchmark                          # Default sizes: 100, 1000, 10_000
bin/benchmark 1000 10000 100000        # Custom sizes
bin/benchmark > results.csv            # Capture for plotting
```

## Submission

Push to your fork. CI runs the full suite. When it's green, plot your CSV and reflect on:
- Which sort wins on random input?
- Which wins on nearly-sorted input?
- How does Timsort compare?
- At what size does insertion sort become impractical?

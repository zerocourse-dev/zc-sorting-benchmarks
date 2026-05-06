# frozen_string_literal: true

require "benchmark"

# Benchmarker — runs each sort on each input pattern at each size, emits CSV.
#
# Output:
#   sort,pattern,size,seconds
#   merge_sort,random,1000,0.00321
#   ...
#
# Patterns:
#   :random         — Array.new(n) { rand(1..1000) }
#   :sorted         — (1..n).to_a
#   :reverse        — n.downto(1).to_a
#   :nearly_sorted  — sorted with ~5% of pairs swapped
#
# Sorts (matched against your /lib/sorts/* implementations):
#   insertion_sort, selection_sort, bubble_sort, merge_sort,
#   quicksort, heapsort, counting_sort, radix_sort
class Benchmarker
  SORTS = {
    "insertion_sort" => InsertionSort,
    "selection_sort" => SelectionSort,
    "bubble_sort" => BubbleSort,
    "merge_sort" => MergeSort,
    "quicksort" => Quicksort,
    "heapsort" => Heapsort,
    "counting_sort" => CountingSort,
    "radix_sort" => RadixSort
  }.freeze

  PATTERNS = %i[random sorted reverse nearly_sorted].freeze
  HEADER = "sort,pattern,size,seconds"

  # Deterministic input generator. Provided as scaffolding — students do
  # NOT need to change this.
  def self.input(pattern:, size:)
    case pattern
    when :random
      srand(42)
      Array.new(size) { rand(1..1000) }
    when :sorted
      (1..size).to_a
    when :reverse
      size.downto(1).to_a
    when :nearly_sorted
      arr = (1..size).to_a
      swaps = (size * 0.05).to_i
      srand(42)
      swaps.times do
        i = rand(size - 1)
        arr[i], arr[i + 1] = arr[i + 1], arr[i]
      end
      arr
    else
      raise ArgumentError, "unknown pattern: #{pattern}"
    end
  end

  # @param sizes [Array<Integer>]
  # @param sorts [Array<String>] subset of SORTS keys to run; defaults to all
  # @param patterns [Array<Symbol>] subset of PATTERNS to run; defaults to all
  def initialize(sizes:, sorts: SORTS.keys, patterns: PATTERNS)
    raise NotImplementedError, "Implement initialize"
  end

  # Run every (sort, pattern, size). Stores results.
  # @return [self]
  def measure!
    raise NotImplementedError, "Implement measure!"
  end

  # CSV with HEADER, one row per (sort, pattern, size).
  # Sorted by sort name, then pattern name, then size ascending.
  # @return [String]
  def to_csv
    raise NotImplementedError, "Implement to_csv"
  end

  # @return [Array<Hash>] one entry per measurement
  def results
    raise NotImplementedError, "Implement results"
  end
end

# frozen_string_literal: true

# Counting Sort — O(n + k) where k is the range of input values.
#
# Only works for non-negative integers (or anything that maps to a small
# integer key). Build a count array of size k+1, then reconstruct.
#
# Best when: integer keys with small range relative to n (e.g., ages 0..120).
# Breaks down when k is huge (e.g., arbitrary 64-bit ints).
module CountingSort
  module_function

  # @param arr [Array<Integer>] non-negative integers
  # @return [Array<Integer>] new sorted array (do not mutate input)
  # @raise [ArgumentError] if any element is negative or non-integer
  def sort(arr)
    raise NotImplementedError, "Implement CountingSort.sort"
  end
end

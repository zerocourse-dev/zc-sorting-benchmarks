# frozen_string_literal: true

# Insertion Sort — O(n^2) worst, O(n) on nearly-sorted input.
#
# Build the sorted output one element at a time by repeatedly inserting
# the next unsorted element into its correct position in the sorted prefix.
#
# Best when: input is small or already nearly sorted.
# Famously: this is the inner loop of Timsort for runs of small length.
module InsertionSort
  module_function

  # @param arr [Array<Comparable>]
  # @return [Array<Comparable>] new sorted array (do not mutate input)
  def sort(arr)
    raise NotImplementedError, "Implement InsertionSort.sort"
  end
end

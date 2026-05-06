# frozen_string_literal: true

# Merge Sort — O(n log n) always. Stable.
#
# Classic divide-and-conquer:
#   1. Split array in half
#   2. Recursively sort each half
#   3. Merge the two sorted halves
#
# Best when: stability matters, worst-case must be O(n log n), data fits in memory.
# Trade-off: O(n) extra space.
module MergeSort
  module_function

  # @param arr [Array<Comparable>]
  # @return [Array<Comparable>] new sorted array (do not mutate input)
  def sort(arr)
    raise NotImplementedError, "Implement MergeSort.sort"
  end
end

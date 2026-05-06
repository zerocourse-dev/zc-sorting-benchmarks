# frozen_string_literal: true

# Heapsort — O(n log n) always. In-place. Not stable.
#
# 1. Build a max-heap from the array (sift-down approach: O(n))
# 2. Repeatedly: swap root with last, shrink heap, sift down (n times, O(log n) each)
#
# Best when: you need O(n log n) worst case AND O(1) auxiliary space.
# Trade-off: poor cache locality compared to mergesort/quicksort.
module Heapsort
  module_function

  # @param arr [Array<Comparable>]
  # @return [Array<Comparable>] new sorted array (do not mutate input)
  def sort(arr)
    raise NotImplementedError, "Implement Heapsort.sort"
  end
end

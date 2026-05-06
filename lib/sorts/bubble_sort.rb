# frozen_string_literal: true

# Bubble Sort — O(n^2) worst, O(n) on already-sorted (with early-exit flag).
#
# Repeatedly walk the array swapping adjacent out-of-order pairs.
# Adding an early-exit flag (no swaps in a pass) makes the best case O(n).
#
# Mostly here for pedagogical contrast — never use in production.
module BubbleSort
  module_function

  # @param arr [Array<Comparable>]
  # @return [Array<Comparable>] new sorted array (do not mutate input)
  def sort(arr)
    raise NotImplementedError, "Implement BubbleSort.sort"
  end
end

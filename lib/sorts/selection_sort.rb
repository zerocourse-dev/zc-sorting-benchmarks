# frozen_string_literal: true

# Selection Sort — O(n^2) always.
#
# Repeatedly find the minimum from the unsorted region and swap it to the
# end of the sorted region. Always n^2 comparisons, regardless of input order.
#
# Best when: writes are expensive (it does the minimum number of swaps, n-1).
module SelectionSort
  module_function

  # @param arr [Array<Comparable>]
  # @return [Array<Comparable>] new sorted array (do not mutate input)
  def sort(arr)
    raise NotImplementedError, "Implement SelectionSort.sort"
  end
end

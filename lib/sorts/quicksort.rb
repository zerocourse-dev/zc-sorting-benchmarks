# frozen_string_literal: true

# Quicksort — O(n log n) average, O(n^2) worst case.
#
# Pick a pivot, partition into [< pivot, == pivot, > pivot], recurse on
# the unequal partitions.
#
# Pivot strategy matters: random or median-of-three avoids O(n^2) on
# already-sorted input. Lomuto vs Hoare partition is a separate choice.
#
# Best when: average performance matters more than worst-case, and you
# have control over pivot selection.
module Quicksort
  module_function

  # @param arr [Array<Comparable>]
  # @return [Array<Comparable>] new sorted array (do not mutate input)
  def sort(arr)
    raise NotImplementedError, "Implement Quicksort.sort"
  end
end

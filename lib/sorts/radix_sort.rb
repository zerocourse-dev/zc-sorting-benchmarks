# frozen_string_literal: true

# Radix Sort — O(d * (n + b)) where d is number of digits, b is base (10 here).
#
# LSD (least-significant digit) variant: stable counting sort by each digit,
# from least significant to most.
#
# Best when: integer keys with bounded number of digits. Beats comparison
# sorts when d is small relative to log n.
#
# Trade-off: not in-place, requires stable underlying sort per digit.
module RadixSort
  module_function

  # @param arr [Array<Integer>] non-negative integers
  # @return [Array<Integer>] new sorted array (do not mutate input)
  # @raise [ArgumentError] if any element is negative or non-integer
  def sort(arr)
    raise NotImplementedError, "Implement RadixSort.sort"
  end
end

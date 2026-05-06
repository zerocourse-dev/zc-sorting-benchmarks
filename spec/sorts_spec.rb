# frozen_string_literal: true

# Each sort is tested against the same behavioral contract. We DRY this
# with a shared example block. If you implement one sort and it passes,
# implementing the next is a matter of repeating the same algorithmic
# work — the test suite shape doesn't change.

RSpec.shared_examples "a correct sort" do |sort_module|
  describe sort_module.to_s do
    it "sorts an unsorted array" do
      expect(sort_module.sort([ 3, 1, 4, 1, 5, 9, 2, 6 ])).to eq([ 1, 1, 2, 3, 4, 5, 6, 9 ])
    end

    it "returns an empty array unchanged" do
      expect(sort_module.sort([])).to eq([])
    end

    it "returns a single-element array unchanged" do
      expect(sort_module.sort([ 42 ])).to eq([ 42 ])
    end

    it "leaves an already-sorted array sorted" do
      expect(sort_module.sort([ 1, 2, 3, 4, 5 ])).to eq([ 1, 2, 3, 4, 5 ])
    end

    it "sorts reverse-sorted input" do
      expect(sort_module.sort([ 5, 4, 3, 2, 1 ])).to eq([ 1, 2, 3, 4, 5 ])
    end

    it "handles duplicates" do
      expect(sort_module.sort([ 5, 1, 5, 1, 5, 1, 5 ])).to eq([ 1, 1, 1, 5, 5, 5, 5 ])
    end

    it "handles all-identical arrays" do
      expect(sort_module.sort([ 7, 7, 7, 7 ])).to eq([ 7, 7, 7, 7 ])
    end

    it "does not mutate the input array" do
      input = [ 3, 1, 2 ]
      sort_module.sort(input)
      expect(input).to eq([ 3, 1, 2 ])
    end

    it "sorts a 100-element random array correctly" do
      input = Array.new(100) { |i| (i * 37 + 19) % 100 }
      expect(sort_module.sort(input)).to eq(input.sort)
    end
  end
end

# Comparison-based sorts: handle any Comparable, including negatives.
RSpec.shared_examples "a comparison-based sort" do |sort_module|
  describe sort_module.to_s do
    it "handles negative numbers" do
      expect(sort_module.sort([ -3, 5, -1, 0, 4 ])).to eq([ -3, -1, 0, 4, 5 ])
    end

    it "sorts strings lexicographically" do
      expect(sort_module.sort(%w[banana apple cherry])).to eq(%w[apple banana cherry])
    end
  end
end

# Integer-only sorts: counting/radix can't handle negatives.
RSpec.shared_examples "a non-negative integer sort" do |sort_module|
  describe sort_module.to_s do
    it "raises ArgumentError on negative values" do
      expect { sort_module.sort([ 1, -2, 3 ]) }.to raise_error(ArgumentError)
    end

    it "handles zero values" do
      expect(sort_module.sort([ 0, 3, 0, 1, 0 ])).to eq([ 0, 0, 0, 1, 3 ])
    end

    it "handles a wider integer range" do
      input = [ 100, 50, 999, 1, 500, 250 ]
      expect(sort_module.sort(input)).to eq([ 1, 50, 100, 250, 500, 999 ])
    end
  end
end

RSpec.describe "Sort implementations" do
  [ InsertionSort, SelectionSort, BubbleSort, MergeSort, Quicksort, Heapsort ].each do |s|
    it_behaves_like "a correct sort", s
    it_behaves_like "a comparison-based sort", s
  end

  [ CountingSort, RadixSort ].each do |s|
    it_behaves_like "a correct sort", s
    it_behaves_like "a non-negative integer sort", s
  end
end

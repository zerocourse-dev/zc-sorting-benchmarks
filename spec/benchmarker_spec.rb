# frozen_string_literal: true

RSpec.describe Benchmarker do
  describe "SORTS constant" do
    it "lists all 8 expected sorts" do
      expect(described_class::SORTS.keys).to contain_exactly(
        "insertion_sort", "selection_sort", "bubble_sort", "merge_sort",
        "quicksort", "heapsort", "counting_sort", "radix_sort"
      )
    end
  end

  describe "PATTERNS constant" do
    it "includes the four expected patterns" do
      expect(described_class::PATTERNS).to contain_exactly(:random, :sorted, :reverse, :nearly_sorted)
    end
  end

  describe ".input (provided helper)" do
    it "returns an array of the requested size" do
      expect(described_class.input(pattern: :random, size: 50).size).to eq(50)
    end

    it "is deterministic for :random" do
      expect(described_class.input(pattern: :random, size: 20))
        .to eq(described_class.input(pattern: :random, size: 20))
    end

    it "produces a sorted array for :sorted" do
      expect(described_class.input(pattern: :sorted, size: 5)).to eq([ 1, 2, 3, 4, 5 ])
    end

    it "produces a reverse-sorted array for :reverse" do
      expect(described_class.input(pattern: :reverse, size: 5)).to eq([ 5, 4, 3, 2, 1 ])
    end

    it "raises on unknown pattern" do
      expect { described_class.input(pattern: :nope, size: 10) }.to raise_error(ArgumentError)
    end
  end

  describe "#measure!" do
    # Use a small, fast subset to keep the test fast.
    let(:bench) do
      described_class.new(
        sizes: [ 50 ],
        sorts: [ "merge_sort", "quicksort" ],
        patterns: [ :random, :sorted ]
      )
    end

    it "returns self" do
      expect(bench.measure!).to eq(bench)
    end

    it "produces one row per (sort, pattern, size)" do
      bench.measure!
      # 2 sorts × 2 patterns × 1 size = 4 results
      expect(bench.results.size).to eq(4)
    end

    it "covers the cartesian product" do
      bench.measure!
      triples = bench.results.map { |r| [ r[:sort], r[:pattern], r[:size] ] }.sort
      expected = [ "merge_sort", "quicksort" ].product([ :random, :sorted ], [ 50 ]).sort
      expect(triples).to eq(expected)
    end

    it "records non-negative seconds" do
      bench.measure!
      expect(bench.results).to all(include(seconds: a_value >= 0))
    end
  end

  describe "#to_csv" do
    let(:bench) do
      described_class.new(
        sizes: [ 50 ],
        sorts: [ "merge_sort", "quicksort" ],
        patterns: [ :random ]
      ).measure!
    end

    it "starts with the canonical header" do
      expect(bench.to_csv.lines.first.chomp).to eq("sort,pattern,size,seconds")
    end

    it "has exactly (header + N rows)" do
      lines = bench.to_csv.lines
      # 2 sorts × 1 pattern × 1 size = 2 data rows + 1 header
      expect(lines.size).to eq(3)
    end

    it "lists rows sorted by sort, then pattern, then size" do
      bench_2 = described_class.new(
        sizes: [ 100, 50 ],
        sorts: [ "quicksort", "merge_sort" ],
        patterns: [ :sorted, :random ]
      ).measure!

      data = bench_2.to_csv.lines.drop(1).map(&:chomp)
      sort_names = data.map { |line| line.split(",").first }
      expect(sort_names).to eq(sort_names.sort)
    end

    it "has four comma-separated columns per row" do
      data = bench.to_csv.lines.drop(1).map(&:chomp)
      expect(data).to all(satisfy { |l| l.split(",").size == 4 })
    end
  end
end

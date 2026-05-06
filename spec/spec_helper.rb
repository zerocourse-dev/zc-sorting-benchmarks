# frozen_string_literal: true

require_relative "../lib/sorts/insertion_sort"
require_relative "../lib/sorts/selection_sort"
require_relative "../lib/sorts/bubble_sort"
require_relative "../lib/sorts/merge_sort"
require_relative "../lib/sorts/quicksort"
require_relative "../lib/sorts/heapsort"
require_relative "../lib/sorts/counting_sort"
require_relative "../lib/sorts/radix_sort"
require_relative "../lib/benchmarker"

RSpec.configure do |config|
  config.formatter = :documentation
end

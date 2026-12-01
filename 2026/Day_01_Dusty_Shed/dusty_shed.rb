# frozen_string_literal: true

require_relative 'lib/inventory'

sample_data = "#{File.dirname(__FILE__)}/sample_input.txt"
puzzle_data = "#{File.dirname(__FILE__)}/input.txt"

n = 3
inventory = Inventory.new
inventory.import(sample_data)

puts "### Calculating sample data ###"
puts "Most common container ids: #{inventory.most_common(n)}\n\n"
puts "Product: #{inventory.product_of_most_common(n)}\n\n"

inventory = Inventory.new
inventory.import(puzzle_data)

puts "### Calculating puzzle data ###"
puts "Most common container ids: #{inventory.most_common(n)}\n\n"
puts "Product: #{inventory.product_of_most_common(n)}\n\n"

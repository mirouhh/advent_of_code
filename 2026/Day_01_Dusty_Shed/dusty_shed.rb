# frozen_string_literal: true

require_relative 'lib/inventory'

SAMPLE_DATA = "#{File.dirname(__FILE__)}/sample_input.txt"
PUZZLE_DATA = "#{File.dirname(__FILE__)}/input.txt"
N = 3

def inventory_from(file)
  inventory = Inventory.new
  inventory.import(file)
  inventory
end

def part_one(file, context)
  inventory = inventory_from(file)
  puts "### Calculating #{context} data ###"
  puts "Most common container ids: #{inventory.most_common(N)}\n\n"
  puts "Product: #{inventory.product_of_most_common(N)}\n\n"
end

def part_two(file, context)
  inventory = inventory_from(file)
  puts "### Calculating #{context} data ###"
  puts "Least common container ids: #{inventory.least_common(N)}\n\n"
  puts "Product: #{inventory.product_of_least_common(N)}\n\n"
end

puts "####### Puzzle Part One #######"
part_one(SAMPLE_DATA, 'sample')
part_one(PUZZLE_DATA, 'puzzle')

puts "\n"

puts "####### Puzzle Part Two #######"
part_two(SAMPLE_DATA, 'sample')
part_two(PUZZLE_DATA, 'puzzle')

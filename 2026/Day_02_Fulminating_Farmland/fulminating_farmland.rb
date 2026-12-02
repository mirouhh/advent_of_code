# frozen_string_literal: true

require_relative 'lib/robot'

SAMPLE_DATA = "#{File.dirname(__FILE__)}/sample_input.txt"
PUZZLE_DATA = "#{File.dirname(__FILE__)}/input.txt"

def robot_from(file)
  robot = Robot.new
  robot.import(file)
  robot
end

def part_one(file, context)
  robot = robot_from(file)
  puts "### Calculating #{context} data ###"
  puts "Distance traveled: #{robot.distance}\n\n"
end

puts "####### Puzzle Part One #######"
part_one(SAMPLE_DATA, 'sample')
part_one(PUZZLE_DATA, 'puzzle')

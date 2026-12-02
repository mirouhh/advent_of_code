# frozen_string_literal: true

class Robot

  WAYPOINTS = 'roygbv'

  attr_reader :distance

  def initialize
    @distance = 0
    @current_position = 0
  end

  def go(waypoint)
    target_position = WAYPOINTS.index(waypoint)
    @distance += distance_to(target_position)
    @current_position = target_position
  end

  def follow(program)
    program.each_char do |waypoint|
      go(waypoint)
    end
  end

  def import(file)
    follow(File.read(file).chomp)
  end

  private

  def distance_to(target_position)
    (target_position - @current_position - 1) % WAYPOINTS.length + 1
  end

end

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
    @distance += (target_position - @current_position - 1) % WAYPOINTS.length + 1
    @current_position = target_position
  end

end

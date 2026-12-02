# frozen_string_literal: true

class Robot

  attr_reader :distance

  WAYPOINTS = 'roygbv'

  def initialize
    @distance = 0
  end

  def go(waypoint)
    @distance = (WAYPOINTS.index(waypoint) - 1) % WAYPOINTS.length + 1
  end

end

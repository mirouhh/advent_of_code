# frozen_string_literal: true

class Robot

  WAYPOINTS = 'roygbv'

  attr_reader :distance

  def initialize
    @distance = 0
  end

  def go(waypoint)
    @distance = (WAYPOINTS.index(waypoint) - 1) % WAYPOINTS.length + 1
  end

end

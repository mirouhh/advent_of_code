# frozen_string_literal: true

class Robot

  attr_reader :distance

  def initialize
    @distance = 0
  end

  def go(waypoint)
    @distance = 'roygbv'.index(waypoint)
  end

end

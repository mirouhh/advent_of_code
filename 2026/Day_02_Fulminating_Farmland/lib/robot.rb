# frozen_string_literal: true

class Robot

  def initialize
    @distance = 0
  end

  def distance
    @distance
  end

  def go(_target)
    @distance = 1
  end
end

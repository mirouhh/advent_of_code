# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/robot'

class RobotTest < Minitest::Test

  def test_new_robot_has_not_traveled_yet
    robot = Robot.new
    assert_equal 0, robot.distance
  end

end

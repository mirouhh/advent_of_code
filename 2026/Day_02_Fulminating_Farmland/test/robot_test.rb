# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/robot'

class RobotTest < Minitest::Test

  def test_new_robot_has_not_traveled_yet
    robot = Robot.new
    assert_equal 0, robot.distance
  end

  def test_travels_to_the_next_waypoint_of_the_given_color
    robot = Robot.new
    robot.go('o')
    assert_equal 1, robot.distance
  end

end

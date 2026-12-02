# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/robot'

class RobotTest < Minitest::Test

  def setup
    @robot = Robot.new
  end

  def test_new_robot_has_not_traveled_yet
    assert_equal 0, @robot.distance
  end

  def test_travels_to_the_next_waypoint_of_the_given_color
    @robot.go('o')
    assert_equal 1, @robot.distance
  end

  def test_distance_depends_on_the_color_of_the_next_waypoint
    @robot.go('b')
    assert_equal 4, @robot.distance
  end

  def test_passes_all_other_colors_to_reach_the_next_waypoint_of_its_own_color
    @robot.go('r')
    assert_equal 6, @robot.distance
  end

  def test_continues_from_the_waypoint_it_has_reached
    @robot.go('b')
    @robot.go('o')
    assert_equal 7, @robot.distance
  end

  def test_follows_a_program_of_several_instructions
    @robot.follow('obbvb')
    assert_equal 16, @robot.distance
  end

  def test_can_import_a_program_from_file
    @robot.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    assert_equal 53, @robot.distance
  end

end

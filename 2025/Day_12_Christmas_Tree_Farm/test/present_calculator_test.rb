# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/present_calculator'
require_relative '../lib/present'

class PresentCalculatorTest < Minitest::Test

  def test_new_calculator_is_empty
    present_calculator = PresentCalculator.new
    assert present_calculator.empty?
  end

  def test_can_add_presents
    present_calculator = PresentCalculator.new
    assert present_calculator.empty?
    present_calculator.add_present(Present.new('.#.'))
    present_calculator.add_present(Present.new('#.#'))
    refute present_calculator.empty?
  end

  def test_can_import_data_from_file
    present_calculator = PresentCalculator.new
    assert present_calculator.empty?
    present_calculator.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    refute present_calculator.empty?
  end

  def test_import_adds_all_presents_and_regions
    present_calculator = PresentCalculator.new
    present_calculator.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    assert_equal 6, present_calculator.presents.size
    assert_equal 3, present_calculator.regions.size
  end

end

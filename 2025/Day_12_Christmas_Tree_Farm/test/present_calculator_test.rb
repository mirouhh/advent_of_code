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
    present_calculator.add_present(Present.new(0, '.#.'))
    present_calculator.add_present(Present.new(1, '#.#'))
    refute present_calculator.empty?
  end

  def test_can_import_data_from_file
    present_calculator = PresentCalculator.new
    assert present_calculator.empty?
    present_calculator.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    refute present_calculator.empty?
  end

  def test_import_adds_all_presents_and_regions
    present_calculator = sample_calculator
    assert_equal 6, present_calculator.presents.size
    assert_equal 3, present_calculator.regions.size
  end

  def test_import_creates_presents_with_index_and_shape
    present = sample_calculator.presents.first
    assert_equal 0, present.index
    assert_equal "###\n##.\n##.", present.shape
  end

  def test_import_creates_regions_with_size_and_quantities
    region = sample_calculator.regions[1]
    assert_equal 12, region.width
    assert_equal 5, region.length
    assert_equal [1, 0, 1, 0, 2, 2], region.quantities
  end

  private

  def sample_calculator
    present_calculator = PresentCalculator.new
    present_calculator.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    present_calculator
  end

end

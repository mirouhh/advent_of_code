# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/inventory'

class InventoryTest < Minitest::Test

  def setup
    @inventory = Inventory.new
  end

  def test_new_inventory_is_empty
    assert @inventory.empty?
  end

  def test_can_add_container_id
    @inventory.add(57)
    refute @inventory.empty?
  end

  def test_knows_how_often_a_container_id_occurs
    3.times { @inventory.add(57) }
    assert_equal 3, @inventory.count(57)
  end

  def test_counts_each_container_id_separately
    2.times { @inventory.add(43) }
    @inventory.add(57)
    assert_equal 2, @inventory.count(43)
  end

  def test_knows_its_most_common_container_id
    2.times { @inventory.add(43) }
    @inventory.add(57)
    assert_equal [43], @inventory.most_common(1)
  end

  def test_knows_its_three_most_common_container_ids
    [57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76].each do |container_id|
      @inventory.add(container_id)
    end
    assert_equal [57, 43, 76], @inventory.most_common(3)
  end

  def test_can_import_container_ids_from_file
    @inventory.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    assert_equal 6, @inventory.count(57)
  end

  def test_knows_the_product_of_its_three_most_common_container_ids
    @inventory.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    assert_equal 186276, @inventory.product_of_most_common(3)
  end

  def test_knows_its_three_least_common_container_ids
    @inventory.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    assert_equal [55, 45, 78], @inventory.least_common(3)
  end

  def test_knows_the_product_of_its_three_least_common_container_ids
    @inventory.import("#{File.dirname(__FILE__)}/../sample_input.txt")
    assert_equal 193050, @inventory.product_of_least_common(3)
  end

end

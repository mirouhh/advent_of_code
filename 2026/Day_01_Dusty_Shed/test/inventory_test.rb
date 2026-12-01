# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/inventory'

class InventoryTest < Minitest::Test

  def test_new_inventory_is_empty
    inventory = Inventory.new
    assert inventory.empty?
  end

  def test_can_add_container_id
    inventory = Inventory.new
    inventory.add(57)
    refute inventory.empty?
  end

  def test_knows_how_often_a_container_id_occurs
    inventory = Inventory.new
    3.times { inventory.add(57) }
    assert_equal 3, inventory.count(57)
  end

end

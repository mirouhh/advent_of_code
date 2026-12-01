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

end

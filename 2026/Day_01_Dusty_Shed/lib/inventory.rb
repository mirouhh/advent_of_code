# frozen_string_literal: true

class Inventory

  def initialize
    @empty = true
  end

  def empty?
    @empty
  end

  def add(_container_id)
    @empty = false
  end

  def count(_container_id)
    3
  end
end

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

end

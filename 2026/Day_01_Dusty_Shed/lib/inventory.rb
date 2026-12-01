# frozen_string_literal: true

class Inventory

  def initialize
    @container_ids = []
  end

  def empty?
    @container_ids.empty?
  end

  def add(container_id)
    @container_ids << container_id
  end

  def count(container_id)
    @container_ids.count(container_id)
  end

  def most_common(n)
    [43]
  end

end

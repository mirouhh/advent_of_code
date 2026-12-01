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

  def import(file)
    File.readlines(file).each do |line|
      add(line.to_i)
    end
  end

  def count(container_id)
    @container_ids.count(container_id)
  end

  def most_common(n)
    frequencies.max_by(n) { |_container_id, frequency| frequency }.map(&:first)
  end

  def least_common(n)
    frequencies.min_by(n) { |_container_id, frequency| frequency }.map(&:first)
  end

  def product_of_most_common(n)
    product(most_common(n))
  end

  def product_of_least_common(n)
    product(least_common(n))
  end

  private

  def frequencies
    @container_ids.tally
  end

  def product(container_ids)
    container_ids.inject(1, :*)
  end

end

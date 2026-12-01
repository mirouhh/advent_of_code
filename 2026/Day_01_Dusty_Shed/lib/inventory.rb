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
    @container_ids.tally.max_by(n) { |container_id, frequency| frequency }.map(&:first)
  end

  def import(file)
    File.readlines(file).each do |line|
      add(line.to_i)
    end
  end

  def product_of_most_common(n)
    most_common(n).inject(1, :*)
  end

  def least_common(n)
    @container_ids.tally.min_by(n) { |container_id, frequency| frequency }.map(&:first)
  end

  def product_of_least_common(n)
    least_common(n).inject(1, :*)
  end

end

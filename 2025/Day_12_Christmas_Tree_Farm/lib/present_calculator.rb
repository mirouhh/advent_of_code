# frozen_string_literal: true

require_relative 'present'
require_relative 'region'

class PresentCalculator

  attr_reader :presents, :regions

  def initialize()
    @presents = []
    @regions = []
  end

  def empty?
    @presents.empty? && @regions.empty?
  end

  def add_present(present)
    @presents << present
  end

  def add_region(region)
    @regions << region
  end

  def import(file)
    data = []
    File.readlines("#{file}", chomp: true).each do |line |
      if line.empty?
        process(data)
        data.clear
      else
        data << line
      end
    end
    process(data) unless data.empty?
  end

  private

  def process(data)
    data[0].include?("x") ? process_region(data) : process_present(data)
  end

  def process_region(region_data)
    region_data.each do |line|
      size, quantities = line.split(': ')
      width, length = size.split('x').map(&:to_i)
      @regions << Region.new(width, length, quantities.split.map(&:to_i))
    end
  end

  def process_present(present_data)
    index = present_data.first.delete_suffix(':').to_i
    shape = present_data.drop(1).join("\n")
    @presents << Present.new(index, shape)
  end

end

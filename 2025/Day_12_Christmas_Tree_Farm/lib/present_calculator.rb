# frozen_string_literal: true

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
    @regions.concat(region_data)
  end

  def process_present(present_data)
    @presents << present_data
  end

end

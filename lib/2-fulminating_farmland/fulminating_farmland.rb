# https://adventofcode.com/2026/day/2

module Adventer
  def self.garden_distance(position, program)
    distance = 0
    program.strip.chars.each do |step|
      distance += upcoming_steps(position).index(step) + 1
      position = step
    end
    distance
  end

  def self.upcoming_steps(position)
    order = %w[r o y g b v]
    order.drop_while { |pos| pos != position }.drop(1) + (order)
  end

  private_class_method :upcoming_steps
end

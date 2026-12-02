# https://adventofcode.com/2026/day/1

module Adventer
  def self.analyze_shed(ids)
    grouped = ids.group_by { |id| id }
    grouped.sort_by { |_, value| value.length }[-3..-1].to_h
  end

  def self.calculate_shed(ids)
    ids.reduce(:*)
  end
end

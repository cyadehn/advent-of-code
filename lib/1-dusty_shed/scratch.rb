require_relative 'dusty_shed'

ids = ENV['ADVENT_IDS'].split
top_3 = Adventer.analyze_shed(ids)
pp Adventer.calculate_shed(top_3.keys.map(&:to_i))

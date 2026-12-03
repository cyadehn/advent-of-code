# https://adventofcode.com/2026/day/2


module Adventer
  class StatusBar
    def initialize(total, width)
      @total = total
      @width = width
      @position = 1
    end

    def tick
      percent = (@position.to_f / @total * 100).round
      filled = (@position.to_f / @total * @width).round
      bar = ("=" * filled) + (" " * (@width - filled))

      printf("\rStatus: [%s] %d%% (%d/%d)", bar, percent, @position, @total)
      $stdout.flush
      @position += 1
    end
  end

  def self.count_squares(map)
    candidates = map_squares(map)
    squares = candidates.filter_map { |c| c if c.fetch(:chars) == "####" }
    squares.length
  end

  def self.map_squares(map)
    height = map.split.length
    width = map.split.first.length # assumes the width is equal for all rows
    
    # initialize square array
    squares = []
    max_side = [height, width].max
    pp max_side

    # loop through all possible side lengths
    status = StatusBar.new(max_side - 1,30)
    lines = map.split
    max_side.downto(1) do |side_len|
      status.tick
      # loop through all possible side lengths for width
      for x in 0..(width - (side_len)) do
        for y in 0..(height - (side_len)) do
          next unless lines[x][y] == '#'

          # build 4-char string of square sides from starting point and length
          offset = side_len - 1
          coords = [ [x,y], [x + offset,y], [x,y+offset], [x+offset,y+offset] ]
          chars = coords.map { |xpos,ypos| lines[xpos].chars[ypos] }.join

          squares << {
            start: [x,y],
            side_length: side_len,
            chars: chars
          }
        end
      end
    end

    pp squares
    squares
  end
end

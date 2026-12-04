# https://adventofcode.com/2026/day/2


module Adventer
  class StatusBar
    def initialize(total, width)
      printf("\n")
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
    candidates = tree_squares(map)
    candidates.count { |sq| sq[:chars] == '####' }
  end

  def self.count_squares2(map)
    trees = tree_coords(map)
    trees.each_with_index do |tree, i|
      # slice trees from i + 1
      # ignore if x is to the left or y is to the right
      # find operations between tree and tree 2's coordinates
      # calculate third tree: ignore if not tree
      # calculate fourth tree: ignore if not tree
      # increment count
    end
  end

  def self.tree_coords(map)
    trees = []
    0.upto(map.split.length - 1) do |y|
      0.upto(map.split.first.length - 1) do |x|
        trees << [x, y] if map.split[y].chars[x] == "#"
      end
    end
    trees
  end

  def self.tree_squares(map)
    lines = map.split
    tree_squares = []
    candidates = all_squares(map)
    status = StatusBar.new(candidates.length,50)

    all_squares(map).map do |sq|
      status.tick unless defined?(Cucumber)

      next unless lines[sq.first[0]].chars[sq.first[1]] == '#'
      chars = sq.map { |xpos,ypos| lines[xpos].chars[ypos] }.join

      {
        coords: sq,
        chars: chars
      }
    end.compact
  end

  def self.all_squares(map)
    y_max = map.split.length - 1
    x_max = map.split.first.length - 1

    max_offset = [y_max, x_max].max
    status = StatusBar.new(max_offset,50)

    lines = map.split
    squares = []

    max_offset.downto(1) do |offset| # loop through all possible side lengths
      status.tick unless defined?(Cucumber)
      y_stop = y_max - offset
      x_stop = x_max - offset

      (0..y_stop).each do |y|
        (0..x_stop).each do |x|
          # build 4-char string of square sides from starting point and length
          squares << [ [x,y], [x + offset,y], [x,y+offset], [x+offset,y+offset] ]
        end
      end
    end

    squares
  end
end

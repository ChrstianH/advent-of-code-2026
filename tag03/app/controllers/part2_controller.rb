class Part2Controller < ApplicationController

  def index
    @count = find_squares(Rails.root.join('app/assets/puzzledata.txt').read)
  end

  def find_squares(input)
    points = []
    lines = input.split("\n")
    squares = Set.new

    lines.each_with_index do |line, y|
      line.chars.each_with_index do |char, x|
        points << {x: x, y: y} if char == "#"
      end
    end

    points.combination(2).each do |point1, point2|
      dx = point2[:x] - point1[:x]
      dy = point2[:y] - point1[:y]

      vx = -dy
      vy = dx

      point3 = {x: point1[:x] + vx, y: point1[:y] + vy}
      point4 = {x: point2[:x] + vx, y: point2[:y] + vy}
      if points.include?(point3) && points.include?(point4)
        squares.add([point1, point2, point3, point4].sort_by { |p| [p[:x], p[:y]] })
      end
    end
    squares.length
  end
end

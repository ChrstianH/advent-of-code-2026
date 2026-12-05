class Part1Controller < ApplicationController

  def index
    @count = find_squares(Rails.root.join('app/assets/puzzledata.txt').read)
  end

  def find_squares(input)
    lines = input.split("\n")
    count = 0
    line = 0
    upper_left = -1

    while line < lines.length - 1
      # find upper left corner and upper right corner
      upper_left = lines[line].index("#", upper_left + 1)
      if !upper_left.nil?
        upper_right = lines[line].index("#", upper_left + 1)
        while !upper_right.nil?
          # get distance
          distance = upper_right - upper_left
          # check lower left and lower right corners
          if line + distance < lines.length
            if lines[line + distance][upper_left] == "#" && lines[line + distance][upper_right] == "#"
              count += 1
            end
          end
          upper_right = lines[line].index("#", upper_right + 1)
        end
      else
        line += 1
        upper_left = -1
      end
    end
  
    count
  end
end

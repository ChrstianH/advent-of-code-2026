class Part2Controller < ApplicationController

 def index
 
    distance_hsh = { "ro" => 1, "ry" => 2, "rg" => 3, "rb" => 4, "rv" => 5, "rr" => 6,
                     "oy" => 1, "og" => 2, "ob" => 3, "ov" => 4, "or" => 5, "oo" => 6,
                     "yg" => 1, "yb" => 2, "yv" => 3, "yr" => 4, "yo" => 5, "yy" => 6,
                     "gb" => 1, "gv" => 2, "gr" => 3, "go" => 4, "gy" => 5, "gg" => 6,
                     "bv" => 1, "br" => 2, "bo" => 3, "by" => 4, "bg" => 5, "bb" => 6,
                     "vr" => 1, "vo" => 2, "vy" => 3, "vg" => 4, "vb" => 5, "vv" => 6 }
    
    colors = %w[v b g y o]

    previous_color = "r"
    File.open(Rails.root.join("app","assets", "puzzledata.txt")).each do |line|
      wp_count = line.chomp.split("").tally
      
      @total_distance = distance_hsh["rr"]*wp_count.fetch("r", 0)

      colors.each do |color|
        count = wp_count.fetch(color, 0)
        next if count.zero?

        @total_distance += distance_hsh["#{previous_color}#{color}"]
        @total_distance += distance_hsh["#{color}#{color}"]*(count-1)

        previous_color = color
      end

    end
    @total_distance
  end

end

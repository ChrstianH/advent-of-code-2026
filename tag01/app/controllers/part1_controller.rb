class Part1Controller < ApplicationController
  include Tag1
  
  def index
    @counts = count_items
    
    @counts = @counts.sort {|a, b| b[1] <=> a[1] }.first(3)
    @result = @counts.reduce(1) { |product, item| product * item[0] }
  end

 
end

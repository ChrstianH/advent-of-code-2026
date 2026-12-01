module Tag1

  def count_items
    counts = []
    file = File.read(Rails.root.join('app', 'assets', 'puzzledata.txt'))
    counts = file.split("\n").map(&:to_i).tally
    counts
  end
end
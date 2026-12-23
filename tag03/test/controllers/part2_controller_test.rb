require "test_helper"

class Part2ControllerTest < ActionDispatch::IntegrationTest
  # require "test_helper"

  test "finds one square" do
    input = Rails.root.join('test/fixtures/files/testcase01.txt').read
      assert_equal 1, Part2Controller.new.find_squares(input)

    input = Rails.root.join('test/fixtures/files/testcase11.txt').read
      assert_equal 1, Part2Controller.new.find_squares(input)

    input = Rails.root.join('test/fixtures/files/testcase12.txt').read
      assert_equal 1, Part2Controller.new.find_squares(input)
      
    input = Rails.root.join('test/fixtures/files/testcase13.txt').read
      assert_equal 1, Part2Controller.new.find_squares(input)
  end

  test "finds six square" do
    input = Rails.root.join('test/fixtures/files/testcase14.txt').read
      assert_equal 6, Part2Controller.new.find_squares(input)
      
    input = Rails.root.join('test/fixtures/files/testcase15.txt').read
      assert_equal 6, Part2Controller.new.find_squares(input)
  end

  test "finds five squares" do
    input = Rails.root.join('test/fixtures/files/testcase04.txt').read
      assert_equal 5, Part2Controller.new.find_squares(input)
  end

  test "finds 196 squares" do
    input = Rails.root.join('test/fixtures/files/testcase16.txt').read
      assert_equal 196, Part2Controller.new.find_squares(input)
  end
end

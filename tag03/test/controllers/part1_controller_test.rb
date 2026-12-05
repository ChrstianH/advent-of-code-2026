require "test_helper"

class Part1ControllerTest < ActionDispatch::IntegrationTest
  test "finds one square" do
    input = Rails.root.join('test/fixtures/files/testcase01.txt').read
      assert_equal 1, Part1Controller.new.find_squares(input)

    input = Rails.root.join('test/fixtures/files/testcase02.txt').read
      assert_equal 1, Part1Controller.new.find_squares(input)

    input = Rails.root.join('test/fixtures/files/testcase03.txt').read
      assert_equal 1, Part1Controller.new.find_squares(input)
      
    input = Rails.root.join('test/fixtures/files/testcase04.txt').read
      assert_equal 1, Part1Controller.new.find_squares(input)
  end

  test "finds two squares" do
    input = Rails.root.join('test/fixtures/files/testcase05.txt').read
      assert_equal 2, Part1Controller.new.find_squares(input)

    input = Rails.root.join('test/fixtures/files/testcase06.txt').read
      assert_equal 2, Part1Controller.new.find_squares(input)

    input = Rails.root.join('test/fixtures/files/testcase07.txt').read
      assert_equal 2, Part1Controller.new.find_squares(input)
      
    input = Rails.root.join('test/fixtures/files/testcase08.txt').read
      assert_equal 2, Part1Controller.new.find_squares(input)
  end

  test "finds five squares" do
    input = Rails.root.join('test/fixtures/files/testcase09.txt').read
      assert_equal 5, Part1Controller.new.find_squares(input)
  end

  test "finds thirty squares" do
    input = Rails.root.join('test/fixtures/files/testcase10.txt').read
      assert_equal 30, Part1Controller.new.find_squares(input)
  end
end

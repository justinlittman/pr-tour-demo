require "test_helper"

class HoldTest < ActiveSupport::TestCase
  test "a new hold joins the end of the queue" do
    hold = books(:kindred).holds.create!(member: members(:ben))
    assert_equal 3, hold.position
  end

  test "a member can't reserve the same book twice" do
    duplicate = books(:kindred).holds.build(member: members(:cleo))
    assert_not duplicate.valid?
  end

  test "a fulfilled hold leaves the queue" do
    holds(:kindred_for_cleo).fulfill!
    assert_equal holds(:kindred_for_ada), books(:kindred).next_hold
  end
end

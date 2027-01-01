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

  test "an uncollected hold lapses once its pickup window closes" do
    hold = holds(:kindred_for_cleo)
    hold.update!(notified_at: 4.days.ago, expires_at: 1.day.ago)
    assert_includes Hold.lapsed, hold
    assert_not_includes Hold.lapsed, holds(:kindred_for_ada)
  end

  test "expiring a hold offers the book to the next member" do
    hold = holds(:kindred_for_cleo)
    hold.update!(notified_at: 4.days.ago, expires_at: 1.day.ago)
    hold.expire!
    assert_not hold.reload.ready?
    assert holds(:kindred_for_ada).reload.ready?
    assert_equal holds(:kindred_for_ada), books(:kindred).next_hold
  end
end

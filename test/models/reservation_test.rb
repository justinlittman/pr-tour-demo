require "test_helper"

class ReservationTest < ActiveSupport::TestCase
  test "a new reservation joins the end of the queue" do
    reservation = books(:kindred).reservations.create!(member: members(:ben))
    assert_equal 3, reservation.position
  end

  test "a member can't reserve the same book twice" do
    duplicate = books(:kindred).reservations.build(member: members(:cleo))
    assert_not duplicate.valid?
  end

  test "a fulfilled reservation leaves the queue" do
    reservations(:kindred_for_cleo).fulfill!
    assert_equal reservations(:kindred_for_ada), books(:kindred).next_reservation
  end
end

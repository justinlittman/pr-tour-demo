require "test_helper"

class ReservationReadyJobTest < ActiveJob::TestCase
  include ActionMailer::TestHelper

  test "emails the member when their reservation is ready" do
    reservation = reservations(:kindred_for_cleo)
    reservation.update!(notified_at: Time.current)
    assert_emails(1) { ReservationReadyJob.perform_now(reservation.id) }
  end

  test "does nothing once the reservation is fulfilled" do
    reservation = reservations(:kindred_for_cleo)
    reservation.update!(notified_at: 1.hour.ago, fulfilled_at: Time.current)
    assert_no_emails { ReservationReadyJob.perform_now(reservation.id) }
  end
end

require "test_helper"

class HoldReadyJobTest < ActiveJob::TestCase
  include ActionMailer::TestHelper

  test "emails the member when their hold is ready" do
    hold = holds(:kindred_for_cleo)
    hold.update!(notified_at: Time.current)
    assert_emails(1) { HoldReadyJob.perform_now(hold.id, 3.days.from_now) }
  end

  test "does nothing once the hold is fulfilled" do
    hold = holds(:kindred_for_cleo)
    hold.update!(notified_at: 1.hour.ago, fulfilled_at: Time.current)
    assert_no_emails { HoldReadyJob.perform_now(hold.id, 3.days.from_now) }
  end
end

require "test_helper"

class ExpireHoldsJobTest < ActiveJob::TestCase
  test "expires only the holds past their pickup window" do
    lapsed = holds(:kindred_for_cleo)
    lapsed.update!(notified_at: 4.days.ago, expires_at: 1.hour.ago)

    ExpireHoldsJob.perform_now

    assert lapsed.reload.expired_at.present?
    assert holds(:kindred_for_ada).reload.ready?
  end
end

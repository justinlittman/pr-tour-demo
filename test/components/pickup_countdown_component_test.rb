require "test_helper"

class PickupCountdownComponentTest < ViewComponent::TestCase
  test "shows the pickup deadline for a ready hold" do
    hold = holds(:kindred_for_cleo)
    hold.update!(notified_at: Time.current, expires_at: 3.days.from_now)
    render_inline PickupCountdownComponent.new(hold: hold)
    assert_selector "[data-controller=pickup-countdown]", text: "Pick up by"
  end

  test "warns on the last day" do
    hold = holds(:kindred_for_cleo)
    hold.update!(notified_at: 3.days.ago, expires_at: 2.hours.from_now)
    render_inline PickupCountdownComponent.new(hold: hold)
    assert_selector ".pickup-countdown-urgent", text: "Last day to pick up"
  end

  test "renders nothing for a hold still in the queue" do
    render_inline PickupCountdownComponent.new(hold: holds(:kindred_for_ada))
    assert_no_selector ".pickup-countdown"
  end
end

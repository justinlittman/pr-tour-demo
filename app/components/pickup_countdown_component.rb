# How long a member has left to collect a book set aside for them.
class PickupCountdownComponent < ViewComponent::Base
  def initialize(hold:)
    @hold = hold
  end

  def render?
    @hold.ready? && @hold.expires_at.present?
  end

  def last_day?
    @hold.expires_at < 1.day.from_now
  end

  def message
    t(last_day? ? ".last_day" : ".pick_up_by", time: l(@hold.expires_at, format: :short))
  end
end

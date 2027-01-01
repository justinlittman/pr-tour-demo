class HoldReadyJob < ApplicationJob
  queue_as :default

  def perform(hold_id, expires_at)
    hold = Hold.find_by(id: hold_id)
    return unless hold&.ready?

    HoldMailer.ready(hold, expires_at).deliver_now
  end
end

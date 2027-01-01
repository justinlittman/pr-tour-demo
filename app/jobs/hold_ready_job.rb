class HoldReadyJob < ApplicationJob
  queue_as :default

  def perform(hold_id)
    hold = Hold.find_by(id: hold_id)
    return unless hold&.ready?

    HoldMailer.ready(hold).deliver_now
  end
end

class ReservationReadyJob < ApplicationJob
  queue_as :default

  def perform(reservation_id)
    reservation = Reservation.find_by(id: reservation_id)
    return unless reservation&.ready?

    ReservationMailer.ready(reservation).deliver_now
  end
end

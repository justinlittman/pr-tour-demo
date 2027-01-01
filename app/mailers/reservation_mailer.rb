class ReservationMailer < ApplicationMailer
  def ready(reservation)
    @reservation = reservation
    @member = reservation.member
    mail to: @member.email, subject: t(".subject", title: reservation.book.title)
  end
end

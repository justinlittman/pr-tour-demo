class HoldMailer < ApplicationMailer
  def ready(hold)
    @hold = hold
    @member = hold.member
    mail to: @member.email, subject: t(".subject", title: hold.book.title)
  end
end

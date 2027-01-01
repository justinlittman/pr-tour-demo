class HoldMailer < ApplicationMailer
  def ready(hold, expires_at)
    @hold = hold
    @member = hold.member
    @expires_at = expires_at
    mail to: @member.email, subject: t(".subject", title: hold.book.title)
  end

  def expired(hold)
    @hold = hold
    @member = hold.member
    mail to: @member.email, subject: t(".subject", title: hold.book.title)
  end
end

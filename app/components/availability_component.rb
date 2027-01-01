# The badge beside a book: whether the member can borrow it now, and if not, why.
class AvailabilityComponent < ViewComponent::Base
  def initialize(book:, member:)
    @book = book
    @member = member
  end

  def status
    reservation = @book.next_reservation
    if reservation&.ready? && reservation.member == @member then :ready_for_you
    elsif @book.on_loan? then :on_loan
    elsif reservation then :reserved
    else :available
    end
  end

  def label
    t(".#{status}", due_on: @book.current_loan&.due_on&.to_fs(:long))
  end
end

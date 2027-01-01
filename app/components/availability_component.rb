# The badge beside a book: whether the member can borrow it now, and if not, why.
class AvailabilityComponent < ViewComponent::Base
  def initialize(book:, member:)
    @book = book
    @member = member
  end

  def status
    hold = @book.next_hold
    if hold&.ready? && hold.member == @member then :ready_for_you
    elsif @book.on_loan? then :on_loan
    elsif hold then :on_hold
    else :available
    end
  end

  def label
    t(".#{status}", due_on: @book.current_loan&.due_on&.to_fs(:long))
  end
end

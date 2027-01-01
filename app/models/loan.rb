class Loan < ApplicationRecord
  LOAN_PERIOD = 21.days

  belongs_to :book
  belongs_to :member

  scope :outstanding, -> { where(returned_at: nil) }
  scope :overdue, -> { outstanding.where(due_on: ...Date.current) }

  before_validation :set_due_on, on: :create
  after_update_commit :offer_book_to_next_in_line, if: :just_returned?

  def return!
    update!(returned_at: Time.current)
  end

  def overdue?
    returned_at.nil? && due_on < Date.current
  end

  private

  def set_due_on
    self.due_on ||= LOAN_PERIOD.from_now.to_date
  end

  def just_returned?
    saved_change_to_returned_at? && returned_at.present?
  end

  def offer_book_to_next_in_line
    book.offer_to_next_in_line
  end
end

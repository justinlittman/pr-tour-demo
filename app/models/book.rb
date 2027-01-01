class Book < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :reservations, -> { order(:position) }, dependent: :destroy

  validates :title, :author, presence: true
  validates :isbn, presence: true, uniqueness: true

  def current_loan
    loans.outstanding.first
  end

  def on_loan?
    current_loan.present?
  end

  def next_reservation
    reservations.pending.first
  end

  # A returned copy goes to the first member in the queue, if any.
  def offer_to_next_in_line
    next_reservation&.notify!
  end
end

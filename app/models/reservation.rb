class Reservation < ApplicationRecord
  belongs_to :book
  belongs_to :member

  scope :pending, -> { where(fulfilled_at: nil) }

  validates :member_id, uniqueness: { scope: :book_id, conditions: -> { pending } }

  before_create :set_position

  # The book is waiting for this member; tell them.
  def notify!
    update!(notified_at: Time.current)
    ReservationReadyJob.perform_later(id)
  end

  def ready?
    notified_at.present? && fulfilled_at.nil?
  end

  def fulfill!
    update!(fulfilled_at: Time.current)
  end

  private

  def set_position
    self.position = (book.reservations.maximum(:position) || 0) + 1
  end
end

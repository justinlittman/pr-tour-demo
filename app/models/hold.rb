class Hold < ApplicationRecord
  PICKUP_WINDOW = 3.days

  belongs_to :book
  belongs_to :member

  scope :pending, -> { where(fulfilled_at: nil, expired_at: nil) }
  scope :lapsed, -> { pending.where(expires_at: ...Time.current) }

  validates :member_id, uniqueness: { scope: :book_id, conditions: -> { pending } }

  before_create :set_position

  # The book is waiting for this member; tell them, and how long they have to collect it.
  def notify!
    update!(notified_at: Time.current, expires_at: PICKUP_WINDOW.from_now)
    HoldReadyJob.perform_later(id, expires_at)
  end

  def ready?
    notified_at.present? && fulfilled_at.nil? && expired_at.nil?
  end

  def fulfill!
    update!(fulfilled_at: Time.current)
  end

  # The member didn't collect the book in time, so it goes to the next in line.
  def expire!
    transaction do
      update!(expired_at: Time.current)
      book.offer_to_next_in_line
    end
    HoldMailer.expired(self).deliver_later
  end

  private

  def set_position
    self.position = (book.holds.maximum(:position) || 0) + 1
  end
end

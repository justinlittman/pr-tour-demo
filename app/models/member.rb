class Member < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :reservations, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }

  normalizes :email, with: ->(email) { email.strip.downcase }

  def first_name
    name.split.first
  end
end

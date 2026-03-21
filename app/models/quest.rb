class Quest < ApplicationRecord
  belongs_to :user

  enum :status, { pending: 0, complete: 1, failed: 2 }, default: :pending

  validates :title, presence: true
  validates :description, presence: true
  validates :status, presence: true
end

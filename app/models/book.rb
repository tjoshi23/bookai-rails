class Book < ApplicationRecord
  belongs_to :user
  has_many :conversations, dependent: :destroy
  has_one_attached :document

  STATUSES = %w[pending processing ready failed].freeze
  validates :title, presence: true
  validates :status, inclusion: { in: STATUSES }
end

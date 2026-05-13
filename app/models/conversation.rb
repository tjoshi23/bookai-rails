class Conversation < ApplicationRecord
  belongs_to :user
  belongs_to :book
  has_many :messages, dependent: :destroy
end

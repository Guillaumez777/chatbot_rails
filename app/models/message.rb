class Message < ApplicationRecord
  validates :role, presence: true, inclusion: { in: %w[user assistant] }
  validates :content, presence: true, length: { maximum: 1000 }
end

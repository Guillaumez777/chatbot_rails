class Message < ApplicationRecord
  validates :role, presence: true, inclusion: { in: %w[user assistant] }
  validates :content, presence: true, length: { maximum: 50_000 }
end

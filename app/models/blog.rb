class Blog < ApplicationRecord
  belongs_to :user
  validates :title, presence: true, length: { minimum: 6 }
  validates :body, presence: true, length: { minimum: 6 }
end

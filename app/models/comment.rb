class Comment < ApplicationRecord
  validates :autor, :body, presence: true

  belongs_to :post
  has_many :comments
end

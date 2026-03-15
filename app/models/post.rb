class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true
  validates :autor, presence: true
  has_many :comments, dependent: :destroy
end

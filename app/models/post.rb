class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true
  validates :post_password, presence: true
end

class Review < ApplicationRecord
  validates :content, presence: true
  validates :rating, inclusion: { in: 1..5 }
  belongs_to :restaurant
end
class Review < ApplicationRecord
  validates :content, presence: true
  validates :rating, inclusion: { in: 1..5 }
  belongs_to :restaurant
end

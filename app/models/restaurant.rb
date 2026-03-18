class Restaurant < ApplicationRecord
  validates :name, :address, presence: true
  validates :rating, numericality: true
  belongs_to :city
  has_many :reviews
end
class Restaurant < ApplicationRecord
  validates :name, :address, presence: true
  validates :rating, numericality: true
  belongs_to :city
end

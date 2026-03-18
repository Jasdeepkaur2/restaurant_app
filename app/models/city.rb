class City < ApplicationRecord
  validates :name, presence: true
  has_many :restaurants
end
class City < ApplicationRecord
  validates :name, presence: true
end

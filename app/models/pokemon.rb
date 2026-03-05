class Pokemon < ApplicationRecord
  has_one_attached :photo
  has_many :pokeballs

  validates :name, presence: true
end

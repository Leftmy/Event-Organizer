class Category < ApplicationRecord
  has_many :events, dependent: :nullify
  validates :name,
            presence: true,
            uniqueness: true,
            length: { minimum: 2, maximum: 50 }
end

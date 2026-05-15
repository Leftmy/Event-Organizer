class Location < ApplicationRecord
  has_many :event_locations, dependent: :destroy
  has_many :events, through: :event_locations

  validates :name,
            presence: true,
            uniqueness: true,
            length: { minimum: 2, maximum: 100 }
end

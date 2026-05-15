class Participant < ApplicationRecord
  belongs_to :event

  validates :name,
            presence: true,
            uniqueness: true,
            length: { minimum: 2, maximum: 100 }
end

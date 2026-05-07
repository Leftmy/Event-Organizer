class Event < ApplicationRecord
    enum :status, {
    planned: 0,
    ongoing: 1,
    completed: 2,
    cancelled: 3
  }
  
  validates :title, presence: true
  validates :location, presence: true
end

class Event < ApplicationRecord
  belongs_to :category

  has_many :participants, dependent: :destroy

  enum :status, {
    planned: 0,
    ongoing: 1,
    completed: 2,
    cancelled: 3
  }

  validates :title, presence: true
  validates :location, presence: true

  scope :planned_events, -> { where(status: statuses[:planned]) }

  scope :completed_events, -> { where(status: statuses[:completed]) }

  scope :free, -> { where(price: 0) }

  scope :this_week, -> {
    where(start_date: Date.current.beginning_of_week..Date.current.end_of_week)
  }
end
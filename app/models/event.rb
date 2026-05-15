class Event < ApplicationRecord
  belongs_to :user

  belongs_to :category

  has_many :participants, dependent: :destroy

  has_many :event_locations, dependent: :destroy

  has_many :locations, through: :event_locations
  

  enum :status, {
    planned: 0,
    ongoing: 1,
    completed: 2,
    cancelled: 3
  }

  scope :planned_events, -> { where(status: statuses[:planned]) }

  scope :completed_events, -> { where(status: statuses[:completed]) }

  scope :free, -> { where(price: 0) }

  scope :this_week, -> {
    where(start_date: Date.current.beginning_of_week..Date.current.end_of_week)
  }

  validates :title,
            presence: true,
            length: { minimum: 3, maximum: 100 }

  validates :price,
            numericality: { greater_than_or_equal_to: 0 },
            allow_nil: true

  validates :start_date, presence: true

  validate :end_date_after_start_date

  private

  def end_date_after_start_date
    return if start_date.blank? || end_date.blank?

    if end_date < start_date
      errors.add(:end_date, "cannot be earlier than start date")
    end
  end
end

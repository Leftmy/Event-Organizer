class Category < ApplicationRecord
  has_many :events, dependent: :nullify
end
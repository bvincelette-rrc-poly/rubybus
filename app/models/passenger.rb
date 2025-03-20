# app/models/passenger.rb
class Passenger < ApplicationRecord
  belongs_to :bus_stop
  validates :daily_count, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
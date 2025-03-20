class Route < ApplicationRecord
  has_many :bus_stops_routes
  has_many :bus_stops, through: :bus_stops_routes
  validates :name, presence: true
end
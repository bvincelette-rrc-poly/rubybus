class BusStop < ApplicationRecord
  has_many :passengers, dependent: :destroy
  has_many :bus_stops_routes
  has_many :routes, through: :bus_stops_routes
  validates :name, presence: true
  validates :address, presence: true
end
class CreateBusStopsRoutes < ActiveRecord::Migration[8.0]
  def change
    create_table :bus_stops_routes do |t|
      t.references :bus_stop, null: false, foreign_key: true
      t.references :route, null: false, foreign_key: true

      t.timestamps
    end
  end
end

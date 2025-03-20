class CreatePassengers < ActiveRecord::Migration[8.0]
  def change
    create_table :passengers do |t|
      t.references :bus_stop, null: false, foreign_key: true
      t.integer :daily_count

      t.timestamps
    end
  end
end

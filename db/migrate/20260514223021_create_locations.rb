class CreateLocations < ActiveRecord::Migration[8.1]
  def change
    remove_column :events, :location, :string
    create_table :locations do |t|
      t.string :name

      t.timestamps
    end
  end
end

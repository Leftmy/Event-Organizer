class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.string :title
      t.string :category
      t.string :location
      t.date :start_date
      t.date :end_date
      t.float :price
      t.integer :status

      t.timestamps
    end
  end
end

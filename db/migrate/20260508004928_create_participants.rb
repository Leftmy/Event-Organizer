class CreateParticipants < ActiveRecord::Migration[8.1]
  def change
    create_table :participants do |t|
      t.string :name
      t.integer :event_id

      t.timestamps
    end
  end
end

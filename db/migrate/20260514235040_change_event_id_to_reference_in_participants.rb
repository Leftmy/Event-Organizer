class ChangeEventIdToReferenceInParticipants < ActiveRecord::Migration[8.1]
  def change
    remove_column :participants, :event_id, :integer

    add_reference :participants,
                  :event,
                  foreign_key: true
  end
end

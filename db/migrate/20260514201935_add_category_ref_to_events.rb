class AddCategoryRefToEvents < ActiveRecord::Migration[8.1]
  def change
    remove_column :events, :category, :string
    add_reference :events, :category, foreign_key: true
  end
end

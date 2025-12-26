class RemoveFieldsFromEntries < ActiveRecord::Migration[8.1]
  def change
    remove_column :entries, :mood_score, :float
    remove_column :entries, :sleep_score, :string
    remove_column :entries, :float, :string
    remove_column :entries, :activity_score, :float
    remove_column :entries, :food_score, :float
    remove_column :entries, :accomplishment_score, :float
  end
end

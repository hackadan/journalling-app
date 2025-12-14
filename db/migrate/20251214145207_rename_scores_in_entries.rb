class RenameScoresInEntries < ActiveRecord::Migration[8.1]
  def up
    rename_column :entries, :food, :food_score
    rename_column :entries, :sleep, :sleep_score
    rename_column :entries, :activity, :activity_score
    rename_column :entries, :accomplishment, :accomplishment_score
  end

  def down
    rename_column :entries, :food_score, :food
    rename_column :entries, :activity_score, :activity_score
    rename_column :entries, :accomplishment_score, :accomplishment
    rename_column :entries, :sleep_score, :sleep_score
  end
end

class ChangeDefaultMoodScoreInEntries < ActiveRecord::Migration[8.1]
  def change
    change_column :entries, :mood_score, :float, default: 1
  end
end

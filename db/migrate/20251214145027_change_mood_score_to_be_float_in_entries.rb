class ChangeMoodScoreToBeFloatInEntries < ActiveRecord::Migration[8.1]
  def change
    change_column :entries, :mood_score, :float
  end
end

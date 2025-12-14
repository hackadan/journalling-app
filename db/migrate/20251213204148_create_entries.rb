class CreateEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :entries do |t|
      t.integer :mood_score

      t.timestamps
    end
  end
end

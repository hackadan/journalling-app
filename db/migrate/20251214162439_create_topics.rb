class CreateTopics < ActiveRecord::Migration[8.1]
  def change
    create_table :topics do |t|
      t.string :keyword
      t.references :entry_id, null: false
      t.float :weight
      t.timestamps
    end
  end
end

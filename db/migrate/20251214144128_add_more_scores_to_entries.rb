class AddMoreScoresToEntries < ActiveRecord::Migration[8.1]
  def change
    add_column :entries, :sleep, :float, default: 1
    add_column :entries, :food, :float, default: 1
    add_column :entries, :activity, :float, default: 1
    add_column :entries, :accomplishment, :float, default: 1
  end
end

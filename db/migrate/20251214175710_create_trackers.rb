class CreateTrackers < ActiveRecord::Migration[8.1]
  def change
    create_table :registered_trackers do |t|
      t.text :keyword
      t.text :description
    end
    create_table :active_trackers do |t|
      t.belongs_to :tracker
      t.belongs_to :entry
      t.float :value
    end
  end
end

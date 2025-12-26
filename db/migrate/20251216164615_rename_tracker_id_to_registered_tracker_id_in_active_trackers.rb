class RenameTrackerIdToRegisteredTrackerIdInActiveTrackers < ActiveRecord::Migration[8.1]
  def change
    rename_column :active_trackers, :tracker_id, :registered_tracker_id
  end
end

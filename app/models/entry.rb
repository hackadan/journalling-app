class Entry < ApplicationRecord
  has_rich_text :journal_entry
  has_many :active_trackers
  has_many :registered_trackers, through: :active_trackers
end

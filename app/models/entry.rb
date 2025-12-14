class Entry < ApplicationRecord
  validates :mood_score, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 10 }
  has_rich_text :journal_entry
end

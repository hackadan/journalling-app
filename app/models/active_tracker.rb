# frozen_string_literal: true

class ActiveTracker < ApplicationRecord
  belongs_to :entry
  belongs_to :registered_tracker
end

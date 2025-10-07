class MarkerProgress < ApplicationRecord
  belongs_to :user

  validates :marker_id, presence: true
  validates :marker_type, presence: true
end

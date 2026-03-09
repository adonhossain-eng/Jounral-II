class Update < ApplicationRecord
  belongs_to :member
  belongs_to :project, optional: true

  validates :title, presence: true
  validates :content, presence: true
  validates :member_id, presence: true
  
end
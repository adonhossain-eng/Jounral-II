class MemberProject < ApplicationRecord
  belongs_to :member
  belongs_to :project

  validates :member_id, presence: true
  validates :project_id, presence: true
end

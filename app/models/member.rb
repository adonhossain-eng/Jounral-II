class Member < ApplicationRecord
  belongs_to :practice, optional: true
  has_many :projects, through: :member_projects
  has_many :member_projects, dependent: :destroy

  validates :name, presence: true
end
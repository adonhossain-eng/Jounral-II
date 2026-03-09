class Member < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :practice, optional: true
  belongs_to :level, optional: true
  has_many :projects, through: :member_projects
  has_many :member_projects, dependent: :destroy
  has_many :updates, dependent: :destroy
  has_many :managed_projects, class_name: "Project", foreign_key: :lead_id, dependent: :nullify

  belongs_to :manager, class_name: "Member", optional: true
  has_many :subordinates, class_name: "Member", foreign_key: :manager_id

  has_one_attached :image

  validates :name, presence: true
end
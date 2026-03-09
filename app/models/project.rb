class Project < ApplicationRecord
  belongs_to :client
  belongs_to :lead, class_name: 'Member', optional: true
  has_many :member_projects, dependent: :destroy
  has_many :members, through: :member_projects
  has_many :updates, dependent: :destroy

  validates :name, presence: true
  validates :overview, presence: true
  validates :client, presence: true
end
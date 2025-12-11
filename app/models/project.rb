class Project < ApplicationRecord
  belongs_to :client
  has_many :member_projects, dependent: :destroy
  has_many :members, through: :member_projects

  validates :name, presence: true
end
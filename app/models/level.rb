class Level < ApplicationRecord
  has_many :members

  validates :name, presence: true, uniqueness: true
  validates :perms_str, presence: true
end
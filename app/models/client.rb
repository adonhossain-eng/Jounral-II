class Client < ApplicationRecord
  has_many :projects, dependent: :destroy
  validates :name, presence: true, uniqueness: true
  has_one_attached :image
end
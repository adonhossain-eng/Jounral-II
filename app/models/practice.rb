class Practice < ApplicationRecord
  has_many :members, dependent: :destroy
end
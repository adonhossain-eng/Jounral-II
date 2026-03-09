class Practice < ApplicationRecord
  has_many :members, dependent: :nullify
  belongs_to :lead, class_name: 'Member', optional: true
end
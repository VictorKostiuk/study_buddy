class Tag < ApplicationRecord
  has_many :request_tags, dependent: :restrict_with_error
  has_many :requests, through: :request_tags

  validates :title, presence: true, uniqueness: true
end

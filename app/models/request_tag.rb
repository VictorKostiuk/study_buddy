class RequestTag < ApplicationRecord
  belongs_to :request
  belongs_to :tag

  validates :request_id, uniqueness: { scope: :tag_id }
end

class Request < ApplicationRecord
  belongs_to :user
  has_many :request_tags, dependent: :destroy
  has_many :tags, through: :request_tags
  has_many_attached :photos

  validates :topic, presence: true
  validates :description, presence: true
  validates :tags, presence: true

  validate :acceptable_photos

  private

  def acceptable_photos
    return unless photos.attached?

    photos.each do |photo|
      unless photo.content_type.in?(%w[image/png image/jpg image/jpeg image/gif])
        errors.add(:photos, 'must be a PNG, JPG, JPEG, or GIF')
      end

      if photo.byte_size > 5.megabytes
        errors.add(:photos, 'must be less than 5MB')
      end
    end
  end

  scope :recent, -> { order(created_at: :desc) }
end

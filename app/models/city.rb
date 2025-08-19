class City < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged
  has_one_attached :image
  validates :title, uniqueness: true
  has_one :user, dependent: :destroy
  belongs_to :country
  has_many :jobs
end

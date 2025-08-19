class ProductCategory < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged
  acts_as_punchable
  has_many :products
end

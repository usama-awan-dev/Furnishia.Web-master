class Cart < ApplicationRecord
  belongs_to :user
  has_many :cartitems, dependent: :destroy
  has_many :products, through: :cartitems
end
class Category < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged
  has_many :users
  has_many :sub_categories, class_name: "Category",
           foreign_key: "parent_id"

  belongs_to :parent, class_name: "Category", optional: true



  def self.product_categories
    ["Furniture", "Kitchen & Appliances", "Paints", "Home Automation", "Sanitary", "Door & Wardrobes", "Carpets" ]
  end

  def self.project_categories
    ["Interior Designer", "Architects", "Product Designer"]
  end
end

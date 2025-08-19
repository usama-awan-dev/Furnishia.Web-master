class AddColumnsToProductCategory < ActiveRecord::Migration[5.2]
  def change
    add_column :product_categories, :seo_title, :string
    add_column :product_categories, :seo_description, :string
    add_column :product_categories, :seo_keywords, :string
  end
end
